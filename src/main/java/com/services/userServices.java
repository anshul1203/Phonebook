package com.services;

import com.entity.User;

public interface userServices {
	public boolean userRegister(User u);

	public User loginUser(String e, String p);
}
