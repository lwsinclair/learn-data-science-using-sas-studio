options obs=100;

filename _seed './input/Exam.txt';
data _null_;
  file _seed lrecl=2000;
  put 'Year,Pass,Fail';
  put '2000,98.60,1.40';
  put '2004,96.97,3.03';
  put '2008,97.13,2.87';
  put '2012,97.33,2.67';
  put '2016,96.17,3.83';
run;
