#!/bin/bash

# Update all test files to use JUnit 5 imports
find src/test/java -name "*.java" -exec sed -i '
s/import org\.junit\.Test;/import org.junit.jupiter.api.Test;/g
s/import org\.junit\.Before;/import org.junit.jupiter.api.BeforeEach;/g
s/import org\.junit\.runner\.RunWith;/\/\/ import org.junit.runner.RunWith;/g
s/import org\.junit\.runners\./\/\/ import org.junit.runners./g
s/import org\.junit\.ClassRule;/\/\/ import org.junit.ClassRule;/g
s/import org\.junit\.Rule;/\/\/ import org.junit.Rule;/g
s/@RunWith.*/@ExtendWith(SpringExtension.class)/g
s/@Before/@BeforeEach/g
s/@ClassRule/\/\/ @ClassRule/g
s/@Rule/\/\/ @Rule/g
s/@Parameters/\/\/ @Parameters/g
s/Parameterized\.class/\/\/ Parameterized.class/g
s/SpringRunner\.class/SpringExtension.class/g
s/secure = false//g
' {} \;

# Add necessary imports to files that need them
find src/test/java -name "*.java" -exec grep -l "@ExtendWith" {} \; | while read file; do
    if ! grep -q "import org.junit.jupiter.api.extension.ExtendWith" "$file"; then
        sed -i '1a import org.junit.jupiter.api.extension.ExtendWith;' "$file"
    fi
    if ! grep -q "import org.springframework.test.context.junit.jupiter.SpringExtension" "$file"; then
        sed -i '1a import org.springframework.test.context.junit.jupiter.SpringExtension;' "$file"
    fi
done
