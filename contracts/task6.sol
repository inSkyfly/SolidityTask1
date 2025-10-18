// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.21;

/**
 * @title
 * @author
 * @notice 二分查找 (Binary Search)
 * 题目描述：在一个有序数组中查找目标值。
 */
contract Task6 {
    function binarySearch(
        int[] memory arr,
        int target
    ) public pure returns (uint) {
        require(arr.length > 0, "Array cannot be empty");

        uint left = 0;
        uint right = arr.length - 1;

        while (left <= right) {
            uint mid = left + (right - left) / 2;

            if (arr[mid] == target) {
                return mid; // 找到目标值
            } else if (arr[mid] < target) {
                left = mid + 1; // 在右半部分继续查找
            } else {
                // 防止下溢
                if (mid == 0) break;
                right = mid - 1; // 在左半部分继续查找
            }
        }

        return type(uint).max; 
    }
}
