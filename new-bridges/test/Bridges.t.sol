// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
import "./Route.sol";
interface ILock { function release(address, address, uint256, bytes32, bytes calldata, bytes calldata) external; function releaseDigest(address, address, uint256, bytes32) external view returns (bytes32); function setSigners(address, address) external; function transferAdmin(address) external; function acceptAdmin() external; function admin() external view returns (address); function launcher() external view returns (address); function createToken(string calldata, string calldata, string calldata, bytes32) external returns (address); function attester() external view returns (address); function cosigner() external view returns (address); }
interface IPause { function unpause() external; function pause() external; function paused() external view returns (bool); }
interface IRune { function confirmRune(address, uint64, uint32, bytes32, string calldata, bytes[] calldata) external; function confirmEtching(address, uint64, uint32, bytes32, string calldata, bytes[] calldata) external; function mintFromBitcoin(address, address, uint256, bytes32, uint32, bytes[] calldata) external; function redeem(address, uint256, bytes calldata) external payable; function redeemFee() external view returns (uint256); function setGuardian(address, bool) external; function isGuardian(address) external view returns (bool); function threshold() external view returns (uint256); function guardianCount() external view returns (uint256); function launchpad() external view returns (address); function acceptOwnership() external; }
interface IPad { function deployCoin(string calldata, string calldata, string calldata, uint256) external payable returns (address); function launch(string calldata, string calldata, string calldata, uint256) external payable returns (address); function buy(address, uint256, uint256) external payable returns (uint256); function isGraduated(address) external view returns (bool); }

contract LockTest is Base {
    uint256 constant OLD2 = uint256(keccak256("the second forgeable key in use")); uint256 constant FRESH2 = uint256(keccak256("second fresh one-time key"));
    function rel(address b, uint256 k1, uint256 k2, address tok, address to, uint256 amt, bytes32 r) internal view returns (bytes memory) {
        bytes32 d = ILock(b).releaseDigest(tok, to, amt, r); return abi.encodeCall(ILock.release, (tok, to, amt, r, sig(k1, d), sig(k2, d)));
    }
    function run(address b, address tok) internal {
        address admin = ILock(b).admin(); uint256 cap = IERC20(tok).totalSupply() / 100; emit log_named_uint("held by the bridge (whole tokens)", IERC20(tok).balanceOf(b) / 1e6);
        refused(THIEF, b, rel(b, OLD, OLD2, tok, THIEF, cap, "f1"), "a release signed by keys that are not the signers");
        vm.prank(admin); ILock(b).setSigners(vm.addr(OLD), vm.addr(OLD2));
        uint256 s = vm.snapshotState();
        accepted(THIEF, b, rel(b, OLD, OLD2, tok, THIEF, cap, "f1"), "with test keys as the two signers, any account's forged release pays");
        yes(IERC20(tok).balanceOf(THIEF) == cap, "the thief holds one percent of the supply");
        refused(THIEF, b, rel(b, OLD, OLD2, tok, THIEF, 1, "f2"), "a second forged release the same day");
        vm.revertToState(s);
        PQOwner C = new PQOwner(); bytes32 n2 = keccak256("n2");
        address k1 = vm.addr(FRESH); address k2 = vm.addr(FRESH2);
        vm.prank(admin); ILock(b).transferAdmin(address(C));
        Call[] memory h = new Call[](2); h[0] = Call(b, abi.encodeCall(ILock.acceptAdmin, ())); h[1] = Call(b, abi.encodeCall(ILock.setSigners, (address(C), address(uint160(address(C)) + 1))));
        Call[] memory c = new Call[](3);
        c[0] = Call(b, abi.encodeCall(ILock.setSigners, (k1, k2))); c[1] = Call(b, rel(b, FRESH, FRESH2, tok, USER, cap, "g1")); c[2] = h[1];
        bytes32 n1 = commit("s2", c, n2); C.arm(commit("s1", h, n1));
        accepted(ANY, address(C), runData("s1", h, n1), "C becomes the admin and removes both forgeable signers");
        eq(ILock(b).admin(), address(C), "C is the admin");
        refused(admin, b, abi.encodeCall(ILock.setSigners, (THIEF, THIEF)), "the old admin setting the signers");
        refused(THIEF, b, rel(b, OLD, OLD2, tok, THIEF, cap, "f1"), "a release forged with the old keys");
        refused(THIEF, b, rel(b, FRESH, FRESH2, tok, USER, cap, "g1"), "the fresh keys' release before the transaction");
        refused(THIEF, address(C), runData("wrong", c, n2), "the calls without the stand-in proof");
        accepted(ANY, address(C), runData("s2", c, n2), "one transaction: fresh signers, one release, signers removed");
        yes(IERC20(tok).balanceOf(USER) == cap, "the rightful recipient is paid");
        refused(THIEF, b, rel(b, FRESH, FRESH2, tok, THIEF, 1, "f3"), "a release forged with the fresh keys afterwards");
        refused(THIEF, address(C), runData("s2", c, n2), "the same proof a second time");
    }
    function test_8ac0785b() public { vm.createSelectFork(vm.envString("RPC"), 26724900); run(0x8AC0785B2524509700be4FeF6459D816F54A80Fb, 0x47DF8296335186038205a1Fcc312Ab2d80476F58); }
    function test_97d5621b() public {
        vm.createSelectFork(vm.envString("RPC"), 26724900); address b = 0x97D5621b50C8dEb52CD4e188df008951e93d9df1;
        yes(IPause(b).paused(), "the bridge is paused today"); vm.prank(ILock(b).admin()); IPause(b).unpause();
        vm.prank(ILock(b).launcher()); address t = ILock(b).createToken("Coin", "COIN", "uri", keccak256("sol mint")); run(b, t);
    }
}

