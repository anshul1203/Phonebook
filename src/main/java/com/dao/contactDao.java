package com.dao;

import java.util.List;

import com.entity.Contact;

public interface contactDao {
	public boolean saveContact(Contact c);
	public List<Contact> getAllContact(int uId);
	public Contact getContactById(int cid);
	public boolean updateContact(Contact c);
	public boolean deleteContactById(int id);


}
