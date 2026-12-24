# 高校学生请假管理系统（leaveApp）

基于 **Servlet + JSP + JDBC + MySQL** 的经典 MVC 架构教学项目，覆盖学生请假申请、教师/辅导员/院领导多级审批、班级与组织架构管理、基于角色（RBAC）的菜单权限控制等完整业务闭环。

> 适合作为 Java Web 基础、Servlet/JSP、JDBC、RBAC 权限模型与分层架构的学习与面试演示项目。

---

## 一、技术栈

| 层次 | 技术 |
| --- | --- |
| 前端 | JSP、JSTL、HTML/CSS、JavaScript、jQuery |
| 控制层 | 原生 Servlet（`@WebServlet` 注解配置）、Filter |
| 业务层 | Service 单例类 |
| 数据访问层 | JDBC（`Connection / Statement / ResultSet`）、DAO 模式 |
| 数据库 | MySQL 8.x（库名 `qingjia`，含视图） |
| 序列化 | Gson（Servlet 输出 JSON） |
| 构建/部署 | Maven、WAR 包、Tomcat 8.5 / 9（`javax.servlet` 命名空间） |
| JDK | 编译目标 1.8（可在 JDK 8/11/17/21 上编译） |

> 注意：本项目使用 `javax.*`，**不兼容 Tomcat 10 及以上的 `jakarta.*` 命名空间**，请使用 Tomcat 9 或 8.5。

---

## 二、功能模块

- **登录与会话**：学生 / 教师统一登录入口，登录信息写入 Session；`LoginFilter` 对 `/*` 做登录态校验，未登录跳转登录页。
- **请假申请**：学生提交请假（类型、事由、起止时间），支持撤销、修改、查看详情与审批进度。
- **多级审批**：班主任、辅导员、院领导按数据范围审批，记录审批结果与意见；审批状态包括待审批、通过、拒绝、撤销。
- **组织架构**：学院、年级、班级、班主任、学生、教师信息的增删改查与分页。
- **权限体系（RBAC）**：用户—角色—菜单/权限关联（`user_role`、`role`、`menu`、`role_menu`），按角色的数据范围（个人 / 班级 / 学院 / 系统）控制可见数据与菜单。
- **通用分页**：`Page`、`PageUtil`、`PageFilter` 封装分页参数与分页条。

---

## 三、系统分层与请求流程

```
浏览器 (JSP/jQuery)
   │  HTTP
   ▼
Filter（LoginFilter 登录校验 / PageFilter 分页参数）
   │
   ▼
Servlet 控制层        com.cai.taotao.leaveapp.servlet
   │  参数解析、跳转、JSON 输出
   ▼
Service 业务层        com.cai.taotao.leaveapp.service
   │  事务边界、业务编排
   ▼
DAO 数据访问层        com.cai.taotao.leaveapp.dao
   │  JDBC + SQL
   ▼
MySQL（qingjia）
```

- `domain`：实体、查询条件对象、状态/类型枚举。
- `page`：分页模型与分页过滤器。
- `session`：登录用户上下文（角色、管理班级、数据范围、权限集合）。
- `util`：JDBC 连接、日期、跳转消息等工具。
- `src/main/webapp/WEB-INF/jsp`：受保护的视图（学生、教师、班级、学院、角色、请假申请等页面）。

---

## 四、快速开始

### 1. 环境准备

- JDK 8 及以上
- Maven 3.6+
- MySQL 8.x
- Tomcat 8.5 / 9（或使用 IDE 配置 Tomcat 运行 exploded WAR）

### 2. 初始化数据库

```bash
# 脚本会自动 DROP/CREATE 数据库 qingjia，并导入表结构、视图与演示数据
mysql -uroot -p < sql/qingjia.sql
```

### 3. 修改数据库连接

编辑 `src/main/resources/jdbc.properties`，默认连接本机：

```properties
driver=com.mysql.cj.jdbc.Driver
url=jdbc:mysql://localhost:3306/qingjia?useUnicode=true&characterEncoding=utf8&serverTimezone=Asia/Shanghai&useSSL=false&allowPublicKeyRetrieval=true
username=root
password=root
```

也可以通过环境变量或 JVM 系统属性覆盖（优先级：`-D` 系统属性 > 环境变量 > 配置文件）：

| 环境变量 | JVM 参数 | 说明 |
| --- | --- | --- |
| `DB_URL` | `-Djdbc.url` | 数据库 JDBC URL |
| `DB_USERNAME` | `-Djdbc.username` | 用户名 |
| `DB_PASSWORD` | `-Djdbc.password` | 密码 |
| `DB_DRIVER` | `-Djdbc.driver` | 驱动类 |

