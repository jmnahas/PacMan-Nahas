PImage [] img= new PImage [100];
float [] velx=new float [5];
float [] vely=new float [5];
float [] x =new float [5];
float [] y =new float [5];
int [] d=new int [5];
int s=0;
boolean persecucion=true;
boolean intro=true;
boolean [] vivo = new boolean [10];
int random=1, tamano=60, manzanax=700, manzanay=500;
int r,g,b,vcr,vcg,vcb,ii;
int fondo = 254;
int crf,cgf,cbf;
int pc,mc,ci,gc;
import processing.sound.*;
SoundFile cancion,perdiste,waka,manzana,ganaste;

//*********************************************
void setup() {
  //*********************************************

  size(800, 600);

  imageMode(CENTER);

  ii=0;
  vcr=7;
  vcg=9;
  vcb=12;
  r=0;
  g=0;
  b=0;
  crf=255;
  cgf=0;
  cbf=255;


  velx[0]=1; 
  vely[0]=1;
  x[0]=60;
  y[0]=60;
  vivo[0]=true;

  d[0]=0;
  d[1]=16;
  d[2]=50;
  d[3]=40;

  for (int i=1; i<4; i++) {
    vely[i]=9;
    velx[i]=9;
    x[i]=400;
    y[i]=400;
    vivo[i]=true;
  }

 img[0] = loadImage("Nahas0.png");
  img[1] = loadImage("Nahas01.png");
  img[2] = loadImage("Nahas02.png");
  img[3] = loadImage("Nahas03.png");
  img[4] = loadImage("Nahas04.png");
  img[5] = loadImage("Nahas05.png");
  img[6] = loadImage("Nahas06.png");
  img[7] = loadImage("Nahas07.png");
  img[8] = loadImage("Nahas08.png");
  img[9] = loadImage("Nahas09.png");
  img[10] = loadImage("Nahas10.png");
  img[11] = loadImage("Nahas11.png");
  img[12] = loadImage("Nahas12.png");
  img[13] = loadImage("Nahas13.png");
  img[14] = loadImage("Nahas14.png");
  img[15] = loadImage("Nahas15.png");
  
  img[16]= loadImage("TINCHO0.png");
  img[17]= loadImage("TINCHO01.png");
  img[18]= loadImage("TINCHO02.png");
  img[19]= loadImage("TINCHO03.png");
  img[20]= loadImage("TINCHO04.png");
  img[21]= loadImage("TINCHO05.png");
  img[22]= loadImage("TINCHO06.png");
  img[23]= loadImage("TINCHO07.png");
  img[24]= loadImage("TINCHO08.png");
  img[25]= loadImage("TINCHO09.png");
  img[26]= loadImage("TINCHO10.png");
  img[27]= loadImage("TINCHO11.png");
  img[28]= loadImage("TINCHO12.png");
  img[29]= loadImage("TINCHO13.png");
  img[30]= loadImage("TINCHO14.png");
  img[31]= loadImage("TINCHO15.png");
  
  img[32]= loadImage("GIAN0.png");
  img[33]= loadImage("GIAN01.png");
  img[34]= loadImage("GIAN02.png");
  img[35]= loadImage("GIAN03.png");
  img[36]= loadImage("GIAN04.png");
  img[37] = loadImage("GIAN05.png");
  img[38] = loadImage("GIAN06.png");
  img[39] = loadImage("GIAN07.png");
  img[40] = loadImage("GIAN08.png");
  img[41] = loadImage("GIAN09.png");
  img[42] = loadImage("GIAN10.png");
  img[43] = loadImage("GIAN11.png");
  img[44] = loadImage("GIAN12.png");
  img[45] = loadImage("GIAN13.png");
  img[46] = loadImage("GIAN14.png");
  img[47] = loadImage("GIAN15.png");
  
  img[48]= loadImage("lucas0.png");
  img[49]= loadImage("lucas01.png");
  img[50]= loadImage("lucas02.png");
  img[51]= loadImage("lucas03.png");
  img[52]= loadImage("lucas04.png");
  img[53]= loadImage("lucas05.png");
  img[54]= loadImage("lucas06.png");
  img[55]= loadImage("lucas07.png");
  img[56]= loadImage("lucas08.png");
  img[57]= loadImage("lucas09.png");
  img[58]= loadImage("lucas10.png");
  img[59]= loadImage("lucas11.png");
  img[60]= loadImage("lucas12.png");
  img[61]= loadImage("lucas13.png");
  img[62]= loadImage("lucas14.png");
  img[63]= loadImage("lucas15.png");
  
  img[64]= loadImage("manzana.png");

  img[69]=loadImage("inicio.png");
  img[70]=loadImage("inicio2.png");

  imageMode(CENTER);
  cancion = new SoundFile(this, "intro.mp3");
  manzana= new SoundFile(this, "manzana.mp3");
  waka= new SoundFile(this, "waka.mp3");
  perdiste= new SoundFile(this, "perdiste.mp3");
  ganaste= new SoundFile(this, "ganaste.mp3");
}


