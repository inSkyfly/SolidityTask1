// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.24;

/**
 * @title
 * @author
 * @notice 合并两个有序数组 (Merge Sorted Array)
 *  [1,3,5]. [2,4,7]
 */

contract Task5 {
    function mergeSortedArr(
        int[] memory arr1,
        int[] memory arr2
    ) public pure returns (int[] memory) {
        // 检查数组长度（允许空数组）
        require(
            arr1.length > 0 || arr2.length > 0,
            "At least one array must be non-empty"
        );

        int[] memory targetArr = new int[](arr1.length + arr2.length);

        uint i = 0; // arr1的索引
        uint j = 0; // arr2的索引
        uint k = 0; // targetArr的索引

        // 合并两个数组，选择较小的元素
        while (i < arr1.length && j < arr2.length) {
            if (arr1[i] <= arr2[j]) {
                targetArr[k] = arr1[i];
                i++;
            } else {
                targetArr[k] = arr2[j];
                j++;
            }
            k++;
        }

        // 如果arr1还有剩余元素
        while (i < arr1.length) {
            targetArr[k] = arr1[i];
            i++;
            k++;
        }

        // 如果arr2还有剩余元素
        while (j < arr2.length) {
            targetArr[k] = arr2[j];
            j++;
            k++;
        }

        return targetArr;
    }
}
