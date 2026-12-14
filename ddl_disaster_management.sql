    -- Tables are created in dependency order: a table that is referenced
    -- by a foreign key must exist before the table that references it.

    CREATE TABLE location (
        location_id int generated always as identity,
        city varchar(50) NOT NULL,
        region varchar(50) NOT NULL,
        country varchar(50),
        population int,
        CONSTRAINT pk_location primary key (location_id),
        CONSTRAINT ck_location_population check (population >= 0)
    );

    CREATE TABLE disaster (
        disaster_id int generated always as identity,
        disaster_name varchar(100) NOT NULL,
        disaster_type varchar(30) NOT NULL,
        severity int NOT NULL,
        start_date date NOT NULL,
        end_date date,
        status varchar(20),
        location_id int NOT NULL,
        CONSTRAINT pk_disaster primary key (disaster_id),
        CONSTRAINT fk_disaster_location foreign key (location_id) references location (location_id),
        CONSTRAINT ck_disaster_severity check (severity between 1 and 5),
        CONSTRAINT ck_disaster_date check (end_date >= start_date)
    );

    CREATE TABLE rescue_team (
        team_id int generated always as identity,
        team_name varchar(60) NOT NULL,
        specialty varchar(40) NOT NULL,
        base_city varchar(50),
        max_members int,
        CONSTRAINT pk_rescue_team primary key (team_id),
        CONSTRAINT uq_rescue_team_name unique (team_name),
        CONSTRAINT ck_rescue_team_member check (max_members > 0)
    );

    CREATE TABLE resource (
        resource_id int generated always as identity,
        resource_name varchar(60) NOT NULL,
        category varchar(30) NOT NULL,
        unit varchar(20) NOT NULL,
        unit_cost numeric(8,2),
        CONSTRAINT pk_resource primary key (resource_id),
        CONSTRAINT uq_resource_name unique (resource_name),
        CONSTRAINT ck_resource_cost check (unit_cost >= 0)
    );

    CREATE TABLE shelter (
        shelter_id int generated always as identity,
        shelter_name varchar(100) NOT NULL,
        address varchar(150),
        capacity int NOT NULL,
        current_occupancy int,
        location_id int NOT NULL,
        CONSTRAINT pk_shelter primary key (shelter_id),
        CONSTRAINT fk_shelter_location foreign key (location_id) references location (location_id),
        CONSTRAINT ck_shelter_capacity check (capacity > 0),
        CONSTRAINT ck_shelter_occupancy check (current_occupancy between 0 and capacity)
    );

    CREATE TABLE victim (
        victim_id int generated always as identity,
        first_name varchar(50) NOT NULL,
        last_name varchar(50) NOT NULL,
        gender char(1),
        birth_date date,
        phone varchar(20),
        health_status varchar(20),
        registered_on date DEFAULT CURRENT_DATE,
        disaster_id int NOT NULL,
        shelter_id int,
        CONSTRAINT pk_victim primary key (victim_id),
        CONSTRAINT fk_victim_disaster foreign key (disaster_id) references disaster (disaster_id),
        CONSTRAINT fk_victim_shelter foreign key (shelter_id) references shelter (shelter_id)
    );

    CREATE TABLE donation (
        donation_id int generated always as identity,
        donor_name varchar(100) NOT NULL,
        donor_type varchar(20),
        amount numeric(12,2) NOT NULL,
        donation_date date,
        disaster_id int NOT NULL,
        CONSTRAINT pk_donation primary key (donation_id),
        CONSTRAINT fk_donation_disaster foreign key (disaster_id) references disaster (disaster_id)
    );

    CREATE TABLE deployment (
        deployment_id int generated always as identity,
        team_id int NOT NULL,
        disaster_id int NOT NULL,
        deploy_date date NOT NULL,
        return_date date,
        task varchar(200),
        CONSTRAINT pk_deployment primary key (deployment_id),
        CONSTRAINT fk_deployment_team foreign key (team_id) references rescue_team (team_id),
        CONSTRAINT fk_deployment_disaster foreign key (disaster_id) references disaster (disaster_id),
        CONSTRAINT ck_deployment_dates check (return_date >= deploy_date)
    );

    CREATE TABLE volunteer (
        volunteer_id int generated always as identity,
        first_name varchar(50) NOT NULL,
        last_name varchar(50) NOT NULL,
        email varchar(100) NOT NULL,
        phone varchar(20),
        skill varchar(40),
        join_date date,
        team_id int,
        CONSTRAINT pk_volunteer primary key (volunteer_id),
        CONSTRAINT fk_volunteer_team foreign key (team_id) references rescue_team (team_id),
        CONSTRAINT uq_volunteer_email unique (email)
    );

    CREATE TABLE distribution (
        distribution_id int generated always as identity,
        resource_id int NOT NULL,
        shelter_id int NOT NULL,
        disaster_id int NOT NULL,
        quantity int NOT NULL,
        distribution_date date,
        CONSTRAINT pk_distribution primary key (distribution_id),
        CONSTRAINT fk_distribution_resource foreign key (resource_id) references resource (resource_id),
        CONSTRAINT fk_distribution_shelter foreign key (shelter_id) references shelter (shelter_id),
        CONSTRAINT fk_distribution_disaster foreign key (disaster_id) references disaster (disaster_id),
        CONSTRAINT ck_distribution_quantity check (quantity > 0)
    );

    CREATE INDEX idx_disaster_location      ON disaster     (location_id);
    CREATE INDEX idx_shelter_location       ON shelter      (location_id);
    CREATE INDEX idx_donation_disaster      ON donation     (disaster_id);
    CREATE INDEX idx_deployment_team        ON deployment   (team_id);
    CREATE INDEX idx_deployment_disaster    ON deployment   (disaster_id);
    CREATE INDEX idx_volunteer_team         ON volunteer    (team_id);
    CREATE INDEX idx_victim_disaster        ON victim       (disaster_id);
    CREATE INDEX idx_victim_shelter         ON victim       (shelter_id);
    CREATE INDEX idx_distribution_resource  ON distribution (resource_id);
    CREATE INDEX idx_distribution_shelter   ON distribution (shelter_id);
    CREATE INDEX idx_distribution_disaster  ON distribution (disaster_id);
