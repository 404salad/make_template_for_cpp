#define DOCTEST_CONFIG_IMPLEMENT_WITH_MAIN
#include "doctest.h"
#include "../src/utils.h"

TEST_CASE("testing basic function") {
    CHECK(multiply(1,1) == 1);  
    CHECK(multiply(1,2) == 2); 
}

TEST_CASE("String comparison (sanity check) ie should pass") {
    CHECK(std::string("hello") == "hello"); 
}
