package lg15;

import java.util.ArrayList;
import java.util.Scanner;

public class PolicySys {
	private static ArrayList<License> arr = new ArrayList<>();
	
	public static boolean isLicenseExist(int id) {
		for(License l: arr) {
			if(l.checkId(id))
				return true;
		}
		return false;
	}
	public static void addPolicy() {
		License l =null;
		String type="";
		int id;
		Scanner input = new Scanner(System.in);
		
		while(!type.equalsIgnoreCase("stop")) {
			System.out.println("Which type of License do you want to take (Driver/Software/Stop)? ");
			type = input.nextLine();
			if(type.equalsIgnoreCase("stop")) {
				System.out.println("stopped!!");
				break;
			}
			System.out.println("Enter the id: ");
			id = input.nextInt();
			if(type.equalsIgnoreCase("driver")) {
				l = new DriverLicense();
				l.setId(id);
				if(isLicenseExist(id)) {
					System.out.println("License Id already existing!!");
					input.nextLine();
					continue;
				}
				l.getInput();
				arr.add(l);
			}
			else {
				l = new SoftwareLicense();
				l.setId(id);
				if(isLicenseExist(id)) {
					System.out.println("License Id already existing!!");
					input.nextLine();
					continue;
				}
				l.getInput();
				arr.add(l);
			}
			input.nextLine();
			}

		}

	
	public static License searchLicense(int id) {
		for(License l:arr) {
			if(id==l.id)
				return l;
		}
		return null;
	}
	
	public static boolean removeLicense(int id) {
		License l = searchLicense(id);
		return arr.remove(l);
	}
	
	public static void calculateFee() {
		int fee;
		for(License l:arr) {
			if(l instanceof DriverLicense) {
				if(((DriverLicense) l).getType().equalsIgnoreCase("A"))
					fee=200;
				if(((DriverLicense) l).getType().equalsIgnoreCase("B"))
					fee=300;
				else
					fee=500;
			}
			else {
				if(((SoftwareLicense) l).getVersion().equalsIgnoreCase("V1"))
					fee=200;
				else
					fee=300;
			}
		}
	}
	
	public static void Display() {
		for(License l: arr)
			System.out.println(l.toString());
	}
	
}
