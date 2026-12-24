import F5.Tree.Part0
import F5.Tree.Part1
import F5.Tree.Part2
import F5.Tree.Part3
import F5.Tree.Part4
import F5.Tree.Part5
import F5.Tree.Part6
import F5.Tree.Part7
import F5.Tree.Part8
import F5.Tree.Part9
import F5.Tree.Part10
import F5.Tree.Part11
import F5.Tree.Part12
import F5.Tree.Part13
import F5.Tree.Part14
import F5.Tree.Part15
namespace F5
/-- The whole tree. -/
def tree : T :=
  .node 0 1
    (.node 2 3 Part0.t Part1.t Part2.t Part3.t)
    (.node 2 3 Part4.t Part5.t Part6.t Part7.t)
    (.node 2 3 Part8.t Part9.t Part10.t Part11.t)
    (.node 2 3 Part12.t Part13.t Part14.t Part15.t)

theorem tree_ok : tree.check [] = true := by
  simp only [tree, T.check, code]
  simp [Part0.ok, Part1.ok, Part2.ok, Part3.ok, Part4.ok, Part5.ok, Part6.ok, Part7.ok, Part8.ok, Part9.ok, Part10.ok, Part11.ok, Part12.ok, Part13.ok, Part14.ok, Part15.ok]
#print axioms tree_ok
end F5
