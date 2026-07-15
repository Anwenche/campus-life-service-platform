# Role Permission

The platform keeps three main roles.

## STUDENT

Students can:

- Browse campus services
- Publish service requests
- Manage their own orders
- Review completed services
- Join courses
- Complete attendance
- View their own attendance records

Students cannot:

- View other users' private data
- Modify attendance records
- Manage platform content

## TEACHER

Teachers can:

- Use campus services like students
- Manage their own courses
- Start attendance sessions
- View their course student list
- View and handle records in their own courses

Teachers cannot:

- Manage another teacher's course
- View unrelated student private attendance data

## ADMIN

Admins can:

- Manage users and roles
- Manage platform content
- Handle service and order exceptions
- View course-level attendance governance data

Admins should not directly modify individual attendance records without audit reason.

## Pending Work

- Add final API-level permission table.
- Add frontend menu visibility table.
- Add backend authorization annotation or interceptor map.
