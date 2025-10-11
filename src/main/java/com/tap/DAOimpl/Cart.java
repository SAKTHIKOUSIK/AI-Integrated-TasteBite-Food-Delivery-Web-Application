package com.tap.DAOimpl;

import java.util.HashMap;
import java.util.Map;

import com.tap.modules.CartItem;

public class Cart {
	
	
	Map<Integer,CartItem> items;
	
	public Cart() {
		items=new HashMap<>();
	}
	
	public Map<Integer,CartItem> getItem(){
		System.out.println("Control in getItem "+items);
		return items;
	}
	
	public void addItem(CartItem item) {
		System.out.println("Control reach additem");
		int itemId=item.getId();
		
		if(items.containsKey(itemId)) {
			System.out.println("existing entry");
			CartItem existItem = items.get(itemId);
			existItem.setQuantity(existItem.getQuantity() + item.getQuantity());
		}
		else {
			System.out.println("New entry added to cart");
			items.put(itemId, item);
		}
			
	}
	
	public void updateItem(int itemId, int quantity) {
		
		if(items.containsKey(itemId)) {
			if(quantity<=0) {
				items.remove(itemId);
			}else {
				items.get(itemId).setQuantity(quantity);
			}
		}
			
	}
	
	public void deleteItem(int itemId) {
		items.remove(itemId);
	}
	
	
	public int getGrantPrice() {
		int totalPrice=0;
		for(CartItem item : getItem().values()) {
			totalPrice+= item.getPrice()*item.getQuantity();
		}
		return totalPrice;
	}
	
	public void clearCart() {
		items.clear();
	}
	
	public double getTotalPrice(int itemId) {
		CartItem existItem=items.get(itemId);
		return existItem.getQuantity()*existItem.getPrice();
	}
	
	public int getQuantity() {
		int quantity=0;
		for(CartItem item : getItem().values()) {
			quantity += item.getQuantity();
		}
		return quantity;	
	}
	
	
	

}



