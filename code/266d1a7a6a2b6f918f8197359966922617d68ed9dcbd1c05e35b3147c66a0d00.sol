// heimdall 0.9.2 (decompile), runtime code of 0x8060f351b94c74991267eecf9c8238b858052a5a, read at block 26,680,000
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
    uint256 public constant unresolved_ad9a15f8 = 1;
    uint256 public constant unresolved_f974798b = 2;
    
    mapping(bytes32 => bytes32) storage_map_l;
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_p;
    mapping(bytes32 => bytes32) storage_map_r;
    mapping(bytes32 => bytes32) storage_map_s;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    mapping(bytes32 => bytes32) storage_map_m;
    mapping(bytes32 => bytes32) storage_map_n;
    mapping(bytes32 => bytes32) storage_map_e;
    bytes32 store_a;
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_b;
    mapping(bytes32 => bytes32) storage_map_q;
    mapping(bytes32 => bytes32) storage_map_o;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_k;
    
    error SafeERC20FailedOperation(address);
    event RefundClaimed(uint256, address, uint256);
    
    /// @custom:selector    0x97aba7f9
    /// @custom:signature   Unresolved_97aba7f9(uint256 arg0, uint256 arg1) public returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_97aba7f9(uint256 arg0, uint256 arg1) public returns (address) {
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(!((var_c + (uint248(0x3f + (arg1 + 0x1f)))) < var_c) | ((var_c + (uint248(0x3f + (arg1 + 0x1f)))) > 0xffffffffffffffff));
        uint256 var_c = var_c + (uint248(0x3f + (arg1 + 0x1f)));
        require(0x41 == var_c.length);
        require(var_o);
        return address(var_p);
    }
    
    /// @custom:selector    0xad68a843
    /// @custom:signature   Unresolved_ad68a843(uint256 arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_ad68a843(uint256 arg0, uint256 arg1, uint256 arg2) public {
        require(!arg1 > 0xffffffffffffffff);
        require(store_a - 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        uint256 var_b = arg0;
        require(block.timestamp < (storage_map_b[var_b]), "Already claimed");
        require(storage_map_c[var_b] < (storage_map_d[var_b]), "Already claimed");
        var_b = msg.sender;
        uint256 var_c = keccak256(var_b) + 0x09;
        require(!(bytes1(storage_map_e[var_b])), "Already claimed");
        require(!(((0x04 + arg1) + 0x40) - ((0x04 + arg1) + 0x20)) < 0x20);
        require((arg1 + 0x20) == (address(arg1 + 0x20)));
        uint256 var_i = 0x34 + (0x20 + var_i);
        require(!(arg1 + (arg1 + 0x40)) > 0xffffffffffffffff);
        var_i = var_i + (0x20 + (((0x1f + (arg1 + (arg1 + 0x40))) / 0x20) * 0x20));
        var_l = msg.data[36:36];
        require(0x41 == var_i.length);
        require(var_c);
        require(address(var_w) == (address(storage_map_f[var_b])), "Invalid signature");
        require(arg0 == (arg1), "Red packet ID mismatch");
    }
    
    /// @custom:selector    0x8b11470a
    /// @custom:signature   getRedPacketInfo(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getRedPacketInfo(uint256 arg0) public view returns (bool) {
        uint256 var_a = arg0;
        return abi.encodePacked(address(storage_map_g[var_a]), address(storage_map_h[var_a]), bytes1(storage_map_i[var_a]), storage_map_j[var_a], storage_map_k[var_a], storage_map_l[var_a], storage_map_m[var_a], storage_map_n[var_a], (bytes1(storage_map_i[var_a] / 0x0100)));
    }
    
    /// @custom:selector    0x9470eb3f
    /// @custom:signature   Unresolved_9470eb3f(address arg0, bool arg1) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_9470eb3f(address arg0, bool arg1) public pure {
        require(arg0 == (address(arg0)));
        require(arg1 == (bytes1(arg1)));
    }
    
    /// @custom:selector    0xfa540801
    /// @custom:signature   getEthSignedMessageHash(bytes32 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getEthSignedMessageHash(bytes32 arg0) public pure returns (uint256) {
        return keccak256(var_f);
    }
    
    /// @custom:selector    0x873f6f9e
    /// @custom:signature   hasClaimed(uint256 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function hasClaimed(uint256 arg0, address arg1) public view returns (bool) {
        require(arg1 == (address(arg1)));
        var_a = address(arg1);
        return !(!bytes1(storage_map_g[var_a]));
    }
    
    /// @custom:selector    0x5b7baf64
    /// @custom:signature   claimRefund(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function claimRefund(uint256 arg0) public {
        require(store_a - 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        uint256 var_b = arg0;
        require(msg.sender == (address(storage_map_e[var_b])), "Only creator can claim refund");
        require(!(block.timestamp < (storage_map_o[var_b])), "Red packet not yet expired");
        require(!(bytes1(storage_map_p[var_b] / 0x0100)), "Refund already claimed");
        require(!(storage_map_q[var_b] - (storage_map_r[var_b]) > (storage_map_q[var_b])), "Transfer failed");
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(storage_map_q[var_b] - (storage_map_r[var_b]) > 0, "Transfer failed");
        storage_map_p[var_b] = 0x0100 | (uint248(storage_map_p[var_b]));
        require(address(storage_map_s[var_b]) - 0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee, "Transfer failed");
        (bool success, bytes memory ret0) = address(msg.sender).transfer(storage_map_q[var_b] - (storage_map_r[var_b]));
        require(ret0.length == 0, "Transfer failed");
        emit RefundClaimed(arg0, msg.sender, (storage_map_q[var_b]) - (storage_map_r[var_b]));
        store_a = 0x01;
        address var_e = address(msg.sender);
        (bool success, bytes memory ret0) = address(storage_map_s[var_b]).{ value: 0 ether }Unresolved_a9059cbb(var_e); // call
        require(!ret0.length, CustomError_5274afe7());
        require(!(!address(storage_map_s[var_b]).code.length), CustomError_5274afe7());
        emit RefundClaimed(arg0, msg.sender, (storage_map_q[var_b]) - (storage_map_r[var_b]));
        store_a = 0x01;
        require(!(!0x01 == var_b), CustomError_5274afe7());
        emit RefundClaimed(arg0, msg.sender, (storage_map_q[var_b]) - (storage_map_r[var_b]));
        store_a = 0x01;
    }
}