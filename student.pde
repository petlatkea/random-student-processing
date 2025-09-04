class Student {
   String name;
   boolean present;
   color col;
   
   Student(String name) {
     this(name, true);
   }
   
   Student(String name, boolean present) {
     this.name = name;
     this.present = present;
     colorMode(HSB, 255);
     // Calculate color based on name hash ...
     this.col = color(abs(name.hashCode()*2)%255, 180, 200);
   }
}
