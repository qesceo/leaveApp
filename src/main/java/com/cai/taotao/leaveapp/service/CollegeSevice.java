package edu.hbmy.taotao.service;

import java.sql.SQLException;
import java.util.List;

import javax.servlet.http.HttpServletRequest;

import edu.hbmy.taotao.dao.CollegeDao;
import edu.hbmy.taotao.domain.College;

public class CollegeSevice {
	private static CollegeSevice instance;
	private  CollegeSevice() {}
	static{
		instance = new CollegeSevice();
	}
	public static CollegeSevice getInstance() {
		return instance;
	}
	public List<College> getAll() throws SQLException {
		// TODO Auto-generated method stub
		return CollegeDao.getInstance().getAll();
	}
	public boolean add(College college) throws SQLException {
		// TODO Auto-generated method stub
		return CollegeDao.getInstance().add(college);
	}
	public College getById(String id) throws SQLException {
		// TODO Auto-generated method stub
		return CollegeDao.getInstance().getById(id);
	}
	public boolean updateById(College college) throws SQLException {
		// TODO Auto-generated method stub
		return CollegeDao.getInstance().updateById(college);
	}
	public List<College> getByRequest(HttpServletRequest request) throws SQLException {
		// TODO Auto-generated method stub
		return CollegeDao.getInstance().getByRequest(request);
	}
}
