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
    uint256 public constant unresolved_313ce567 = 18;
    
    uint256 public unresolved_18160ddd; // storage slot: 0x02
    string public unresolved_06fdde03; // storage slot: 0x03
    string public unresolved_95d89b41; // storage slot: 0x04
    bytes32[] store_f; // storage slot: 0x05
    
    mapping(address => uint256) public unresolved_70a08231; // storage slot: 0x00
    mapping(address => mapping(address => uint256)) storage_map_b; // storage slot: 0x01
    mapping(address => bytes32) storage_map_e; // storage slot: 0x07
    
    error ERC20InvalidReceiver(address);
    event Event_8c5be1e5();
    event Transfer(address, address, uint256);
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (bool) {
        require(true);
        require(msg.sender, CustomError_e602df05());
        require(arg0, CustomError_94280d62());
        storage_map_b[msg.sender][arg0] = arg1;
        if (0x01) {
            emit Event_8c5be1e5(msg.sender, arg0, arg1);
        }
        return true;
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x3644e515
    /// @custom:signature   Unresolved_3644e515() public view returns (uint256)
    function Unresolved_3644e515() public view returns (uint256) {
        if (0xbaca3d4b310b3541cf84a810513f4ef56559066d != address(this)) {
            if (0xbaca3d4b310b3541cf84a810513f4ef56559066d != address(this)) {
                uint256 var_g = 0xc0 + var_g;
                return keccak256(memory[0x20 + var_g:0x20 + var_g + var_i]);
            } else {
                return 0x9e33144f2f9f8d5d77209ac229257054189d51b7113f932e144c67bf451437d5;
            }
        } else {
            if (block.chainid != 0x01) {
                uint256 var_g = 0xc0 + var_g;
                return keccak256(memory[0x20 + var_g:0x20 + var_g + var_i]);
            } else {
                return 0x9e33144f2f9f8d5d77209ac229257054189d51b7113f932e144c67bf451437d5;
            }
        }
    }
    
    /// @custom:selector    0x7ecebe00
    /// @custom:signature   Unresolved_7ecebe00(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7ecebe00(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_e[arg0];
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        if ((store_f & 0x01) - (store_f >> 0x01 < 0x20) && (store_f & 0x01) - (store_f >> 0x01 < 0x20)) {
            require(0x01 <= 0x1f, CustomError_b3512b0c());
            uint256 var_a = var_a + 0x20;
            return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, var_a + 0xe0 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, block.chainid, address(this), 0, var_a + 0xe0 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, var_k, var_k, var_k);
        }
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (bool) {
        require(true);
        require(msg.sender, CustomError_96c6fd1e());
        require(arg0, CustomError_ec442f05());
        if (msg.sender) {
            require(unresolved_70a08231[msg.sender] >= arg1, CustomError_e450d38c());
            unresolved_70a08231[msg.sender] -= arg1;
            if (arg0) {
                unresolved_70a08231[arg0] += arg1;
            } else {
                unresolved_18160ddd -= arg1;
            }
            emit Transfer(msg.sender, arg0, arg1);
            return true;
        }
    }
    
    /// @custom:selector    0xd505accf
    /// @custom:signature   Unresolved_d505accf(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d505accf(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xdd62ed3e
    /// @custom:signature   Unresolved_dd62ed3e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dd62ed3e(address arg0) public pure {
        require(true);
    }
}