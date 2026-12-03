package lg15;

import java.util.Scanner;

public class License {
	protected int id;
	protected String nameSurname;
	protected String institution;
	protected double fee;
	public License() {
		super();
	}
	
	public boolean checkId(int id) {
		if(id==this.id)
			return true;
		return false;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getNameSurname() {
		return nameSurname;
	}

	public void setNameSurname(String nameSurname) {
		this.nameSurname = nameSurname;
	}

	public String getInstitution() {
		return institution;
	}

	public void setInstitution(String institution) {
		this.institution = institution;
	}

	public double getFee() {
		return fee;
	}

	public void setFee(double fee) {
		this.fee = fee;
	}
	
	public void getInput() {
		Scanner input  = new Scanner(System.in);
		System.out.println("Enter name & surname: ");
		this.nameSurname = input.nextLine();
		System.out.println("Enter instituton: ");
		this.institution = input.nextLine();
		
	}

	@Override
	public String toString() {
		return "License [id=" + id + ", nameSurname=" + nameSurname + ", institution=" + institution + ", fee=" + fee
				+ "]";
	}
	
}
