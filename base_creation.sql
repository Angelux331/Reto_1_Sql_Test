-- =========================================
-- 1. TABLA: Departamentos
-- =========================================
CREATE TABLE Departamentos (
    ID_Departamento INT PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL,
    Ubicacion VARCHAR(100),
    ID_Jefe INT
);

-- =========================================
-- 2. TABLA: Empleados
-- =========================================
CREATE TABLE Empleados (
    ID_Empleado INT PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL,
    Apellido VARCHAR(100) NOT NULL,
    Fecha_Contratacion DATE NOT NULL,
    ID_Departamento INT NOT NULL,
    CONSTRAINT fk_emp_depto
        FOREIGN KEY (ID_Departamento) 
        REFERENCES Departamentos(ID_Departamento)
);

-- =========================================
-- 3. AGREGAR FK: Jefe del Departamento
-- =========================================
ALTER TABLE Departamentos
ADD CONSTRAINT fk_depto_jefe
FOREIGN KEY (ID_Jefe) 
REFERENCES Empleados(ID_Empleado);

-- =========================================
-- 4. TABLA: Proyectos
-- =========================================
CREATE TABLE Proyectos (
    ID_Proyecto INT PRIMARY KEY,
    Nombre_Proyecto VARCHAR(150) NOT NULL,
    Fecha_Inicio DATE NOT NULL,
    Fecha_Finalizacion DATE
);

-- =========================================
-- 5. TABLA: Asignaciones
-- =========================================
CREATE TABLE Asignaciones (
    ID_Empleado INT,
    ID_Proyecto INT,
    Fecha_Asignacion DATE NOT NULL,
    Horas_Asignadas DECIMAL(6,2) NOT NULL,
    PRIMARY KEY (ID_Empleado, ID_Proyecto, Fecha_Asignacion),
    CONSTRAINT fk_asig_emp
        FOREIGN KEY (ID_Empleado) 
        REFERENCES Empleados(ID_Empleado),
    CONSTRAINT fk_asig_proy
        FOREIGN KEY (ID_Proyecto) 
        REFERENCES Proyectos(ID_Proyecto)
);