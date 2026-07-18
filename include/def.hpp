#ifndef DEF_HPP
#define DEF_HPP

#include <string>

#define TEST_NAME "mlp-pre-test"

#define TEST_MEM "data/"+std::string(TEST_NAME)+".csv"
#define OUT_JSON "out/"+std::string(TEST_NAME)+"/wave.json"
#define OUT_VCD "out/"+std::string(TEST_NAME)+"/wave"
#define OUT_LOG "out/"+std::string(TEST_NAME)+"/sim.log" 
#define OUT_MEM "out/"+std::string(TEST_NAME)+"/dump-mem.csv"

#endif // DEF_HPP
