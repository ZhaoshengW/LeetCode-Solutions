class Solution {
    func longestPalindrome(_ s: String) -> String {
        let chars = Array(s)
        if chars.isEmpty {
            return ""
        }
        var start = 0
        var end = 0
        for i in 0..<chars.count {
            // Odd-length palindrome
            let len1 = expandAroundCenter(chars, i, i)
            // Even-length palindrome
            let len2 = expandAroundCenter(chars, i, i + 1)
            let len = max(len1, len2)
            if len > end - start + 1 {
                start = i - (len - 1) / 2
                end = i + len / 2
            }
        }
        return String(chars[start...end])
    }
    private func expandAroundCenter(_ chars: [Character], _ left: Int, _ right: Int) -> Int {
        var l = left
        var r = right
        while l >= 0 && r < chars.count && chars[l] == chars[r] {
                l -= 1
                r += 1
        }
        return r - l - 1
    }
}