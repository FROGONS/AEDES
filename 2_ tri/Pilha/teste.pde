   Torre[] torres;

void setup(){
  size(500, 500);
  torres = new Torre[3];

  for(int i = 0; i<3; i++){
    if(i == 0){
      torres[i] = new Torre((i+1), true);
    } else{
      torres[i] = new Torre((i+1), false);
    }
  }
}

void draw(){
  background(#6A98E0);
  for(Torre t : torres){
    t.DesenhaTorre();
  }
}
