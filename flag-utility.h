// This is idk a utility I guess for reading commandline flags/arguments
#ifndef FLAG_UTILITY_HEADER_FILE_THING
#define FLAG_UTILITY_HEADER_FILE_THING

	#ifndef FLAG_UTIL_NULL
		#define FLAG_UTIL_NULL ((void*)0)
	#endif

	#ifndef FLAG_UTIL_TRUE
		#define FLAG_UTIL_TRUE 1
	#endif

	#ifndef FLAG_UTIL_FALSE
		#define FLAG_UTIL_FALSE 0
	#endif

	#ifndef FLAG_UTIL_BOOL
		#define FLAG_UTIL_BOOL bool
	#endif

	FLAG_UTIL_BOOL flag_util_compare_strings_end_pos(const char* string1, const char* string2, long long int end_pos);
	FLAG_UTIL_BOOL flag_util_compare_strings(const char* string1, const char* string2);
	void flag_util_remove_character_from_beginning(char c, char** buf);
	int flag_util_get_string_length(const char* string);
	
	long long int flagType_EQ_find_arg_position(const char* flag_to_find, int argc, char** argv);
	int flagType_EQ_find_and_get_arg_value(const char* flag_to_find, int argc, char** argv, char** buf);
	int flagType_POS_find_arg_position(const char* flag_to_find, int argc, char** argv);
	int flagType_POS_find_and_get_arg_value(const char* flag_to_find, int argc, char** argv, char** buf);

	int flagType_AUTO_find_and_get_arg_value(const char* flag_to_find, int argc, char** argv, char** buf);
	
	#ifdef FLAG_UTILITY_IMPLEMENTATION
		
		// Utility implementaions
		//

		void flag_util_remove_character_from_beginning(char c, char** buf) {
			while (*buf[0] == c) *buf = *buf+1;
		}

		int flag_util_get_string_length(const char* string) {
			long long returnV = 0;
			while (string[returnV]) {
				returnV++;
			}

			return returnV;
		}

		FLAG_UTIL_BOOL flag_util_compare_strings(const char* string1, const char* string2) {
			if (flag_util_get_string_length(string1) != flag_util_get_string_length(string2)) {
				return FLAG_UTIL_FALSE;
			}

			long long indx = flag_util_get_string_length(string1);

			while (indx > 0) {
				if (string1[indx-1] != string2[indx-1]) {
					return FLAG_UTIL_FALSE;
				}

				indx--;
			}

			return FLAG_UTIL_TRUE;
		}

		FLAG_UTIL_BOOL flag_util_compare_strings_end_pos(const char* string1, const char* string2, long long int end_pos) {
			if (flag_util_get_string_length(string1) >= end_pos && flag_util_get_string_length(string2) >= end_pos) {
				long long indx = end_pos;

				while (indx > 0) {
					if (string1[indx-1] != string2[indx-1]) {
						return FLAG_UTIL_FALSE;
					}
					
					indx--;
				}

				return FLAG_UTIL_TRUE;
			}

			return FLAG_UTIL_FALSE;
		}

		long long int flagType_EQ_find_arg_position(const char* flag_to_find, int argc, char** argv) {
			long long int index = 1;
			long long int length = flag_util_get_string_length(flag_to_find);

			while (argc > 1 && index < argc) {
				if (length <= flag_util_get_string_length(argv[index])) {
					if (flag_util_compare_strings_end_pos(flag_to_find, argv[index], length) == FLAG_UTIL_TRUE) {
						return index;
					}
				}
				
				index++;
			}

			return -1;
		}

		// Flag type Eq:
		// ./myExecutable --flag=val

		int flagType_EQ_find_and_get_arg_value(const char* flag_to_find, int argc, char** argv, char** buf) {
			long long int argPos = flagType_EQ_find_arg_position(flag_to_find, argc, argv);
			
			if (argPos == -1) {
				return -1;
			}

			*buf = argv[argPos];
			*buf = *buf+flag_util_get_string_length(flag_to_find)+1;
			
			#ifndef FLAG_UTILITY_NO_TRIM_LEADING_SPACES
				flag_util_remove_character_from_beginning(' ', buf);	
			#endif

			if (flag_util_get_string_length(*buf) == 0) {
				return -1;
			}

			return FLAG_UTIL_TRUE;
		}
    
		int flagType_POS_find_arg_position(const char* flag_to_find, int argc, char** argv) {
			int i = 1;

			while (argc > i) {
				if (flag_util_compare_strings(flag_to_find, argv[i])) {
					return i;
				}

				i++;
			}

			return -1;
		}

		int flagType_POS_find_and_get_arg_value(const char* flag_to_find, int argc, char** argv, char** buf) {
			int fPos = flagType_POS_find_arg_position(flag_to_find, argc, argv);
			if (fPos == -1) {
				return -1;
			}

			if (fPos+1>=argc) {
				return -1;
			}

			*buf = argv[fPos+1];
			
			#ifndef FLAG_UTILITY_NO_TRIM_LEADING_SPACES
				flag_util_remove_character_from_beginning(' ', buf);	
			#endif

			return FLAG_UTIL_TRUE;
		}

		int flagType_AUTO_find_and_get_arg_value(const char* flag_to_find, int argc, char** argv, char** buf) {
			if (flagType_EQ_find_and_get_arg_value(flag_to_find, argc, argv, buf) == -1) {
				if (flagType_POS_find_and_get_arg_value(flag_to_find, argc, argv, buf) == -1) {
					return -1;
				}

				return FLAG_UTIL_TRUE;
			}
			
			return FLAG_UTIL_TRUE;
		}
	#endif

#endif