//*********************************************
void draw() {
  //*********************************************

  background(0);
  frameRate(15);


//Creacion puertas
  r=r+vcr;
  g=g+vcg;
  b=b+vcb;
  if(r>=255||r<=0){
  vcr=-(vcr);
  }
  if(g>=255||g<=0){
  vcg=-(vcg);
  }
  if(b>=255||b<=0){
  vcb=-(vcb);
  }
  //--------------------------------------------------
  stroke(r,g,b);
  strokeWeight(9);
  line(0,2,width,2);
  stroke(r,g,b);
  strokeWeight(9);
  line(0,height-2,width,height-2);
  
  stroke(r,g,b);
  strokeWeight(9);
  line(2,0,2,(height/2)-50);
  stroke(r,g,b);
  strokeWeight(9);
  line(width-2,0,width-2,(height/2)-50);
  stroke(r,g,b);
  strokeWeight(9);
  line(2,height,2,height-200);
  stroke(r,g,b);
  strokeWeight(9);
  line(width-2,height,width-2,height-200);
  

 
  if (s==4 ) {
    s=0;
  }

 if (persecucion == true) {
    image(img[64], 700, 500, 50, 50);
   text("TIENES QUE ESCAPAR!!!!!!",600,50,200,200);
 } else if (persecucion == false){
   background(fondo);
   fill(255,0,0);
   text("AHORA TIENES QUE ATRAPAR!!!!!!",590,50,300,300);
   fondo ++;
  if (fondo >= 255){
    fondo = 2 - 1;
  }
  if (fondo <= 0){
    fondo = 253 + 1;
  }
  
  
   
    stroke(r,g,b);
  strokeWeight(9);
  line(0,2,width,2);
  stroke(r,g,b);
  strokeWeight(9);
  line(0,height-2,width,height-2);
  
  stroke(r,g,b);
  strokeWeight(9);
  line(2,0,2,(height/2)-50);
  stroke(r,g,b);
  strokeWeight(9);
  line(width-2,0,width-2,(height/2)-50);
  stroke(r,g,b);
  strokeWeight(9);
  line(2,height,2,height-200);
  stroke(r,g,b);
  strokeWeight(9);
  line(width-2,height,width-2,height-200);
 }
  
  //d[0]en Nahas

  //imagenes todos  perseguidores(tincho, gian, lucas)
  for (int i=0; i<4; i++) {
    if  (vivo[i]==true) {
      if  (i==3 || i==1 || i==0) {
        x[i]+=velx[i];
      }
      if  (i==2 || i==1 || i==0) {
        y[i]+=vely[i];
      }
      image(img[s+d[i]], x[i], y[i], tamano, tamano );

   //--------------------------------------------------
   
 //Puertas 
 //--------------------------------------------------
      if (i==0) {  
    if (y[i]>height-50 || y[i]<50)   {vely[i]=0;}
  if (x[i]>width-50 || x[i]<50 ) if (y[i]>400 || y[i]<200 )  { {velx[i]=0;} }
  if (y[i]<400 && y[i]>200) {
  if (x[i]<0) x[i]=800;
  if (x[i]>800) x[i]=0;
         }
      }

      if  (i==1) {
        if (persecucion==true) {
          persecusion();
          
        }
        if (persecucion==false) {
          escape();
        }
      }
      if  (i==2) {
        if (y[i]>height-50 || y[i]<50) {
          vely[i]=vely[i]*-1;
        }
      }
    }

    if  (i==3) {
      if (x[i]>width-50 ) {
        velx[i]=velx[i]*-1;
        d[i]=44;
      }
      if (x[i]<50 ) {
        velx[i]=velx[i]*-1;
        d[i]=40;
      }
    }
  }
// FIN DE PUERTAS -----------------------------------------------------------------------------------

// CUANDO COMES LA MANZANA O NO ----------------------------------------------------------
  if (persecucion==true) {
    if ((dist(x[0], y[0], x[1], y[1])<35) || (dist(x[0], y[0], x[2], y[2])<35) || (dist(x[0], y[0], x[3], y[3])<35)) vivo[0]=false;
  }

  if (persecucion==false) {
    if (dist(x[0], y[0], x[1], y[1])<55) {vivo[1]=false;x[1]=-100;y[1]=-1000;}
    if (dist(x[0], y[0], x[2], y[2])<55) {vivo[2]=false;x[2]=-100;y[2]=-1000;}
    if (dist(x[0], y[0], x[3], y[3])<55) {vivo[3]=false;x[3]=-100;y[3]=-1000;}
  }

  if (persecucion==true) {
   
    if (dist(x[0], y[0], manzanax, manzanay)<50) {
      persecucion=false;
      mc++;
       if(mc==1){
       manzana.play();
       }  
    }  
  }

  if (vivo[0]==false) {
    background(204, 0, 0);
    textSize(60);
    fill(0);
    text("DERROTA", 290, 300);
    waka.stop();
   pc++;
   if(pc==1){
   perdiste.play();
 }
    textSize(20);
    fill(255);
    text("Presione una tecla para continuar",250,330);
    if (keyPressed){
    vivo[0]=true;
    x[0]=100;
    y[0]=100;
    x[1]=width-100;
    y[1]=height-100;
    velx[0]=0;
    vely[0]=0;
    velx[1]=10;
    vely[1]=0;
    gc=0;
    mc=0;
    pc=0;
    cancion.play();
    delay(2000);
    waka.loop(2,0,0.25);
    }
  }

  if ((vivo[1]==false) && (vivo[3]==false) && (vivo[2]==false)) {
    background(0, 204, 0);
    textSize(60);
    fill(r,g,b);
    text("VICTORIA", 290, 300);
    gc++;
    if(gc==1){
    ganaste.play();
    }
    waka.stop();
    textSize(20);
    fill(255);
    text("Presione una tecla para continuar",250,330);
    persecucion=true;
    if (keyPressed){
      
    vivo[0]=true;
    vivo[1]=true;
    vivo[2]=true;
    vivo[3]=true;
    x[0]=100;
    y[0]=100;
    x[1]=width-100;
    y[1]=height-100;
    x[2]=width/2;
    y[2]=height/2;
    x[3]=width-200;
    y[3]=height-200;
    velx[0]=0;
    vely[0]=0;
    velx[1]=10;
    vely[1]=0;
    gc=0;
    mc=0;
    pc=0;
    cancion.play();
    delay(2000);
    waka.loop(2,0,0.25);
    }
  }
  s=s+1;
  if(intro==true){
    velx[1]=0;
    vely[1]=0;
    ii=1-ii;
    if(ii==1){
    image(img[69],width/2,height/2);
    }
    if(ii==0){
    image(img[70],width/2,height/2);
    }
    ci++;
    if(ci==1){
    cancion.play();
    }
    
    
if (keyPressed){
   waka.loop(2,0,0.25);
    vivo[0]=true;
    intro=false;
    x[0]=100;
    y[0]=100;
    x[1]=width-100;
    y[1]=height-100;
    velx[0]=0;
    vely[0]=0;
    velx[1]=10;
    vely[1]=0;
    }
}

}
//*********************************************
void keyPressed() {
  //*********************************************  
  if (keyCode==LEFT) {
    velx[0]=-15;
    vely[0]=0;
    d[0]=12;
  }
  if (keyCode==RIGHT) {
    velx[0]=15;
    vely[0]=0;
    d[0]=8;
  }
  if (keyCode==DOWN) {
    vely[0]=15;
    velx[0]=0;
    d[0]=0;
  }
  if (keyCode==UP) {
    vely[0]=-15;
    velx[0]=0;
    d[0]=4;
  }
}

