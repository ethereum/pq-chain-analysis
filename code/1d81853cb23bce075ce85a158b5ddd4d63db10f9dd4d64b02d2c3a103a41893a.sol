// heimdall 0.9.2 decompile of 0x41a61a884d4364559dd146bcad13eee4accbbce5, runtime code at block 26,590,000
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
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_d;
    bytes32 store_e;
    bytes32 store_b;
    bytes32 store_f;
    
    event Event_804af7a6();
    event Joined(uint256, address, uint256);
    event DepositWithdrawn(uint256, address, uint256);
    event Event_4f7013a1();
    event Event_f701a635();
    event Event_1c47b9ef();
    event Released(uint256, address, address, uint256);
    event Event_ffd67fa4();
    event Slashed(address, address, bytes32, uint256, uint256, uint256);
    
    /// @custom:selector    0x6c7f8e77
    /// @custom:signature   Unresolved_6c7f8e77(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_6c7f8e77(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4, uint256 arg5) public payable {
        require(0x41a61a884d4364559dd146bcad13eee4accbbce5 == address(this));
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xc0);
        require(arg2 - (address(arg2)));
        require(arg3 - (address(arg3)));
        address var_a = address(arg2);
        uint256 var_b = arg0 + 0x01;
        var_a = address(arg3);
        var_b = keccak256(var_a);
        var_a = arg4;
        var_b = keccak256(var_a);
        var_a = arg5;
        var_b = keccak256(var_a);
        var_a = uint64(storage_map_a[var_a] >> 0x88);
        var_b = arg0;
        var_a = address(arg3);
        var_b = keccak256(var_a);
        require(uint64(storage_map_a[var_a] >> 0x88));
        require(uint40(storage_map_a[var_a] >> 0x60));
        var_c = 0xbadc2dff00000000000000000000000000000000000000000000000000000000;
        address var_d = uint64(storage_map_a[var_a] >> 0x88);
        (bool success, bytes memory ret0) = address(store_b).Unresolved_badc2dff(var_d); // staticcall
        require(uint40(storage_map_a[var_a] >> 0x60) > (uint40(storage_map_a[var_a] >> 0x60) + (uint32(var_e))));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_f = 0x11;
        require(0x0100 > ret0.length);
        require(((var_g + 0x0100) > 0xffffffffffffffff) | ((var_g + 0x0100) < var_g));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_f = 0x41;
        uint256 var_g = var_g + 0x0100;
        require(((var_g + 0x0100) - var_g) < 0x0100);
        require(((var_g + 0x0100) > 0xffffffffffffffff) | ((var_g + 0x0100) < var_g));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_f = 0x41;
        var_g = var_g + 0x0100;
        require(var_g.length - (uint96(var_g.length)));
        uint256 var_h = var_g.length;
        require(var_i - (uint16(var_i)));
        require(!(uint40(storage_map_a[var_a] >> 0x60)), "Escrow: a dispute is open");
        require(!(!uint32(storage_map_a[var_a] >> 0xc8)), "Escrow: a dispute is open");
        var_c = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_d = 0x20;
        var_j = 0x19;
        var_k = 0x457363726f773a20612064697370757465206973206f70656e00000000000000;
        require((uint16(storage_map_a[var_a] >> 0xc0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > 0xffff, "Escrow: not free yet");
        storage_map_a[var_a] = (uint16(((storage_map_a[var_a] >> 0xc0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) << 0xc0)) | (uint240(storage_map_a[var_a]));
        storage_map_a[var_a] = uint56(storage_map_a[var_a]);
        uint256 var_c = arg5;
        emit Released(uint64(storage_map_a[var_a] >> 0x88), address(arg3), address(arg2), arg5);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_f = 0x11;
        var_c = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_d = 0x20;
        var_j = 0x14;
        var_k = 0x457363726f773a206e6f74206672656520796574000000000000000000000000;
    }
    
    /// @custom:selector    0x3beb2aca
    /// @custom:signature   Unresolved_3beb2aca(uint256 arg0, uint256 arg1, address arg2, address arg3, address arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    function Unresolved_3beb2aca(uint256 arg0, uint256 arg1, address arg2, address arg3, address arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public payable {
        require(0x41a61a884d4364559dd146bcad13eee4accbbce5 == address(this));
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0180);
        require(arg2 - (address(arg2)));
        require(arg3 - (address(arg3)));
        require(arg4 - (address(arg4)));
        address var_a = address(arg3);
        address var_b = address(arg4);
        uint256 var_c = arg5;
        uint256 var_d = arg6;
        uint256 var_e = arg7;
        uint256 var_f = arg8;
        var_g = 0xc0;
        require(((var_h + 0xe0) > 0xffffffffffffffff) | ((var_h + 0xe0) < var_h), "Escrow: the backer may still answer");
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_j = 0x41;
        uint256 var_h = var_h + 0xe0;
        var_i = keccak256(var_k);
        uint256 var_l = arg0;
        uint256 var_m = arg9;
        uint256 var_n = arg10;
        uint256 var_o = arg11;
        uint256 var_p = (((var_h + 0x20) + 0x60) - var_h) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0;
        require(((var_h + (uint248((((var_h + 0x20) + 0x60) - var_h) + 0x1f))) > 0xffffffffffffffff) | ((var_h + (uint248((((var_h + 0x20) + 0x60) - var_h) + 0x1f))) < var_h), "Escrow: the backer may still answer");
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_j = 0x41;
        var_h = var_h + (uint248((((var_h + 0x20) + 0x60) - var_h) + 0x1f));
        require(keccak256(var_k) - storage_map_c[var_i], "Escrow: the backer may still answer");
        require(!(block.timestamp > arg11), "Escrow: the backer may still answer");
        var_q = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_r = 0x20;
        var_s = 0x23;
        var_t = 0x457363726f773a20746865206261636b6572206d6179207374696c6c20616e73;
        var_u = 0x7765720000000000000000000000000000000000000000000000000000000000;
        var_i = keccak256(var_k);
        var_l = arg0;
        storage_map_c[var_i] = 0x01;
        address var_i = address(arg4);
        var_l = arg1 + 0x01;
        var_i = address(arg3);
        var_l = keccak256(var_i);
        var_i = arg5;
        var_l = keccak256(var_i);
        var_i = arg6;
        var_l = keccak256(var_i);
        require((uint32(storage_map_c[var_i] >> 0xc8) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > 0xffffffff);
        storage_map_c[var_i] = (uint32(((storage_map_c[var_i] >> 0xc8) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) << 0xc8)) | (uint224(storage_map_c[var_i]));
        require(arg5);
        require(uint64(storage_map_c[var_i] >> 0x88) == arg5);
        require(0);
        var_q = 0xa9059cbb00000000000000000000000000000000000000000000000000000000;
        address var_r = address(arg4);
        uint256 var_s = 0;
        (bool success, bytes memory ret0) = address(arg2).Unresolved_a9059cbb(var_r); // call
        require(!0, "Escrow: transfer failed");
        uint256 var_q = arg6;
        uint256 var_v = arg8;
        uint256 var_w = 0;
        emit Slashed(address(arg3), address(arg4), arg7, arg6, arg8, 0);
        var_q = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_r = 0x20;
        var_s = 0x17;
        var_t = 0x457363726f773a207472616e73666572206661696c6564000000000000000000;
        if (0x20 > ret0.length) {
        }
        var_q = arg6;
        var_v = arg8;
        var_w = 0;
        emit Slashed(address(arg3), address(arg4), arg7, arg6, arg8, 0);
        if (arg9 | (0x02 == ((arg9 << 0x01) / arg9))) {
            var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            var_j = 0x11;
            require(!(!arg9 | (0x02 == ((arg9 << 0x01) / arg9))), "Escrow: no such claim");
            require(!((arg9 << 0x01) < (uint96(storage_map_c[var_i]))), "Escrow: no such claim");
            var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            var_j = 0x11;
            require(uint96(storage_map_c[var_i]) - (uint96(arg9 << 0x01)) > 0xffffffffffffffffffffffff, "Escrow: no such claim");
        }
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_j = 0x11;
        var_q = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_r = 0x20;
        var_s = 0x15;
        var_t = 0x457363726f773a206e6f207375636820636c61696d0000000000000000000000;
    }
    
    /// @custom:selector    0x4c3b35a0
    /// @custom:signature   Unresolved_4c3b35a0(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    function Unresolved_4c3b35a0(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public payable {
        require(0x41a61a884d4364559dd146bcad13eee4accbbce5 == address(this));
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0180);
        require(arg2 - (address(arg2)));
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff9c + msg.data.length) < 0x0120, "Escrow: not a bill");
        require(arg9, "Escrow: not a bill");
        require(!(!arg9 > arg8), "Escrow: not a bill");
        var_a = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_b = 0x20;
        var_c = 0x12;
        var_d = 0x457363726f773a206e6f7420612062696c6c0000000000000000000000000000;
        require(!(arg11 > 0xffffffffffffffff), "Escrow: too late to claim");
        require(!(!arg11 > 0xffffffffffffffff), "Escrow: too late to claim");
        var_a = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_b = 0x20;
        var_c = 0x19;
        var_d = 0x457363726f773a20746f6f206c61746520746f20636c61696d00000000000000;
        require(arg3 - (address(arg3)));
        address var_e = address(arg2);
        address var_f = address(arg3);
        uint256 var_g = arg4;
        uint256 var_h = arg5;
        uint256 var_i = arg6;
        uint256 var_j = arg7;
        var_a = 0xc0;
        require(((var_k + 0xe0) > 0xffffffffffffffff) | ((var_k + 0xe0) < var_k), "Escrow: already claimed");
        var_l = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_m = 0x41;
        uint256 var_k = var_k + 0xe0;
        var_l = keccak256(var_n);
        uint256 var_o = arg0;
        require(storage_map_d[var_l], "Escrow: already claimed");
        var_p = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_q = 0x20;
        var_r = 0x17;
        var_s = 0x457363726f773a20616c726561647920636c61696d6564000000000000000000;
        require(arg3 - (address(arg3)));
        address var_l = address(arg3);
        var_o = arg1 + 0x01;
        var_l = address(arg2);
        var_o = keccak256(var_l);
        var_l = arg4;
        var_o = keccak256(var_l);
        var_l = arg5;
        var_o = keccak256(var_l);
        require(arg4, "Escrow: no ticket bound to that channel to pay a claim");
        require(!(uint64(storage_map_d[var_l] >> 0x88) == arg4), "Escrow: no ticket bound to that channel to pay a claim");
        var_p = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_q = 0x20;
        var_r = 0x36;
        var_s = 0x457363726f773a206e6f207469636b657420626f756e6420746f207468617420;
        var_t = 0x6368616e6e656c20746f20706179206120636c61696d00000000000000000000;
        var_p = 0xbadc2dff00000000000000000000000000000000000000000000000000000000;
        uint256 var_q = arg4;
        (bool success, bytes memory ret0) = address(store_e).Unresolved_badc2dff(var_q); // staticcall
        require(block.timestamp > (block.timestamp + (uint32(var_g))));
        var_l = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_m = 0x11;
        require(!arg11 > (block.timestamp + (uint32(var_g))));
        uint256 var_u = arg9;
        uint256 var_v = arg10;
        uint256 var_w = arg11;
        uint256 var_p = (((var_k + 0x20) + 0x60) - var_k) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0;
        require(((var_k + (uint248((((var_k + 0x20) + 0x60) - var_k) + 0x1f))) > 0xffffffffffffffff) | ((var_k + (uint248((((var_k + 0x20) + 0x60) - var_k) + 0x1f))) < var_k));
        var_l = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_m = 0x41;
        var_k = var_k + (uint248((((var_k + 0x20) + 0x60) - var_k) + 0x1f));
        var_l = keccak256(var_n);
        var_o = arg0;
        storage_map_d[var_l] = keccak256(var_n);
        require((uint32(storage_map_d[var_l] >> 0xc8) + 0x01) > 0xffffffff);
        var_l = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_m = 0x11;
        storage_map_d[var_l] = (uint32(((storage_map_d[var_l] >> 0xc8) + 0x01) << 0xc8)) | (uint224(storage_map_d[var_l]));
        require(arg3 - (address(arg3)));
        uint256 var_x = arg4;
        uint256 var_y = arg5;
        uint256 var_z = arg7;
        uint256 var_aa = arg9;
        uint256 var_ab = arg10;
        uint256 var_ac = arg11;
        emit Event_804af7a6(address(arg2), address(arg3), arg6, arg4, arg5, arg7, arg9, arg10, arg11);
        var_u = arg9;
        var_v = arg10;
        var_w = block.timestamp + (uint32(var_g));
        var_p = (((var_k + 0x20) + 0x60) - var_k) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0;
        require(((var_k + (uint248((((var_k + 0x20) + 0x60) - var_k) + 0x1f))) > 0xffffffffffffffff) | ((var_k + (uint248((((var_k + 0x20) + 0x60) - var_k) + 0x1f))) < var_k));
        var_l = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_m = 0x41;
        var_k = var_k + (uint248((((var_k + 0x20) + 0x60) - var_k) + 0x1f));
        var_l = keccak256(var_n);
        var_o = arg0;
        storage_map_d[var_l] = keccak256(var_n);
        require((uint32(storage_map_d[var_l] >> 0xc8) + 0x01) > 0xffffffff);
        var_l = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_m = 0x11;
        storage_map_d[var_l] = (uint32(((storage_map_d[var_l] >> 0xc8) + 0x01) << 0xc8)) | (uint224(storage_map_d[var_l]));
        require(arg3 - (address(arg3)));
        var_x = arg4;
        var_y = arg5;
        var_z = arg7;
        var_aa = arg9;
        var_ab = arg10;
        var_ac = block.timestamp + (uint32(var_g));
        emit Event_804af7a6(address(arg2), address(arg3), arg6, arg4, arg5, arg7, arg9, arg10, block.timestamp + (uint32(var_g)));
        require(0x0100 > ret0.length);
        require(((var_k + 0x0100) > 0xffffffffffffffff) | ((var_k + 0x0100) < var_k));
        var_l = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_m = 0x41;
        var_k = var_k + 0x0100;
        require(((var_k + 0x0100) - var_k) < 0x0100);
        require(((var_k + 0x0100) > 0xffffffffffffffff) | ((var_k + 0x0100) < var_k));
        var_l = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_m = 0x41;
        var_k = var_k + 0x0100;
        require(var_k.length - (uint96(var_k.length)));
        var_ab = var_k.length;
        require(var_n - (uint16(var_n)));
        require(!arg4, "Escrow: no ticket bound to that channel to pay a claim");
        var_p = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_q = 0x20;
        var_r = 0x36;
        var_s = 0x457363726f773a206e6f207469636b657420626f756e6420746f207468617420;
        var_t = 0x6368616e6e656c20746f20706179206120636c61696d00000000000000000000;
        require(arg11 > (arg11 + 0x093a80), "Escrow: too late to claim");
        var_l = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_m = 0x11;
        require(!(!block.timestamp > (arg11 + 0x093a80)), "Escrow: too late to claim");
        var_a = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_b = 0x20;
        var_c = 0x19;
        var_d = 0x457363726f773a20746f6f206c61746520746f20636c61696d00000000000000;
        require(!arg9, "Escrow: not a bill");
        var_a = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_b = 0x20;
        var_c = 0x12;
        var_d = 0x457363726f773a206e6f7420612062696c6c0000000000000000000000000000;
    }
    
    /// @custom:selector    0x584ceb00
    /// @custom:signature   Unresolved_584ceb00(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_584ceb00(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public payable {
        require(0x41a61a884d4364559dd146bcad13eee4accbbce5 == address(this));
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg2 - (address(arg2)));
        uint256 var_a = arg1;
        uint256 var_b = arg0;
        var_a = msg.sender;
        var_b = keccak256(var_a);
        var_a = address(arg2);
        var_b = arg0 + 0x01;
        var_a = msg.sender;
        var_b = keccak256(var_a);
        var_a = arg1;
        var_b = keccak256(var_a);
        var_a = arg3;
        var_b = keccak256(var_a);
        var_c = 0xbadc2dff00000000000000000000000000000000000000000000000000000000;
        uint256 var_d = arg1;
        (bool success, bytes memory ret0) = address(store_f).Unresolved_badc2dff(var_d); // staticcall
        require(!(uint96(var_a)), "Escrow: the backer is shut out of this listing");
        require(!(!bytes1(storage_map_a[var_a] >> 0xa8)), "Escrow: the backer is shut out of this listing");
        var_c = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_d = 0x20;
        var_e = 0x2e;
        var_f = 0x457363726f773a20746865206261636b65722069732073687574206f7574206f;
        var_g = 0x662074686973206c697374696e67000000000000000000000000000000000000;
        require(uint40(storage_map_a[var_a] >> 0x60), "Escrow: the backer is leaving");
        var_c = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_d = 0x20;
        var_e = 0x1d;
        var_f = 0x457363726f773a20746865206261636b6572206973206c656176696e67000000;
        require(uint64(storage_map_a[var_a] >> 0x88), "Escrow: already bound");
        var_c = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_d = 0x20;
        var_e = 0x15;
        var_f = 0x457363726f773a20616c726561647920626f756e640000000000000000000000;
        require(uint16(storage_map_a[var_a] >> 0xc0) > (uint16(storage_map_a[var_a] >> 0xc0) + 0x01), "Escrow: no free ticket");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_h = 0x11;
        require(!((uint16(storage_map_a[var_a] >> 0xc0) + 0x01) * (uint96(var_a)) / (uint16(storage_map_a[var_a] >> 0xc0) + 0x01) == (uint96(var_a)) | (!(uint16(storage_map_a[var_a] >> 0xc0)) + 0x01)), "Escrow: no free ticket");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_h = 0x11;
        require(uint96(storage_map_a[var_a]) < ((uint16(storage_map_a[var_a] >> 0xc0) + 0x01) * (uint96(var_a))), "Escrow: no free ticket");
        var_c = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_d = 0x20;
        var_e = 0x16;
        var_f = 0x457363726f773a206e6f2066726565207469636b657400000000000000000000;
        storage_map_a[var_a] = (uint96(var_a)) | (uint64(arg1 << 0x88) | (uint96(storage_map_a[var_a])));
        require((uint16(storage_map_a[var_a] >> 0xc0) + 0x01) > 0xffff, "Escrow: this listing asks no deposit");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_h = 0x11;
        storage_map_a[var_a] = (uint16(((storage_map_a[var_a] >> 0xc0) + 0x01) << 0xc0)) | (uint240(storage_map_a[var_a]));
        uint256 var_c = arg3;
        emit Event_ffd67fa4(arg1, msg.sender, address(arg2), arg3);
        var_c = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_d = 0x20;
        var_e = 0x24;
        var_f = 0x457363726f773a2074686973206c697374696e672061736b73206e6f20646570;
        var_g = 0x6f73697400000000000000000000000000000000000000000000000000000000;
        require(0x0100 > ret0.length);
        require(((var_i + 0x0100) > 0xffffffffffffffff) | ((var_i + 0x0100) < var_i));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_h = 0x41;
        uint256 var_i = var_i + 0x0100;
        require(((var_i + 0x0100) - var_i) < 0x0100);
        require(((var_i + 0x0100) > 0xffffffffffffffff) | ((var_i + 0x0100) < var_i));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_h = 0x41;
        var_i = var_i + 0x0100;
        require(var_i.length - (uint96(var_i.length)));
        uint256 var_j = var_i.length;
        require(var_k - (uint16(var_k)));
    }
    
    /// @custom:selector    0x1c1795f2
    /// @custom:signature   Unresolved_1c1795f2(uint256 arg0, uint256 arg1, address arg2) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1c1795f2(uint256 arg0, uint256 arg1, address arg2) public payable returns (uint256) {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg2 - (address(arg2)));
        uint256 var_a = arg1;
        uint256 var_b = arg0;
        var_a = address(arg2);
        var_b = keccak256(var_a);
        var_c = 0xbadc2dff00000000000000000000000000000000000000000000000000000000;
        uint256 var_d = arg1;
        (bool success, bytes memory ret0) = address(store_f).Unresolved_badc2dff(var_d); // staticcall
        require(!bytes1(storage_map_a[var_a] >> 0xa8));
        require(bytes1(storage_map_a[var_a] >> 0xa8));
        uint256 var_c = 0;
        return 0;
        require(uint96(var_a));
        require(!uint96(var_a));
        var_c = (uint96(storage_map_a[var_a])) / (uint96(var_a));
        return (uint96(storage_map_a[var_a])) / (uint96(var_a));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_e = 0x12;
        var_c = 0x01;
        return 0x01;
        require(0x0100 > ret0.length);
        require(((var_f + 0x0100) > 0xffffffffffffffff) | ((var_f + 0x0100) < var_f));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_e = 0x41;
        uint256 var_f = var_f + 0x0100;
        require(((var_f + 0x0100) - var_f) < 0x0100);
        require(((var_f + 0x0100) > 0xffffffffffffffff) | ((var_f + 0x0100) < var_f));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_e = 0x41;
        var_f = var_f + 0x0100;
        require(var_f.length - (uint96(var_f.length)));
        uint256 var_g = var_f.length;
        require(var_h - (uint16(var_h)));
    }
    
    /// @custom:selector    0x0a8fd5fc
    /// @custom:signature   Unresolved_0a8fd5fc(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_0a8fd5fc(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public pure returns (uint256) {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0120);
        require(arg0 - (address(arg0)));
        var_a = 0x7a98036794c82b8656c70ab269257a7176c63ecbacb4a2b3a7686bdba9838bef;
        address var_b = address(arg0);
        uint256 var_c = arg1;
        uint256 var_d = arg2;
        uint256 var_e = arg3;
        uint256 var_f = arg4;
        uint256 var_g = arg5;
        uint256 var_h = arg6;
        uint256 var_i = arg7;
        uint256 var_j = arg8;
        var_k = 0x0140;
        require((0x01e0 > 0xffffffffffffffff) | (0x01e0 < 0x80));
        var_l = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_m = 0x41;
        var_n = 0x01e0;
        var_o = keccak256(var_a);
        return keccak256(var_a);
    }
    
    /// @custom:selector    0x364df8ee
    /// @custom:signature   Unresolved_364df8ee(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    function Unresolved_364df8ee(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10) public payable {
        require(0x41a61a884d4364559dd146bcad13eee4accbbce5 == address(this));
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0160);
        require(arg2 - (address(arg2)));
        require(arg3 - (address(arg3)));
        require(arg10 > 0xffffffffffffffff);
        require(!(arg10 + 0x23) < msg.data.length);
        require(arg10 > 0xffffffffffffffff);
        require(((arg10 + (arg10)) + 0x24) > msg.data.length, "Escrow: too late to answer");
        address var_a = address(arg2);
        address var_b = address(arg3);
        uint256 var_c = arg4;
        uint256 var_d = arg5;
        uint256 var_e = arg6;
        uint256 var_f = arg7;
        var_g = 0xc0;
        require(((var_h + 0xe0) > 0xffffffffffffffff) | ((var_h + 0xe0) < var_h), "Escrow: too late to answer");
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_j = 0x41;
        uint256 var_h = var_h + 0xe0;
        var_i = keccak256(var_k);
        uint256 var_l = arg0;
        require(((var_h + (uint248(((arg10 + 0x1f) + 0x20) + 0x1f))) > 0xffffffffffffffff) | ((var_h + (uint248(((arg10 + 0x1f) + 0x20) + 0x1f))) < var_h), "Escrow: too late to answer");
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_j = 0x41;
        var_h = var_h + (uint248(((arg10 + 0x1f) + 0x20) + 0x1f));
        uint256 var_m = (arg10);
        var_k = msg.data[36:36];
        uint256 var_n = 0;
        uint256 var_o = arg8;
        var_p = keccak256(var_k);
        uint256 var_q = arg9;
        var_n = (((var_h + 0x20) + 0x60) - var_h) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0;
        require(((var_h + (uint248((((var_h + 0x20) + 0x60) - var_h) + 0x1f))) > 0xffffffffffffffff) | ((var_h + (uint248((((var_h + 0x20) + 0x60) - var_h) + 0x1f))) < var_h), "Escrow: too late to answer");
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_j = 0x41;
        var_h = var_h + (uint248((((var_h + 0x20) + 0x60) - var_h) + 0x1f));
        require(keccak256(var_k) - storage_map_c[var_i], "Escrow: too late to answer");
        require(block.timestamp > arg9, "Escrow: too late to answer");
        var_i = keccak256(var_k);
        var_l = arg0;
        storage_map_c[var_i] = 0x01;
        address var_i = address(arg3);
        var_l = arg1 + 0x01;
        var_i = address(arg2);
        var_l = keccak256(var_i);
        var_i = arg4;
        var_l = keccak256(var_i);
        var_i = arg5;
        var_l = keccak256(var_i);
        require((uint32(storage_map_c[var_i] >> 0xc8) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > 0xffffffff, "Escrow: too late to answer");
        storage_map_c[var_i] = (uint32(((storage_map_c[var_i] >> 0xc8) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) << 0xc8)) | (uint224(storage_map_c[var_i]));
        uint256 var_r = arg5;
        uint256 var_s = arg7;
        var_t = 0x60;
        uint256 var_u = (arg10);
        var_v = msg.data[36:36];
        uint256 var_w = 0;
        emit Event_1c47b9ef(address(arg2), address(arg3), arg6, arg5, arg7, 0x60, (arg10));
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_j = 0x11;
        var_r = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_x = 0x20;
        var_y = 0x1a;
        var_z = 0x457363726f773a20746f6f206c61746520746f20616e73776572000000000000;
        var_r = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_x = 0x20;
        var_y = 0x27;
        var_z = 0x457363726f773a206e6f74207468697320636c61696d206f72206e6f74206974;
        address var_aa = 0x73206368756e6b00000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x13bd2fe4
    /// @custom:signature   Unresolved_13bd2fe4(uint256 arg0, address arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_13bd2fe4(uint256 arg0, address arg1, uint256 arg2, uint256 arg3) public payable {
        require(0x41a61a884d4364559dd146bcad13eee4accbbce5 == address(this));
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg1 - (address(arg1)));
        uint256 var_a = arg2;
        uint256 var_b = arg0;
        var_a = msg.sender;
        var_b = keccak256(var_a);
        var_c = 0xbadc2dff00000000000000000000000000000000000000000000000000000000;
        uint256 var_d = arg2;
        (bool success, bytes memory ret0) = address(store_f).Unresolved_badc2dff(var_d); // staticcall
        require(!(uint96(var_a)), "Escrow: shut out of this listing");
        require(bytes1(storage_map_a[var_a] >> 0xa8), "Escrow: shut out of this listing");
        var_c = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_d = 0x20;
        var_e = 0x20;
        var_f = 0x457363726f773a2073687574206f7574206f662074686973206c697374696e67;
        require(arg3, "Escrow: bad number of tickets");
        require(!(uint96(var_a)), "Escrow: bad number of tickets");
        require(!(!arg3 > (0xffffffffffffffffffffffff / (uint96(var_a)))), "Escrow: bad number of tickets");
        var_c = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_d = 0x20;
        var_e = 0x1d;
        var_f = 0x457363726f773a20626164206e756d626572206f66207469636b657473000000;
        require(!(((arg3 * (uint96(var_a))) / arg3) == (uint96(var_a))) | !arg3);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_g = 0x11;
        require(!(arg3 * (uint96(var_a))) > (uint96(storage_map_a[var_a])));
        require((arg3 * (uint96(var_a))) - (uint96(storage_map_a[var_a])) > (arg3 * (uint96(var_a))));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_g = 0x11;
        require(!(arg3 * (uint96(var_a))) - (uint96(storage_map_a[var_a])));
        require(!(arg3 * (uint96(var_a))) - (uint96(storage_map_a[var_a])));
        require(uint96((arg3 * (var_a)) - (storage_map_a[var_a])) + (uint96(storage_map_a[var_a])) > 0xffffffffffffffffffffffff);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_g = 0x11;
        storage_map_a[var_a] = (uint40(block.timestamp << 0xd0)) | (uint96((arg3 * (var_a)) - (storage_map_a[var_a]) + (storage_map_a[var_a])) | (uint80(storage_map_a[var_a])));
        require((arg3 * (uint96(var_a))) - (uint96(storage_map_a[var_a])));
        var_c = 0x23b872dd00000000000000000000000000000000000000000000000000000000;
        var_d = msg.sender;
        address var_e = address(this);
        uint256 var_f = (arg3 * (uint96(var_a))) - (uint96(storage_map_a[var_a]));
        (bool success, bytes memory ret0) = address(arg1).Unresolved_23b872dd(var_d); // call
        require(!0, "Escrow: transfer failed");
        uint256 var_c = uint96(storage_map_a[var_a]);
        emit Joined(arg2, msg.sender, uint96(storage_map_a[var_a]));
        require(!(uint96(var_a)), "Escrow: transfer failed");
        var_c = (uint96(storage_map_a[var_a])) / (uint96(var_a));
        emit Event_f701a635(arg2, msg.sender, (uint96(storage_map_a[var_a])) / (uint96(var_a)));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_g = 0x12;
        var_c = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_d = 0x20;
        var_e = 0x17;
        var_f = 0x457363726f773a207472616e73666572206661696c6564000000000000000000;
        require(0x20 > ret0.length);
        require(((var_h + 0x20) > 0xffffffffffffffff) | ((var_h + 0x20) < var_h));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_g = 0x41;
        uint256 var_h = var_h + 0x20;
        require(((var_h + 0x20) - var_h) < 0x20);
        require(var_h.length - var_h.length, "Escrow: transfer failed");
        require(!var_h.length, "Escrow: transfer failed");
        var_i = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_e = 0x20;
        var_f = 0x17;
        var_j = 0x457363726f773a207472616e73666572206661696c6564000000000000000000;
        var_c = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_d = 0x20;
        var_e = 0x16;
        var_f = 0x457363726f773a20616c7265616479206a6f696e656400000000000000000000;
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_g = 0x12;
        require(!arg3, "Escrow: bad number of tickets");
        var_c = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_d = 0x20;
        var_e = 0x1d;
        var_f = 0x457363726f773a20626164206e756d626572206f66207469636b657473000000;
        var_c = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_d = 0x20;
        var_e = 0x24;
        var_f = 0x457363726f773a2074686973206c697374696e672061736b73206e6f20646570;
        var_j = 0x6f73697400000000000000000000000000000000000000000000000000000000;
        require(0x0100 > ret0.length);
        require(((var_h + 0x0100) > 0xffffffffffffffff) | ((var_h + 0x0100) < var_h));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_g = 0x41;
        var_h = var_h + 0x0100;
        require(((var_h + 0x0100) - var_h) < 0x0100);
        require(((var_h + 0x0100) > 0xffffffffffffffff) | ((var_h + 0x0100) < var_h));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_g = 0x41;
        var_h = var_h + 0x0100;
        require(var_h.length - (uint96(var_h.length)));
        uint256 var_k = var_h.length;
        require(var_l - (uint16(var_l)));
    }
    
    /// @custom:selector    0x199bd261
    /// @custom:signature   Unresolved_199bd261(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_199bd261(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(0x41a61a884d4364559dd146bcad13eee4accbbce5 == address(this));
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        uint256 var_a = arg1;
        uint256 var_b = arg0;
        var_a = msg.sender;
        var_b = keccak256(var_a);
        var_c = 0xbadc2dff00000000000000000000000000000000000000000000000000000000;
        uint256 var_d = arg1;
        (bool success, bytes memory ret0) = address(store_f).Unresolved_badc2dff(var_d); // staticcall
        require(uint32(var_e) > (uint32(var_e) + arg2), "Escrow: no deposit");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_f = 0x11;
        require(!(uint96(storage_map_a[var_a])), "Escrow: no deposit");
        require(block.timestamp > (block.timestamp + (uint32(var_e) + arg2)), "Escrow: no deposit");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_f = 0x11;
        storage_map_a[var_a] = (uint40((block.timestamp + (uint32(var_e) + arg2)) << 0x60)) | (uint216(storage_map_a[var_a]));
        uint256 var_c = block.timestamp + (uint32(var_e) + arg2);
        emit Event_4f7013a1(arg1, msg.sender, block.timestamp + (uint32(var_e) + arg2));
        var_c = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_d = 0x20;
        var_g = 0x12;
        var_h = 0x457363726f773a206e6f206465706f7369740000000000000000000000000000;
        require(0x0100 > ret0.length);
        require(((var_i + 0x0100) > 0xffffffffffffffff) | ((var_i + 0x0100) < var_i));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_f = 0x41;
        uint256 var_i = var_i + 0x0100;
        require(((var_i + 0x0100) - var_i) < 0x0100);
        require(((var_i + 0x0100) > 0xffffffffffffffff) | ((var_i + 0x0100) < var_i));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_f = 0x41;
        var_i = var_i + 0x0100;
        require(var_i.length - (uint96(var_i.length)));
        uint256 var_j = var_i.length;
        require(var_k - (uint16(var_k)));
    }
    
    /// @custom:selector    0x8a29fcce
    /// @custom:signature   Unresolved_8a29fcce(uint256 arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_8a29fcce(uint256 arg0, address arg1, uint256 arg2) public payable {
        require(0x41a61a884d4364559dd146bcad13eee4accbbce5 == address(this));
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg1 - (address(arg1)));
        uint256 var_a = arg2;
        uint256 var_b = arg0;
        var_a = address(msg.sender);
        var_b = keccak256(var_a);
        require(!(!uint40(storage_map_a[var_a] >> 0x60)), "Escrow: notice not over");
        require(!(!block.timestamp < (uint40(storage_map_a[var_a] >> 0x60))), "Escrow: notice not over");
        var_c = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_d = 0x20;
        var_e = 0x17;
        var_f = 0x457363726f773a206e6f74696365206e6f74206f766572000000000000000000;
        require(!(!uint32(storage_map_a[var_a] >> 0x88)), "Escrow: a dispute is open");
        var_c = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_d = 0x20;
        var_e = 0x19;
        var_f = 0x457363726f773a20612064697370757465206973206f70656e00000000000000;
        require(uint16(storage_map_a[var_a] >> 0xb0), "Escrow: a channel under it is still open");
        var_c = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_d = 0x20;
        var_e = 0x28;
        var_f = 0x457363726f773a2061206368616e6e656c20756e646572206974206973207374;
        var_g = 0x696c6c206f70656e000000000000000000000000000000000000000000000000;
        require(uint16(storage_map_a[var_a] >> 0xc0), "Escrow: a ticket is still bound");
        var_c = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_d = 0x20;
        var_e = 0x1f;
        var_f = 0x457363726f773a2061207469636b6574206973207374696c6c20626f756e6400;
        storage_map_a[var_a] = address(storage_map_a[var_a]);
        var_c = 0xa9059cbb00000000000000000000000000000000000000000000000000000000;
        address var_d = msg.sender;
        uint256 var_e = uint96(storage_map_a[var_a]);
        (bool success, bytes memory ret0) = address(arg1).Unresolved_a9059cbb(var_d); // call
        require(!0, "Escrow: transfer failed");
        uint256 var_c = uint96(storage_map_a[var_a]);
        emit DepositWithdrawn(arg2, msg.sender, uint96(storage_map_a[var_a]));
        var_c = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_d = 0x20;
        var_e = 0x17;
        var_f = 0x457363726f773a207472616e73666572206661696c6564000000000000000000;
        require(0x20 > ret0.length);
        require(((var_h + 0x20) > 0xffffffffffffffff) | ((var_h + 0x20) < var_h));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_i = 0x41;
        uint256 var_h = var_h + 0x20;
        require(((var_h + 0x20) - var_h) < 0x20);
        require(var_h.length - var_h.length, "Escrow: transfer failed");
        require(!var_h.length, "Escrow: transfer failed");
        var_j = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_e = 0x20;
        var_f = 0x17;
        var_g = 0x457363726f773a207472616e73666572206661696c6564000000000000000000;
        uint256 var_j = uint96(storage_map_a[var_a]);
        emit DepositWithdrawn(arg2, msg.sender, uint96(storage_map_a[var_a]));
        require(!(uint40(storage_map_a[var_a] >> 0x60)), "Escrow: notice not over");
        var_c = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_d = 0x20;
        var_e = 0x17;
        var_f = 0x457363726f773a206e6f74696365206e6f74206f766572000000000000000000;
    }
    
    /// @custom:selector    0x8dfff77d
    /// @custom:signature   Unresolved_8dfff77d(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4, uint256 arg5) public payable returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_8dfff77d(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4, uint256 arg5) public payable returns (bool) {
        require(0x41a61a884d4364559dd146bcad13eee4accbbce5 == address(this));
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xc0);
        require(arg2 - (address(arg2)));
        require(arg3 - (address(arg3)));
        uint256 var_a = arg1;
        uint256 var_b = arg0;
        var_a = address(arg3);
        var_b = keccak256(var_a);
        var_a = address(arg2);
        var_b = arg0 + 0x01;
        var_a = address(arg3);
        var_b = keccak256(var_a);
        var_a = arg1;
        var_b = keccak256(var_a);
        var_a = arg4;
        var_b = keccak256(var_a);
        var_c = 0xbadc2dff00000000000000000000000000000000000000000000000000000000;
        uint256 var_d = arg1;
        (bool success, bytes memory ret0) = address(store_f).Unresolved_badc2dff(var_d); // staticcall
        if (uint64(storage_map_a[var_a] >> 0x88) == arg1) {
            require(uint64(storage_map_a[var_a] >> 0x88) == arg1);
            storage_map_a[var_a] = 0x01000000000000000000000000000000000000000000 | (uint248(storage_map_a[var_a]));
            uint256 var_c = 0;
            uint256 var_e = 0;
            uint256 var_f = 0;
            uint256 var_g = var_f;
            return abi.encodePacked(0, 0, 0, var_f);
            var_c = 0;
            var_e = 0;
            var_f = 0;
            var_g = var_f;
            return abi.encodePacked(0, 0, 0, var_f);
            require(var_f);
            require(0 == var_e);
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            var_h = 0x11;
            require(uint96(storage_map_a[var_a]) - (uint96(storage_map_a[var_a]) / 0x0a) > (uint96(storage_map_a[var_a])));
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            var_h = 0x11;
            require(uint96(storage_map_a[var_a]) - (uint96(storage_map_a[var_a]) - (uint96(storage_map_a[var_a]) / 0x0a)) > (uint96(storage_map_a[var_a])));
            require(!arg5 < (uint96(storage_map_a[var_a]) - (uint96(storage_map_a[var_a]) - (uint96(storage_map_a[var_a]) / 0x0a))));
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            var_h = 0x11;
            require(uint96(storage_map_a[var_a]) - (uint96(storage_map_a[var_a]) - (uint96(storage_map_a[var_a]) / 0x0a)) > (uint96(storage_map_a[var_a])));
        }
        require(0x0100 > ret0.length);
        require(((var_i + 0x0100) > 0xffffffffffffffff) | ((var_i + 0x0100) < var_i));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_h = 0x41;
        uint256 var_i = var_i + 0x0100;
        require(((var_i + 0x0100) - var_i) < 0x0100);
        require(((var_i + 0x0100) > 0xffffffffffffffff) | ((var_i + 0x0100) < var_i));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_h = 0x41;
        var_i = var_i + 0x0100;
        require(var_i.length - (uint96(var_i.length)));
        uint256 var_j = var_i.length;
        require(var_k - (uint16(var_k)));
    }
    
    /// @custom:selector    0x6cbb1c20
    /// @custom:signature   Unresolved_6cbb1c20(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_6cbb1c20(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require(0x41a61a884d4364559dd146bcad13eee4accbbce5 == address(this));
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xc0);
        require(arg1 - (address(arg1)));
        require(arg2 - arg2);
        uint256 var_a = arg5;
        uint256 var_b = arg0;
        var_a = address(arg1);
        var_b = keccak256(var_a);
        var_c = 0xbadc2dff00000000000000000000000000000000000000000000000000000000;
        uint256 var_d = arg5;
        (bool success, bytes memory ret0) = address(store_f).Unresolved_badc2dff(var_d); // staticcall
        require(!(!bytes1(storage_map_a[var_a] >> 0xa8)), "Escrow: the backer is shut out of this listing");
        var_c = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_d = 0x20;
        var_e = 0x2e;
        var_f = 0x457363726f773a20746865206261636b65722069732073687574206f7574206f;
        var_g = 0x662074686973206c697374696e67000000000000000000000000000000000000;
        require(!(uint96(storage_map_a[var_a]) < (uint96(var_a))), "Escrow: the backer's deposit is not locked");
        require(!(!(uint96(storage_map_a[var_a])) < (uint96(var_a))), "Escrow: the backer's deposit is not locked");
        var_c = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_d = 0x20;
        var_e = 0x2a;
        var_f = 0x457363726f773a20746865206261636b65722773206465706f73697420697320;
        var_g = 0x6e6f74206c6f636b656400000000000000000000000000000000000000000000;
        require(arg3, "Escrow: no deposit, or an expiry too far");
        require(block.timestamp > (block.timestamp + 0x278d00), "Escrow: no deposit, or an expiry too far");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_h = 0x11;
        require(!(!arg4 > (block.timestamp + 0x278d00)), "Escrow: no deposit, or an expiry too far");
        var_c = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_d = 0x20;
        var_e = 0x28;
        var_f = 0x457363726f773a206e6f206465706f7369742c206f7220616e20657870697279;
        var_g = 0x20746f6f20666172000000000000000000000000000000000000000000000000;
        require(arg2, "Escrow: no deposit, or an expiry too far");
        require((uint16(storage_map_a[var_a] >> 0xb0) + 0x01) > 0xffff, "Escrow: no deposit, or an expiry too far");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_h = 0x11;
        storage_map_a[var_a] = (uint16(((storage_map_a[var_a] >> 0xb0) + 0x01) << 0xb0)) | (uint240(storage_map_a[var_a]));
        require(!arg3, "Escrow: no deposit, or an expiry too far");
        var_c = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        var_d = 0x20;
        var_e = 0x28;
        var_f = 0x457363726f773a206e6f206465706f7369742c206f7220616e20657870697279;
        var_g = 0x20746f6f20666172000000000000000000000000000000000000000000000000;
        require(0x0100 > ret0.length);
        require(((var_i + 0x0100) > 0xffffffffffffffff) | ((var_i + 0x0100) < var_i));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_h = 0x41;
        uint256 var_i = var_i + 0x0100;
        require(((var_i + 0x0100) - var_i) < 0x0100);
        require(((var_i + 0x0100) > 0xffffffffffffffff) | ((var_i + 0x0100) < var_i));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_h = 0x41;
        var_i = var_i + 0x0100;
        require(var_i.length - (uint96(var_i.length)));
        uint256 var_j = var_i.length;
        require(var_k - (uint16(var_k)));
    }
    
    /// @custom:selector    0xd5968035
    /// @custom:signature   Unresolved_d5968035(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_d5968035(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4) public payable {
        require(0x41a61a884d4364559dd146bcad13eee4accbbce5 == address(this));
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xa0);
        require(arg2 - (address(arg2)));
        require(arg3 - (address(arg3)));
        uint256 var_a = arg1;
        uint256 var_b = arg0;
        var_a = address(arg3);
        var_b = keccak256(var_a);
        require((uint16(storage_map_a[var_a] >> 0xb0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > 0xffff);
        storage_map_a[var_a] = (uint16(((storage_map_a[var_a] >> 0xb0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) << 0xb0)) | (uint240(storage_map_a[var_a]));
        var_a = address(arg2);
        var_b = arg0 + 0x01;
        var_a = address(arg3);
        var_b = keccak256(var_a);
        var_a = arg1;
        var_b = keccak256(var_a);
        var_a = arg4;
        var_b = keccak256(var_a);
        require(uint96(storage_map_a[var_a]));
        storage_map_a[var_a] = (uint40(block.timestamp << 0x60)) | (uint216(storage_map_a[var_a]));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = 0x11;
    }
}