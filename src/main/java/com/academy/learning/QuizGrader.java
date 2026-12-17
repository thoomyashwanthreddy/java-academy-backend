package com.academy.learning;
import java.util.*;
public final class QuizGrader {
 private QuizGrader(){}
 public static int score(List<Integer> expected,List<Integer> supplied){
  if(expected.isEmpty()||expected.size()!=supplied.size()||supplied.stream().anyMatch(x->x==null||x<0||x>3))throw new IllegalArgumentException("Answer every question.");
  int correct=0;for(int i=0;i<expected.size();i++)if(expected.get(i).equals(supplied.get(i)))correct++;
  return (int)Math.round(100.0*correct/expected.size());
 }
}
