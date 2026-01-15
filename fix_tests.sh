#!/bin/bash

# Fix WebMvcTest annotations
find src/test/java -name "*ControllerTest.java" -exec sed -i '
s/@WebMvcTest(value = \([^,]*\), )/@WebMvcTest(\1)/g
s/@WebMvcTest(value = \([^,]*\), secure = false)/@WebMvcTest(\1)/g
' {} \;

# Remove parameterized test artifacts and ClassRule/Rule
find src/test/java -name "*.java" -exec sed -i '
/\/\/ @ClassRule/,+1d
/\/\/ @Rule/,+1d
/public static final SpringClassRule/d
/public final SpringMethodRule/d
/\/\/ @Parameters/,+10{/\/\/ @Parameters/d; /public static/,/}/d}
/\/\/ import org\.junit\./d
' {} \;

# Clean up empty lines
find src/test/java -name "*.java" -exec sed -i '/^$/N;/^\n$/d' {} \;
