class Solution{
    func findMedianSortedArrays(
        _ nums1: [Int], 
        _ nums2: [Int]
    ) -> Double { 
            // Always binary search the shorter array        
            if nums1.count > nums2.count {
                return findMedianSortedArrays(nums2, nums1) 
            } 
            let m = nums1.count 
            let n = nums2.count 
            var left = 0
            var right = m
            let half = (m + n + 1) / 2
            while left <= right {
                let i = left + (right - left) / 2
                let j = half - i 
                let aLeft = i == 0 ? Int.min : nums1[i - 1]
                let aRight = i == m ? Int.max : nums1[i]
                let bLeft = j == 0 ? Int.min : nums2[j - 1]
                let bRight = j == n ? Int.max : nums2[j]
                if aLeft <= bRight && bLeft <= aRight {
                    // Odd total number of elements                
                    if (m + n) % 2 == 1 {
                        return Double(max(aLeft, bLeft)) 
                    }// Even total number of elements                
                    let maxLeft = max(aLeft, bLeft)
                    let minRight = min(aRight, bRight) 
                    return (Double(maxLeft) + Double(minRight)) / 2.0 
                } else if aLeft > bRight { 
                    right = i - 1
                } else {
                    left = i + 1 
                } 
            } 
            return 0.0 
    }
}