contract RuneTest is Base {
    bool op; uint256[3] G = [uint256(keccak256("guardian 1")), uint256(keccak256("guardian 2")), uint256(keccak256("x"))];
    function pair(uint256 a, uint256 b) internal pure returns (uint256, uint256) { return vm.addr(a) < vm.addr(b) ? (a, b) : (b, a); }
    function digest(address b, bytes32 h) internal view returns (bytes32) {
        (, bytes memory r) = b.staticcall(abi.encodeWithSignature("eip712Domain()")); (, string memory n, string memory v,,,,) = abi.decode(r, (bytes1, string, string, uint256, address, bytes32, uint256[]));
        return keccak256(abi.encodePacked("\x19\x01", keccak256(abi.encode(keccak256("EIP712Domain(string name,string version,uint256 chainId,address verifyingContract)"), keccak256(bytes(n)), keccak256(bytes(v)), block.chainid, b)), h));
    }
    function two(uint256 a, uint256 b, bytes32 d) internal pure returns (bytes[] memory s) { (a, b) = pair(a, b); s = new bytes[](2); s[0] = sig(a, d); s[1] = sig(b, d); }
    function mintData(address b, uint256 x, uint256 y, address t, address to, uint256 amt, bytes32 tx_) internal view returns (bytes memory) {
        bytes32 d = digest(b, keccak256(abi.encode(keccak256("MintFromBitcoin(address token,address to,uint256 amount,bytes32 btcTxid,uint32 vout)"), t, to, amt, tx_, uint32(0))));
        return abi.encodeCall(IRune.mintFromBitcoin, (t, to, amt, tx_, 0, two(x, y, d)));
    }
    function confData(address b, uint256 x, uint256 y, address t) internal view returns (bytes memory) {
        bytes32 th = op ? keccak256("ConfirmEtching(address token,uint64 blockHeight,uint32 txIndex,bytes32 etchTxid,string name)") : keccak256("ConfirmRune(address token,uint64 blockHeight,uint32 txIndex,bytes32 etchTxid,string name)");
        bytes32 d = digest(b, keccak256(abi.encode(th, t, uint64(900000), uint32(1), keccak256("etch"), keccak256(bytes("NAME")))));
        return op ? abi.encodeCall(IRune.confirmEtching, (t, 900000, 1, keccak256("etch"), "NAME", two(x, y, d))) : abi.encodeCall(IRune.confirmRune, (t, 900000, 1, keccak256("etch"), "NAME", two(x, y, d)));
    }
    function run(address b, address[3] memory old) internal {
        address admin = IOwnable(b).owner(); IPad pad = IPad(IRune(b).launchpad()); uint256 K1 = FRESH; uint256 K2 = uint256(keccak256("second fresh one-time key"));
        // a coin that graduates, by its own launchpad: the state a payout needs, which no coin has reached yet
        vm.deal(ANY, 100 ether); vm.prank(ANY); address t = op ? pad.deployCoin{value: 6 ether}("FORKTESTCOINNAME", "FTC", "", 0) : pad.launch{value: 6 ether}("FORKTESTCOINNAME", "FTC", "", 0);
        yes(pad.isGraduated(t), "a coin launched and bought out on the fork graduates");
        for (uint256 i; i < 3; i++) yes(IRune(b).isGuardian(old[i]), "a guardian in use");
        vm.prank(admin); IRune(b).setGuardian(vm.addr(G[0]), true); vm.prank(admin); IRune(b).setGuardian(vm.addr(G[1]), true);
        accepted(THIEF, b, confData(b, G[0], G[1], t), "two guardian signatures confirm the coin, from any account");
        uint256 amt = 1_000_000e18; bytes memory script = abi.encodePacked(hex"0014", bytes20(uint160(1))); uint256 fee = IRune(b).redeemFee();
        vm.prank(ANY); IRune(b).redeem{value: fee}(t, amt, script);
        uint256 s = vm.snapshotState();
        refused(THIEF, b, mintData(b, K1, K2, t, THIEF, amt, "btc1"), "a mint signed by keys that are not guardians");
        accepted(THIEF, b, mintData(b, G[0], G[1], t, THIEF, amt, "btc1"), "with two test keys as guardians, any account's forged deposit mints");
        yes(IERC20(t).balanceOf(THIEF) == amt, "the thief holds the coins a holder had moved to Bitcoin");
        refused(THIEF, b, mintData(b, G[0], G[1], t, THIEF, 1, "btc2"), "a forged mint above what holders moved out");
        vm.revertToState(s);
        PQOwner C = new PQOwner(); bytes32 n2 = keccak256("n2");
        vm.prank(admin); IOwnable(b).transferOwnership(address(C));
        address p1 = address(C); address p2 = address(uint160(address(C)) + 1);
        Call[] memory h = new Call[](8);
        h[0] = Call(b, abi.encodeCall(IRune.acceptOwnership, ())); h[1] = Call(b, abi.encodeCall(IRune.setGuardian, (p1, true))); h[2] = Call(b, abi.encodeCall(IRune.setGuardian, (p2, true)));
        for (uint256 i; i < 3; i++) h[3 + i] = Call(b, abi.encodeCall(IRune.setGuardian, (old[i], false)));
        h[6] = Call(b, abi.encodeCall(IRune.setGuardian, (vm.addr(G[0]), false))); h[7] = Call(b, abi.encodeCall(IRune.setGuardian, (vm.addr(G[1]), false)));
        Call[] memory c = new Call[](5);
        c[0] = Call(b, abi.encodeCall(IRune.setGuardian, (vm.addr(K1), true))); c[1] = Call(b, abi.encodeCall(IRune.setGuardian, (vm.addr(K2), true)));
        c[2] = Call(b, mintData(b, K1, K2, t, USER, amt, "genuine"));
        c[3] = Call(b, abi.encodeCall(IRune.setGuardian, (vm.addr(K1), false))); c[4] = Call(b, abi.encodeCall(IRune.setGuardian, (vm.addr(K2), false)));
        bytes32 n1 = commit("s2", c, n2); C.arm(commit("s1", h, n1));
        accepted(ANY, address(C), runData("s1", h, n1), "C becomes the owner and removes every forgeable guardian");
        eq(IOwnable(b).owner(), address(C), "C is the owner"); require(IRune(b).guardianCount() == 2 && IRune(b).threshold() == 2, "count");
        refused(admin, b, abi.encodeCall(IRune.setGuardian, (THIEF, true)), "the old owner adding a guardian");
        refused(THIEF, b, mintData(b, G[0], G[1], t, THIEF, amt, "btc1"), "a mint forged with the old keys");
        refused(THIEF, b, mintData(b, K1, K2, t, USER, amt, "genuine"), "the fresh keys' mint before the transaction");
        refused(THIEF, address(C), runData("wrong", c, n2), "the calls without the stand-in proof");
        accepted(ANY, address(C), runData("s2", c, n2), "one transaction: fresh guardians, one mint, guardians removed");
        yes(IERC20(t).balanceOf(USER) == amt, "the rightful recipient is paid");
        refused(THIEF, b, mintData(b, K1, K2, t, THIEF, 1, "btc3"), "a mint forged with the fresh keys afterwards");
        refused(THIEF, address(C), runData("s2", c, n2), "the same proof a second time");
    }
    function test_6fbca6ee() public { vm.createSelectFork(vm.envString("RPC"), 26724900); run(0x6fbCa6ee33FC1009B2b101B0ed2b1E75E510Fe92, [0xE540613758969676562d7f33B81F9179E7300EE7, 0xD64Ec6279960589077b5763B6E31FbB9d3015cf3, 0x3a2f87E808d4DF5cb700E114D7f9F1035f0837Ce]); }
    function test_5cdd25ef() public { op = true; vm.createSelectFork(vm.envString("RPC"), 26724900); run(0x5CDd25EfC258D56bF362713aa55C58265ee64372, [0x33b2CEEc79677A22Ea087a0370F3cd57f81bD169, 0x2313E553B7C7Fc39A37b986E3803E2E0Ef2f49F3, 0x727334Ad84E491f915B63D77bF593616FA9efF73]); }
}

