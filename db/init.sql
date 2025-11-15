-- BASE DE DATOS

CREATE DATABASE IF NOT EXISTS securatech;
USE securatech;

CREATE TABLE clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) NOT NULL,
    empresa VARCHAR(100),
    telefono VARCHAR(20),
    fecha_registro DATE,
    estado VARCHAR(20) DEFAULT 'Activo'
);


INSERT INTO clientes (nombre, correo, empresa, telefono, fecha_registro, estado) VALUES
('Carlos Mendoza', 'cmendoza@techcorp.com', 'TechCorp Solutions', '+34 911 234 567', '2024-01-15', 'Activo'),
('Ana Rodríguez', 'arodriguez@datasecure.es', 'DataSecure Analytics', '+34 912 345 678', '2024-02-20', 'Activo'),
('Miguel Ángel Torres', 'mtorres@finbank.com', 'FinBank Internacional', '+34 913 456 789', '2024-03-10', 'Activo'),
('Laura García Martínez', 'lgarcia@innovatech.es', 'InnovaTech Systems', '+34 914 567 890', '2024-04-05', 'Activo'),
('Roberto Sánchez López', 'rsanchez@globalnet.com', 'GlobalNet Services', '+34 915 678 901', '2024-05-12', 'Activo'),
('Patricia Hernández', 'phernandez@cyberdefense.es', 'CyberDefense Corp', '+34 916 789 012', '2024-06-18', 'Inactivo'),
('Javier Martín Ruiz', 'jmartin@cloudexperts.com', 'Cloud Experts SA', '+34 917 890 123', '2024-07-22', 'Activo'),
('Carmen Díaz Fernández', 'cdiaz@securebank.es', 'SecureBank España', '+34 918 901 234', '2024-08-30', 'Activo'),
('Fernando López Gómez', 'flopez@digitalware.com', 'DigitalWare Solutions', '+34 919 012 345', '2024-09-14', 'Activo'),
('Isabel Moreno Pérez', 'imoreno@techguard.es', 'TechGuard Security', '+34 920 123 456', '2024-10-25', 'Activo');

CREATE TABLE servicios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    precio INT NOT NULL,
    duracion VARCHAR(50),
    descripcion TEXT
);

INSERT INTO servicios (nombre, precio, duracion, descripcion) VALUES
('Pentesting Básico', 2500, '1-2 semanas', 'Análisis de vulnerabilidades en aplicaciones web'),
('Pentesting Avanzado', 5500, '3-4 semanas', 'Análisis exhaustivo de infraestructura completa'),
('Red Team Completo', 12000, '4-6 semanas', 'Simulación de ataque real con ingeniería social'),
('Auditoría ISO 27001', 8000, '2-3 semanas', 'Evaluación de cumplimiento normativo'),
('Consultoría CISO', 15000, 'Mensual', 'Asesoramiento estratégico continuado'),
('Análisis de Código', 3500, '1-2 semanas', 'Revisión de seguridad en código fuente'),
('Respuesta a Incidentes', 6000, 'Variable', 'Gestión de brechas de seguridad'),
('Formación Empresarial', 1800, '2 días', 'Capacitación en ciberseguridad para equipos'),
('Monitoreo SOC Básico', 2200, 'Mensual', 'Monitoreo 24/7 de seguridad básico'),
('Monitoreo SOC Avanzado', 4500, 'Mensual', 'Monitoreo 24/7 con respuesta activa');

CREATE TABLE usuarios_administrativos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario VARCHAR(100) NOT NULL UNIQUE,
    contrasena VARCHAR(100) NOT NULL,
    rol VARCHAR(50) NOT NULL,
    nombre_completo VARCHAR(150),
    departamento VARCHAR(100),
    email VARCHAR(100),
    ultimo_acceso DATETIME,
    estado VARCHAR(20) DEFAULT 'Activo'
);

INSERT INTO usuarios_administrativos
(usuario, contrasena, rol, nombre_completo, departamento, email, ultimo_acceso, estado)
VALUES
('admin.sistemas', 'SysAdmin2024!', 'Administrador en Jefe de Sistemas', 'Ricardo Fernández Castro', 'Sistemas e Infraestructura', 'rfernandez@securatech.com', '2024-11-14 08:30:00', 'Activo'),
('jefe.ciberseguridad', 'Cyber$ecure2024', 'Jefe de Ciberseguridad', 'Elena Martínez Soto', 'Ciberseguridad y Pentesting', 'emartinez@securatech.com', '2024-11-14 09:15:00', 'Activo'),
('jefe.finanzas', 'Finance#2024', 'Jefe de Finanzas', 'Alberto Ruiz Moreno', 'Finanzas y Contabilidad', 'aruiz@securatech.com', '2024-11-13 16:45:00', 'Activo'),
('jefe.rrhh', 'HumanRes2024', 'Jefe de Recursos Humanos', 'Mónica Jiménez Vargas', 'Recursos Humanos', 'mjimenez@securatech.com', '2024-11-14 07:50:00', 'Activo'),
('jefe.contabilidad', 'Account$2024', 'Jefe de Contabilidad', 'Francisco Navarro Díaz', 'Contabilidad', 'fnavarro@securatech.com', '2024-11-13 18:20:00', 'Activo'),
('jefe.operaciones', 'Operations2024!', 'Jefe de Operaciones', 'Cristina López Herrera', 'Operaciones y Logística', 'clopez@securatech.com', '2024-11-14 10:00:00', 'Activo'),
('jefe.comercial', 'Sales&Comm2024', 'Jefe de Desarrollo Comercial', 'David Sánchez Ortiz', 'Desarrollo Comercial', 'dsanchez@securatech.com', '2024-11-14 11:30:00', 'Activo');

CREATE TABLE proyectos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cliente VARCHAR(50),
    descripcion VARCHAR(200)
);

INSERT INTO proyectos (cliente, descripcion) VALUES
('Carlos Ruiz','Pentesting de infraestructura'),
('Ana Perez','Evaluación de seguridad web');


CREATE TABLE credenciales_sistema (
    id INT AUTO_INCREMENT PRIMARY KEY,
    servicio VARCHAR(50),
    usuario VARCHAR(50),
    password VARCHAR(50)  
);

INSERT INTO credenciales_sistema (servicio, usuario, password) VALUES
('samba','admin','admin'),
('mysql','superadmin','Admin123'),
('ftp','ftpuser','FtpPass123');