### 4. 打包与运行

```bash
mvn clean package -DskipTests
```

将 `target/leaveApp-1.0-SNAPSHOT.war` 部署到 Tomcat 的 `webapps` 目录，或在 IDE 中配置 Tomcat 以 exploded 模式运行，启动后访问：

```
http://localhost:8080/leaveApp-1.0-SNAPSHOT/login.jsp
```

（若将 WAR 重命名为 `ROOT.war` 或配置应用上下文为 `/`，则直接访问 `http://localhost:8080/login.jsp`。）

### 5. 默认测试账号

密码均为演示用明文 `123456`：

| 身份 | 学号/工号 | 密码 | 说明 |
| --- | --- | --- | --- |
| 教师（班主任/辅导员/领导角色） | `1997012` | `123456` | 陶勇，具备多个审批角色 |
| 学生 | `031941501` | `123456` | 西门吹雪 |

> 登录逻辑以账号长度区分教师（7 位工号）与学生，详见 `LoginServlet`。

---

## 五、数据库设计

数据库 `qingjia` 共 20+ 张表/视图，核心表：

- 组织架构：`college`、`grade`、`class`、`student`、`teacher`
- 请假业务：`leave_application`（申请主表）、`leave_application_shen_pi`（审批记录）
- 权限：`role`、`menu`、`role_menu`、`user_role`
- 字典：`sex_type`、`leave_application_type`、`application_status`、`aprove_type`、`menu_type`、`role_type`
- 视图：`student_view`、`teacher_view`、`class_view`、`leave_application_view`、`leave_application_shen_pi_view`

完整结构与数据见 [`sql/qingjia.sql`](sql/qingjia.sql)。

---

## 六、面试可讲的技术点

1. **MVC 分层**：Servlet 只负责参数与跳转，Service 承载业务，DAO 负责持久化，职责清晰。
2. **登录与权限控制**：Filter 统一拦截未登录请求；基于 RBAC 模型按角色—菜单—权限与数据范围控制访问。
3. **分页封装**：通过 `Page` / `PageUtil` / `PageFilter` 统一分页参数计算与前端分页条渲染。
4. **多角色审批流**：按班主任、辅导员、院领导的数据范围查询待审批数据并记录审批明细。
5. **数据库视图**：用列表视图聚合学生/班级/学院等关联信息，减少页面列表查询的重复 JOIN。

---

## 七、已知不足与后续优化路线

该项目源于课程实践，为保持业务原貌，当前仍存在可在面试中主动说明并持续重构的点：

- [ ] **密码安全**：当前为明文比对，应改为 BCrypt 加盐哈希。
- [ ] **SQL 注入防护**：部分 DAO 使用字符串拼接 SQL，应全面改为 `PreparedStatement` 参数化查询。
- [ ] **数据库连接池**：当前每次请求新建连接，可引入 HikariCP/Druid 与连接池化。
- [ ] **事务管理**：审批等多表写操作缺少显式事务，应在 Service 层统一提交/回滚。
- [ ] **统一返回与异常处理**：JSON 接口返回结构、全局异常捕获与参数校验可统一。
- [ ] **命名与重复类**：如 `QingjiaSesssion`、`CollegeSevice` 等拼写问题及重复会话类可重命名合并。
- [ ] **自动化测试**：补充 Service/DAO 层单元测试与集成测试，接入 CI。
- [ ] **前后端分离演进**：将 JSP 渲染迁移为 Vue/React + RESTful API，后端无状态化并引入 JWT。

---

## 八、目录结构

```
leaveApp/
├── pom.xml
├── sql/
│   └── qingjia.sql              # 数据库初始化脚本（结构 + 视图 + 数据）
└── src/main/
    ├── java/com/cai/taotao/leaveapp/
    │   ├── dao/                # 数据访问层
    │   ├── domain/             # 实体 / 枚举 / 查询条件
    │   ├── filter/             # 登录过滤器
    │   ├── page/               # 分页组件
    │   ├── service/            # 业务层
    │   ├── servlet/            # 控制层
    │   ├── session/            # 登录会话上下文
    │   └── util/               # JDBC、日期、消息工具
    ├── resources/
    │   └── jdbc.properties     # 数据库配置（支持环境变量覆盖）
    └── webapp/
        ├── login.jsp
        ├── css/ js/ images/
        ├── public/             # 框架页、公共片段
        └── WEB-INF/jsp/        # 各业务模块页面
```
