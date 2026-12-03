package lg15;

import java.util.Scanner;

public class OperationSystem {
	private String name;
	private String version;
	public OperationSystem() {
		super();
	}
	
	public void getInput() {
		Scanner input = new Scanner(System.in);
		System.out.println("Enter Operating System name: ");
		this.name = input.nextLine();
		System.out.println("Enter version: ");
		this.version = input.nextLine();
	}
	@Override
	public String toString() {
		return "OperationSystem [name=" + name + ", version=" + version + "]";
	}
	
	
}
