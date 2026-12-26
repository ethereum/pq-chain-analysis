// SPDX-License-Identifier: MIT
pragma solidity ^0.8.4;
interface Vm { function createSelectFork(string calldata, uint256) external returns (uint256); function envString(string calldata) external returns (string memory); function prank(address) external; function warp(uint256) external; function deal(address, uint256) external; function store(address, bytes32, bytes32) external; function readFile(string calldata) external returns (string memory); function parseBytes(string calldata) external pure returns (bytes memory); }
struct Cmd { uint64 epochId; bytes32 requestId; address recipient; address tokenContract; uint256 amount; bytes signature; }
/// the new owner contract; its own post-quantum check would come first. It runs its calls in one transaction.
contract Seq { function run(address t, bytes[] calldata d) external { for (uint256 i; i < d.length; i++) { (bool ok, bytes memory e) = t.call(d[i]); if (!ok) assembly { revert(add(e, 32), mload(e)) } } } }
/// Can a Gonka bridge's owner shut out its stored BLS keys at will? Every test starts from the chain's state at the block; no time is skipped unless the log says so.
contract Gonka {
    Vm constant vm = Vm(address(uint160(uint256(keccak256("hevm cheat code"))))); event log_named_uint(string k, uint256 v); event log_named_bytes(string k, bytes v); event log_named_string(string k, string v);
    address B; address OWN; address constant ME = address(0xC0FFEE77); address constant USER = address(0xC0FFEE88); uint256 constant KEYS = 7; bytes g2; Seq q; uint64 latest;
    function go(address who, bytes memory x, string memory n) internal returns (bool ok) { bytes memory e; vm.prank(who); (ok, e) = B.call(x); if (ok) emit log_named_string(n, "accepted"); else emit log_named_bytes(string.concat(n, ": refused"), e); }
    function u(string memory f) internal view returns (uint256) { (, bytes memory b) = B.staticcall(abi.encodeWithSignature(f)); return abi.decode(b, (uint256)); }
    function h(Cmd memory c) internal view returns (bytes32) { return keccak256(abi.encodePacked(c.epochId, bytes32(u("GONKA_CHAIN_ID()")), c.requestId, bytes32(u("ETHEREUM_CHAIN_ID()")), keccak256("WITHDRAW_OPERATION"), c.recipient, B, c.tokenContract, c.amount)); }
    // test secret 1: its public key is the group's generator, and its signature is the message's own point
    function pt(bytes32 m) internal view returns (bytes memory o) { bool ok; (ok, o) = address(0x10).staticcall(abi.encodePacked(bytes32(0), m)); require(ok, "map"); }
    function w(uint64 ep, bytes32 id, address to, uint256 amt) internal view returns (bytes memory) { Cmd memory c = Cmd(ep, id, to, B, amt, ""); c.signature = pt(h(c)); return abi.encodeWithSignature("withdraw((uint64,bytes32,address,address,uint256,bytes))", c); }
    function start(address b) internal { vm.createSelectFork(vm.envString("RPC"), 26716000); B = b; g2 = vm.parseBytes(vm.readFile("g2.hex")); q = new Seq(); OWN = address(uint160(u("owner()"))); vm.deal(B, 1 ether); latest = uint64(u("epochMeta()")); emit log_named_uint("latest epoch", latest); emit log_named_uint("state (0 admin control, 1 open)", u("getCurrentState()")); emit log_named_uint("30 days without an epoch have passed", u("isTimeoutReached()")); }
    // stands for a recovered key: puts the test key at a stored epoch
    function know(uint64 ep) internal { bytes32 s = keccak256(abi.encode(uint256(ep), KEYS)); for (uint256 i; i < 8; i++) { bytes32 x; bytes memory g = g2; assembly { x := mload(add(add(g, 32), mul(i, 32))) } vm.store(B, bytes32(uint256(s) + i), x); } }
    function seq(bytes[] memory x, string memory n) internal { try q.run(B, x) { emit log_named_string(n, "done"); } catch (bytes memory e) { emit log_named_bytes(string.concat(n, ": refused"), e); } }
    function open_(address b) internal {
        // 1. the threat: an older epoch's key pays out while the bridge is open
        start(b); know(latest - 1); go(ME, w(latest - 1, "a", ME, 1 ether), "forged withdrawal with the older epoch's key"); emit log_named_uint("attacker's wei", ME.balance);
        // 2. the owner's route from here, in one transaction and with no waiting
        start(b); know(latest - 1); go(OWN, abi.encodeWithSignature("setGroupKey(uint64,bytes)", latest + 1, g2), "owner sets a key while the bridge is open"); go(OWN, abi.encodeWithSignature("transferOwnership(address)", address(q)), "owner hands over");
        bytes[] memory x = new bytes[](4); x[0] = abi.encodeWithSignature("checkAndHandleTimeout()"); x[1] = abi.encodeWithSignature("setGroupKey(uint64,bytes)", latest + 1, g2); x[2] = abi.encodeWithSignature("resetToNormalOperation()"); x[3] = w(latest + 1, "b", USER, 0.4 ether);
        seq(x, "one transaction: close, new key, reopen, pay a user"); emit log_named_uint("user's wei", USER.balance); emit log_named_uint("state after", u("getCurrentState()"));
        go(ME, w(latest - 1, "c", ME, 0.6 ether), "the older epoch's key afterwards");
        // 3. the same, but closed at the end: needs 30 days with the bridge closed
        start(b); know(latest - 1); go(ME, abi.encodeWithSignature("checkAndHandleTimeout()"), "anyone closes the bridge"); go(ME, w(latest - 1, "d", ME, 1 ether), "the older epoch's key while closed"); go(OWN, abi.encodeWithSignature("transferOwnership(address)", address(q)), "owner hands over");
        x = new bytes[](1); x[0] = abi.encodeWithSignature("setGroupKey(uint64,bytes)", latest + 1, g2); seq(x, "new contract sets its key"); vm.warp(block.timestamp + 30 days + 1); emit log_named_string("-- 30 days pass, the bridge stays closed", "");
        x = new bytes[](3); x[0] = abi.encodeWithSignature("resetToNormalOperation()"); x[1] = w(latest + 1, "e", USER, 0.4 ether); x[2] = abi.encodeWithSignature("checkAndHandleTimeout()"); seq(x, "one transaction: reopen, pay a user, close"); emit log_named_uint("user's wei", USER.balance); go(ME, w(latest - 1, "f", ME, 0.6 ether), "the older epoch's key afterwards"); go(ME, w(latest + 1, "g", ME, 0.6 ether), "the new key afterwards");
        // 4. a holder of the latest key moves first
        start(b); know(latest); bytes memory sig = pt(keccak256(abi.encodePacked(latest, bytes32(u("GONKA_CHAIN_ID()")), g2)));
        if (go(ME, abi.encodeWithSignature("submitGroupKey(uint64,bytes,bytes)", latest + 1, g2, sig), "the latest key's holder submits an epoch")) { go(OWN, abi.encodeWithSignature("checkAndHandleTimeout()"), "owner tries to close the bridge now"); go(OWN, abi.encodeWithSignature("setGroupKey(uint64,bytes)", latest + 2, g2), "owner tries to set a key now"); }
    }
    function test_28e80e77() public { open_(0x28E80E7746DEF30dD5549b7e4B224bCaB2271510); }
    function test_f248d5ee() public { open_(0xf248d5Ee819F625C1955A906E8900DBea53C164b); }
    function test_972a7a92() public { open_(0x972a7A92D92796a98801A8818bcF91f1648f2F68); }
    function closed(address b) internal {
        start(b); go(ME, w(1, "a", ME, 1 ether), "a withdrawal with a made-up key"); go(OWN, abi.encodeWithSignature("transferOwnership(address)", address(q)), "owner hands over");
        bytes[] memory x = new bytes[](1); x[0] = abi.encodeWithSignature("setGroupKey(uint64,bytes)", 1, g2); seq(x, "new contract sets its key"); go(ME, w(1, "b", ME, 1 ether), "anyone uses that key while closed"); vm.warp(block.timestamp + 30 days + 1); emit log_named_string("-- 30 days pass, the bridge stays closed", "");
        x = new bytes[](3); x[0] = abi.encodeWithSignature("resetToNormalOperation()"); x[1] = w(1, "c", USER, 0.4 ether); x[2] = abi.encodeWithSignature("checkAndHandleTimeout()"); seq(x, "one transaction: reopen, pay a user, close"); emit log_named_uint("user's wei", USER.balance); go(ME, w(1, "d", ME, 0.6 ether), "that key afterwards");
        // put into service: the owner sets a group key and opens; from then on it is an open bridge
        start(b); go(OWN, abi.encodeWithSignature("setGroupKey(uint64,bytes)", 1, g2), "owner sets the network's first key"); go(OWN, abi.encodeWithSignature("resetToNormalOperation()"), "owner opens"); go(OWN, abi.encodeWithSignature("checkAndHandleTimeout()"), "owner tries to close it again"); go(ME, w(1, "e", ME, 1 ether), "forged withdrawal with that key");
    }
    function test_75c7aa3f() public { closed(0x75c7aa3F81533b870cAbF97d00330F448f0C719A); }
    function test_b4767d8b() public { closed(0xb4767D8b734a8BA2Ca30A22ddB5254A46ebB8781); }
}
