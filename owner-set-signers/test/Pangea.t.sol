// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
import "./Route.sol";
interface IPDVN {
    function verify(VerifyParam calldata) external returns (bool);
    function verifyDigest(address, bytes32, bytes32, uint64, uint256) external view returns (bytes32);
    function setSigners(address[] calldata, uint8) external; function signers() external view returns (address[] memory);
    function admin() external view returns (address); function proposeAdmin(address) external; function acceptAdmin() external;
}
contract PangeaTest is Base {
    uint32 constant EID = 30416;
    // `other` is another verifier the application lists. Its approval is given for it (a prank), for a genuine message and
    // for a forged one alike, so the run shows what this verifier's signer decides.
    struct S { address dvn; address app; address coin; address other; string name; }
    function vdata(uint256 pk, address dvn, Pkt memory p) internal view returns (bytes memory) {
        uint256 exp = block.timestamp + 1 days;
        bytes32 d = IPDVN(dvn).verifyDigest(address(ULN), keccak256(p.header), p.payloadHash, 1000, exp);
        return abi.encodeCall(IPDVN.verify, (VerifyParam(address(ULN), p.header, p.payloadHash, 1000, exp, sig(pk, ethHash(d)), false)));
    }
    function lst(address a) internal pure returns (address[] memory l) { l = new address[](1); l[0] = a; }
    function set(address a) internal pure returns (bytes memory) { return abi.encodeCall(IPDVN.setSigners, (lst(a), 1)); }
    function run(S memory x, function(address, bytes32) internal view returns (Pkt memory) mk) internal {
        address dvn = x.dvn; address admin = IPDVN(dvn).admin(); address K = vm.addr(FRESH);
        uint256 s = vm.snapshotState();
        vm.prank(admin); IPDVN(dvn).setSigners(lst(vm.addr(OLD)), 1);
        Pkt memory f = mk(THIEF, keccak256("forged"));
        accepted(x.other, address(ULN), abi.encodeCall(IULN.verify, (f.header, f.payloadHash, 1000)), "the other verifier's approval is given");
        refused(THIEF, address(ULN), commitData(f), "that approval alone");
        accepted(THIEF, dvn, vdata(OLD, dvn, f), "before the change, this verifier passes a message forged with its key");
        accepted(THIEF, address(ULN), commitData(f), "the forged message is committed");
        accepted(THIEF, address(EP), receiveData(f), "the forged message is delivered");
        yes(IERC20(x.coin).balanceOf(THIEF) > 0, "a thief holds minted coins");
        emit log_named_uint("  coins minted to the thief", IERC20(x.coin).balanceOf(THIEF) / 1e9);
        vm.revertToState(s);

        vm.prank(admin); IPDVN(dvn).setSigners(lst(vm.addr(OLD)), 1);
        PQOwner C = new PQOwner(); bytes32 n2 = keccak256("n2");
        vm.prank(admin); IPDVN(dvn).proposeAdmin(address(C));
        Pkt memory p = mk(USER, keccak256("genuine"));
        accepted(x.other, address(ULN), abi.encodeCall(IULN.verify, (p.header, p.payloadHash, 1000)), "the other verifier's approval of the genuine message is given");
        Call[] memory h = new Call[](2);
        h[0] = Call(dvn, abi.encodeCall(IPDVN.acceptAdmin, ()));
        h[1] = Call(dvn, set(address(C)));
        Call[] memory c = new Call[](5);
        c[0] = Call(dvn, set(K));
        c[1] = Call(dvn, vdata(FRESH, dvn, p));
        c[2] = Call(dvn, set(address(C)));
        c[3] = Call(address(ULN), commitData(p));
        c[4] = Call(address(EP), receiveData(p));
        bytes32 n1 = commit("s2", c, n2);
        C.arm(commit("s1", h, n1));
        accepted(ANY, address(C), runData("s1", h, n1), "C becomes the admin and removes the forgeable signer");
        eq(IPDVN(dvn).admin(), address(C), "C is the admin");
        refused(admin, dvn, set(THIEF), "the old admin setting a signer");
        refused(THIEF, dvn, vdata(OLD, dvn, f), "a message forged with the old key");
        refused(THIEF, dvn, vdata(FRESH, dvn, p), "K's signature before the transaction");
        refused(THIEF, address(C), runData("wrong", c, n2), "the calls without the stand-in proof");
        Call[] memory bad = new Call[](1); bad[0] = Call(dvn, set(THIEF));
        refused(THIEF, address(C), runData("s2", bad, n2), "a copied proof with other calls");
        // a forger who recovers K while the transaction is pending swaps the code of K's account first
        vm.signAndAttachDelegation(address(new Snatcher()), FRESH);
        accepted(THIEF, THIEF, "", "a forger with K's key points K's account at his own code");
        yes(K.code.length == 23, "K's account runs the forger's code");
        accepted(ANY, address(C), runData("s2", c, n2), "one transaction: K becomes signer, passes the message, is removed; the message is delivered");
        yes(IERC20(x.coin).balanceOf(USER) > 0, "the rightful recipient holds the coins");
        eq(IPDVN(dvn).admin(), address(C), "C is still the admin");
        eq(IPDVN(dvn).signers()[0], address(C), "the only signer slot names C, which has no key");
        Pkt memory g = mk(THIEF, keccak256("forged later"));
        accepted(x.other, address(ULN), abi.encodeCall(IULN.verify, (g.header, g.payloadHash, 1000)), "the other verifier approves a forged message");
        refused(THIEF, dvn, vdata(FRESH, dvn, g), "the same message forged with K's exposed key");
        refused(THIEF, dvn, vdata(OLD, dvn, g), "the same message forged with the old key");
        refused(THIEF, address(ULN), commitData(g), "committing it on the other verifier's approval alone");
        refused(THIEF, address(C), runData("s2", c, n2), "the same proof a second time");
    }
    function self(address a) internal pure returns (bytes32) { return bytes32(uint256(uint160(a))); }
    address constant LZ = 0x589dEDbD617e0CBcB916A9223F4d1300c294236b;
    address constant TWIN = 0xa59BA433ac34D2927232918Ef5B2eaAfcF130BA5;
    address constant A1 = 0x2D6333E483098CB8858D85EEC03F891ccBeFF486; address constant COIN1 = 0x813d705A97a8600cE28651E119EF57338181b6Ea;
    address constant GROYPER = 0x77C695dDcf01e5b00d66e928d9288673AC93e6EA;
    address constant MIGRATE = 0x35eb5b01165A2bc3Cc9e4cF97033bdED7D0B36Ea;
    function mBridge(address to, bytes32 g) internal view returns (Pkt memory) {
        return packet(EID, self(A1), A1, abi.encodePacked(hex"050001000000123700000001d873fff5a930f3f04da3fa92f601402f01861820764b6484754e9d3fb9e9041b", self(to), hex"7777777777777777777777777777777777777777777777777777777777777777000000e8d4a51000", new bytes(168 - 116)), g);
    }
    function mOft(address app, address from, address to, bytes32 g) internal view returns (Pkt memory) { return packet(EID, self(from), app, abi.encodePacked(self(to), uint64(1e12)), g); }
    function mGroyper(address to, bytes32 g) internal view returns (Pkt memory) { return mOft(GROYPER, peer(GROYPER), to, g); }
    function mMigrate(address to, bytes32 g) internal view returns (Pkt memory) { return mOft(MIGRATE, peer(MIGRATE), to, g); }
    function peer(address app) internal view returns (address) { (, bytes memory r) = app.staticcall(abi.encodeWithSignature("peers(uint32)", EID)); return address(uint160(uint256(abi.decode(r, (bytes32))))); }
    function test_pangeaV3_bridge() public { vm.createSelectFork(vm.envString("RPC"), 26700000); run(S(0x6a9f3126C0EA3EEB9cBE53205175c9673Da6565f, A1, COIN1, LZ, "bridge"), mBridge); }
    function test_pangeaV3_token() public { vm.createSelectFork(vm.envString("RPC"), 26700000); run(S(0x6a9f3126C0EA3EEB9cBE53205175c9673Da6565f, GROYPER, GROYPER, LZ, "token"), mGroyper); }
    function test_pangea_token() public { vm.createSelectFork(vm.envString("RPC"), 26700000); run(S(0x5FA03555f186e53a644405817E1BeAC894Bd6562, MIGRATE, MIGRATE, TWIN, "token"), mMigrate); }
}
