CREATE TABLE subdivision_types (
    type_id SERIAL PRIMARY KEY,
    type_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE positions (
    position_id SERIAL PRIMARY KEY,
    position_name VARCHAR(150) NOT NULL UNIQUE
);

CREATE TABLE filials (
    filial_id SERIAL PRIMARY KEY,
    address TEXT NOT NULL UNIQUE
);

CREATE TABLE subdivisions (
    subdivision_id SERIAL PRIMARY KEY,
    subdivision_name VARCHAR(200) NOT NULL,
    type_id INTEGER NOT NULL,

    CONSTRAINT fk_subdivision_type
        FOREIGN KEY (type_id)
        REFERENCES subdivision_types(type_id),

    CONSTRAINT uq_subdivision
        UNIQUE (subdivision_name, type_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(250) NOT NULL UNIQUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    full_name VARCHAR(200) NOT NULL,
    salary NUMERIC(12,2) NOT NULL,
    hire_date DATE NOT NULL,
    position_id INTEGER NOT NULL,
    subdivision_id INTEGER NOT NULL,
    filial_id INTEGER NOT NULL,

    CONSTRAINT fk_employee_position
        FOREIGN KEY (position_id)
        REFERENCES positions(position_id),

    CONSTRAINT fk_employee_subdivision
        FOREIGN KEY (subdivision_id)
        REFERENCES subdivisions(subdivision_id),

    CONSTRAINT fk_employee_filial
        FOREIGN KEY (filial_id)
        REFERENCES filials(filial_id),

    CONSTRAINT chk_salary
        CHECK (salary >= 0)
);

CREATE TABLE employee_projects (
    employee_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,

    PRIMARY KEY (employee_id, project_id),

    CONSTRAINT fk_ep_employee
        FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_ep_project
        FOREIGN KEY (project_id)
        REFERENCES projects(project_id)
        ON DELETE CASCADE
);
