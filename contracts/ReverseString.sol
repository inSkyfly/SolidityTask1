// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.0;

/**
 * @title
 * @author
 * @notice
 *
 * 题目描述：反转一个字符串。输入 "abcde"，输出 "edcba"
 */

contract ReverseString {
    function reverseStr(string memory str) public pure returns (string memory) {
        bytes memory bytesStr = bytes(str);
        uint length = bytesStr.length;
        bytes memory bytesResult = new bytes(length);

        for (uint i = 0; i < length; i++) {
            bytesResult[i] = bytesStr[length - 1 - i];
        }
        return string(bytesResult);
    }
}
