package lg15;

import java.util.ArrayList;
import java.util.Scanner;

import javax.management.OperationsException;
import javax.xml.validation.Validator;

public class SoftwareLicense extends License{
	private String version;
	private int validityDuration;
	private ArrayList<OperationSystem> validOpSys = new ArrayList<>();
	public SoftwareLicense() {
		super();
	}
	
	
	public String getVersion() {
		return version;
	}


	public void setVersion(String version) {
		this.version = version;
	}


	public int getValidityDuration() {
		return validityDuration;
	}


	public void setValidityDuration(int validityDuration) {
		this.validityDuration = validityDuration;
	}


	public ArrayList<OperationSystem> getValidOpSys() {
		return validOpSys;
	}


	public void setValidOpSys(ArrayList<OperationSystem> validOpSys) {
		this.validOpSys = validOpSys;
	}


	@Override
	public String toString() {
		return super.toString()+"SoftwarelLicense [version=" + version + ", validityDuration=" + validityDuration + ", validOpSys="
		+ validOpSys + "]";
	}
	
	public void getInput() {
		Scanner input = new Scanner(System.in);
		super.getInput();
		int n;
		System.out.println("Enter version(V1/V2):");
		this.version = input.nextLine();
		input = new Scanner(System.in);
		System.out.println("Enter validity duration:");
		this.validityDuration = input.nextInt();
		System.out.println("How many operating system will you add: ");
		n = input.nextInt();
		input.nextLine();
		for(int i=0;i<n;i++) {
			OperationSystem o = new OperationSystem();
			o.getInput();
			validOpSys.add(o);
		}
	}
	
	
}
