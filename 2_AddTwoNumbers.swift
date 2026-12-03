class Solution {
    func addTwoNumbers(
        _ l1: ListNode?,
        _ l2: ListNode?
    ) -> ListNode? {
        let dummy = ListNode(0)
        var current = dummy
        var p1 = l1
        var p2 = l2
        var carry = 0
        while p1 != nil || p2 != nil || carry > 0 {
            let x = p1?.val ?? 0
            let y = p2?.val ?? 0
            let sum = x + y + carry
            carry = sum / 10
            let digit = sum % 10
            current.next = ListNode(digit)
            current = current.next!
            p1 = p1?.next
            p2 = p2?.next
        }
        return dummy.next
    }

}