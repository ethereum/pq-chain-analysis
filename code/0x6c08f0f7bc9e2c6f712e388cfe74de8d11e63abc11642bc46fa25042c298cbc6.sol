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
    address store_b; // storage slot: 0x00
    bytes32 store_c; // storage slot: 0x00
    bytes32 store_e; // storage slot: 0x02
    
    mapping(uint256 => bytes32) storage_map_d; // storage slot: 0x03
    mapping(address => uint8) storage_map_a; // storage slot: 0x04
    
    event onOrderBurn(string, uint256);
    
    /// @custom:selector    0xf7e54c99
    /// @custom:signature   assetTransfer(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function assetTransfer(address arg0) public payable {
        require(storage_map_a[msg.sender].field_0 == 0x01, "msg sender is not a admin");
        require(store_b.code.length);
        (bool success, bytes memory ret0) = address(store_b).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        require(ret0.length >= 0x20);
        require(store_b.code.length);
        (bool success, bytes memory ret0) = address(store_b).Unresolved_a9059cbb{ value: 0 }(arg0); // call
        require(success);
        require(ret0.length >= 0x20);
    }
    
    /// @custom:selector    0x43931e7a
    /// @custom:signature   setMSVToken(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setMSVToken(address arg0) public payable {
        require(storage_map_a[msg.sender].field_0 == 0x01, "msg sender is not a admin");
        store_c = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_c;
    }
    
    /// @custom:selector    0x58855f36
    /// @custom:signature   Unresolved_58855f36(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_58855f36(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(arg3 <= 0x0100000000);
        require(0x04 + arg3 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg3] > 0x0100000000 | 0x20 + (0x04 + arg3) + msg.data[0x04 + arg3] > 0x04 + (msg.data.length - 0x04)));
        require(storage_map_d[arg0].field_0 == 0, "order exists!");
        require(store_b.code.length);
        (bool success, bytes memory ret0) = address(store_b).Unresolved_70a08231(msg.sender); // staticcall
        require(success);
        require(ret0.length >= 0x20);
        require(var_h >= arg2, "not enough money!");
        require(var_h == 0x41);
        uint256 var_a = 0x80 + var_a;
        uint256 var_c = this.code[0x163e:0x163e + 0x5b];
        uint256 var_a = var_h + (0x20 + var_a);
        uint256 var_a = 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a)))));
        uint256 var_a = 0x20 + var_a;
        address var_am = ecrecover(keccak256(memory[0x20 + var_a:0x20 + var_a + var_h]), uint8(var_ah), var_aj, var_al);
        require(memory[0x20]);
        require(storage_map_a[address(var_am)].field_0 == 0x01, "Invalid Signature!");
        require(store_b.code.length);
        (bool success, bytes memory ret0) = address(store_b).Unresolved_a9059cbb{ value: 0 }(msg.sender, arg1, var_ap); // call
        require(success);
        require(ret0.length >= 0x20);
        storage_map_d[arg0] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_d[arg0];
    }
    
    /// @custom:selector    0x5a4ea53f
    /// @custom:signature   Unresolved_5a4ea53f(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_5a4ea53f(uint256 arg0, uint256 arg1) public payable {
        require(arg0 <= 0x0100000000);
        require(0x04 + arg0 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg0] > 0x0100000000 | 0x20 + (0x04 + arg0) + msg.data[0x04 + arg0] > 0x04 + (msg.data.length - 0x04)));
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg0]) / 0x20 * 0x20);
        require(storage_map_a[msg.sender].field_0 == 0x01, "msg sender is not a admin");
        require(store_b.code.length);
        (bool success, bytes memory ret0) = address(store_b).Unresolved_42966c68{ value: 0 }(arg1); // call
        require(success);
        require(ret0.length >= 0x20);
        if (!(0x1f & var_j)) {
            emit onOrderBurn(0x20 + (0x20 + var_a) - var_a, arg1, var_j);
        } else {
            emit onOrderBurn(0x20 + (0x20 + var_a) - var_a, arg1, var_j, ~(0x0100 ** (0x20 - (0x1f & var_j)) - 0x01) & var_l);
        }
    }
    
    /// @custom:selector    0xfe55892d
    /// @custom:signature   Unresolved_fe55892d(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_fe55892d(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(arg3 <= 0x0100000000);
        require(0x04 + arg3 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg3] > 0x0100000000 | 0x20 + (0x04 + arg3) + msg.data[0x04 + arg3] > 0x04 + (msg.data.length - 0x04)));
        require(storage_map_d[arg0].field_0 == 0, "order exists!");
        require(arg1 > arg2, "invalid fees");
        require(var_n == 0x41);
        uint256 var_a = 0x80 + var_a;
        uint256 var_c = this.code[0x15e4:0x15e4 + 0x5a];
        uint256 var_a = var_n + (0x20 + var_a);
        uint256 var_a = 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a)))));
        uint256 var_a = 0x20 + var_a;
        address var_al = ecrecover(keccak256(memory[0x20 + var_a:0x20 + var_a + var_n]), uint8(var_ag), var_ai, var_ak);
        require(memory[0x20]);
        require(storage_map_a[address(var_al)].field_0 == 0x01, "Invalid Signature!");
        require(store_b.code.length);
        (bool success, bytes memory ret0) = address(store_b).Unresolved_a9059cbb{ value: 0 }(0xf5c354bce1fbf0f50e52977b0e49efe8b528ffb0, arg2, var_ao); // call
        require(success);
        require(ret0.length >= 0x20);
        require(store_b.code.length);
        (bool success, bytes memory ret0) = address(store_b).Unresolved_a9059cbb{ value: 0 }(msg.sender, arg1 - arg2, var_ao); // call
        require(success);
        require(ret0.length >= 0x20);
        storage_map_d[arg0] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_d[arg0];
    }
}