# 快递寄件与物流查询系统

[99源码网 · 项目介绍](https://ym.maptoface.com/archives/60374) · [GitHub](https://github.com/ouyangxiaobai/express-parcel-tracking) · [Gitee](https://gitee.com/asdfasdasdfe/express-parcel-tracking)

系统围绕网点、寄件订单和物流节点组织业务。BranchesController 维护网点，CourierController 管理快递员，ProcessRecordsController 记录运输过程。

## 原项目运行截图

以下界面来自项目的运行记录，初始化空库后需另行准备本地测试数据。

### 寄件首页

![寄件首页](docs/1.jpg)

### 物流服务

![物流服务](docs/2.jpg)

### 用户入口

![用户入口](docs/3.jpg)

### 管理首页

![管理首页](docs/4.jpg)

## 初始化数据库

[SQL 脚本](schema.sql) 包含 16 张表的结构。请从仓库根目录启动 MySQL 客户端，使用独立的空库。

~~~sql
CREATE DATABASE adb_express_management CHARACTER SET utf8mb4;
USE adb_express_management;
SOURCE schema.sql;
~~~

## 部署应用

使用 JDK 8 和 Maven，在 [开发配置](src/main/resources/application-dev.properties) 设置本地数据库，创建可写的 local/photos 与 local/backup 目录。在项目根目录运行 `mvn spring-boot:run`，默认端口 8081，启动类为 com.yuanlrc.base.App。

**授权与隐私**　原项目的订单校验会使用订单号、手机号和设备 MAC 地址，向外部服务发送验证请求。验证请求改为 HTTPS，未验证原服务是否支持，无法连接时请联系服务提供方。原有验证逻辑保留，密钥改从 OA_AUTH_KEY 环境变量读取，需取得服务提供方授权并配置合法密钥。请在隔离环境中阅读代码，不要提交真实个人信息。 原邮件授权信息已移除。请检查开发配置中的 ylrc.email 参数。 新增账号的固定初始口令已改为随机值，登录测试前需在本地配置密码发放流程。

请勿将本机数据库口令提交到仓库。

## 功能检查

创建两个测试网点，使用虚构地址提交寄件单。依次更新揽收和运输状态，按单号核对轨迹。

## 许可与验证范围

自有代码采用 [MIT](LICENSE) 许可，第三方声明与许可保留。安装步骤根据源码和原目录整理，未完成部署测试。旧版框架仅建议在隔离的本地环境中使用。
