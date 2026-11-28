# Library Management System — ASP.NET MVC

![C#](https://img.shields.io/badge/C%23-512BD4) ![ASP.NET MVC](https://img.shields.io/badge/ASP.NET%20MVC-5.2.9-blue) ![SQL Server](https://img.shields.io/badge/SQL%20Server-database-red)

An academic library administration prototype built with C#, ASP.NET MVC and database-first Entity Framework. The original Turkish interface and source code are preserved.

## Features

| Module | List | Add | Delete | Update |
|---|---|---|---|---|
| Books | Yes | Yes | Yes | Not implemented |
| Categories | Yes | Yes | Yes | Yes |
| Authors | Yes | Yes | Yes | Yes |
| Staff | Yes | Yes | Yes | Yes |

The model also contains members, loans, fines and cash records; management interfaces for these are not implemented.

## Technology

- C# / .NET Framework 4.7.2
- ASP.NET MVC 5.2.9, Razor views
- Entity Framework 6.2.0 (EDMX/database first)
- SQL Server, Bootstrap, jQuery

## Local setup (Windows)

1. Install Visual Studio with ASP.NET and web development workload, the .NET Framework 4.7.2 targeting pack, IIS Express and SQL Server LocalDB or SQL Server Express.
2. Open `MvcKutuphane1.sln` and restore NuGet packages using Restore NuGet Packages in Solution Explorer.
3. Connect to `(localdb)\MSSQLLocalDB` in SQL Server Management Studio or SQL Server Object Explorer. Run `database/schema.sql` against a new local instance/database. Do not run against an existing database of the same name.
4. The Entity Framework connection in `MvcKutuphane1/Web.config` defaults to LocalDB and Windows integrated authentication. Adjust the server locally if using a different instance.
5. Build and run with IIS Express. Try `/Kategori`, `/Yazar`, `/Personel`, and `/Kitap`. Create a category and author before adding a book.

## Structure

- `MvcKutuphane1.sln` — Visual Studio solution
- `MvcKutuphane1/Controllers/` — MVC controllers
- `MvcKutuphane1/Models/Entity/` — database-first model and generated entities
- `MvcKutuphane1/Views/` — Razor UI
- `database/schema.sql` — reconstructed empty schema based on the original EDMX, not an original backup; no personal records included

## Status and limitations

This is an academic prototype, not a production system. The source was reviewed and packaged, but the build and database initialization have not been verified in a Windows/SQL Server environment. The reconstructed schema includes mapped tables, keys and foreign keys, not necessarily every original database feature. Authentication, authorization, anti-forgery protection, input validation and safe handling of member credentials require further work before deployment. Use only local development data. Dependencies retain their original versions and should be reviewed before deployment.
