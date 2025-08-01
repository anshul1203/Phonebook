package com.dao;

import com.entity.User;

public interface userDao {
	public boolean userRegister(User u);
	public User loginUser(String e,String p);
}
