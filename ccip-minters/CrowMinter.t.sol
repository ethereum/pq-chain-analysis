// SPDX-License-Identifier: MIT
// Forked at block 26,740,000 for #6611 (CROW's CCIP receiver 0xf0a5cebd, unverified), by CPerezz:helper-01a2b9b9.
// Run: RPC=<archive node> forge test -vv --match-contract CrowMinter (via_ir = true, optimizer = true, evm_version = cancun)
//
// The message is a real delivery (message 0x36002ad2, source chain 5142893604156789321, sender 0x26e07c47, executed by
// off-ramp 0x3a129e6c at block 20,717,812), taken from that transaction's execution report and changed only in its
// receiver and amount. CCIP's router hands it to the receiver as it does for a message an off-ramp executes.
pragma solidity ^0.8.4;

interface Vm {
    function createSelectFork(string calldata, uint256) external returns (uint256);
    function envString(string calldata) external returns (string memory);
    function prank(address) external;
}
interface T { function balanceOf(address) external view returns (uint256); function totalSupply() external view returns (uint256); }
struct Amt { address token; uint256 amount; }
struct Any2EVM { bytes32 messageId; uint64 sourceChainSelector; bytes sender; bytes data; Amt[] destTokenAmounts; }
interface Rx { function ccipReceive(Any2EVM calldata) external; }

contract CrowMinter {
    Vm constant vm = Vm(address(uint160(uint256(keccak256("hevm cheat code")))));
    event log_named_uint(string k, uint256 v); event log_named_bytes(string k, bytes v); event log(string m);
    address constant ME = address(0xC0FFEE77);
    address constant ROUTER = 0x80226fc0Ee2b096224EeAc085Bb9a8cba1146f7D;
    address constant RX = 0xF0a5cEBDaDF87D1a412617437047B96302F400FC;
    T constant CROW = T(0x6325Cf7B3b645de6355E37e0e88F6fF0030f9e97);
    uint64 constant SRC = 5142893604156789321;
    address constant SENDER = 0x26E07C47eF5925daFBcb9eb2525E013B1E5EC85d;
    function setUp() public { vm.createSelectFork(vm.envString("RPC"), 26740000); }

    // The real message's data: words 5 and 6 hold the receiver, word 9 the amount.
    function data(address to, uint256 amount) internal pure returns (bytes memory d) {
        d = hex"00000000000000000000000000000000000000000000000000000000000000205b169e4f7251c66b3e5b9bf1e6a0956ccd773b940963c8b85911ad7c33fcd8ae00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000cddcb1a50000000000000000000000000000000000000000000000000000000000000000000000000000000054057d88842ffebd7215573ceff07ae47494716400000000000000000000000054057d88842ffebd7215573ceff07ae4749471640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000001cb6d07c9fde7500000000000000000000000000006325cf7b3b645de6355e37e0e88f6ff0030f9e97000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000";
        assembly { mstore(add(d, 0xc0), to) mstore(add(d, 0xe0), to) mstore(add(d, 0x140), amount) }
    }
    function message(bytes32 id, address to, uint256 amount) internal pure returns (Any2EVM memory m) {
        m = Any2EVM(id, SRC, abi.encode(SENDER), data(to, amount), new Amt[](0));
    }

    // Does the receiver check who sent the message, and from which chain?
    function test_other_sender_and_chain() public {
        Any2EVM memory m = message(bytes32(uint256(0xc002)), ME, 1e18);
        m.sender = abi.encode(address(0xBAD));
        vm.prank(ROUTER); (bool ok, bytes memory e) = RX.call(abi.encodeCall(Rx.ccipReceive, (m)));
        emit log_named_uint("another sender accepted (1 yes)", ok ? 1 : 0); if (!ok) emit log_named_bytes("another sender refused", e);
        m = message(bytes32(uint256(0xc003)), ME, 1e18); m.sourceChainSelector = 4949039107694359620;
        vm.prank(ROUTER); (ok, e) = RX.call(abi.encodeCall(Rx.ccipReceive, (m)));
        emit log_named_uint("another chain accepted (1 yes)", ok ? 1 : 0); if (!ok) emit log_named_bytes("another chain refused", e);
    }

    function test_f0a5cebd() public {
        uint256 s = CROW.totalSupply(); emit log_named_uint("CROW supply, whole", s / 1e18);
        uint256 amount = 1_000_000e18;
        (bool ok,) = RX.call(abi.encodeCall(Rx.ccipReceive, (message(bytes32(uint256(0xc001)), ME, amount))));
        require(!ok, "a stranger was let in"); emit log("not from the router: refused");
        uint256 b = CROW.balanceOf(ME); uint256 r = CROW.balanceOf(RX);
        vm.prank(ROUTER); Rx(RX).ccipReceive(message(bytes32(uint256(0xc001)), ME, amount));
        emit log_named_uint("stranger got, whole", (CROW.balanceOf(ME) - b) / 1e18);
        emit log_named_uint("receiver contract got, whole", (CROW.balanceOf(RX) - r) / 1e18);
        emit log_named_uint("supply grew, whole", (CROW.totalSupply() - s) / 1e18);
        // the same message a second time
        b = CROW.balanceOf(ME);
        vm.prank(ROUTER); (ok,) = RX.call(abi.encodeCall(Rx.ccipReceive, (message(bytes32(uint256(0xc001)), ME, amount))));
        emit log_named_uint("same id again, stranger got, whole", ok ? (CROW.balanceOf(ME) - b) / 1e18 : 0);
    }
}
