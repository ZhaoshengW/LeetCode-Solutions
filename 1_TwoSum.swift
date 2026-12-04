class Solution {
    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
        var numIndex: [Int: Int] = [:]
        for i in 0..<nums.count {
            let complement = target - nums[i]
            if let index = numIndex[complement] {
                return [index, i]
            }
            numIndex[nums[i]] = i
        }
            return []
    }
}