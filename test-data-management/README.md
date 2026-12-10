# Test Data Management Console App

Individual Java implementation submitted for Software Principles, based on an earlier team design. The original archive contained the source inside a Word document. This portfolio copy extracts it into a Java source file.

## Implemented behaviour

- Sign in with a configured username and password.
- Add a test environment with a name, data-source description and masking-type description.
- List environments held in an in-memory ArrayList.
- Sign out and exit through console menus.

Three classes are defined in one source file: `TestDataManagementApp`, `AdminUser` and `DataEnvironment`.

## Run locally

Install a Java JDK and make `javac` and `java` available on PATH. Set `TEST_DATA_USERNAME` and `TEST_DATA_PASSWORD` in your local shell to demonstration-only values. Do not use a real account password.

```sh
javac TestDataManagementApp.java
java TestDataManagementApp
```

On PowerShell set environment variables with `$env:TEST_DATA_USERNAME` and `$env:TEST_DATA_PASSWORD`; on Bash use `export TEST_DATA_USERNAME` and `export TEST_DATA_PASSWORD` with your chosen values.

## Portfolio changes

- Extracted the submitted code from Word into `TestDataManagementApp.java`.
- Removed the student identifier and team designation from the source header.
- Replaced the hardcoded demonstration login with environment variables. The app exits with guidance when they are missing.
- Added this README and excluded compiled classes from version control.

No new application features were added. The submitted design remains a small console prototype.

## Limitations and validation

The environment records contain descriptions only. No data connection, masking algorithm or environment provisioning is implemented. Records disappear when the app exits. Passwords are compared as plain strings in memory, and nonnumeric menu input is not handled safely. This is an educational example rather than a production authentication or data-management system.

Compilation was attempted during portfolio preparation, but the workspace did not have `javac` installed. Compilation and execution remain unverified. No assessment feedback, grades or original Word document are included in this public source folder.
