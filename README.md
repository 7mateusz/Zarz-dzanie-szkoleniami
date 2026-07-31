# Zarządzanie szkoleniami

This repository contains a Microsoft Dynamics 365 Business Central extension written in AL for managing training and seminar-related business processes. The solution provides a simple workflow for maintaining seminar data, instructors, seminar rooms, registrations, and related billing actions.

## Overview

The app is designed to support the following business scenarios:

- Create and maintain seminar definitions such as name, duration, price, and participant limits
- Manage instructors and seminar rooms
- Register participants for seminars
- Track seminar registration status, dates, and amounts
- Generate sales invoices for completed registrations

## Main features

- Seminar master data management
- Instructor and seminar room records
- Seminar registration headers and lines
- Dedicated pages for viewing and editing seminar and registration information
- A codeunit that creates sales invoices from finished seminar registrations
- XMLport examples for data export/import scenarios
- Translation support for Polish and English labels

## Project structure

- App configuration: app.json
- Tables: Tables/
- Pages: Pages/
- Page extensions: PageExtensions/
- Table extensions: TablesExtensions/
- Codeunits: CodeUnit/
- XMLports: XMLports/
- Translations: Translations/

## Key objects

- Seminar table and page
- Instructor table and page
- Seminar Room table and page
- Seminar Registration Header and Line tables
- Seminar Registration page with a subpage for lines
- Seminar Management codeunit for invoice creation

## Typical workflow

1. Define seminar records with pricing and capacity details.
2. Add instructors and seminar rooms.
3. Create a seminar registration for a selected seminar.
4. Add participants and related billing information.
5. Finish the registration and create a sales invoice from the related action.

## Prerequisites

To work with this project, you need:

- Microsoft Dynamics 365 Business Central
- AL language support in Visual Studio Code
- An environment or sandbox tenant for deployment and testing

## Development notes

The extension depends on the Polish Functionality - Starter Pack and uses AL object IDs in the 50000–50100 range. The project includes sample object definitions and basic business logic for a training management scenario.

## Getting started

1. Open the folder in Visual Studio Code.
2. Make sure the AL extension is installed.
3. Build and publish the app to your Business Central environment.
4. Explore the seminar-related pages and test the registration workflow.

## Notes

Some labels and comments in the project are written in Polish, which reflects the original business context of the extension.