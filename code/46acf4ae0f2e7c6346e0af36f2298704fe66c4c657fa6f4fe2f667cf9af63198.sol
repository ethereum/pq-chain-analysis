// Decompiled with heimdall 0.9.2.
// One address that runs this code: 0x761d31cf77100fbaa6b5da6a2fe39e2d8f6c6b15
// Runtime code read at Ethereum mainnet block 26,660,000.
// SPDX-License-Identifier: MIT
pragma solidity >=0.8.0;

/// @title            Decompiled Contract
/// @author           Jonathan Becker <jonathan@jbecker.dev>
/// @custom:version   heimdall-rs v0.9.2
///
/// @notice           This contract was decompiled using the heimdall-rs decompiler.
///                     It was generated directly by tracing the EVM opcodes from this contract.
///                     As a result, it may not compile or even be valid solidity code.
///                     Despite this, it should be obvious what each function does. Overall
///                     logic should have been preserved throughout decompiling.
///
/// @custom:github    You can find the open-source decompiler here:
///                       https://heimdall.rs

contract DecompiledContract {
    uint256 public constant wormholeCoreBridge = 873203266385920236502535739307761665026134648971;
    uint256 public constant wormholeTokenBridge = 358987215665590701755242407191284303771030496645;
    
    mapping(bytes32 => bytes32) storage_map_f;
    bytes32 store_a;
    bytes32 store_c;
    bytes32 store_b;
    address public authority;
    uint256 public relayerFee;
    
    event Event_7b2e0c56();
    
    /// @custom:selector    0xc5f55c06
    /// @custom:signature   Unresolved_c5f55c06(uint64 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_c5f55c06(uint64 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(arg0 == (uint64(arg0)));
        require(address(0x3ee18b2214aff97000d974cf647e7c347e8fa585).code.length);
        (bool success, bytes memory ret0) = address(0x3ee18b2214aff97000d974cf647e7c347e8fa585).WETH(); // staticcall
        var_a = var_a + (uint248(ret0.length + 0x1f));
        require(!(((var_a + ret0.length) - var_a) < 0x20), "Not enough gas token sent to cover relayerFee");
        require(var_a.length == (address(var_a.length)), "Not enough gas token sent to cover relayerFee");
        var_a = 0x40 + var_a;
        require(0, "Not enough gas token sent to cover relayerFee");
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, "Not enough gas token sent to cover relayerFee");
        var_a = 0x40 + var_a;
        require(0, "Not enough gas token sent to cover relayerFee");
        var_a = 0x40 + var_a;
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, "Not enough gas token sent to cover relayerFee");
        var_a = 0x40 + var_a;
        require(0, "Not enough gas token sent to cover relayerFee");
        var_a = 0x40 + var_a;
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, "Not enough gas token sent to cover relayerFee");
        var_a = var_a + 0x80;
        require(!(0 < var_ai), "Not enough gas token sent to cover relayerFee");
        require(!(0 > var_ai), "Not enough gas token sent to cover relayerFee");
        var_a = 0x2a + (var_ai + (0x20 + var_a));
        var_a = 0x40 + var_a;
        require(var_a.length, "Not enough gas token sent to cover relayerFee");
        var_a = 0x0100 + var_a;
        require(!(uint64(store_a) > 0xfffffffffffffffe), "Not enough gas token sent to cover relayerFee");
        store_a = (uint64(0x01 + (store_a)) * 0x01) | (uint192(store_a));
        require(msg.value > relayerFee, "Not enough gas token sent to cover relayerFee");
        var_a = 0x40 + var_a;
        if (0) {
        }
    }
    
    /// @custom:selector    0xcb057f50
    /// @custom:signature   Unresolved_cb057f50(uint256 arg0, uint16 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint16", "bytes2", "int16"]
    function Unresolved_cb057f50(uint256 arg0, uint16 arg1) public pure {
        require(!((var_a + 0x40) < var_a) | ((var_a + 0x40) > 0xffffffffffffffff));
        require(arg1 == (uint16(arg1)));
    }
    
    /// @custom:selector    0x299990ee
    /// @custom:signature   Unresolved_299990ee(uint256 arg0, uint16 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint16", "bytes2", "int16"]
    function Unresolved_299990ee(uint256 arg0, uint16 arg1) public pure {
        require(!((var_a + 0x40) < var_a) | ((var_a + 0x40) > 0xffffffffffffffff));
        uint256 var_a = var_a + 0x40;
        require(arg1 == (uint16(arg1)));
        require(!0 < var_f);
        require(!0 > var_f);
    }
    
    /// @custom:selector    0x8da92a5d
    /// @custom:signature   Unresolved_8da92a5d(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8da92a5d(uint256 arg0, address arg1) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_c = var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f));
        require(!0 < (arg0));
        require((arg0 + 0x20) == (address(arg0 + 0x20)));
        require(!0 < var_e);
        require(!0 > var_e);
        require(!0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
    }
    
    /// @custom:selector    0xf1d0bfc7
    /// @custom:signature   Unresolved_f1d0bfc7(uint256 arg0, uint16 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint16", "bytes2", "int16"]
    function Unresolved_f1d0bfc7(uint256 arg0, uint16 arg1) public pure {
        require(!((var_a + 0x40) < var_a) | ((var_a + 0x40) > 0xffffffffffffffff));
        require(arg1 == (uint16(arg1)));
    }
    
    /// @custom:selector    0x070a2b63
    /// @custom:signature   reverse16(uint16 arg0) public pure returns (bool)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function reverse16(uint16 arg0) public pure returns (bool) {
        require(arg0 == (uint16(arg0)));
        return uint16(bytes1(arg0 >> 0x08) | (arg0 << 0x08));
    }
    
    /// @custom:selector    0xb1f850c2
    /// @custom:signature   Unresolved_b1f850c2(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b1f850c2(uint256 arg0) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f));
        var_g = 0x20;
        require(!0 > var_c.length);
        require(address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).code.length);
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).Unresolved_c0fd8bde(var_g); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x60);
        require(!var_c.length > 0xffffffffffffffff);
        require(!((var_c + ret0.length) - (var_c + var_c.length)) < 0x0160);
        require(!((var_c + 0x0160) < var_c) | ((var_c + 0x0160) > 0xffffffffffffffff));
        require(var_j == (bytes1(var_j)));
        require(var_l == (uint32(var_l)));
    }
    
    /// @custom:selector    0xbd340bcc
    /// @custom:signature   Unresolved_bd340bcc(uint256 arg0, uint16 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint16", "bytes2", "int16"]
    function Unresolved_bd340bcc(uint256 arg0, uint16 arg1) public pure {
        require(!((var_a + 0x40) < var_a) | ((var_a + 0x40) > 0xffffffffffffffff));
        require(arg1 == (uint16(arg1)));
    }
    
    /// @custom:selector    0x84bac44c
    /// @custom:signature   Unresolved_84bac44c(uint256 arg0, uint64 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_84bac44c(uint256 arg0, uint64 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!((var_a + 0x0100) < var_a) | ((var_a + 0x0100) > 0xffffffffffffffff));
        uint256 var_a = var_a + 0x0100;
        require((arg0 + 0x20) == (uint64(arg0 + 0x20)));
        require(!(arg0 + 0x60) > 0xffffffffffffffff);
        require(!(arg0 + (arg0 + 0x60)) > 0xffffffffffffffff);
        require(!((var_a + (uint248((0x20 + (arg0 + (arg0 + 0x60) << 0x05)) + 0x1f))) < var_a) | ((var_a + (uint248((0x20 + (arg0 + (arg0 + 0x60) << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        var_a = var_a + (uint248((0x20 + (arg0 + (arg0 + 0x60) << 0x05)) + 0x1f));
        require(!0 < (arg0 + (arg0 + 0x60)));
        require(!((var_a + 0x40) < var_a) | ((var_a + 0x40) > 0xffffffffffffffff));
        var_a = var_a + 0x40;
        require(((arg0 + (arg0 + 0x60) + 0x20) + 0x20) == (uint16((arg0 + (arg0 + 0x60) + 0x20) + 0x20)));
        require(!(arg0 + 0x80) > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x39976a14
    /// @custom:signature   encodeBytesArray(bytes32[] arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function encodeBytesArray(bytes32[] arg0) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_c = var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f));
        require(!0 < (arg0));
        require(!0 < var_e);
        require(!0 > var_e);
        require(!0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
    }
    
    /// @custom:selector    0xb0ef6605
    /// @custom:signature   Unresolved_b0ef6605(uint256 arg0, uint16 arg1, uint64 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint16", "bytes2", "int16"]
    /// @param              arg2 ["uint64", "bytes8", "int64"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_b0ef6605(uint256 arg0, uint16 arg1, uint64 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require(!((var_a + 0x40) < var_a) | ((var_a + 0x40) > 0xffffffffffffffff));
        require(arg1 == (uint16(arg1)));
        require(arg2 == (uint64(arg2)));
        require(address(0x3ee18b2214aff97000d974cf647e7c347e8fa585).code.length);
        (bool success, bytes memory ret0) = address(0x3ee18b2214aff97000d974cf647e7c347e8fa585).WETH(); // staticcall
        var_a = var_a + (uint248(ret0.length + 0x1f));
        require(!(((var_a + ret0.length) - var_a) < 0x20), "Not enough gas token sent to cover relayerFee");
        require(var_a.length == (address(var_a.length)), "Not enough gas token sent to cover relayerFee");
        var_a = 0x40 + var_a;
        require(0, "Not enough gas token sent to cover relayerFee");
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, "Not enough gas token sent to cover relayerFee");
        var_a = 0x40 + var_a;
        require(0, "Not enough gas token sent to cover relayerFee");
        var_a = 0x40 + var_a;
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, "Not enough gas token sent to cover relayerFee");
        var_a = 0x40 + var_a;
        require(0, "Not enough gas token sent to cover relayerFee");
        var_a = 0x40 + var_a;
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, "Not enough gas token sent to cover relayerFee");
        var_a = var_a + 0x80;
        require(!(0 < var_am), "Not enough gas token sent to cover relayerFee");
        require(!(0 > var_am), "Not enough gas token sent to cover relayerFee");
        var_a = 0x0b + (var_am + (0x20 + var_a));
        var_a = var_a + 0x0100;
        require(!(uint64(store_a) > 0xfffffffffffffffe), "Not enough gas token sent to cover relayerFee");
        store_a = (uint64(0x01 + (store_a)) * 0x01) | (uint192(store_a));
        require(msg.value > relayerFee, "Not enough gas token sent to cover relayerFee");
        var_a = 0x40 + var_a;
        if (0) {
        }
    }
    
    /// @custom:selector    0xbc2d48d6
    /// @custom:signature   Unresolved_bc2d48d6(uint256 arg0, uint16 arg1, uint64 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint16", "bytes2", "int16"]
    /// @param              arg2 ["uint64", "bytes8", "int64"]
    function Unresolved_bc2d48d6(uint256 arg0, uint16 arg1, uint64 arg2) public pure {
        require(!((var_a + 0x40) < var_a) | ((var_a + 0x40) > 0xffffffffffffffff));
        require(arg1 == (uint16(arg1)));
        require(arg2 == (uint64(arg2)));
    }
    
    /// @custom:selector    0xd113b95c
    /// @custom:signature   sweepFees() public
    function sweepFees() public {
        require(msg.sender == (address(authority)), "only authority can sweep fees");
        emit Event_7b2e0c56(0x60, address(authority), address(this).balance, 0x0d, 0x5377656570696e67206665657300000000000000000000000000000000000000);
        (bool success, bytes memory ret0) = address(authority).transfer(address(this).balance);
        require(ret0.length == 0, "Failed to send Ether to authority");
    }
    
    /// @custom:selector    0x8578939a
    /// @custom:signature   Unresolved_8578939a(address arg0, uint256 arg1, uint256 arg2, uint64 arg3) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint64", "bytes8", "int64"]
    function Unresolved_8578939a(address arg0, uint256 arg1, uint256 arg2, uint64 arg3) public view {
        require(arg0 == (address(arg0)));
        require(arg3 == (uint64(arg3)));
        require(0);
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        var_b = var_b + 0x20;
        var_d = 0x01;
        require(!0 < var_e);
        require(!0 > var_e);
        var_b = var_d + (var_e + (0x20 + var_b));
        var_b = 0x0100 + var_b;
        require(!0 < var_e);
        require(!0 > var_e);
        var_b = 0x04 + (var_e + (0x20 + var_b));
        require(!0 < (var_u));
        require(0 < (var_u));
        require(!0 < var_e);
        require(!0 > var_e);
    }
    
    /// @custom:selector    0xef0745fd
    /// @custom:signature   reverse32(uint32 arg0) public pure returns (uint16)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function reverse32(uint32 arg0) public pure returns (uint16) {
        require(arg0 == (uint32(arg0)));
        return uint32((uint16(arg0 << 0x08) | (uint16(arg0 >> 0x08)) << 0x10) | (uint16(arg0 << 0x08) | (uint16(arg0 >> 0x08)) >> 0x10));
    }
    
    /// @custom:selector    0x1b3f003f
    /// @custom:signature   reverse64(uint64 arg0) public pure returns (uint32)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function reverse64(uint64 arg0) public pure returns (uint32) {
        require(arg0 == (uint64(arg0)));
        return uint64(uint32((uint16(arg0 >> 0x08) | (uint16(arg0 << 0x08)) >> 0x10) | (uint16(arg0 >> 0x08) | (uint16(arg0 << 0x08)) << 0x10) >> 0x20) | ((uint16(arg0 >> 0x08) | (uint16(arg0 << 0x08)) >> 0x10) | (uint16(arg0 >> 0x08) | (uint16(arg0 << 0x08)) << 0x10) << 0x20));
    }
    
    /// @custom:selector    0xe8326573
    /// @custom:signature   completedTokenTransfers(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function completedTokenTransfers(bytes32 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_f[var_b]));
    }
    
    /// @custom:selector    0x69d5d72c
    /// @custom:signature   Unresolved_69d5d72c(uint256 arg0, uint256 arg1, uint16 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint16", "bytes2", "int16"]
    function Unresolved_69d5d72c(uint256 arg0, uint256 arg1, uint16 arg2) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_c = var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f));
        require(!0 < (arg0));
        require(!((var_c + 0x40) < var_c) | ((var_c + 0x40) > 0xffffffffffffffff));
        var_c = var_c + 0x40;
        require(((arg0 + 0x20) + 0x20) == (uint16((arg0 + 0x20) + 0x20)));
        require(!0 < var_f);
        require(!0 > var_f);
        var_c = 0x04 + (var_f + (0x20 + var_c));
        require(!0 < var_f);
        require(!0 > var_f);
    }
    
    /// @custom:selector    0x382b31da
    /// @custom:signature   Unresolved_382b31da(uint256 arg0, address arg1) public pure returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_382b31da(uint256 arg0, address arg1) public pure returns (bytes memory) {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_c = var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f));
        require(!0 < (arg0));
        require((arg0 + 0x20) == (address(arg0 + 0x20)));
        require(!var_c.length > 0xffffffffffffffff);
        var_c = var_c + (0x20 + (0x20 * var_c.length));
        require(!var_c.length);
        var_f = msg.data[4:4];
        require(!0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        return abi.encodePacked(0x20, var_c.length);
    }
    
    /// @custom:selector    0x83302a6f
    /// @custom:signature   setRelayerFee(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setRelayerFee(uint256 arg0) public {
        require(msg.sender == (address(authority)), "only authority can set relayer fee");
        relayerFee = arg0;
    }
}