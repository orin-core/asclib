// Copyright (c) 2026 idk why this thing here. All Rights Reserved.
// 
// -- automation.linux.x86_32.cxx
// -> This file is used to generate the 32 bit x86 assembly linux syscall files
// -> THE CODE AHEAD IS VERY BAD AND IDK BAD I GUESS
// !!! DONT READ THIS THING.... YOU WILL BE DISAPPOINTED !!!

#define FLAG_UTILITY_IMPLEMENTATION
#include <flag-utility.h>

#include <iostream>
#include <string>
#include <fstream>
#include <ios>
#include <filesystem>

// This code is pretty bad
// In simple words
// I suck at making stuff
// So naturally this thing sucks at making stuff too
// ..... 

void error(std::string message) {
    std::cout << "\x1b[31;1mERROR::\x1b[0;1m " << message << "\x1b[0m\n";
}

int main(int ac, char** av) {
    char* buf;
    std::string name = "";
    unsigned int argc = 0;
    unsigned int syscall = 0;
    
    while (true) {
        BEGINNING:
        if (ac > 1) {
            if (flagType_AUTO_find_and_get_arg_value("--name", ac, av, &buf) == -1) {
                return -1;
            }

            name = buf;

            if (flagType_AUTO_find_and_get_arg_value("--syscall", ac, av, &buf) == -1) {
                return -1;
            }

            syscall = std::stoi(buf);
        
            if (flagType_AUTO_find_and_get_arg_value("--argc", ac, av, &buf) == -1) {
                return -1;
            }
        
            argc = std::stoi(buf);
            std::cout << "\x1b[1mName: \n\x1b[0;1;34m>> " << name << "\x1b[0m\n";
            std::cout << "\x1b[1mArgc: \n\x1b[0;1;34m>> " << argc << "\x1b[0m\n";
            std::cout << "\x1b[1mSyscall: \n\x1b[0;1;34m>> "<< syscall <<"\x1b[0m\n";
        }

        NAME_IN:
        if (argc < 1) {
            std::cout << "\x1b[1mName?\n\x1b[0;1;34m>> \x1b[0m";
            std::cin >> name;
        }
        
        if (name.empty() || name.find(' ') != std::string::npos) {
            error("Invalid name. try again");
            goto NAME_IN;
        }

        if (name == ":q"){
            return 0;
        }
    
        ARGC_IN:
        if (ac < 1) {
            std::cout << "\x1b[1margument count for syscall?\n\x1b[0;1;34m>> \x1b[0m";
            std::cin >> argc;
        }

        if (argc > 6) {
            error("A syscall can only ever take 6 arguments at most.");
            goto ARGC_IN;
        }

        if (ac < 1) {
            std::cout << "\x1b[1msyscall number\n\x1b[0;1;34m>> \x1b[0m";
            std::cin >> syscall;
        }


        if (std::filesystem::exists("src/libasc/x86_32/linux/syscalls"+std::string(name)+".S")) {
            std::string valid = "n";
            std::cout << "\x1b[1mfile exists, overwrite it? (y/n)\n\x1b[0;1;34m>>\x1b[0m";
            std::cin >> valid;

            if (valid != "y" && valid != "Y" && valid != "yes" && valid != "YES" && valid != "Yes") {
                goto BEGINNING;
            }
        }
        
        std::fstream file;
        file.open("src/libasc/x86_32/linux/syscalls/"+name+".S", std::ios_base::out);

        file << ".section .text\n";
        file << ".global __asc_"+name+"\n\n";
        file << "__asc_"+name+":\n";
        
        if (argc >= 1) {
            file << "   # save some stuff\n";
            file << "   pushl %ebx\n";
        }

        if (argc >= 2) {
            file << "   pushl %ecx\n";
        }

        if (argc >= 3) {
            file << "   pushl %edx\n";
        }

        if (argc >= 4) {
            file << "   pushl %esi\n";
        }

        if (argc >= 5) {
            file << "   pushl %edi\n";
        }

        if (argc >= 6) {
            file << "   pushl %ebp\n";
        }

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
        
        if (argc >= 6) {
            file << "   popl %ebp\n";
        }
        
        if (argc >= 5) {
            file << "   popl %edi\n";
        }
        
        if (argc >= 4) {
            file << "   popl %esi\n";
        }
        
        if (argc >= 3) {
            file << "   popl %edx\n";
        }
        
        if (argc >= 2) {
            file << "   popl %ecx\n";
        }
        
        if (argc >= 1) {
            file << "   popl %ebx\n\n";
        }

        file << "   # return\n";
        file << "   ret";

        file.close();

        if (ac > 1) return 0;
    }
}
