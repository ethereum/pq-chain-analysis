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
    uint256 public constant creator = 899504515440589146397233870289483295273523465728;
    uint256 public constant supply = 1000000000000000000000000;
    uint256 public constant unresolved_313ce567 = 18;
    
    uint256 public unresolved_18160ddd; // storage slot: 0x02
    string public unresolved_06fdde03; // storage slot: 0x03
    string public unresolved_95d89b41; // storage slot: 0x04
    bytes32 store_f; // storage slot: 0x05
    bytes32 store_g; // storage slot: 0x06
    
    mapping(address => uint256) public unresolved_70a08231; // storage slot: 0x00
    mapping(address => mapping(address => uint256)) public unresolved_dd62ed3e; // storage slot: 0x01
    mapping(address => uint256) public unresolved_7ecebe00; // storage slot: 0x07
    
    error CustomError_00000000();
    event Event_8c5be1e5();
    event Transfer(address, address, uint256);
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(msg.sender, CustomError_e602df05());
        require(arg0, CustomError_94280d62());
        unresolved_dd62ed3e[msg.sender][arg0] = arg1;
        emit Event_8c5be1e5(msg.sender, arg0, arg1);
        return 0x01;
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0, address arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_23b872dd(address arg0, address arg1, uint256 arg2) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        if (unresolved_dd62ed3e[arg0][msg.sender] < type(uint256).max) {
            require(unresolved_dd62ed3e[arg0][msg.sender] >= arg2, CustomError_fb8f41b2());
            if (!arg0) {
                revert CustomError_e602df05();
            } else {
                revert CustomError_94280d62();
            }
        } else {
            require(arg0, CustomError_96c6fd1e());
            require(arg1, CustomError_ec442f05());
            require(unresolved_70a08231[arg0] >= arg2, CustomError_e450d38c());
            unresolved_70a08231[arg0] -= arg2;
            unresolved_70a08231[arg1] += arg2;
            emit Transfer(arg0, arg1, arg2);
            return 0x01;
        }
    }
    
    /// @custom:selector    0x3644e515
    /// @custom:signature   Unresolved_3644e515() public view returns (uint256)
    function Unresolved_3644e515() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (0xc4d2ff9f4f11e7716c4851519e15e69339f29bc2 == address(this)) {
            if (block.chainid != 0x01) {
                if (!(var_g + 0xc0 < var_g | var_g + 0xc0 > 0xffffffffffffffff)) {
                    uint256 var_g = var_g + 0xc0;
                    return keccak256(memory[var_g + 0x20:var_g + 0x20 + var_k]);
                }
            } else {
                return 0xb9bcda1dc66bc2b520a7fd6a7f45b305c5e625c2714c2cba7c4a57f2cd64527a;
            }
        } else {
            return 0xb9bcda1dc66bc2b520a7fd6a7f45b305c5e625c2714c2cba7c4a57f2cd64527a;
        }
    }
    
    /// @custom:selector    0x42966c68
    /// @custom:signature   Unresolved_42966c68(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_42966c68(uint256 arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(msg.sender, CustomError_96c6fd1e());
        require(unresolved_70a08231[msg.sender] >= arg0, CustomError_e450d38c());
        unresolved_70a08231[msg.sender] -= arg0;
        unresolved_18160ddd -= arg0;
        emit Transfer(msg.sender, 0, arg0);
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(0x53504952414c20444f470000000000000000000000000000000000000000000a == 0xff, CustomError_b3512b0c());
        if (store_f >> 0x01 < 0x20 != (store_f & 0x01) && !(var_d + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_d + 0x20 - var_d + 0x1f) < var_d | var_d + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_d + 0x20 - var_d + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_d = var_d + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_d + 0x20 - var_d + 0x1f);
            require(0x3100000000000000000000000000000000000000000000000000000000000001 == 0xff, CustomError_b3512b0c());
            if (store_g >> 0x01 < 0x20 != (store_g & 0x01) && !(var_d + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_d + 0x20 - var_d + 0x1f) < var_d | var_d + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_d + 0x20 - var_d + 0x1f) > 0xffffffffffffffff)) {
                uint256 var_d = var_d + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_d + 0x20 - var_d + 0x1f);
                if (!(var_d + 0x20 < var_d | var_d + 0x20 > 0xffffffffffffffff)) {
                    uint256 var_d = var_d + 0x20;
                    return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_j) + (var_d + 0xe0) + 0x20 - var_d, block.chainid, address(this), 0, (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_j) + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_j) + (var_d + 0xe0) + 0x20) + 0x20 - var_d, var_j, var_j, var_j);
                }
            }
        }
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(msg.sender, CustomError_96c6fd1e());
        require(arg0, CustomError_ec442f05());
        require(unresolved_70a08231[msg.sender] >= arg1, CustomError_e450d38c());
        unresolved_70a08231[msg.sender] -= arg1;
        unresolved_70a08231[arg0] += arg1;
        emit Transfer(msg.sender, arg0, arg1);
        return 0x01;
    }
    
    /// @custom:selector    0xd505accf
    /// @custom:signature   Unresolved_d505accf(address arg0, address arg1, uint256 arg2, uint256 arg3, bool arg4, uint256 arg5, uint256 arg6) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_d505accf(address arg0, address arg1, uint256 arg2, uint256 arg3, bool arg4, uint256 arg5, uint256 arg6) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xe0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg4 - uint8(arg4)));
        require(block.timestamp <= arg3, CustomError_62791302());
        unresolved_7ecebe00[var_e] += 0x01;
        if (!(var_k + 0xe0 < var_k | var_k + 0xe0 > 0xffffffffffffffff)) {
            uint256 var_k = var_k + 0xe0;
            if (0xc4d2ff9f4f11e7716c4851519e15e69339f29bc2 == address(this) && (block.chainid != 0x01 && !(var_k + 0xc0 < var_k | var_k + 0xc0 > 0xffffffffffffffff))) {
                uint256 var_k = var_k + 0xc0;
                if (arg6 > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                    require(0x03 >= 0x04, CustomError_d78bce0c());
                } else {
                    var_r = keccak256(memory[var_k:var_k + 0x42]);
                    require(memory[0x20]);
                }
            }
        }
    }
}