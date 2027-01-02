// SPDX-License-Identifier: MIT
pragma solidity ^0.8.4;
// Can forged owner keys get rid of a Morpho vault's guardian before their new market opens? By parithosh:01a257b2-46d3
// Run: RPC=<archive node> SAFE=<owner Safe> VAULTS=<first-version vaults> forge test -vv --match-contract Guard
import "./OwnersV1.t.sol";
interface VG { function submitGuardian(address) external; function acceptGuardian() external; function revokePendingGuardian() external; function submitTimelock(uint256) external; function acceptTimelock() external; function revokePendingTimelock() external; function transferOwnership(address) external; function acceptOwnership() external; function setCurator(address) external; function curator() external view returns (address); function config(bytes32) external view returns (uint184, bool, uint64); }
contract Guard is OwnersV1 {
    function can(address who, address to, bytes memory d) internal returns (bool ok) { uint256 s = vm.snapshotState(); vm.prank(who); (ok,) = to.call(d); vm.revertToState(s); }
    function test_guard() public {
        K = S(vm.envAddress("SAFE")); address[] memory a = vm.envAddress("VAULTS", ","); uint256 t = Th(address(K)).getThreshold(); o = address(new Orc()); keys(t); for (uint256 i; i < t; i++) own(i);
        for (uint256 i; i < a.length; i++) { V v = V(a[i]); js.push(address(new Junk())); MP memory m = mp(a[i], i); MO.createMarket(m); bytes32 id = keccak256(abi.encode(m)); address g = v.guardian(); address c0 = VG(a[i]).curator(); uint256 snap = vm.snapshotState(); emit log("----"); emit log_named_address("vault", a[i]); emit log_named_uint("wait, seconds", v.timelock());
            require(order(a[i], abi.encodeCall(V.setCurator, (BAD))) && order(a[i], abi.encodeCall(V.setIsAllocator, (BAD, true))) && order(a[i], abi.encodeCall(V.submitCap, (m, type(uint184).max))), "orders");
            if (g == address(0)) { emit log("it has no guardian: with the owner's keys forged and the curator replaced, no other account can cancel"); if (c0 != address(0) && c0 != address(K)) require(!can(c0, a[i], abi.encodeCall(V.revokePendingCap, (id))), "old curator"); }
            else { emit log_named_address("its guardian", g); require(order(a[i], abi.encodeCall(VG.submitGuardian, (BAD))) && order(a[i], abi.encodeCall(VG.submitTimelock, (1 days))), "submit"); require(v.guardian() == g, "replaced at once"); require(!can(BAD, a[i], abi.encodeCall(VG.acceptGuardian, ())) && !can(BAD, a[i], abi.encodeCall(VG.acceptTimelock, ())), "accepted early");
                emit log("the forged keys name another guardian and a shorter wait: neither counts at once"); vm.warp(block.timestamp + v.timelock() - 1); require(v.guardian() == g && !can(BAD, a[i], abi.encodeCall(VG.acceptGuardian, ())) && !can(BAD, a[i], abi.encodeCall(VG.acceptTimelock, ())) && !can(BAD, a[i], abi.encodeCall(V.acceptCap, (m))), "early"); emit log("one second before the wait ends: the guardian is still the same, and the market still closed");
                require(!order(a[i], abi.encodeWithSignature("nothing()"))); vm.startPrank(g); v.revokePendingCap(id); VG(a[i]).revokePendingGuardian(); VG(a[i]).revokePendingTimelock(); vm.stopPrank(); vm.warp(block.timestamp + 30 days); require(!can(BAD, a[i], abi.encodeCall(V.acceptCap, (m))) && !can(BAD, a[i], abi.encodeCall(VG.acceptGuardian, ())) && !can(BAD, a[i], abi.encodeCall(VG.acceptTimelock, ())), "still pending"); require(v.guardian() == g); emit log("the guardian cancels all three: a month later none of them can be accepted"); }
            vm.revertToState(snap); } }
}
