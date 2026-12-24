-- 高校请假管理系统数据库创建脚本
-- 创建数据库
CREATE DATABASE IF NOT EXISTS leave_management_system DEFAULT CHARSET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE leave_management_system;

-- 1. 学院表 college
CREATE TABLE college (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '记录id',
    name VARCHAR(100) NOT NULL COMMENT '学院名',
    num CHAR(4) NOT NULL UNIQUE COMMENT '学院编号',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='学院表';

-- 2. 班级表 class
CREATE TABLE class (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '记录id',
    num VARCHAR(10) NOT NULL UNIQUE COMMENT '班级编号',
    belong_to_college INT NOT NULL COMMENT '属于哪个学院',
    ban_zhu_ren_id INT COMMENT '班主任id',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (belong_to_college) REFERENCES college(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='班级表';

-- 3. 学生表 student
CREATE TABLE student (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '记录id',
    name VARCHAR(50) NOT NULL COMMENT '姓名',
    num VARCHAR(12) NOT NULL UNIQUE COMMENT '学号',
    password CHAR(32) NOT NULL COMMENT '登录密码',
    class_id INT NOT NULL COMMENT '所属班级id',
    sex INT NOT NULL COMMENT '性别id',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (class_id) REFERENCES class(id),
    FOREIGN KEY (sex) REFERENCES sex_type(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='学生表';

-- 4. 教师表 teacher
CREATE TABLE teacher (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '记录id',
    name VARCHAR(50) NOT NULL COMMENT '教师名',
    num VARCHAR(20) NOT NULL UNIQUE COMMENT '教师编号',
    password CHAR(32) NOT NULL COMMENT '登录密码',
    college_id INT NOT NULL COMMENT '所属学院id',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (college_id) REFERENCES college(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='教师表';

-- 5. 角色表 role
CREATE TABLE role (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '记录id',
    name VARCHAR(50) NOT NULL COMMENT '角色名',
    remark VARCHAR(200) COMMENT '说明',
    area_type TINYINT NOT NULL COMMENT '角色类型（1：个人 2：班级 3：学院 4：系统）',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='角色表';

-- 6. 菜单表 menu
CREATE TABLE menu (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '记录id',
    name VARCHAR(50) NOT NULL COMMENT '菜单名',
    permission VARCHAR(100) COMMENT '权限字符串',
    pid INT DEFAULT 0 COMMENT '直接父菜单id',
    pids VARCHAR(200) COMMENT '父菜单id路径',
    url VARCHAR(200) COMMENT '访问的url',
    sort INT DEFAULT 0 COMMENT '排序',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='菜单表';

-- 7. 用户角色表 user_role
CREATE TABLE user_role (
    user_id INT NOT NULL COMMENT '用户id',
    role_id INT NOT NULL COMMENT '角色id',
    user_type TINYINT NOT NULL COMMENT '用户类型（1：学生 2：教师）',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (user_id, role_id, user_type),
    FOREIGN KEY (role_id) REFERENCES role(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户角色表';

-- 8. 角色菜单表 role_menu
CREATE TABLE role_menu (
    role_id INT NOT NULL COMMENT '角色id',
    menu_id INT NOT NULL COMMENT '菜单id',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (role_id, menu_id),
    FOREIGN KEY (role_id) REFERENCES role(id),
    FOREIGN KEY (menu_id) REFERENCES menu(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='角色菜单表';

-- 9. 请假申请表 leave_application
CREATE TABLE leave_application (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '记录id',
    student_id INT NOT NULL COMMENT '请假学生id',
    type TINYINT NOT NULL COMMENT '请假类型（1:1天以内 2:3天以内市内 3：3天以外市内 4：市外）',
    reason VARCHAR(500) NOT NULL COMMENT '请假事由',
    begin_time DATETIME NOT NULL COMMENT '开始时间',
    end_time DATETIME NOT NULL COMMENT '结束时间',
    status TINYINT DEFAULT 1 COMMENT '申请状态（1：待审批 2：已通过 3：已拒绝 4：已撤销）',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (student_id) REFERENCES student(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='请假申请表';

-- 10. 审批详情表 leave_application_detail
CREATE TABLE leave_application_detail (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '记录id',
    application_id INT NOT NULL COMMENT '请假申请id',
    teacher_id INT NOT NULL COMMENT '审批教师id',
    result TINYINT NOT NULL COMMENT '审批结果（1：通过 2：拒绝）',
    opinion VARCHAR(200) COMMENT '审批意见',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    FOREIGN KEY (application_id) REFERENCES leave_application(id),
    FOREIGN KEY (teacher_id) REFERENCES teacher(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='请假审批详情表';

-- 11. 菜单类型表 menu_type
CREATE TABLE menu_type (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '记录id',
    name VARCHAR(50) NOT NULL COMMENT '类型名',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='菜单类型表';

-- 12. 性别表 sex_type
CREATE TABLE sex_type (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '记录id',
    name VARCHAR(10) NOT NULL COMMENT '性别名',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='性别类型表';

-- 13. 审批结果表 application_result
CREATE TABLE application_result (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '记录id',
    name VARCHAR(50) NOT NULL COMMENT '类别名',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='审批结果表';


-- 创建索引以提高查询性能
CREATE INDEX idx_student_num ON student(num);
CREATE INDEX idx_teacher_num ON teacher(num);
CREATE INDEX idx_class_num ON class(num);
CREATE INDEX idx_college_num ON college(num);
CREATE INDEX idx_leave_student_id ON leave_application(student_id);
CREATE INDEX idx_leave_status ON leave_application(status);
CREATE INDEX idx_leave_detail_app_id ON leave_application_detail(application_id);
CREATE INDEX idx_user_role_user ON user_role(user_id, user_type);

-- 添加注释
ALTER TABLE college COMMENT = '学院信息表';
ALTER TABLE class COMMENT = '班级信息表';
ALTER TABLE student COMMENT = '学生信息表';
ALTER TABLE teacher COMMENT = '教师信息表';
ALTER TABLE role COMMENT = '角色信息表';
ALTER TABLE menu COMMENT = '菜单权限表';
ALTER TABLE user_role COMMENT = '用户角色关联表';
ALTER TABLE role_menu COMMENT = '角色菜单关联表';
ALTER TABLE leave_application COMMENT = '请假申请主表';
ALTER TABLE leave_application_detail COMMENT = '请假审批详情表';
ALTER TABLE sex_type COMMENT = '性别字典表';
ALTER TABLE application_result COMMENT = '请假类型字典表';

-- 输出创建完成信息
SELECT '数据库表创建完成！' AS '完成信息';