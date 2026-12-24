package com.cai.taotao.leaveapp.service;
import java.sql.SQLException;
import java.util.List;

import com.cai.taotao.leaveapp.dao.StudentDao;
import com.cai.taotao.leaveapp.domain.Student;
import com.cai.taotao.leaveapp.domain.StudentQueryCondition;
import com.cai.taotao.leaveapp.page.Page;
import com.cai.taotao.leaveapp.session.QingjiaSesssion;

public class StudentService {
	private static StudentService instance;
	private  StudentService() {}
	static{
		instance = new StudentService();
	}
	public static StudentService getInstance() {
		return instance;
	}
	
	public Student getByNum(String num) throws SQLException{
		return StudentDao.getInstance().getByNum(num);
	}

	public int getTotalRecord(QingjiaSesssion qSesssion, StudentQueryCondition condition) throws SQLException {
		// TODO Auto-generated method stub
		return StudentDao.getInstance().getTotalRecord(qSesssion, condition);
	}

	public List<Student> queryPage(QingjiaSesssion qSesssion, StudentQueryCondition condition, Page page) throws SQLException {
		// TODO Auto-generated method stub
		return StudentDao.getInstance().queryPage(qSesssion, condition, page);
	}

	public boolean add(Student student) throws SQLException {
		// TODO Auto-generated method stub
		return StudentDao.getInstance().add(student);
	}

	public Student getByid(int id) throws SQLException {
		// TODO Auto-generated method stub
		return StudentDao.getInstance().getByid(id);
	}

	public boolean update(Student student) throws SQLException {
		// TODO Auto-generated method stub
		return StudentDao.getInstance().update(student);
	}

	public boolean resetPassword(int id) throws SQLException {
		// TODO Auto-generated method stub
		return StudentDao.getInstance().resetPassword(id);
	}

	public boolean updatePassword(int id,String newPassword) throws SQLException {
		// TODO Auto-generated method stub
		return StudentDao.getInstance().updatePassword(id,newPassword);
	}
}
