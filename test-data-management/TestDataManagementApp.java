//Test Data Management System
import java.util.ArrayList;
import java.util.List;
import java.util.Scanner;

class TestDataManagementApp {
    public static void main(String[] args) {
        System.out.println("Welcome to the Test Data Management Application!");
        Scanner inputScanner = new Scanner(System.in);

        // Create a sample user
        String username = System.getenv("TEST_DATA_USERNAME");
        String password = System.getenv("TEST_DATA_PASSWORD");
        if (username == null || username.isEmpty() || password == null || password.isEmpty()) {
            System.out.println("Set TEST_DATA_USERNAME and TEST_DATA_PASSWORD before starting.");
            inputScanner.close();
            return;
        }
        AdminUser adminUser = new AdminUser(username, password);
        List<DataEnvironment> dataEnvironments = new ArrayList<>();

        // Main loop for the application
        while (true) {
            System.out.println("\nMain Options:");
            System.out.println("1. Sign In");
            System.out.println("2. Exit Application");
            System.out.print("Choose an option: ");
            int selection = inputScanner.nextInt();
            inputScanner.nextLine(); // Clear buffer

            if (selection == 1) {
                // Authenticate the user
                System.out.print("Input username: ");
                String userInput = inputScanner.nextLine();
                System.out.print("Input password: ");
                String passInput = inputScanner.nextLine();

                if (adminUser.authenticate(userInput, passInput)) {
                    System.out.println("Login was successful!");
                    handleDataEnvironments(dataEnvironments, inputScanner);
                } else {
                    System.out.println("Username or password is incorrect.");
                }
            } else if (selection == 2) {
                System.out.println("Thank you for using the system. Goodbye!");
                break;
            } else {
                System.out.println("Invalid selection. Please try again.");
            }
        }

        inputScanner.close();
    }

    private static void handleDataEnvironments(List<DataEnvironment> dataEnvironments, Scanner inputScanner) {
        while (true) {
            System.out.println("\nData Environment Management:");
            System.out.println("1. Add a New Test Environment");
            System.out.println("2. List All Environments");
            System.out.println("3. Sign Out");
            System.out.print("Choose an option: ");
            int action = inputScanner.nextInt();
            inputScanner.nextLine(); // Clear buffer

            if (action == 1) {
                // Create a new test environment
                System.out.print("Enter the name of the environment: ");
                String envName = inputScanner.nextLine();
                System.out.print("Enter the source of data: ");
                String sourceData = inputScanner.nextLine();
                System.out.print("Enter the type of masking: ");
                String maskType = inputScanner.nextLine();

                DataEnvironment newEnvironment = new DataEnvironment(envName, sourceData, maskType);
                dataEnvironments.add(newEnvironment);
                System.out.println("New Test Environment has been successfully created!");
            } else if (action == 2) {
                // Display all environments
                if (dataEnvironments.isEmpty()) {
                    System.out.println("There are no test environments available.");
                } else {
                    System.out.println("\nCurrent Test Environments:");
                    for (DataEnvironment env : dataEnvironments) {
                        System.out.println(env);
                    }
                }
            } else if (action == 3) {
                System.out.println("You have been logged out.");
                break;
            } else {
                System.out.println("Invalid action. Please try again.");
            }
        }
    }
}

// Class representing an administrator user
class AdminUser {
    private String username;
    private String password;

    public AdminUser(String username, String password) {
        this.username = username;
        this.password = password;
    }

    public boolean authenticate(String inputUsername, String inputPassword) {
        return this.username.equals(inputUsername) && this.password.equals(inputPassword);
    }

    @Override
    public String toString() {
        return "AdminUser: " + username;
    }
}

// Class representing a test data environment
class DataEnvironment {
    private String envName;
    private String sourceData;
    private String maskType;

    public DataEnvironment(String envName, String sourceData, String maskType) {
        this.envName = envName;
        this.sourceData = sourceData;
        this.maskType = maskType;
    }

    @Override
    public String toString() {
        return "Environment Name: " + envName + ", Data Source: " + sourceData + ", Masking Type: " + maskType;
    }
}
