# Topology front end code review

## Terminology
- Device: Meraki networking hardware such as a router, switch, access point, phone or camera.
- non-Meraki Device: Networking hardware built by another vendor such as (classic-Cisco, HP, Aruba, Linksys, Netgear, ...)
- Network: Collection of networking hardware (usually at a single site). This collection allows IT admins to monitor and configure behavior across the whole network.

## Running the code

### EC2

We will provide you with ssh information and a link to an Amazon EC2 instance which has the application running. The Rails application is running out of `/home/ubuntu/topology_problem`.

Some helpful aliases are:
- `sqld` open psql in the development environment
- `sqlt` open psql in the test environment
- `cdr`: go to the Rails directory
- `tailr`: tail the Rails logs


### locally
- `bundle install`
- `bin/rails db:reset`
- `bin/rails server`

Note: if you make changes to `seeds.rb`, you need to run `bin/rails db:reset` and
restart your server.

