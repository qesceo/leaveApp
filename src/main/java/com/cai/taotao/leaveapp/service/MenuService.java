package edu.hbmy.taotao.service;

import java.sql.SQLException;
import java.util.List;

import edu.hbmy.taotao.dao.MenuDao;
import edu.hbmy.taotao.domain.Menu;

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