void persecusion() {

  if (s==3) {
    random = random*-1;
    if (y[1]>y[0] && x[1]>x[0] ) {      
      if (random==-1) {
        vely[1]=(-10);
        velx[1]=(0);
        d[1]=20;
      }
      if (random==1) {
        vely[1]=(0);
        velx[1]=(-10);
        d[1]=28;
      }
    }

    if (y[1]<y[0] && x[1]>x[0] ) {      
      if (random==1) {
        vely[1]=(0);
        velx[1]=(-10);
        d[1]=28;
      }
      if (random==-1) {
        vely[1]=(10);
        velx[1]=(0);
        d[1]=16;
      }
    }

    if (y[1]>y[0] && x[1]<x[0] ) {      
      if (random==1) {
        vely[1]=(0);
        velx[1]=(10);
        d[1]=24;
      }
      if (random==-1) {
        vely[1]=(-10);
        velx[1]=(0);
        d[1]=20;
      }
    }

    if (y[1]<y[0] && x[1]<x[0]) { 
      if (random==-1) {
        vely[1]=(10); 
        velx[1]=(0);
        d[1]=16;
      }
      if (random==1) {
        vely[1]=(0);
        velx[1]=(10);
        d[1]=24;
      }
    }
  }
}


void escape() {


  if (s==3) {
    random=random*-1;
    if (y[1]>y[0] && x[1]>x[0] ) { 
      if (random==-1) { 
        vely[1]=(10);
        velx[1]=(0);
        d[1]=20;
      }
      if (random==1) { 
        vely[1]=(0);
        velx[1]=(10); 
        d[1]=24;
      }
    }

    if (y[1]<y[0] && x[1]>x[0] ) {
      if (random==1) { 
        vely[1]=(0);
        velx[1]=(10);
        d[1]=24;
      }
      if (random==-1) { 
        vely[1]=(-10);
        velx[1]=(0);
        d[1]=16;
      }
    }

    if (y[1]>y[0] && x[1]<x[0] ) { 
      if (random==1) { 
        vely[1]=(0);
        velx[1]=(-10);
        d[1]=28;
      }
      if (random==-1) { 
        vely[1]=(10);
        velx[1]=(0);
        d[1]=20;
      }
    }

    if (y[1]<y[0] && x[1]<x[0]) {
      if (random==-1) {
        vely[1]=(-10);
        velx[1]=(0);
        d[1]=16;
      }
      if (random==1) {
        vely[1]=(0);
        velx[1]=(-10);
        d[1]=28;
      }
    }

    if (y[1]<80) {
      vely[1]=5;
      d[1]=16;
      velx[1]=0;
    }
    if (x[1]<80) {
      velx[1]=5;
      d[1]=24;
      vely[1]=0;
    }  
    if (y[1]>height-80) {
      vely[1]=-5;
      d[1]=20;
      velx[1]=0;
    }
    if (x[1]>width-80) {
      velx[1]=-5;
      d[1]=28;
      vely[1]=0;
    }
  }
}
