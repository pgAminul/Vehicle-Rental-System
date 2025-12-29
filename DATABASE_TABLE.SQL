
create database "Vehicle Rental System";
CREATE TYPE selected_role AS ENUM ('Admin', 'Customer');
create table users(
  user_id serial primary key not null,
  name varchar(50) not null,
  email varchar(50) not null unique,
  phone varchar(20),
  password text not null,
  role selected_role not null
)


create type selected_vehicle as enum ('car', 'bike', 'truck');

create type availability_status as enum ('available', 'rented', 'maintenance');

create table vehicles (
    vehicle_id serial primary key,
    name varchar(50) not null,
    type selected_vehicle not null,
    model varchar(50) not null,
    registration_number varchar(20) not null unique,
    rental_price int not null check (rental_price > 0),
    status availability_status not null
);

create type booking_type as enum (
  'pending',
  'confirmed',
  'completed',
  'cancelled'
);

create table bookings (
  booking_id serial primary key not null,
  user_id int not null references users(user_id),
  vehicle_id int not null references vehicles(vehicle_id),
  start_date date not null,
  end_date date not null,
  status booking_type not null,
  total_cost int not null check (total_cost > 0),
  check (end_date > start_date)
);

