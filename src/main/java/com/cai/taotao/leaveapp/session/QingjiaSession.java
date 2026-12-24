package com.cai.taotao.leaveapp.session;

import com.cai.taotao.leaveapp.domain.Role;
import com.cai.taotao.leaveapp.domain.Student;
import com.cai.taotao.leaveapp.domain.Teacher;

import java.util.HashSet;
import java.util.List;
import java.util.Set;

public class QingjiaSession {
    public static int USER_TYPE_TEACHER = 1;
    public static int USER_TYPE_STUDENT = 2;
    private Set<String> permissions;
    /*
    *用户类型1:教师 2:学生
     */
    private int userType;
    /*
    *学生信息
     */
    private Student student;
    /*
    *教师信息
     */
    private Teacher teacher;
    /**
     * 用户角色
     */
    private List<Role> roles;
    /*
    *班主任管理的班级的ID
     */
    private String manageClasses;
    /*
    *辅导员管理的学院ID
     */
    private int fdyCollegeId;
    /*
     *二级学院所属的学院ID
     */
    private int ldCollegeId;

    /**
     *是否是班主任
     */
    private boolean isBanzhuren;
    /**
     * 是否是辅导员
     */
    private boolean isFudaoyuan;
    /**
     * 是否是二级学院领导
     */
    private boolean isXueyuanLingdao;
    public boolean hasPermission(String permission) {
        return permissions.contains(permission);
    }

    public int getFdyCollegeId() {
        return fdyCollegeId;
    }

    public void setFdyCollegeId(int fdyCollegeId) {
        this.fdyCollegeId = fdyCollegeId;
    }

    public int getLdCollegeId() {
        return ldCollegeId;
    }

    public void setLdCollegeId(int ldCollegeId) {
        this.ldCollegeId = ldCollegeId;
    }

    public String getManageClasses() {
        return manageClasses;
    }

    public void setManageClasses(String manageClasses) {
        this.manageClasses = manageClasses;
    }

    public Set<String> getPermissions() {
        return permissions;
    }

    public void setPermissions(Set<String> permissions) {
        this.permissions = permissions;
    }

    public List<Role> getRoles() {
        return roles;
    }

    public void setRoles(List<Role> roles) {
        this.roles = roles;
    }

    public Student getStudent() {
        return student;
    }

    public void setStudent(Student student) {
        this.student = student;
    }

    public Teacher getTeacher() {
        return teacher;
    }

    public void setTeacher(Teacher teacher) {
        this.teacher = teacher;
    }

    public int getUserType() {
        return userType;
    }

    public void setUserType(int userType) {
        this.userType = userType;
    }

    public boolean isFudaoyuan() {
        return isFudaoyuan;
    }

    public void setFudaoyuan(boolean fudaoyuan) {
        isFudaoyuan = fudaoyuan;
    }

    public boolean isBanzhuren() {
        return isBanzhuren;
    }

    public void setBanzhuren(boolean banzhuren) {
        isBanzhuren = banzhuren;
    }

    public boolean isXueyuanLingdao() {
        return isXueyuanLingdao;
    }

    public void setXueyuanLingdao(boolean xueyuanLingdao) {
        isXueyuanLingdao = xueyuanLingdao;
    }
}
