// Copyright (c) 2026 idk why this thing here. All Rights Reserved.
// 
// This is just a copy paste of automation.linux.x86_32.cxx
//
// -- automation.linux.x86_64.cxx
// -> This file is used to generate the 64 bit x86 assembly linux syscall files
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


        if (std::filesystem::exists("src/libasc/x86_64/linux/syscalls/"+std::string(name)+".S")) {
            std::string valid = "n";
            std::cout << "\x1b[1mfile exists, overwrite it? (y/n)\n\x1b[0;1;34m>>\x1b[0m";
            std::cin >> valid;

            if (valid != "y" && valid != "Y" && valid != "yes" && valid != "YES" && valid != "Yes") {
                goto BEGINNING;
            }
        }
        
        std::fstream file;
        file.open("src/libasc/x86_64/linux/syscalls/"+name+".S", std::ios_base::out);

        file << ".section .text\n";
        file << ".global __asc_"+name+"\n\n";
        file << "__asc_"+name+":\n";
        
		if (argc >= 4) {
			file << "	# save %r10 and move %rcx in %r10\n";
			file << "	pushq %r10\n";
			file << "	movq %rcx, %r10\n\n";
		}

        file << "   # syscall " << std::to_string(syscall) << ": " << name << "\n";
        file << "   movq $" << syscall << ", %rax\n\n";
        file << "   # syscall\n";
        file << "   syscall\n\n";

		if (argc >= 4) {
			file << "	# restore %r10\n";
			file << "	popq %r10\n\n";
		}

		file << "   # return\n";
        file << "   ret";

        file.close();

        if (ac > 1) return 0;
    }
}
