

void main(){
  List<int> arr = [];
  arr.add(1);
  arr.add(2);
  arr.add(3);
  arr.add(4);
  arr.add(5);
  arr.add(6);
  arr.add(7);


  var rec = sumOfOddEvenRecord(arr: arr);
  print("Count even: ${rec.evenCount}, odd: ${rec.oddCount} and sum even: ${rec.sumEven}, odd: ${rec.sumOdd}");
}

// using record
({int sumOdd, int sumEven, int evenCount, int oddCount}) sumOfOddEvenRecord({required List<int> arr}){
  int sumOdd = 0;
  int sumEven = 0;
  int even = 0;
  int odd = 0;

  for(int i in arr){
    if(i % 2 == 0){
      sumEven += i;
      even++;
    }else{
      sumOdd += i;
      odd++;
    }
  }

  return (evenCount: even, oddCount: odd, sumOdd: sumOdd, sumEven: sumEven );
}

// void countOddEven({required List<int> arr}){
//   int even = 0;
//   int odd = 0;
//
//
//   for(int i in arr){
//     if(i % 2 == 0){
//       even++;
//     }else{
//       odd++;
//     }
//   }
//
//   print("Total even: $even and Total odd: $odd");
// }
//
// void sumOfOddEven({required List<int> arr}){
//   int sumOdd = 0;
//   int sumEven = 0;
//
//   for(int i in arr){
//     if(i % 2 == 0){
//       sumEven += i;
//     }else{
//       sumOdd += i;
//     }
//   }
//
//   print("Total sum of even : $sumEven and Toatal sum of odd : $sumOdd");
// }
//






