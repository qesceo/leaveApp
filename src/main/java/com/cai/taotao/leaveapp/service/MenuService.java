package com.cai.taotao.leaveapp.service;

import java.sql.SQLException;
import java.util.List;

import com.cai.taotao.leaveapp.dao.MenuDao;
import com.cai.taotao.leaveapp.domain.Menu;

public class MenuService {
	
	private static MenuService instance;
	private MenuService(){};
	static{
		instance = new MenuService();
	}
	public static MenuService getInstance() {
		return instance;
	}
	
	public List<Menu> getAll() throws SQLException {
		return MenuDao.getInstance().getAll();
	}
}