interface IKore { function addSigner(address) external; function removeSigner(address) external; function grantRole(bytes32, address) external; function hasRole(bytes32, address) external view returns (bool); function RELAYER_ROLE() external view returns (bytes32);
    function mintDigest(uint256, uint256, address, address, uint256) external view returns (bytes32); function releaseDigest(uint256, uint256, address, address, uint256) external view returns (bytes32); function pegInDigest(bytes32, uint32, address, uint256) external view returns (bytes32);
    function mintFromLock(uint256, uint256, address, address, uint256, bytes[] calldata) external; function releaseFromBurn(uint256, uint256, address, address, uint256, bytes[] calldata) external; function submitPegIn(bytes32, uint32, address, uint256, bytes[] calldata) external; function wKBTC() external view returns (address); }
contract KoreTest is Base {
    address constant ADMIN = 0xF20C7A7EC13B326736DD34AeB036D4978f17FFc4; uint256 constant OLD2 = uint256(keccak256("the second forgeable key in use"));
    function start(address b) internal { vm.createSelectFork(vm.envString("RPC"), 26724900); vm.prank(ADMIN); IKore(b).addSigner(vm.addr(OLD)); vm.prank(ADMIN); IKore(b).addSigner(vm.addr(OLD2)); }
    function s2(bytes32 d) internal pure returns (bytes[] memory s) { s = new bytes[](2); s[0] = sig(OLD, ethHash(d)); s[1] = sig(OLD2, ethHash(d)); }
    // forged: the same call for the thief; genuine: for the user. RELAYER stands for an account an admin has made a relayer.
    uint256 constant RELAYER = uint256(keccak256("the relayer's own key"));
    function finish(address b, bytes memory genuine, bytes memory forged, function() external view returns (uint256) got) internal {
        refused(THIEF, b, forged, "two forged signatures sent by an account without the relayer role");
        bytes32 r = IKore(b).RELAYER_ROLE(); address rel = vm.addr(RELAYER); vm.prank(ADMIN); IKore(b).grantRole(r, rel);
        uint256 s = vm.snapshotState();
        accepted(rel, b, forged, "a forger who holds the relayer's key as well sends them from its account"); yes(got() > 0, "the thief is paid");
        vm.revertToState(s);
        // the fix: C, with its own check, becomes the admin and the only relayer
        PQOwner C = new PQOwner(); bytes32 n2 = keccak256("n2");
        vm.prank(ADMIN); IKore(b).grantRole(bytes32(0), address(C));
        Call[] memory h = new Call[](3);
        h[0] = Call(b, abi.encodeWithSignature("revokeRole(bytes32,address)", bytes32(0), ADMIN)); h[1] = Call(b, abi.encodeWithSignature("revokeRole(bytes32,address)", r, rel)); h[2] = Call(b, abi.encodeCall(IKore.grantRole, (r, address(C))));
        Call[] memory c = new Call[](1); c[0] = Call(b, genuine);
        bytes32 n1 = commit("s2", c, n2); C.arm(commit("s1", h, n1));
        accepted(ANY, address(C), runData("s1", h, n1), "C becomes the only admin and the only relayer");
        refused(rel, b, forged, "the forged signatures sent from the old relayer's account");
        refused(ADMIN, b, abi.encodeCall(IKore.grantRole, (r, THIEF)), "the old admin naming a relayer");
        Call[] memory bad = new Call[](1); bad[0] = Call(b, forged);
        refused(THIEF, address(C), runData("s2", bad, n2), "the forged signatures sent through C without its approval");
        accepted(ANY, address(C), runData("s2", c, n2), "the payout C approved, on the signers' ordinary signatures");
        yes(got() == 0, "the thief has nothing");
    }
    address tokU; function gotEth() external view returns (uint256) { return THIEF.balance; } function gotTok() external view returns (uint256) { return IERC20(tokU).balanceOf(THIEF); }
    function test_f3bc6fc9_vault() public { address b = 0xF3BC6Fc90a2C1D1Cf2E8c7F255474152c23fa38E; start(b); vm.deal(b, 1 ether);
        finish(b, abi.encodeCall(IKore.releaseFromBurn, (7, 1, address(0), USER, 1 ether, s2(IKore(b).releaseDigest(7, 1, address(0), USER, 1 ether)))), abi.encodeCall(IKore.releaseFromBurn, (7, 2, address(0), THIEF, 1 ether, s2(IKore(b).releaseDigest(7, 2, address(0), THIEF, 1 ether)))), this.gotEth); yes(USER.balance == 1 ether, "the vault paid 1 ETH, put there for the test"); }
    function canMint(address b, address tok) internal { bytes32 r = keccak256("BRIDGE_ROLE"); bool has = IKore(tok).hasRole(r, b); emit log(has ? "the bridge may mint its token today" : "the bridge may NOT mint its token today: the test grants it the role"); if (!has) { vm.prank(ADMIN); IKore(tok).grantRole(r, b); } }
    function test_2e8ec51f_lockmint() public { address b = 0x2E8ec51f3f7b230bC211A06fC51A8be4B0A15A23; start(b); address w = 0x35754624E8E4B50253598b1cBC546288CdA72030; canMint(b, w);
        tokU = w; finish(b, abi.encodeCall(IKore.mintFromLock, (7778, 1, address(0), USER, 1 ether, s2(IKore(b).mintDigest(7778, 1, w, USER, 1 ether)))), abi.encodeCall(IKore.mintFromLock, (7778, 2, address(0), THIEF, 1 ether, s2(IKore(b).mintDigest(7778, 2, w, THIEF, 1 ether)))), this.gotTok); yes(IERC20(w).balanceOf(USER) == 1 ether, "the bridge minted one wrapped coin"); }
    function test_228e764f_btc() public { address b = 0x228e764F4E54C52C67e2F3d45B0675076155437D; start(b); canMint(b, IKore(b).wKBTC()); 
        tokU = IKore(b).wKBTC(); finish(b, abi.encodeCall(IKore.submitPegIn, ("tx", 0, USER, 1e8, s2(IKore(b).pegInDigest("tx", 0, USER, 1e8)))), abi.encodeCall(IKore.submitPegIn, ("tx2", 0, THIEF, 1e8, s2(IKore(b).pegInDigest("tx2", 0, THIEF, 1e8)))), this.gotTok); yes(IERC20(IKore(b).wKBTC()).balanceOf(USER) > 0, "the bridge minted its token"); }
}
