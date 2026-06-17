data examdata;
infile './input/Exam.txt' dlm=',' firstobs=2;
input year pass fail;
run; 

proc print data=examdata;
run;
