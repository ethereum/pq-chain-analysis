// Decompiled with heimdall 0.9.2.
// One address that runs this code: 0xcea697096e8c3e9ced95809774a75ec6030c0524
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
    uint256 public constant unresolved_8ab07267 = 1289377431488836604576048046106176684808248683957;
    uint256 public constant unresolved_c156b200 = 202;
    uint256 public constant unresolved_5dfb8f39 = 825999335656434743673910278846082250876495646034;
    uint256 public constant unresolved_22902e4e = 1427547688495602554731151647742538735692056372472;
    uint256 public constant unresolved_8e2cfc2b = 2;
    uint256 public constant unresolved_637fe13b = 1;
    uint256 public constant asset = 1248875146012964071876423320777688075155124985543;
    uint256 public constant unresolved_ec29515f = 202;
    
    mapping(bytes32 => bytes32) storage_map_a;
    uint256 public unresolved_76a66a07;
    bool public paused;
    bytes32 store_b;
    mapping(bytes32 => bytes32) storage_map_f;
    uint256 public unresolved_5bf38dec;
    
    event Event_73b54323();
    event Paused(bool);
    error ReentrancyGuardReentrantCall();
    event Event_c5a451b3();
    
    /// @custom:selector    0xa3979346
    /// @custom:signature   Unresolved_a3979346(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_a3979346(uint256 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_a[var_b]));
    }
    
    /// @custom:selector    0x3489c151
    /// @custom:signature   Unresolved_3489c151(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_3489c151(uint256 arg0, uint256 arg1) public payable {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(0x02 - store_b, CustomError_3ee5aeb5());
        store_b = 0x02;
        require(!(bytes1(paused / 0x0100)), "PAUSED");
        require(block.chainid == 0x01, "TRANSPORT_CHAIN");
        require(!0x04, "SOURCE_CONFIG");
        require(0x04, "SOURCE_CONFIG");
        var_c = 0x20;
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).Unresolved_c0fd8bde(var_c); // staticcall
        uint256 var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x60);
        require(!var_g.length > 0xffffffffffffffff);
        require(!((var_g + ret0.length) - (var_g + var_g.length)) < 0x0160);
        require(!((var_g + 0x0160) < var_g) | ((var_g + 0x0160) > 0xffffffffffffffff));
        require(var_i == (bytes1(var_i)));
        require(var_k == (uint32(var_k)));
    }
    
    /// @custom:selector    0x16c38b3c
    /// @custom:signature   Unresolved_16c38b3c(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_16c38b3c(uint256 arg0) public {
        require(arg0 == arg0);
        require(0x7d2359b0d95516083bca894b4fa4262f4d4b8618 == msg.sender, "WALLET_ONLY");
        paused = (uint248(paused)) | (0x0100 * arg0);
        emit Paused(arg0);
    }
    
    /// @custom:selector    0x178fc315
    /// @custom:signature   depositCoverage(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function depositCoverage(uint256 arg0) public payable {
        require(0x02 - store_b, CustomError_3ee5aeb5());
        store_b = 0x02;
        require(!(!bytes1(paused / 0x0100)), "COVERAGE_AUTH");
        require(!(!bytes1(paused / 0x0100)), "COVERAGE_AUTH");
        require(!(bytes1(paused / 0x0100)), "COVERAGE_AUTH");
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).messageFee(); // staticcall
        uint256 var_f = var_f + (uint248(ret0.length + 0x1f));
        require(!(((var_f + ret0.length) - var_f) < 0x20), "COVERAGE_TRANSFER");
        require(!0xdac17f958d2ee523a2206206994597c13d831ec7, "COVERAGE_TRANSFER");
        require(!(var_f.length > (arg0 + var_f.length)), "COVERAGE_TRANSFER");
        require(msg.value == (arg0 + var_f.length), "COVERAGE_TRANSFER");
        require(0xdac17f958d2ee523a2206206994597c13d831ec7, "COVERAGE_TRANSFER");
        (bool success, bytes memory ret0) = address(0x7d2359b0d95516083bca894b4fa4262f4d4b8618).transfer(arg0);
        require(ret0.length == 0, "COVERAGE_TRANSFER");
        require(!(unresolved_5bf38dec > (arg0 + unresolved_5bf38dec)), "TRANSPORT_CHAIN");
        unresolved_5bf38dec = arg0 + unresolved_5bf38dec;
        require(unresolved_76a66a07 + 0x01, "TRANSPORT_CHAIN");
        unresolved_76a66a07 = 0x01 + unresolved_76a66a07;
        var_f = 0x0100 + var_f;
        var_f = 0x40 + (0x20 + var_f);
        require(block.chainid == 0x01, "TRANSPORT_CHAIN");
        require(!(bytes1(paused)), "TRANSPORT_REENTRANCY");
        require(!(keccak256(var_an)), "EMPTY_PUBLICATION");
        require(!(!keccak256(var_an)), "EMPTY_PUBLICATION");
        var_a = keccak256(var_an);
        require(!(bytes1(storage_map_f[var_a])), "PUBLICATION_REPLAY");
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).messageFee(); // staticcall
        var_f = var_f + (uint248(ret0.length + 0x1f));
        require(!(((var_f + ret0.length) - var_f) < 0x20), "PUBLICATION_FEE");
        require(var_f.length == var_f.length, "PUBLICATION_FEE");
        paused = 0x01 | (uint248(paused));
        var_a = keccak256(var_an);
        storage_map_f[var_a] = 0x01 | (uint248(storage_map_f[var_a]));
        uint256 var_al = 0;
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).{ value: var_f.length }Unresolved_b19a437e(var_al); // call
        var_f = var_f + (uint248(ret0.length + 0x1f));
        require(!((var_f + ret0.length) - var_f) < 0x20);
        require(var_f.length == (uint64(var_f.length)));
        var_a = keccak256(var_an);
        storage_map_f[var_a] = (uint64(var_f.length)) | (uint192(storage_map_f[var_a]));
        paused = uint248(paused);
        emit Event_73b54323(keccak256(var_an), uint64(var_f.length), keccak256(var_an));
        emit Event_c5a451b3(0x01 + unresolved_76a66a07, arg0, uint64(var_f.length));
        store_b = 0x01;
        var_d = 0x7d2359b0d95516083bca894b4fa4262f4d4b8618;
        (bool success, bytes memory ret0) = address(0xdac17f958d2ee523a2206206994597c13d831ec7).balanceOf(var_d); // staticcall
        require(arg0 > 0, "COVERAGE_AUTH");
        if (!0xe1d9af04fb7135746025c9f38bee68c62106edb5 == msg.sender) {
        }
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
    
    /// @custom:selector    0x9f9b3d3b
    /// @custom:signature   funded(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function funded(bytes32 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_a[var_b]));
    }
}