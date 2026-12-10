#include <iostream>

int double_input(int input){
  return input * 2;
}

int get_user_input(){
  int user_input;
  std::cout << "Enter an integer to be doubled: " << '\n';
  std::cin >> user_input;
  return user_input;
}

int main(){
  int input { get_user_input() };
  int doubled { double_input(input) } ;
  std::cout << "The double of " << input << " is: " << doubled << '\n';
   return 0;
} 

