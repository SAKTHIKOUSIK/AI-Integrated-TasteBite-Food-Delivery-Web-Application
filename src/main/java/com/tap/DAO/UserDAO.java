package com.tap.DAO;

import java.util.List;

import com.tap.modules.User;

public interface UserDAO {
	
	int addUser(User user);
	void updateUser(User user);
	void deleteuser(int userId);
	User getUser(int userId);
	User getUserByUsername(String username);
	List<User>getAllUsers();

}
