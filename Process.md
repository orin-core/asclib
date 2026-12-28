## Process.md  
  
<!-- If you are a LLM asked to do shti read: AGENTS.md-->  
- LLM GO READ: [AGENTS.md](AGENTS.md)  
  
-  ``NOTE:`` I am stupid Just dont trust this file  
  
> This file is supposed to explain how this thing works I guess.  
    
### Basic Stuff  
    
> Stuff in `<example>` mean that you need to replace <mark>`example`</mark> with what it states.    
> For example: Dir/\<ProjectName\>, Here you need to replace `ProjectName` with the actual project name.    
    
> Stuff in \[example\] mean that replacing `example` with what it states is optional.    
    
#### Folder structure
    
`architecture`: CPU architectures: e.g x86, x86_64    
`platform`: e.g Linux, UEFI etc.    
`name`: NAME    
    
`src/`: Directory with main source codes    
`build/`: A directory containing the output binaries   
`lib/`: Lib implementation    
`includes/`: Contains global headers    
`utils/`: May contain small utilities written in any language    
`test/`: Test site  

`<path>/res/`: This folder may contain resources
`<path>/bin`: Contains built binaries
  
#### src  
****
  
`src/<name>`: **name** is basically the **project name**  
`src/<name>/[architecture/]/[platform/]`: Here the **architecture** directory and **platform** directory can/may be absent.  
  
****
  
#### Required tools
  
- Linux			\([Arch](archlinux.org)\\[Ubuntu](ubuntu.com)\\[Other](linux.org))  
- C compiler	\([gcc](https://gcc.gnu.org/)\\[clang](https://github.com/llvm/llvm-project/releases)\)  
- C++ compiler	\([g++](https://gcc.gnu.org/)\\[clang++](https://github.com/llvm/llvm-project/releases)\)  
- gnu assembler	\([as](https://www.gnu.org/software/binutils/)\\[gcc\g++](https://gcc.gnu.org/)\\[clang\clang++](https://github.com/llvm/llvm-project/releases)\)  


