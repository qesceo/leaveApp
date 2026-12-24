package edu.hbmy.taotao.service;

import java.sql.SQLException;
import java.util.List;

import edu.hbmy.taotao.dao.InitParamDao;
import edu.hbmy.taotao.domain.LeaveApplicationStatus;
import edu.hbmy.taotao.domain.LeaveApplicationType;
import edu.hbmy.taotao.domain.SexType;
import edu.hbmy.taotao.domain.MenuType;
import edu.hbmy.taotao.domain.RoleType;

public class InitParamService {
	private static InitParamService instance;
	private  InitParamService() {}
	static{
		instance = new InitParamService();
	}
	public static InitParamService getInstance() {
		return instance;
	}
	
	public List<LeaveApplicationStatus> getLeaveApplicationResultType() throws SQLException {
		return InitParamDao.getInstance().getLeaveApplicationResultType();
	}
	
	public List<SexType> getSexType() throws SQLException {
		return InitParamDao.getInstance().getSexType();
	}
	public List<MenuType> getMenuType() throws SQLException {
		return InitParamDao.getInstance().getMenuType();
	}
	public List<RoleType> getRoleType() throws SQLException {
		return InitParamDao.getInstance().getRoleType();
	}
	public List<LeaveApplicationType> getLeaveApplicationType() throws SQLException {
		return InitParamDao.getInstance().getLeaveApplicationType();
	}
}
