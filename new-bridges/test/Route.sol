// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

struct Call { address to; bytes data; }

// The new owner. Its check stands in for a post-quantum verifier: the holder commits in advance to the hash of a secret
// together with the exact calls, so a copied proof can only run the same calls again, once.
contract PQOwner {
    bytes32 public commitment;
    address immutable deployer = msg.sender;
    function arm(bytes32 c) external { require(msg.sender == deployer && commitment == 0, "armed"); commitment = c; }
    function run(bytes calldata secret, Call[] calldata calls, bytes32 next) external {
        require(keccak256(abi.encode(secret, calls, next)) == commitment, "stand-in PQ check failed");
        commitment = next;
        for (uint256 i; i < calls.length; i++) {
            (bool ok, bytes memory r) = calls[i].to.call(calls[i].data);
            if (!ok) assembly { revert(add(r, 32), mload(r)) }
        }
    }
}

struct Origin { uint32 srcEid; bytes32 sender; uint64 nonce; }
struct VerifyParam { address receiveLib; bytes packetHeader; bytes32 payloadHash; uint64 confirmations; uint256 expiry; bytes signatures; bool commit; }
interface IERC20 { function balanceOf(address) external view returns (uint256); function totalSupply() external view returns (uint256); }
interface IOwnable { function owner() external view returns (address); function transferOwnership(address) external; }
interface IULN { function verify(bytes calldata, bytes32, uint64) external; function commitVerification(bytes calldata, bytes32) external; }
interface IEndpoint { function inboundNonce(address, uint32, bytes32) external view returns (uint64); function lzReceive(Origin calldata, address, bytes32, bytes calldata, bytes calldata) external payable; }

interface Vm {
    function createSelectFork(string calldata, uint256) external returns (uint256);
    function envString(string calldata) external view returns (string memory);
    function prank(address) external;
    function prank(address, address) external;
    function sign(uint256, bytes32) external pure returns (uint8, bytes32, bytes32);
    function addr(uint256) external pure returns (address);
    function signAndAttachDelegation(address, uint256) external;
    function snapshotState() external returns (uint256);
    function revertToState(uint256) external returns (bool);
    function mockCall(address, bytes calldata, bytes calldata) external;
    function deal(address, uint256) external;
    function toString(uint256) external pure returns (string memory);
}

contract Base {
    Vm constant vm = Vm(address(uint160(uint256(keccak256("hevm cheat code")))));
    event log(string);
    event log_named_uint(string, uint256);
    event log_named_address(string, address);
    // OLD stands for the key in use whose private key a quantum attacker recovers; FRESH is the one-time key K.
    uint256 constant OLD = uint256(keccak256("the forgeable key in use"));
    uint256 constant FRESH = uint256(keccak256("fresh one-time key"));
    address constant USER = address(uint160(uint256(keccak256("the rightful recipient"))));
    address constant THIEF = address(uint160(uint256(keccak256("a forger's account"))));
    address constant ANY = address(uint160(uint256(keccak256("any relayer"))));
    IULN constant ULN = IULN(0xc02Ab410f0734EFa3F14628780e6e695156024C2);
    IEndpoint constant EP = IEndpoint(0x1a44076050125825900e736c501f859c50fE728c);

    function eq(address a, address b, string memory w) internal { require(a == b, w); emit log(string.concat("ok: ", w)); }
    function yes(bool c, string memory w) internal { require(c, w); emit log(string.concat("ok: ", w)); }
    // hands the calls to C, as one transaction from any account
    function runData(bytes memory s, Call[] memory c, bytes32 n) internal pure returns (bytes memory) { return abi.encodeCall(PQOwner.run, (s, c, n)); }
    function commit(bytes memory s, Call[] memory c, bytes32 n) internal pure returns (bytes32) { return keccak256(abi.encode(s, c, n)); }

    // sends one transaction and requires it to fail; prints the reason
    function refused(address from, address to, bytes memory data, string memory w) internal {
        vm.prank(from, from);
        (bool ok, bytes memory r) = to.call(data);
        require(!ok, string.concat("NOT refused: ", w));
        string memory why = r.length >= 4 ? hex4(bytes4(r)) : "";
        if (r.length >= 68 && bytes4(r) == 0x08c379a0) {
            bytes memory o = new bytes(r.length - 4);
            for (uint256 i; i < o.length; i++) o[i] = r[i + 4];
            why = abi.decode(o, (string));
        }
        emit log(string.concat("refused: ", w, " (", why, ")"));
    }
    function hex4(bytes4 b) internal pure returns (string memory) {
        bytes memory h = "0123456789abcdef"; bytes memory s = new bytes(10); s[0] = "0"; s[1] = "x";
        for (uint256 i; i < 4; i++) { s[2 + 2 * i] = h[uint8(b[i]) >> 4]; s[3 + 2 * i] = h[uint8(b[i]) & 15]; }
        return string(s);
    }
    function accepted(address from, address to, bytes memory data, string memory w) internal {
        vm.prank(from, from);
        (bool ok, bytes memory r) = to.call(data);
        if (!ok) assembly { revert(add(r, 32), mload(r)) }
        emit log(string.concat("ok: ", w));
    }
    function sig(uint256 pk, bytes32 h) internal pure returns (bytes memory) { (uint8 v, bytes32 r, bytes32 s) = vm.sign(pk, h); return abi.encodePacked(r, s, v); }
    function ethHash(bytes32 h) internal pure returns (bytes32) { return keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", h)); }

    // a LayerZero packet to `app` from its peer on another chain
    struct Pkt { uint32 eid; bytes32 sender; address app; uint64 nonce; bytes32 guid; bytes message; bytes header; bytes32 payloadHash; }
    function packet(uint32 eid, bytes32 sender, address app, bytes memory message, bytes32 guid) internal view returns (Pkt memory p) {
        p.eid = eid; p.sender = sender; p.app = app; p.message = message; p.guid = guid;
        p.nonce = EP.inboundNonce(app, eid, sender) + 1;
        p.header = abi.encodePacked(uint8(1), p.nonce, eid, sender, uint32(30101), bytes32(uint256(uint160(app))));
        p.payloadHash = keccak256(abi.encodePacked(guid, message));
    }
    function commitData(Pkt memory p) internal pure returns (bytes memory) { return abi.encodeCall(IULN.commitVerification, (p.header, p.payloadHash)); }
    function receiveData(Pkt memory p) internal pure returns (bytes memory) { return abi.encodeCall(IEndpoint.lzReceive, (Origin(p.eid, p.sender, p.nonce), p.app, p.guid, p.message, "")); }
}

// a forger's code for K's account: whatever calls K takes over the verifier or names the forger as signer
contract Snatcher {
    event Called();
    fallback() external payable { emit Called(); revert("the forger's code ran"); }
}
