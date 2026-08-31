package com.dc.PlayerDTO;

public class PlayerDTO {
	private int id,jersyNo;
	private long phone;
	private String name,team,email,password;
	private String profilePhoto;
	public PlayerDTO() {}
	public PlayerDTO(int id, int jersyNo, long phone, String name, String team, String email, String password,String photo) {
		super();
		this.id = id;
		this.jersyNo = jersyNo;
		this.phone = phone;
		this.name = name;
		this.team = team;
		this.email = email;
		this.password = password;
		this.profilePhoto=photo;
	}
	public PlayerDTO(int id, int jersyNo, String name, String team, String email,long phone) {
		super();
		this.id = id;
		this.jersyNo = jersyNo;
		this.phone = phone;
		this.name = name;
		this.team = team;
		this.email = email;
	}
	
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public int getJersyNo() {
		return jersyNo;
	}
	public void setJersyNo(int jersyNo) {
		this.jersyNo = jersyNo;
	}
	public long getPhone() {
		return phone;
	}
	public void setPhone(long phone) {
		this.phone = phone;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getTeam() {
		return team;
	}
	public void setTeam(String team) {
		this.team = team;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	public String getProfilePhoto() {
	    return profilePhoto;
	}
	public void setProfilePhoto(String profilePhoto) {
	    this.profilePhoto = profilePhoto;
	}
	@Override
	public String toString() {
		return "PlayerDTO [id=" + id + ", jersyNo=" + jersyNo + ", name=" + name + ", team=" + team + ", email=" + email + " phone=" + phone + "]";
	}
	

}
