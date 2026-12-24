package com.cai.taotao.leaveapp.service;

import java.sql.SQLException;
import java.util.List;

import com.cai.taotao.leaveapp.dao.InitParamDao;
import com.cai.taotao.leaveapp.domain.LeaveApplicationStatus;
import com.cai.taotao.leaveapp.domain.LeaveApplicationType;
import com.cai.taotao.leaveapp.domain.SexType;
import com.cai.taotao.leaveapp.domain.MenuType;
import com.cai.taotao.leaveapp.domain.RoleType;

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
