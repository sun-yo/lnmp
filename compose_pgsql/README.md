# Podman PHP 环境

包含 Nginx、PHP 8.5 FPM/CLI、PostgreSQL 17、Redis 7.4、Certbot 和 pgAdmin 4。
PHP 官方 FPM 镜像同时提供 `php` CLI，共用 PDO、pdo_pgsql 和 Redis 扩展。

## 启动

需要安装 Podman 和 Compose provider（例如 podman-compose）。Windows 使用前先启动 Podman machine。

```sh
cp .env.example .env
# 编辑 .env，设置三个密码、PGADMIN_DEFAULT_EMAIL、DOMAIN 和 CERTBOT_EMAIL 后再启动
podman compose config
podman compose up -d --build
podman compose ps
```

PowerShell 复制命令：`Copy-Item .env.example .env`。

访问 `https://你的域名`，可看到 PHP 版本及三个扩展是否启用。

pgAdmin 默认可通过 `http://127.0.0.1:8081` 访问，使用 `.env` 中的 `PGADMIN_DEFAULT_EMAIL` 和 `PGADMIN_DEFAULT_PASSWORD` 登录。如果已有 `.env`，按 `.env.example` 补上这两个变量。可通过 `PGADMIN_PORT` 修改本机端口，远程部署时可通过 SSH 转发访问。

登录后选择 **Register → Server**，名称自定。在 **Connection** 中将主机设为 `postgres`，端口设为 `5432`，维护数据库、用户名和密码分别使用 `DB_DATABASE`、`DB_USERNAME` 和 `DB_PASSWORD`。pgAdmin 的账户和服务器配置保存在 `pgadmin_data` 卷中。

如果旧的 Adminer 容器仍占用 8081，更新配置后运行 `podman compose up -d --build --remove-orphans`，让 Compose 移除旧服务容器。

PostgreSQL 使用独立的 `postgres17_data` 卷。`DB_USERNAME` 是初次初始化时创建的 PostgreSQL 管理员。如果已有 MariaDB 数据，需另行迁移数据，并检查应用 SQL 和连接配置的兼容性。

PostgreSQL 的配置入口是 `postgres/postgresql.conf`。它先读取数据卷中的配置，再应用本文件中的设置。首次加入配置挂载时运行 `podman compose up -d postgres`，之后修改文件可运行 `podman compose restart postgres` 使配置生效。

## SSL 证书自动签发与续期

`.env` 配置单个域名和联系邮箱，例如：

```dotenv
HTTP_PORT=80
HTTPS_PORT=443
DOMAIN=www.example.com
CERTBOT_EMAIL=admin@example.com
```

域名 A/AAAA 记录必须正确指向部署服务器，安全组、防火墙及端口转发需允许公网访问 80、443。HTTP-01 验证必须能通过公网 80 端口访问；若改用 8080 等内部端口，需由外部转发公网 80 到该端口。该方案不支持通配符证书。

首次启动时，Nginx 先使用 HTTP 配置提供网站和 ACME 验证目录。Certbot 自动申请证书，Nginx 最多 30 秒内检测到证书后启用 HTTPS，并将普通 HTTP 请求重定向到 HTTPS。ACME 路径仍通过 HTTP 提供，不受隐藏文件屏蔽规则影响。

Certbot 每 12 小时运行一次 `renew`，只在证书需要续期时更新；失败会输出日志并在 1 小时后重试。Nginx 检测证书内容变化后先执行配置检查，再自动平滑重载。无需挂载 Podman 管理 socket。

证书、账户及续期配置保存在 `letsencrypt` 命名卷。更换 DOMAIN 后需重新规划证书签发，不能仅修改变量并沿用旧证书。不要反复删除卷申请证书，以免触发签发频率限制。

```sh
# 查看首次签发/自动续期日志
podman compose logs --tail=100 certbot nginx
# 查看证书
podman compose exec certbot certbot certificates
# 用测试服务验证续期，不替换正式证书
podman compose exec certbot certbot renew --dry-run
```

rootless Podman 在部分 Linux 系统默认不能绑定 80/443，请使用已配置低端口权限的环境或 rootful Podman。已有 Nginx/Apache 占用这些端口时需先安排切换。本配置不会修改宿主机已有网站。

## PHP CLI

```sh
podman compose exec php php -v
podman compose exec php php -m
podman compose exec php php your-script.php
# 无需启动依赖服务的一次性 CLI 容器
podman compose run --rm --no-deps php php -v
```

## Composer

PHP 镜像内置 Composer 2。配置好 `.env` 后，可以构建镜像并用一次性容器运行 Composer。

```sh
podman compose build php
podman compose run --rm --no-deps php composer --version
# 将带有 composer.json 的项目放入 app/ 后安装依赖
podman compose run --rm --no-deps php composer install
```

Composer 在 `/var/www/html` 下运行，安装的依赖写入宿主机的 `app/vendor/`。

## 项目与连接配置

将项目放入 `app/`，入口为 `app/public/index.php`；替换示例入口文件。
Nginx 与 PHP 的项目挂载路径完全一致，避免 SCRIPT_FILENAME 指向不存在的文件。
如果项目入口不在 public 下，请调整 `nginx/default.conf` 的 root。
应用需自行读取环境变量；框架使用其他变量名时，修改 compose.yaml 的 php.environment。

- 数据库主机：`postgres`，端口：`5432`，库名/账号/密码对应 `.env`。
- Redis 主机：`redis`，端口：`6379`，密码对应 `.env`；使用 PHP Redis 扩展时先 connect，再 auth。
- PostgreSQL 和 Redis 不发布宿主机端口，容器通过默认 Compose 网络通信。
- 数据使用命名卷持久化。数据库环境变量只在空数据卷首次初始化时生效，修改 `.env` 不会更改已有数据库密码。
- 代码挂载使用 SELinux 共享标记 `:z`，Nginx 独占配置使用 `:Z`。
- PHP 进程通常以 www-data 运行。应用缓存/上传目录需单独配置写权限；rootless Podman 下需结合 UID 映射设置，勿对整个项目使用 chmod 777。

## 维护

```sh
podman compose logs --tail=100 nginx php
podman compose exec nginx nginx -t
podman compose exec php php-fpm -t
podman compose down
```

`down` 保留数据卷，`down -v` 会删除数据库、Redis 数据以及 SSL 证书/账户数据。
镜像使用分支标签；更新时可先 `podman compose pull`，再 `podman compose build --pull php` 和 `podman compose up -d`。
本配置不会自动迁移原服务器的项目、数据库或已有证书。
