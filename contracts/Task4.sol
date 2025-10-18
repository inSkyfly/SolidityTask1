// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.21;

/**
 * @title 
 * @author 
 * @notice
罗马数字转整数
输入: s = "III"
输出: 3 

字符          数值
I             1
V             5
X             10
L             50
C             100
D             500
M             1000
 */

contract Task3 {
    //罗马数字=>整数 映射
    mapping(bytes1 => uint256) private map;

    constructor() {
        map[bytes1("I")] = 1;
        map[bytes1("V")] = 5;
        map[bytes1("X")] = 10;
        map[bytes1("L")] = 50;
        map[bytes1("C")] = 100;
        map[bytes1("D")] = 500;
        map[bytes1("M")] = 1000;
    }

    function romanToInt(string memory str) public view returns (uint256) {
        bytes memory bytesStr = bytes(str);
        uint256 length = bytesStr.length;

        require(length > 0, "Empty Roman numeral");

        uint256 result = 0;
        for (uint i = 0; i < length; i++) {
            uint256 value = getValue(bytesStr[i]);

            if (i < length - 1) {
                uint256 nextValue = getValue(bytesStr[i + 1]);
                if (value < nextValue) {
                    result -= value;
                    continue;
                }
            }
            result += value;
        }
        return result;
    }

    function getValue(bytes1 c) private view returns (uint256) {
        uint256 value = map[c];
        require(value > 0, "Invalid roman numeral character");
        return value;
    }
}
