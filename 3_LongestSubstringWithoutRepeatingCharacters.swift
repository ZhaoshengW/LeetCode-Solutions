
class Solution {
    func lengthOfLongestSubstring(_ s: String) -> Int {
    
    var charIndex: [Character: Int] = [:]
    var left = 0
    var maxLength = 0
    
    let chars = Array(s)
    
    for right in 0..<chars.count {
    
        let currentChar = chars[right]
    
        if let previousIndex = charIndex[currentChar],
        previousIndex >= left {
    
        left = previousIndex + 1
        }
    
        charIndex[currentChar] = right
    
        maxLength = max(maxLength, right - left + 1)
    }
    
    return maxLength
    }
}