// Decompiled with heimdall 0.9.2.
// One address that runs this code: 0x554ede5dd9f584112dc386e28eba08844991d4ed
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
    uint256 public constant wallet = 714412185606957284269861106113166372726358378008;
    uint256 public constant wormholeCore = 873203266385920236502535739307761665026134648971;
    uint256 public constant sourceChain = 4;
    uint256 public constant unresolved_c156b200 = 202;
    uint256 public constant unresolved_5dfb8f39 = 1427547688495602554731151647742538735692056372472;
    uint256 public constant unresolved_8e2cfc2b = 2;
    uint256 public constant unresolved_637fe13b = 1;
    uint256 public constant asset = 1248875146012964071876423320777688075155124985543;
    uint256 public constant unresolved_ec29515f = 202;
    
    mapping(bytes32 => bytes32) storage_map_a;
    bool public paused;
    bytes32 store_b;
    uint256 public unresolved_9520e33d;
    
    event Paused(bool);
    error ReentrancyGuardReentrantCall();
    
    /// @custom:selector    0xa3979346
    /// @custom:signature   Unresolved_a3979346(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_a3979346(uint256 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_a[var_b]));
    }
    
    /// @custom:selector    0xd9b2b40b
    /// @custom:signature   Unresolved_d9b2b40b(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d9b2b40b(uint256 arg0) public payable {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(0x02 - store_b, CustomError_3ee5aeb5());
        store_b = 0x02;
        require(!(bytes1(paused / 0x0100)), "PAUSED");
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).messageFee(); // staticcall
        uint256 var_f = var_f + (uint248(ret0.length + 0x1f));
        require(!(((var_f + ret0.length) - var_f) < 0x20), "TRANSPORT_CHAIN");
        require(msg.value == var_f.length, "TRANSPORT_CHAIN");
        require(block.chainid == 0x01, "TRANSPORT_CHAIN");
        require(!0x04, "SOURCE_CONFIG");
        require(0x04, "SOURCE_CONFIG");
        var_d = 0x20;
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).Unresolved_c0fd8bde(var_d); // staticcall
        var_f = var_f + (uint248(ret0.length + 0x1f));
        require(!((var_f + ret0.length) - var_f) < 0x60);
        require(!var_f.length > 0xffffffffffffffff);
        require(!((var_f + ret0.length) - (var_f + var_f.length)) < 0x0160);
        require(!((var_f + 0x0160) < var_f) | ((var_f + 0x0160) > 0xffffffffffffffff));
        require(var_k == (bytes1(var_k)));
        require(var_m == (uint32(var_m)));
    }
    
    /// @custom:selector    0x16c38b3c
    /// @custom:signature   Unresolved_16c38b3c(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_16c38b3c(uint256 arg0) public {
        require(arg0 == arg0);
        require(0x7d2359b0d95516083bca894b4fa4262f4d4b8618 == msg.sender, "SAFE_ONLY");
        paused = (uint248(paused)) | (0x0100 * arg0);
        emit Paused(arg0);
    }
    
    /// @custom:selector    0x6e0e540c
    /// @custom:signature   publicationFee() public returns (uint256)
    function publicationFee() public returns (uint256) {
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).messageFee(); // staticcall
        uint256 var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!((var_b + ret0.length) - var_b) < 0x20);
        return var_b.length;
    }
    
    /// @custom:selector    0x2ee93be9
    /// @custom:signature   Unresolved_2ee93be9(uint256 arg0) public view returns (uint64)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2ee93be9(uint256 arg0) public view returns (uint64) {
        uint256 var_b = arg0;
        return uint64(storage_map_a[var_b]);
    }
    
    /// @custom:selector    0x09c5eabe
    /// @custom:signature   Unresolved_09c5eabe(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_09c5eabe(uint256 arg0) public payable {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(0x02 - store_b, CustomError_3ee5aeb5());
        store_b = 0x02;
        require(!(bytes1(paused / 0x0100)), "PAUSED");
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).messageFee(); // staticcall
        uint256 var_f = var_f + (uint248(ret0.length + 0x1f));
        require(!(((var_f + ret0.length) - var_f) < 0x20), "TRANSPORT_CHAIN");
        require(msg.value == var_f.length, "TRANSPORT_CHAIN");
        require(block.chainid == 0x01, "TRANSPORT_CHAIN");
        require(!0x04, "SOURCE_CONFIG");
        require(0x04, "SOURCE_CONFIG");
        var_d = 0x20;
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).Unresolved_c0fd8bde(var_d); // staticcall
        var_f = var_f + (uint248(ret0.length + 0x1f));
        require(!((var_f + ret0.length) - var_f) < 0x60);
        require(!var_f.length > 0xffffffffffffffff);
        require(!((var_f + ret0.length) - (var_f + var_f.length)) < 0x0160);
        require(!((var_f + 0x0160) < var_f) | ((var_f + 0x0160) > 0xffffffffffffffff));
        require(var_k == (bytes1(var_k)));
        require(var_m == (uint32(var_m)));
    }
    
    /// @custom:selector    0x39bc3c81
    /// @custom:signature   consumedMessages(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function consumedMessages(bytes32 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_a[var_b]));
    }
    
    /// @custom:selector    0x58fe30b1
    /// @custom:signature   consumedPayments(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function consumedPayments(bytes32 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_a[var_b]));
    }
}