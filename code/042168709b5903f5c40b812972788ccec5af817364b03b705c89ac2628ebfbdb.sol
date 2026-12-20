// Decompiled with heimdall 0.9.2.
// One address that runs this code: 0xacce9a55f79cda14027e37ab4aa8686c32c05938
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
    uint256 public constant transportEndpoint = 873203266385920236502535739307761665026134648971;
    uint256 public constant consistencyLevel = 15;
    uint256 public constant unresolved_5abbcaa4 = 698177299350102747965714772981379336477866902743;
    uint256 public constant wormholeCore = 873203266385920236502535739307761665026134648971;
    uint256 public constant ARBITRUM_WORMHOLE_CORE = 947381030797396988984195396752651760630832548422;
    uint256 public constant unresolved_9e1f509d = 873203266385920236502535739307761665026134648971;
    uint256 public constant BASE_WORMHOLE_CORE = 1088939010086354677922023479584933288901494016710;
    uint256 public constant WITHDRAWAL_ACTION = 1;
    uint256 public constant localDayChainId = 1;
    uint256 public constant MESSAGE_DOMAIN = 107634589943798813719955768130901362816664486178054237818832221932122641977884;
    uint256 public constant MESSAGE_VERSION = 1;
    
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_b;
    
    error VaaAlreadyConsumed();
    
    /// @custom:selector    0x3e0b41b2
    /// @custom:signature   consumedVaas(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function consumedVaas(bytes32 arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0xc683d80e
    /// @custom:signature   Unresolved_c683d80e(uint256 arg0, uint256 arg1, address arg2, uint32 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint32 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14, uint256 arg15, uint256 arg16, uint64 arg17, uint64 arg18, uint256 arg19, uint256 arg20) public pure returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint32", "bytes4", "int32"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint32", "bytes4", "int32"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["uint256", "bytes32", "int256"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    /// @param              arg15 ["uint256", "bytes32", "int256"]
    /// @param              arg16 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint64", "bytes8", "int64"]
    /// @param              arg18 ["uint64", "bytes8", "int64"]
    /// @param              arg19 ["uint256", "bytes32", "int256"]
    /// @param              arg20 ["uint256", "bytes32", "int256"]
    function Unresolved_c683d80e(uint256 arg0, uint256 arg1, address arg2, uint32 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint32 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14, uint256 arg15, uint256 arg16, uint64 arg17, uint64 arg18, uint256 arg19, uint256 arg20) public pure returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x02a0);
        require(arg2 - (address(arg2)));
        require(arg3 - (uint32(arg3)));
        require(arg9 - (uint32(arg9)));
        require(arg17 - (uint64(arg17)));
        require(arg18 - (uint64(arg18)));
        require(arg20 - arg20);
        require(((var_z + 0x0320) > 0xffffffffffffffff) | ((var_z + 0x0320) < var_z));
        uint256 var_z = var_z + 0x0320;
        return abi.encodePacked(0x20, var_z.length);
    }
    
    /// @custom:selector    0x24da12ae
    /// @custom:signature   peerEmitters(uint32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function peerEmitters(uint32 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint32(arg0)));
        uint32 var_a = uint32(arg0);
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0xcd24eea5
    /// @custom:signature   peerExecutors(uint32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function peerExecutors(uint32 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint32(arg0)));
        uint32 var_a = uint32(arg0);
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0x4b2c77fe
    /// @custom:signature   Unresolved_4b2c77fe(uint256 arg0, uint256 arg1, address arg2, uint32 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint32 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14, uint256 arg15, uint256 arg16, uint64 arg17, uint64 arg18, uint256 arg19, uint256 arg20, uint256 arg21) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint32", "bytes4", "int32"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint32", "bytes4", "int32"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["uint256", "bytes32", "int256"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    /// @param              arg15 ["uint256", "bytes32", "int256"]
    /// @param              arg16 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint64", "bytes8", "int64"]
    /// @param              arg18 ["uint64", "bytes8", "int64"]
    /// @param              arg19 ["uint256", "bytes32", "int256"]
    /// @param              arg20 ["uint256", "bytes32", "int256"]
    /// @param              arg21 ["uint256", "bytes32", "int256"]
    function Unresolved_4b2c77fe(uint256 arg0, uint256 arg1, address arg2, uint32 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint32 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14, uint256 arg15, uint256 arg16, uint64 arg17, uint64 arg18, uint256 arg19, uint256 arg20, uint256 arg21) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x02c0);
        require(0x02a0 > (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length));
        require(arg21 > 0xffffffffffffffff);
        require(!(arg21 + 0x23) < msg.data.length);
        require(arg21 > 0xffffffffffffffff);
        require(((arg21 + (arg21)) + 0x24) > msg.data.length);
        require(arg0);
        require(arg1);
        require(arg2 - (address(arg2)));
        require(address(arg2));
        require(arg3 - (uint32(arg3)));
        require(uint32(arg3));
        require(arg4);
        require(arg5);
        require(arg6);
        require(arg7);
        require(arg8);
        require(arg11);
        require(arg12);
        require(arg13);
        require(arg20 - arg20);
        require(!arg20, CustomError_271a26f1());
        require(!arg14, CustomError_271a26f1());
        require(!arg14, CustomError_271a26f1());
        require(arg14, CustomError_271a26f1());
        require(arg9 - (uint32(arg9)));
        require(0x01 == (uint32(arg9)), CustomError_ac6b05f5());
        require(!(arg10 == msg.sender), CustomError_ac6b05f5());
        var_b = 0x20;
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).Unresolved_c0fd8bde(var_b); // staticcall
        require(!0);
        require(arg3 - (uint32(arg3)));
        require(arg3 - (uint32(arg3)));
        require(arg3 - (uint32(arg3)));
        var_f = uint32(arg3);
        require(!(!uint16(storage_map_b[var_f])), CustomError_96898820());
        require(storage_map_b[var_f], CustomError_96898820());
        require(!(!(uint16(var_h)) == (uint16(storage_map_b[var_f]))), CustomError_96898820());
        require(!(!(uint16(var_h)) == (uint16(storage_map_b[var_f]))), CustomError_96898820());
        require(!(uint16(var_h) == (uint16(storage_map_b[var_f]))), CustomError_96898820());
        require(arg2 - (address(arg2)));
        address var_n = address(arg2);
        require(arg3 - (uint32(arg3)));
        require(arg9 - (uint32(arg9)));
        require(arg17 - (uint64(arg17)));
        require(arg18 - (uint64(arg18)));
        require(arg20 - arg20);
        var_a = 0x0300;
        require(((var_ag + 0x0320) > 0xffffffffffffffff) | ((var_ag + 0x0320) < var_ag), CustomError_18a97250());
        uint256 var_ag = var_ag + 0x0320;
        require(keccak256(var_ai) - (keccak256(var_aj)), CustomError_18a97250());
        require(!var_n, CustomError_18a97250());
        var_f = var_n;
        require(bytes1(storage_map_b[var_f]), CustomError_18a97250());
        var_f = arg0;
        require(bytes1(storage_map_b[var_f]), CustomError_60b4c01e());
        require(!(!storage_map_b[var_f] == var_a), CustomError_96898820());
        require(!(storage_map_b[var_f] == var_a), CustomError_96898820());
        if (storage_map_b[var_f]) {
        }
        require(0 < var_f, CustomError_8ee2e336());
        require(((var_ag + (uint248(ret0.length + 0x1f))) > 0xffffffffffffffff) | ((var_ag + (uint248(ret0.length + 0x1f))) < var_ag));
        var_ag = var_ag + (uint248(ret0.length + 0x1f));
        require(((var_ag + ret0.length) - var_ag) < 0x60);
        require(var_ag.length > 0xffffffffffffffff);
        require((var_ag + ret0.length) - (var_ag + var_ag.length) < 0x0160);
        require(((var_ag + 0x0160) > 0xffffffffffffffff) | ((var_ag + 0x0160) < var_ag));
        require(var_al - (bytes1(var_al)));
        require(var_am - (uint32(var_am)));
        require(!(0x01 == (uint32(arg9))), CustomError_ac6b05f5());
        require(!arg19, CustomError_271a26f1());
        require(arg17 - (uint64(arg17)));
        if (uint64(arg17)) {
        }
        if (arg14) {
        }
    }
    
    /// @custom:selector    0xd5cd0798
    /// @custom:signature   Unresolved_d5cd0798(uint32 arg0, uint256 arg1, address arg2, uint32 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint32 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14, uint256 arg15, uint256 arg16, uint64 arg17, uint64 arg18, uint256 arg19, uint256 arg20) public payable returns (uint256)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint32", "bytes4", "int32"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint32", "bytes4", "int32"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["uint256", "bytes32", "int256"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    /// @param              arg15 ["uint256", "bytes32", "int256"]
    /// @param              arg16 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint64", "bytes8", "int64"]
    /// @param              arg18 ["uint64", "bytes8", "int64"]
    /// @param              arg19 ["uint256", "bytes32", "int256"]
    /// @param              arg20 ["uint256", "bytes32", "int256"]
    function Unresolved_d5cd0798(uint32 arg0, uint256 arg1, address arg2, uint32 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint32 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14, uint256 arg15, uint256 arg16, uint64 arg17, uint64 arg18, uint256 arg19, uint256 arg20) public payable returns (uint256) {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x02a0);
        require(arg0);
        require(arg1);
        require(arg2 - (address(arg2)));
        require(address(arg2));
        require(arg3 - (uint32(arg3)));
        require(uint32(arg3));
        require(arg4);
        require(arg5);
        require(arg6);
        require(arg7);
        require(arg8);
        require(arg11);
        require(arg12);
        require(arg13);
        require(arg20 - arg20);
        require(!arg20, CustomError_271a26f1());
        require(!arg14, CustomError_271a26f1());
        require(!arg14, CustomError_271a26f1());
        require(arg14, CustomError_271a26f1());
        require(arg3 - (uint32(arg3)));
        require(0x01 == (uint32(arg3)), CustomError_8154374b());
        require(!(!msg.sender == arg4), CustomError_8154374b());
        require(!(!msg.sender == arg4), CustomError_8154374b());
        require(!(msg.sender == arg4), CustomError_8154374b());
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).messageFee(); // staticcall
        require(msg.value - 0, CustomError_36a9d011());
        require(arg2 - (address(arg2)));
        require(arg3 - (uint32(arg3)));
        require(arg9 - (uint32(arg9)));
        require(arg17 - (uint64(arg17)));
        require(arg18 - (uint64(arg18)));
        require(arg20 - arg20);
        require(((var_z + 0x0320) > 0xffffffffffffffff) | ((var_z + 0x0320) < var_z));
        uint256 var_z = var_z + 0x0320;
        uint32 var_ad = uint32(arg0);
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).Unresolved_b19a437e(var_ad); // call
        require(((var_z + 0xa0) > 0xffffffffffffffff) | ((var_z + 0xa0) < var_z));
        var_z = var_z + 0xa0;
        return keccak256(var_an);
        require(0x20 > ret0.length);
        require(((var_z + 0x20) > 0xffffffffffffffff) | ((var_z + 0x20) < var_z));
        var_z = var_z + 0x20;
        require(((var_z + 0x20) - var_z) < 0x20);
        require(var_z.length - (uint64(var_z.length)));
        if (0x20 > ret0.length) {
        }
        require(arg9 - (uint32(arg9)));
        require(arg9 - (uint32(arg9)));
        uint32 var_aa = uint32(arg9);
        require(storage_map_c[var_aa], CustomError_8154374b());
        require(!storage_map_c[var_aa], CustomError_8154374b());
        if (0x01 == (uint32(arg3))) {
        }
        require(!arg19, CustomError_271a26f1());
        require(arg17 - (uint64(arg17)));
        if (uint64(arg17)) {
        }
        if (arg14) {
        }
    }
    
    /// @custom:selector    0xac6b99f6
    /// @custom:signature   Unresolved_ac6b99f6(uint256 arg0, uint256 arg1, address arg2, uint32 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint32 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint64 arg14, uint256 arg15, uint256 arg16) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint32", "bytes4", "int32"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint32", "bytes4", "int32"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["uint256", "bytes32", "int256"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint64", "bytes8", "int64"]
    /// @param              arg19 ["uint256", "bytes32", "int256"]
    /// @param              arg20 ["uint256", "bytes32", "int256"]
    function Unresolved_ac6b99f6(uint256 arg0, uint256 arg1, address arg2, uint32 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint32 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint64 arg14, uint256 arg15, uint256 arg16) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x02a0);
        require(arg0);
        require(arg1);
        require(arg2 - (address(arg2)));
        require(address(arg2));
        require(arg3 - (uint32(arg3)));
        require(uint32(arg3));
        require(arg4);
        require(arg5);
        require(arg6);
        require(arg7);
        require(arg8);
        require(arg11);
        require(arg12);
        require(arg13);
        require(arg20 - arg20);
        require(!arg20, CustomError_271a26f1());
        require(!arg14, CustomError_271a26f1());
        require(!arg14, CustomError_271a26f1());
        require(arg14, CustomError_271a26f1());
        require(arg3 - (uint32(arg3)));
        require(0x01 == (uint32(arg3)), CustomError_8154374b());
        require(!(!msg.sender == arg4), CustomError_8154374b());
        require(!(!msg.sender == arg4), CustomError_8154374b());
        require(!(msg.sender == arg4), CustomError_8154374b());
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).messageFee(); // staticcall
        return 0;
        require(0x20 > ret0.length);
        require(((var_b + 0x20) > 0xffffffffffffffff) | ((var_b + 0x20) < var_b));
        uint256 var_b = var_b + 0x20;
        require(((var_b + 0x20) - var_b) < 0x20);
        return var_b.length;
        require(arg9 - (uint32(arg9)));
        require(arg9 - (uint32(arg9)));
        uint32 var_c = uint32(arg9);
        require(storage_map_d[var_c], CustomError_8154374b());
        require(!storage_map_d[var_c], CustomError_8154374b());
        if (0x01 == (uint32(arg3))) {
        }
        require(!arg19, CustomError_271a26f1());
        require(arg17 - (uint64(arg17)));
        if (uint64(arg17)) {
        }
        if (arg14) {
        }
    }
    
    /// @custom:selector    0x5af65692
    /// @custom:signature   wormholeChainIds(uint32 arg0) public view returns (uint16)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function wormholeChainIds(uint32 arg0) public view returns (uint16) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint32(arg0)));
        uint32 var_a = uint32(arg0);
        return uint16(storage_map_a[var_a]);
    }
    
    /// @custom:selector    0x9ea289dc
    /// @custom:signature   consumedRequests(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function consumedRequests(bytes32 arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return !(!bytes1(storage_map_a[var_a]));
    }
}