# calc-nim
# Copyright (c) 2026 Advaita Saha
# Licensed and distributed under the
#   MIT license (license terms in the root directory or at https://opensource.org/licenses/MIT).
# This file may not be copied, modified, or distributed except according to those terms.

import std/strutils
import rah/rah

proc intToBytes(value: int): array[6, byte] =
  result[0] = byte((value shr 40) and 0xFF)
  result[1] = byte((value shr 32) and 0xFF)
  result[2] = byte((value shr 24) and 0xFF)
  result[3] = byte((value shr 16) and 0xFF)
  result[4] = byte((value shr 8) and 0xFF)
  result[5] = byte(value and 0xFF)

proc bytesToInt(data: seq[byte]): int =
  for b in data:
    result = (result shl 8) or int(b)

proc transferData(data: openArray[byte], appid: int) =
  if appid notin [1, 2, 3]:
    rahWrite(1, data)
    rahWrite(2, data)
    rahWrite(3, data)
  else:
    rahWrite(appid, data)

proc inputDataAndMode(): int =
  echo "Select the mode:"
  echo "1. Add"
  echo "2. Shift"
  echo "3. Mult"
  echo "4. All"
  echo "5. Exit"

  stdout.write "Enter the number corresponding to the function (1-4): "
  let choice = parseInt(readLine(stdin))

  if choice notin [1, 2, 3, 4, 5]:
    echo "Invalid choice. Please select a number between 1 and 5"
  elif choice == 5:
    quit(0)
  else:
    stdout.write "Enter the first input for calculations "
    let input1 = parseInt(readLine(stdin))
    stdout.write "Enter the second input for calculations "
    let input2 = parseInt(readLine(stdin))

    let bytes1 = intToBytes(input1)
    let bytes2 = intToBytes(input2)
    var combined = newSeq[byte](12)
    for i in 0..5:
      combined[i] = bytes1[i]
      combined[i + 6] = bytes2[i]

    transferData(combined, choice)

  return choice

proc receiveData() =
  while true:
    let choice = inputDataAndMode()
    if choice == 4:
      let adderData = rahRead(1, 6)
      let shiftData = rahRead(2, 6)
      let multData  = rahRead(3, 12)
      echo "Output for the adder is: ", bytesToInt(adderData)
      echo "Output for the shift is: ", bytesToInt(shiftData)
      echo "Output for the multiplier is: ", bytesToInt(multData)
    elif choice == 3:
      let multData = rahRead(choice, 12)
      echo "output for multiplier is: ", bytesToInt(multData)
    else:
      let receivedData = rahRead(choice, 6)
      let decimalValue = bytesToInt(receivedData)
      if choice == 2:
        echo "output for shift is: ", decimalValue
      elif choice == 1:
        echo "output for add is: ", decimalValue

when isMainModule:
  receiveData()
