import 'dart:math';

class SuccessRandom implements Random {
  @override
  double nextDouble() => 0.9;

  @override
  bool nextBool() => false;

  @override
  int nextInt(int max) => 0;
}

class FailureRandom implements Random {
  @override
  double nextDouble() => 0.1;

  @override
  bool nextBool() => false;

  @override
  int nextInt(int max) => 0;
}
