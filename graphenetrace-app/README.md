# GrapheneTraceApp

University software engineering source snapshot for a pressure-measurement dashboard. The code contains React interfaces for patients, clinicians and administrators, an ASP.NET Core API, Entity Framework Core models and SQL Server persistence.

## Features represented in the source

- Account registration and JWT authentication, with role-based frontend navigation.
- CSV processing for 32 × 32 pressure grids.
- Peak, average and minimum pressure calculations and contact-area calculations.
- Chart and heatmap components, measurement history and comparison views.
- Messaging, alerts and administration interfaces.

These are source-level observations. This portfolio preparation did not run or validate the full application, clinical accuracy, access controls or deployment security. The presence of a UI or endpoint does not establish a complete working workflow.

## Structure

| Folder | Contents |
|---|---|
| `GrapheneTraceApp.Api/` | C# controllers, models, database context and services |
| `graphenetraceapp.client/` | React components, pages and chart interfaces |
| `GrapheneTraceApp.sln` | Submitted solution |

## Local setup starting point

Use the .NET 8 SDK, a SQL Server development instance, Node.js and npm. The project targets .NET 8 but some supplied Microsoft package references are version 6. Compatibility must be checked during restore/build.

1. Configure `ConnectionStrings__DefaultConnection`, `Jwt__Key`, `Jwt__Issuer` and `Jwt__Audience` in your local environment. The connection string and signing key are deliberately blank in the tracked settings. Use a long randomly generated signing key.
2. For an initial local demonstration administrator, set `GRAPHENETRACE_ADMIN_PASSWORD` privately. No default password is distributed. The seed code skips administrator creation if this variable is absent. Do not use the demo account with real records.
3. From `GrapheneTraceApp.Api`, run `dotnet restore`, `dotnet build` and `dotnet run`. The seed path calls `EnsureCreated` on the configured database. Use a disposable local database.
4. From `graphenetraceapp.client`, run `npm ci` and `npm start`. The supplied package scripts use Create React App (`react-scripts`), despite the presence of Vite starter configuration. Check the frontend entry point and imports during build.
5. Inspect the frontend's localhost API URLs and align them with the API launch endpoint. Verify HTTPS certificates and CORS for your local setup.

No package downloads, application launch or build were performed during this upload. Run dependency checks before deployment. Test CSV headers and parsing against a synthetic fixture; the CSV processor uses the first CSV row as headers through CsvHelper's default behaviour.

## Portfolio preparation changes

- Removed bundled dependencies, build outputs, editor files and Git history.
- Removed local connection settings and JWT signing key values.
- Replaced the hardcoded seeded administrator password with an environment variable and removed its sample telephone number.
- Excluded the database export and all measurement CSVs because their data provenance was not confirmed. The entity models remain available; this snapshot contains no patient dataset.
- Preserved the submitted frontend package manifest and lockfile for review. Omitted obsolete local launch settings and tool manifests.
- Replaced the starter README with this source-based project guide.

## Limits

This is an educational prototype. CORS allows all origins in the submitted API, JWT tokens are stored in browser local storage, and authorization and patient-data handling require further review before any real use. No real patient data should be added to this repository. Contact-area counts require sensor dimensions and units before clinical interpretation. Project authorship and individual contributions should be described separately if the assignment was completed in a group.
