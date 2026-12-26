// Copyright (c) 2026 idk why this thing here. All Rights Reserved.
// 
// -- automation.linux.x86_32.cxx
// -> This file is used to generate the 32 bit x86 assembly linux syscall files
// -> THE CODE AHEAD IS VERY BAD AND IDK BAD I GUESS
// !!! DONT READ THIS THING.... YOU WILL BE DISAPPOINTED !!!

#include <iostream>
#include <string>
#include <fstream>
#include <ios>
#include <filesystem>

// This code is pretty bad
// In simple words
// I suck at making stuff
// So naturally this thing sucks at making stuff too


void error(std::string message) {
    std::cout << "\x1b[31;1mERROR::\x1b[0;1m " << message << "\x1b[0m\n";
}

int main() {
    std::string name = "";
    unsigned int argc = 0;
    unsigned int syscall = 0;

    while (true) {
        BEGINNING:
        
        NAME_IN:
        std::cout << "\x1b[1mName?\n\x1b[0;1;34m>> \x1b[0m";
        std::cin >> name;

        if (name.empty() && name.find(' ') != std::string::npos) {
            error("Invalid name. try again");
            goto NAME_IN;
        }

        if (name == ":q"){
            return 0;
        }
    
        ARGC_IN:
        std::cout << "\x1b[1margument count for syscall?\n\x1b[0;1;34m>> \x1b[0m";
        std::cin >> argc;

        if (argc > 6) {
            error("A syscall can only ever take 6 arguments at most.");
            goto ARGC_IN;
        }

        std::cout << "\x1b[1msyscall number\n\x1b[0;1;34m>> \x1b[0m";
        std::cin >> syscall;

        if (std::filesystem::exists("linux/assembly/32/"+std::string(name)+".S")) {
            std::string valid = "n";
            std::cout << "\x1b[1mfile exists, overwrite it? (y/n)\n\x1b[0;1;34m>>\x1b[0m";
            std::cin >> valid;

            if (valid != "y" && valid != "Y" && valid != "yes" && valid != "YES" && valid != "Yes") {
                goto BEGINNING;
            }
        }
        
        std::fstream file;
        file.open("linux/assembly/32/"+name+".S", std::ios_base::out);

        file << ".section .text\n";
        file << ".global __asc_"+name+"\n\n";
        file << "__asc_"+name+":\n";
        
        if (argc > 0) {
            std::string rcb = "# rc";
            std::string ofs = "# . ";
            std::string ars = "";

            for (unsigned int i = 1; i <= argc; ++i) {
                rcb += (std::string)" a"+std::to_string(i);
                ofs += (std::string)" "+(i*4<9?"0"+std::to_string(i*4):std::to_string(i*4));
                ars += (std::string)"    movl "+std::to_string(i*4)+"(%esp), %e"+(i*4 < 12 ? ((i*4 == 4) ? "bx\n" : ((i*4 == 8 ? "cx\n" : "dx\n"))) : (i*4 < 21 ? ((i*4 == 16) ? "si\n" : "di\n") : "bp\n"));
            }

            file << "   " << rcb << "\n" << "   " << ofs << "\n\n" << ars << "\n";
        }

        file << "   # syscall " << std::to_string(syscall) << ": " << name << "\n";
        file << "   movl $" << syscall << ", %eax\n\n";
        file << "   # syscall\n";
        file << "   int $0x80\n\n";
        file << "   # return\n";
        file << "   ret";

        file.close();
    }
}
