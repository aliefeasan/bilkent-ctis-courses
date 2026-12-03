package lg15;

import java.util.Scanner;

public class DriverLicense extends License{
	private String type;
	private double testScore;
	public DriverLicense() {
		super();
	}
	public String getType() {
		return type;
	}
	public void setType(String type) {
		this.type = type;
	}
	public double getTestScore() {
		return testScore;
	}
	public void setTestScore(double testScore) {
		this.testScore = testScore;
	}
	@Override
	public String toString() {
		return super.toString()+"DriverlLicense [type=" + type + ", testScore=" + testScore + "]";
	}
	public void getInput() {
		super.getInput();
		Scanner input = new Scanner(System.in);
		System.out.println("Enter license type(A/B/D): ");
		this.type = input.nextLine();
		System.out.println("Enter test score: ");
		this.testScore = input.nextDouble();
		
	}
	
}
