// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.21;

//整数转罗马数字

/**
字符          数值
I             1
V             5
X             10
L             50
C             100
D             500
M             1000
 */

//27=20+5+2. XXVII
contract Task3 {
    function intToRomanArray(uint256 num) public pure returns (string memory) {
        require(num >= 1 && num <= 3999, "Number must be between 1 and 3999");

        // 定义数值和对应的罗马数字
        uint256[] memory values = new uint256[](13);
        string[] memory symbols = new string[](13);

        values[0] = 1000;
        symbols[0] = "M";
        values[1] = 900;
        symbols[1] = "CM";
        values[2] = 500;
        symbols[2] = "D";
        values[3] = 400;
        symbols[3] = "CD";
        values[4] = 100;
        symbols[4] = "C";
        values[5] = 90;
        symbols[5] = "XC";
        values[6] = 50;
        symbols[6] = "L";
        values[7] = 40;
        symbols[7] = "XL";
        values[8] = 10;
        symbols[8] = "X";
        values[9] = 9;
        symbols[9] = "IX";
        values[10] = 5;
        symbols[10] = "V";
        values[11] = 4;
        symbols[11] = "IV";
        values[12] = 1;
        symbols[12] = "I";

        bytes memory result = new bytes(0);

        for (uint256 i = 0; i < values.length; i++) {
            while (num >= values[i]) {
                result = abi.encodePacked(result, symbols[i]);
                num -= values[i];
            }
        }

        return string(result);
    }
}
