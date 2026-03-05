const cds = require('@sap/cds')

module.exports = cds.service.impl(async function(){

const {Employees} = this.entities


//  AUTO GENERATE EMPLOYEE ID
this.before('CREATE',Employees, async(req)=>{

 const tx = cds.transaction(req)

 const result = await tx.run(
   SELECT.one.from(Employees).columns('max(ID) as maxID')
 )

 req.data.ID = (result.maxID || 0) + 1

})


//  EMAIL VALIDATION
this.before('CREATE',Employees,(req)=>{

 if(!req.data.email.includes("@")){
   req.error(400,"Invalid Email Address")
 }

})


//  PREVENT DUPLICATE EMAIL
this.before('CREATE',Employees, async(req)=>{

 const tx = cds.transaction(req)

 const emp = await tx.run(
   SELECT.one.from(Employees).where({email:req.data.email})
 )

 if(emp){
   req.error(400,"Employee email already exists")
 }

})


//  DEFAULT DEPARTMENT
this.before('CREATE',Employees,(req)=>{

 if(!req.data.deptno){
   req.data.deptno_deptno = 10
 }

})


// SALARY GRADE CALCULATION
this.after('READ',Employees,(data)=>{

 data.forEach(emp=>{

   if(emp.salary > 10000){
     emp.grade = "Senior"
   }else{
     emp.grade = "Junior"
   }

 })

})


//  PREVENT DELETE IF SALARY > 1 LAKH
this.before('DELETE',Employees, async(req)=>{

 const tx = cds.transaction(req)

 const emp = await tx.run(
   SELECT.one.from(Employees).where(req.data)
 )

 if(emp.salary > 100000){
   req.error(400,"High salary employee cannot be deleted")
 }

})



})