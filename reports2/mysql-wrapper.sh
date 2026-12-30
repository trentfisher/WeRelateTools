#!/bin/sh
# wrapper around mysql: Get the db info from the local config file
# and run mysql with that.  Use shared config rather than copying it
. /home/admin/scripts/jobs/environment
mysql --host=$DB_HOST --user=$DB_USER --password=$DB_PASSWORD $DB_NAME $*
