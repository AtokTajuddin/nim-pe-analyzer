#[
Hobby Project: Simple PE File Analyzer in Nim
Author: AtokTajuddin

How to use:
1. Run program with nim compile

nim c -r analyzer.nim

if you want minim hint and just straight into the program output you can use this command

nim c -r --verbosity:0 analyzer.nim
]#

import std/streams

proc getInput() :string = 
    echo "Enter your exe file + path here : "
    return stdin.readLine()

proc analyzeExe(filepath: string) = 
    let fileStream = newFileStream(filepath,fmRead)
    if fileStream == nil:
        echo "Failed to open file,make the path is correct,then try again :",filepath
        return
    defer: fileStream.close()

    var magicbytes: uint16
    fileStream.read(magicbytes)
    if magicbytes != 0x5A4D: # "MZ" in
        echo "Not a valid PE file,magic bytes not same with MZ"
        return 
    echo "Valid PE file,magic bytes same with MZ"

    fileStream.setPosition(0x3C) # Offset to PE header
    var peOffset: uint32
    fileStream.read(peOffset)
    echo "PE Header Offset: ", peOffset
    return 

proc menu() = 
    while true:
        echo "Welcome to simple PE file analyzer"
        echo "1. Analyze PE file"
        echo "2. Exit"
        case stdin.readLine():
            of "1":
                analyzeExe(getInput())
            of "2":
                echo "Thanks for using the PE file analyzer, goodbye!"
                return
            else:
                echo "Your choice is invalid, please try again."
menu()