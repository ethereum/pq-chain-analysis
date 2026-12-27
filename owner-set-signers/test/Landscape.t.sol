// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
import "./Route.sol";
interface ILand { function claim(bytes32, address, bytes calldata, uint256, bytes32, uint256, bytes32, bytes32, bytes calldata) external; function setOrderSigner(address) external; function today() external view returns (uint256); function isClaimed(uint256) external view returns (bool); function verifier() external view returns (address); function ORDER_TYPEHASH() external view returns (bytes32); }
interface IEnt { function ownerOf(uint256) external view returns (address); }
// The order signer as a contract (ERC-1271). Its check stands in for a post-quantum signature: a secret bound to one digest.
contract PQOrders {
    bytes32 immutable commitment;
    constructor(bytes32 c) { commitment = c; }
    function isValidSignature(bytes32 digest, bytes calldata secret) external view returns (bytes4) { return keccak256(abi.encode(secret, digest)) == commitment ? bytes4(0x1626ba7e) : bytes4(0xffffffff); }
}
contract LandscapeTest is Base {
    address constant L = 0x786163aDe83bF2bd14d096F6a529AA1853e15ee1; address constant E = 0x813492045B2acE94219ff67744dA02aEa02671cC;
    function digest(bytes32 id, address to, bytes32 binding) internal view returns (bytes32) {
        bytes32 dom = keccak256(abi.encode(keccak256("EIP712Domain(string name,string version,uint256 chainId,address verifyingContract)"), keccak256("Tall Grass (Hidden From View)"), keccak256("1"), uint256(1), L));
        return keccak256(abi.encodePacked("\x19\x01", dom, keccak256(abi.encode(ILand(L).ORDER_TYPEHASH(), id, to, binding))));
    }
    function cl(bytes32 id, address to, bytes memory sg, uint256 n, uint256 day) internal pure returns (bytes memory) { return abi.encodeCall(ILand.claim, (id, to, sg, n, bytes32(uint256(5)), day, bytes32(uint256(6)), bytes32(uint256(7)), "proof")); }
    function test_orders() public {
        vm.createSelectFork(vm.envString("RPC"), 26590000);
        address admin = IOwnable(L).owner(); uint256 day = ILand(L).today(); uint256 n; for (n = 1; ILand(L).isClaimed(n); n++) {}
        // a forged proof passes the fixed verifier: stood in for by a verifier that answers true
        vm.mockCall(ILand(L).verifier(), abi.encodeWithSignature("verify(bytes,bytes32[])"), abi.encode(true));
        bytes32 b = bytes32(uint256(5)); bytes32 id = keccak256("order 1"); bytes32 idT = keccak256("forged order");
        vm.prank(admin); ILand(L).setOrderSigner(vm.addr(OLD));
        uint256 s = vm.snapshotState();
        accepted(THIEF, L, cl(idT, THIEF, sig(OLD, digest(idT, THIEF, b)), n, day), "before the change, a forged order and a forged proof place an entity");
        eq(IEnt(E).ownerOf(n), THIEF, "the thief holds the entity");
        vm.revertToState(s);

        PQOrders q = new PQOrders(keccak256(abi.encode(bytes("s1"), digest(id, USER, b))));
        PQOwner C = new PQOwner(); bytes32 n1 = keccak256("n1");
        vm.prank(admin); IOwnable(L).transferOwnership(address(C));
        Call[] memory h = new Call[](1); h[0] = Call(L, abi.encodeCall(ILand.setOrderSigner, (address(q))));
        C.arm(commit("s0", h, n1));
        accepted(ANY, address(C), runData("s0", h, n1), "the new owner C names a contract as order signer");
        refused(admin, L, abi.encodeCall(ILand.setOrderSigner, (THIEF)), "the old owner setting an order signer");
        refused(THIEF, L, cl(idT, THIEF, sig(OLD, digest(idT, THIEF, b)), n, day), "a forged proof with an order forged with the old key");
        refused(THIEF, L, cl(idT, THIEF, "s1", n, day), "a forged proof with a copied approval of another order");
        accepted(ANY, L, cl(id, USER, "s1", n, day), "the approved order places the entity");
        eq(IEnt(E).ownerOf(n), USER, "the rightful buyer holds the entity");
        refused(THIEF, L, cl(id, USER, "s1", n + 1, day), "the same order a second time");
    }
}
