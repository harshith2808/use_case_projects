import java.util.*;
public class SafeLog {
    static String password_Validator(String password){
        boolean upper=false;
        boolean digit=false;

        if(password.length()<8){
            return "Too Short";
        }
        for(int i=0;i<password.length();i++){
            char ch= password.charAt(i);
            if(Character.isUpperCase(ch)){
                upper=true;
            }
            if(Character.isDigit(ch)){
                digit=true;
            }
        }
        if(upper==false && digit==false){
            return "Uppercase and digit missing";
        }
        if(upper==false){
            return "Missing a uppercase letter";
        }
        if(digit==false){
            return "Missing a digit";
        }
        return "Valid Password";
    }
    public static void main(String[] args){
        Scanner sc=new Scanner(System.in);
        while(true){
            System.out.println("Enter Password: ");
            String password = sc.nextLine();
            String result = password_Validator(password);
            if(result.equals("Valid Password")){
                System.out.println("Great Password");
                break;
            }
            System.out.println(result);
        }
        sc.close();
    }
}
