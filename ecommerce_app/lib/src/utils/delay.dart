Future<void> delay(bool delay, [int milliseconds = 2000]){
  if (delay){
    return Future.delayed(Duration(milliseconds: milliseconds));
  }else{
    return Future.value();
  }
}