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
    uint256 public constant unresolved_428a55ff = 40988176817483838607913042070200653191240189593337659444018375751889249092940;
    
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_g; // storage slot: 0x00
    bytes32[] store_h; // storage slot: 0x01
    bytes32 store_b; // storage slot: 0x03
    uint8 store_e; // storage slot: 0x03
    address store_i; // storage slot: 0x04
    bytes32 store_d; // storage slot: 0x04
    uint256 public unresolved_539f0fa9; // storage slot: 0x05
    
    mapping(address => uint256) public unresolved_05ac0ab4; // storage slot: 0x06
    
    error CustomError_00000000();
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_8be0079c();
    event RewardsDistributed(address, uint256);
    event Withdrawed(address, address, uint256);
    
    /// @custom:selector    0xed24911d
    /// @custom:signature   getDomainSeparator() public view returns (uint256)
    function getDomainSeparator() public view returns (uint256) {
        if (0x38bd30c4ce1ac8e4feeb16ef5e689b9da9207ade != address(this)) {
            if (0x38bd30c4ce1ac8e4feeb16ef5e689b9da9207ade != address(this)) {
                uint256 var_g = 0xc0 + var_g;
                return keccak256(memory[0x20 + var_g:0x20 + var_g + var_i]);
            } else {
                return 0x6d1d32e073aac9ce01ccd2cef41dadcc83923a3be3951103030f0298283d5f82;
            }
        } else {
            if (block.chainid != 0x01) {
                uint256 var_g = 0xc0 + var_g;
                return keccak256(memory[0x20 + var_g:0x20 + var_g + var_i]);
            } else {
                return 0x6d1d32e073aac9ce01ccd2cef41dadcc83923a3be3951103030f0298283d5f82;
            }
        }
    }
    
    /// @custom:selector    0xdf8089ef
    /// @custom:signature   setAdministrator(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setAdministrator(address arg0) public payable {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        store_b = store_b & 0xffffffffffffffffffffff0000000000000000000000000000000000000000ff | 0x0100 * arg0;
    }
    
    /// @custom:selector    0x1a7feebe
    /// @custom:signature   Unresolved_1a7feebe(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1a7feebe(address arg0) public payable {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        store_d = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_d;
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public payable
    function Unresolved_3f4ba83a() public payable {
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(store_e, CustomError_8dfc202b());
        store_b = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_b;
        emit Event_5db9ee0a(msg.sender);
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        return store_e;
    }
    
    /// @custom:selector    0x5f04e45a
    /// @custom:signature   Unresolved_5f04e45a(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5f04e45a(uint256 arg0) public payable {
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        unresolved_539f0fa9 = arg0;
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable
    function Unresolved_715018a6() public payable {
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        store_g = store_g & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public payable
    function Unresolved_8456cb59() public payable {
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(!store_e, CustomError_d93c0665());
        store_b = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_b;
        emit Event_62e78cea(msg.sender);
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        if ((store_h & 0x01) - (store_h >> 0x01 < 0x20) && (store_h & 0x01) - (store_h >> 0x01 < 0x20)) {
            require(0x01 <= 0x1f, CustomError_b3512b0c());
            uint256 var_e = msg.data[msg.data.length:msg.data.length + 0x20];
            uint256 var_a = var_a + 0x20;
            return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, 0x20 + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + (var_a + 0xe0)) - var_a, block.chainid, address(this), 0, 0x20 + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + (0x20 + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + (var_a + 0xe0)))) - var_a, var_k, var_k, var_k);
        }
    }
    
    /// @custom:selector    0x8bbd6e82
    /// @custom:signature   Unresolved_8bbd6e82() public view returns (address)
    function Unresolved_8bbd6e82() public view returns (address) {
        return store_i;
    }
    
    /// @custom:selector    0xc6f6f8d4
    /// @custom:signature   Unresolved_c6f6f8d4(address arg0, bool arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_c6f6f8d4(address arg0, bool arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        if (!(var_a + 0xa0 > 0xffffffffffffffff | var_a + 0xa0 < var_a)) {
            require(true);
            require(arg1 == uint8(arg1));
            require(!store_e, CustomError_d93c0665());
            uint256 var_a = 0x80 + var_a;
            if (unresolved_05ac0ab4[msg.sender] + 0x01) {
                unresolved_05ac0ab4[msg.sender] += 0x01;
                uint256 var_a = 0xc0 + var_a;
                if (0x38bd30c4ce1ac8e4feeb16ef5e689b9da9207ade == address(this)) {
                    uint256 var_a = 0xc0 + var_a;
                    require(block.timestamp < var_ab, "signature expired");
                    uint256 var_a = var_a + 0x20;
                    require(memory[0x20]);
                    require(address(var_l) == address(var_ak), "signature mismatch");
                    require(address(store_b / 0x0100) == address(var_l), "signature not from administrator");
                    require(arg5 <= unresolved_539f0fa9, "distribute amount too large");
                    require(address(this).balance >= 0, CustomError_cd786059());
                    payable(address(store_i)).transfer(0);
                    if (ret0.length == 0) {
                        if (success) {
                            require(var_ao, CustomError_9996b315());
                            require(var_ao, CustomError_9996b315());
                            if (0 == var_ao) {
                                require(0 == var_ao, CustomError_5274afe7());
                            } else {
                                require(0x80 + var_ao - 0x80 >= 0x20);
                                require(arg0, CustomError_5274afe7());
                            }
                            emit RewardsDistributed(msg.sender, arg5);
                        } else {
                            require(var_ao, CustomError_1425ea42());
                        }
                    } else {
                        if (success) {
                            require(store_i.code.length, CustomError_9996b315());
                        } else {
                            require(var_l, CustomError_1425ea42());
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(arg0, CustomError_1e4fbdf7());
        store_g = arg0 | store_g & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
    }
    
    /// @custom:selector    0xf3fef3a3
    /// @custom:signature   Unresolved_f3fef3a3(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_f3fef3a3(address arg0, uint256 arg1) public payable {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(arg0, "invalid recipient address");
        require(arg1 > 0, "amount must be greater than zero");
        uint256 var_c = 0x44 + (var_d - var_d);
        require(address(this).balance >= 0, CustomError_cd786059());
        payable(address(store_i)).transfer(0);
        if (ret0.length == 0) {
            if (success) {
                require(var_h, CustomError_9996b315());
                require(var_h, CustomError_9996b315());
                require(0x80 + var_h - 0x80 >= 0x20);
                require(var_c, CustomError_5274afe7());
                emit Withdrawed(arg0, store_i, arg1);
            } else {
                require(var_h, CustomError_1425ea42());
            }
        } else {
            if (success) {
                require(store_i.code.length, CustomError_9996b315());
                require(0 == var_k, CustomError_5274afe7());
                emit Withdrawed(arg0, store_i, arg1);
            } else {
                require(var_k, CustomError_1425ea42());
            }
        }
    }
}