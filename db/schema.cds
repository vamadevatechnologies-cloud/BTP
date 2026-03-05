namespace company.hr;

entity Departments {

 key deptno : Integer;
 name       : String(50);

}

entity Employees {

 key ID        : Integer;
 name          : String(100);
 email         : String(100);
 salary        : Decimal(10,2);
 deptno        : Association to Departments;
 grade         : String(20);

}