package com.cai.taotao.leaveapp.service;

import java.sql.SQLException;
import java.util.List;

import com.cai.taotao.leaveapp.dao.TeacherDao;
import com.cai.taotao.leaveapp.domain.Teacher;
import com.cai.taotao.leaveapp.page.Page;

public class TeacherService {
	private TeacherService(){};
	private static TeacherService instance;
	static{
		instance = new TeacherService();
	}
	public static TeacherService getInstance() {
		return instance;
	}
	public Teacher getByNum(String num) throws SQLException {
		return TeacherDao.getInstance().getByNum(num);
	}
	
	public List<Teacher> getByName(String name) throws SQLException {
		// TODO Auto-generated method stub
		return TeacherDao.getInstance().getByName(name);
	}
	public int getTotalRecordes(Teacher teacher) throws SQLException {
		// TODO Auto-generated method stub
		return TeacherDao.getInstance().getTotalRecordes(teacher);
	}
	public List<Teacher> getAll(Teacher teacher, Page page) throws SQLException {
		// TODO Auto-generated method stub
		return TeacherDao.getInstance().getAll(teacher,page);
	}
	public boolean add(Teacher teacher) throws SQLException {
		// TODO Auto-generated method stub
		return TeacherDao.getInstance().add(teacher);
	}
	public Teacher getById(int id) throws SQLException {
		// TODO Auto-generated method stub
		return TeacherDao.getInstance().getById(id);
	}
	public boolean update(Teacher teacher) throws SQLException {
		// TODO Auto-generated method stub
		return TeacherDao.getInstance().update(teacher);
	}
	public boolean updateRoles(int id, String[] permissiones) throws SQLException {
		// TODO Auto-generated method stub
		return TeacherDao.getInstance().updateRoles(id,permissiones);
	}
	public boolean ResetPassword(int id) throws SQLException {
		// TODO Auto-generated method stub
		return TeacherDao.getInstance().ResetPassword(id);
	}
}
