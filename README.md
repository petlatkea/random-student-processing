# random-student-processing
A simple little "roulette-wheel" random name-picker written in processing

Edit the students.pde file, and replace the Hogwarts-students with actual names of your own students.

Use only first names if possible - the graphic-design isn't well-suited for very long names.

When the program runs, it displays a "roulette-wheel" with all the names on different colored backgrounds. 
The color is determined from the hashcode of the name, so it will always be the same color between runs of the program.

Press the "SPIN" button in the top-right to spin the wheel a random number of degrees. As the wheel slows down it will stop at
one student - or perhaps exactly between two.
The code does try to calculate which student will be displayed, but the model is quite "dirty" and very imprecise, so don't use it for more than a bit of fun :)
