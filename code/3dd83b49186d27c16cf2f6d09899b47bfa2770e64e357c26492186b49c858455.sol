// heimdall 0.9.2
// 0x973c83919836cca35dd0f4b2a50103e8f4b858cc, block 26653800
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
    bytes32 store_h; // storage slot: 0x01
    bytes32 store_b; // storage slot: 0x05
    uint256 public pID_; // storage slot: 0x06
    
    mapping(bytes32 => bytes32) storage_map_e; // storage slot: 0x00
    mapping(uint256 => bytes32) storage_map_c; // storage slot: 0x02
    mapping(address => bytes32) storage_map_g; // storage slot: 0x03
    mapping(address => bytes32) storage_map_f; // storage slot: 0x04
    mapping(address => uint256) public pIDxAddr_; // storage slot: 0x07
    mapping(uint256 => bytes32) storage_map_k; // storage slot: 0x08
    mapping(uint256 => bytes) storage_map_i; // storage slot: 0x09
    mapping(uint256 => mapping(uint256 => uint8)) storage_map_l; // storage slot: 0x0a
    mapping(bytes32 => mapping(uint256 => bytes32)) storage_map_d; // storage slot: 0x0b
    
    event onNewName(uint256, address, bytes32, bool, uint256, address, bytes32, uint256, uint256);
    
    /// @custom:selector    0x0c6940ea
    /// @custom:signature   addMeToAllGames() public
    function addMeToAllGames() public {
        if (!msg.sender.code.length) {
            require(pIDxAddr_[msg.sender], "hey there buddy, you dont even have an account");
            if (0x01 <= store_b) {
                var_d = storage_map_c[0x01];
                if (storage_map_c[0x01].field_0.field_0.code.length) {
                    (bool success, bytes memory ret0) = address(storage_map_c[0x01].field_0).Unresolved_49cc635d{ value: 0 }(var_d); // call
                    if (success) {
                        var_d = storage_map_d[storage_map_c[0x01]][0x01];
                        if (storage_map_d[storage_map_c[0x01]][0x01].field_0.field_0.code.length) {
                            (bool success, bytes memory ret0) = address(storage_map_d[storage_map_c[0x01]][0x01].field_0).Unresolved_8f7140ea{ value: 0 }(var_d); // call
                        }
                    }
                }
                revert();
            }
        } else {
            uint256 var_a = var_a;
            revert("sorry humans only");
        }
    }
    
    /// @custom:selector    0x81c5b206
    /// @custom:signature   addMeToGame(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function addMeToGame(uint256 arg0) public {
        if (!msg.sender.code.length) {
            require(arg0 <= store_b, "silly player, that game doesn't exist yet");
            require(pIDxAddr_[msg.sender], "hey there buddy, you dont even have an account");
            var_d = storage_map_c[arg0];
            require(storage_map_c[arg0].field_0.field_0.code.length);
            (bool success, bytes memory ret0) = address(storage_map_c[arg0].field_0).Unresolved_49cc635d{ value: 0 }(var_d); // call
            require(success);
            if (storage_map_c[arg0].field_3 > 0x01 && 0x01 <= storage_map_c[arg0].field_3) {
                var_d = storage_map_d[storage_map_c[arg0]][0x01];
                if (storage_map_d[storage_map_c[arg0]][0x01].field_0.field_0.code.length) {
                    (bool success, bytes memory ret0) = address(storage_map_d[storage_map_c[arg0]][0x01].field_0).Unresolved_8f7140ea{ value: 0 }(var_d); // call
                }
                revert();
            }
        } else {
            uint256 var_a = var_a;
            revert("sorry humans only");
        }
    }
    
    /// @custom:selector    0xa553506e
    /// @custom:signature   checkData(bytes32 arg0) public returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function checkData(bytes32 arg0) public returns (bytes memory) {
        require(address(0x7d303477f84b59387b398db7dc93601e5259a91c).code.length);
        (bool success, bytes memory ret0) = address(0x7d303477f84b59387b398db7dc93601e5259a91c).Unresolved_0c3f64bf{ value: 0 }(msg.sender); // call
        require(success);
        require(ret0.length >= 0x20);
        if (0x01 == var_d) {
            uint256 var_c = var_c + 0x54;
            uint256 var_c = var_c + 0x54;
            return abi.encodePacked(storage_map_e[keccak256(memory[var_c:var_c + (var_c + 0x54 + var_d - var_c)])], storage_map_e[keccak256(memory[var_c:var_c + (var_c + 0x54 + var_d - var_c)])].field_1);
        } else {
            uint256 var_j = var_j;
            revert("msg sender is not a dev");
        }
    }
    
    /// @custom:selector    0x768f930d
    /// @custom:signature   checkSignersByAddress(bytes32 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function checkSignersByAddress(bytes32 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (bytes memory) {
        require(address(0x7d303477f84b59387b398db7dc93601e5259a91c).code.length);
        (bool success, bytes memory ret0) = address(0x7d303477f84b59387b398db7dc93601e5259a91c).Unresolved_0c3f64bf{ value: 0 }(msg.sender); // call
        require(success);
        require(ret0.length >= 0x20);
        if (0x01 == var_d) {
            require(arg1 > 0, "MSFun checkSigner failed - 0 not allowed");
            uint256 var_c = var_c + 0x54;
            require(arg2 > 0, "MSFun checkSigner failed - 0 not allowed");
            uint256 var_c = var_c + 0x54;
            require(arg3 > 0, "MSFun checkSigner failed - 0 not allowed");
            uint256 var_c = var_c + 0x54;
            return abi.encodePacked(storage_map_e[keccak256(memory[var_c:var_c + (var_c + 0x54 + var_d - var_c)])].field_3[arg3 + type(uint256).max].field_0.field_0, storage_map_e[keccak256(memory[var_c:var_c + (var_c + 0x54 + var_d - var_c)])].field_3[arg3 + type(uint256).max].field_0.field_0, storage_map_e[keccak256(memory[var_c:var_c + (var_c + 0x54 + var_d - var_c)])].field_3[arg3 + type(uint256).max].field_0.field_0);
        } else {
            uint256 var_j = var_j;
            revert("msg sender is not a dev");
        }
    }
    
    /// @custom:selector    0xed3643d6
    /// @custom:signature   checkSignersByName(bytes32 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (string memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function checkSignersByName(bytes32 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (string memory) {
        require(address(0x7d303477f84b59387b398db7dc93601e5259a91c).code.length);
        (bool success, bytes memory ret0) = address(0x7d303477f84b59387b398db7dc93601e5259a91c).Unresolved_0c3f64bf{ value: 0 }(msg.sender); // call
        require(success);
        require(ret0.length >= 0x20);
        if (0x01 == var_d) {
            require(arg1 > 0, "MSFun checkSigner failed - 0 not allowed");
            uint256 var_c = var_c + 0x54;
            var_l = storage_map_e[keccak256(memory[var_c:var_c + (var_c + 0x54 + var_d - var_c)])].field_3[arg1 + type(uint256).max].field_0.field_0.field_0;
            require(address(0x7d303477f84b59387b398db7dc93601e5259a91c).code.length);
            (bool success, bytes memory ret0) = address(0x7d303477f84b59387b398db7dc93601e5259a91c).Unresolved_af1c084d{ value: 0 }(var_l); // call
            require(success);
            require(ret0.length >= 0x20);
            require(arg2 > 0, "MSFun checkSigner failed - 0 not allowed");
            uint256 var_c = var_c + 0x54;
            var_p = storage_map_e[keccak256(memory[var_c:var_c + (var_c + 0x54 + var_d - var_c)])].field_3[arg2 + type(uint256).max].field_0.field_0.field_0;
            require(address(0x7d303477f84b59387b398db7dc93601e5259a91c).code.length);
            (bool success, bytes memory ret0) = address(0x7d303477f84b59387b398db7dc93601e5259a91c).Unresolved_af1c084d{ value: 0 }(var_p); // call
            require(success);
            require(ret0.length >= 0x20);
            require(arg3 > 0, "MSFun checkSigner failed - 0 not allowed");
            uint256 var_c = var_c + 0x54;
            if (var_d < 0x20) {
                var_t = storage_map_e[keccak256(memory[var_c:var_c + (var_c + 0x54 + var_d - var_c)])].field_3[arg3 + type(uint256).max].field_0.field_0.field_0;
                require(address(0x7d303477f84b59387b398db7dc93601e5259a91c).code.length);
                (bool success, bytes memory ret0) = address(0x7d303477f84b59387b398db7dc93601e5259a91c).Unresolved_af1c084d{ value: 0 }(var_t); // call
                require(success);
                require(ret0.length >= 0x20);
                return abi.encodePacked(var_d, var_d, var_d);
            }
        } else {
            uint256 var_j = var_j;
            revert("msg sender is not a dev");
        }
    }
    
    /// @custom:selector    0x0efcf295
    /// @custom:signature   deleteAnyProposal(bytes32 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function deleteAnyProposal(bytes32 arg0) public {
        require(address(0x7d303477f84b59387b398db7dc93601e5259a91c).code.length);
        (bool success, bytes memory ret0) = address(0x7d303477f84b59387b398db7dc93601e5259a91c).Unresolved_0c3f64bf{ value: 0 }(msg.sender); // call
        require(success);
        require(ret0.length >= 0x20);
        if (0x01 == var_d) {
            uint256 var_c = var_c + 0x54;
            if (var_d < 0x20) {
                storage_map_e[keccak256(memory[var_c:var_c + (var_c + 0x54 + var_d - var_c)])] = 0;
                storage_map_e[keccak256(memory[var_c:var_c + (var_c + 0x54 + var_d - var_c)])].field_1 = 0;
            }
        } else {
            uint256 var_j = var_j;
            revert("msg sender is not a dev");
        }
    }
    
    /// @custom:selector    0xdbbcaa97
    /// @custom:signature   gameIDs_(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function gameIDs_(address arg0) public view returns (uint256) {
        return storage_map_f[arg0];
    }
    
    /// @custom:selector    0x27249e61
    /// @custom:signature   gameNames_(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function gameNames_(address arg0) public view returns (uint256) {
        return storage_map_g[arg0];
    }
    
    /// @custom:selector    0xd5241279
    /// @custom:signature   games_(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function games_(uint256 arg0) public view returns (address) {
        return storage_map_c[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0x2614195f
    /// @custom:signature   getNameFee() public view returns (uint256)
    function getNameFee() public view returns (uint256) {
        return store_h;
    }
    
    /// @custom:selector    0x4d0d35ff
    /// @custom:signature   getPlayerAddr(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getPlayerAddr(uint256 arg0) public view returns (address) {
        return storage_map_i[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0xe56556a9
    /// @custom:signature   getPlayerID(address arg0) public returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getPlayerID(address arg0) public returns (uint256) {
        require(storage_map_f[msg.sender]);
        if (!pIDxAddr_[arg0]) {
            pID_ += 0x01;
            pIDxAddr_[arg0] = 0x01 + pID_;
            storage_map_i[0x01 + pID_] = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_i[0x01 + pID_];
        }
        return pIDxAddr_[arg0];
    }
    
    /// @custom:selector    0xe3c08adf
    /// @custom:signature   getPlayerLAff(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getPlayerLAff(uint256 arg0) public view returns (uint256) {
        return storage_map_i[arg0].field_2;
    }
    
    /// @custom:selector    0x82e37b2c
    /// @custom:signature   getPlayerName(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getPlayerName(uint256 arg0) public view returns (uint256) {
        return storage_map_i[arg0].field_1;
    }
    
    /// @custom:selector    0xb9eca0c8
    /// @custom:signature   gID_() public view returns (uint256)
    function gID_() public view returns (uint256) {
        return store_b;
    }
    
    /// @custom:selector    0x2e19ebdc
    /// @custom:signature   pIDxName_(bytes32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function pIDxName_(bytes32 arg0) public view returns (uint256) {
        return storage_map_k[arg0];
    }
    
    /// @custom:selector    0xde7874f3
    /// @custom:signature   plyr_(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function plyr_(uint256 arg0) public view returns (bytes memory) {
        return abi.encodePacked(storage_map_i[arg0].field_0.field_0, storage_map_i[arg0].field_1, storage_map_i[arg0].field_2, storage_map_i[arg0].field_3);
    }
    
    /// @custom:selector    0xa448ed4b
    /// @custom:signature   plyrNameList_(uint256 arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function plyrNameList_(uint256 arg0, uint256 arg1) public view returns (uint256) {
        return storage_map_d[arg0][arg1];
    }
    
    /// @custom:selector    0x2660316e
    /// @custom:signature   plyrNames_(uint256 arg0, bytes32 arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function plyrNames_(uint256 arg0, bytes32 arg1) public view returns (bool) {
        return storage_map_l[arg0][arg1].field_0;
    }
    
    /// @custom:selector    0x180603eb
    /// @custom:signature   registrationFee_() public view returns (uint256)
    function registrationFee_() public view returns (uint256) {
        return store_h;
    }
    
    /// @custom:selector    0xc320c727
    /// @custom:signature   setRegistrationFee(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setRegistrationFee(uint256 arg0) public {
        require(address(0x7d303477f84b59387b398db7dc93601e5259a91c).code.length);
        (bool success, bytes memory ret0) = address(0x7d303477f84b59387b398db7dc93601e5259a91c).Unresolved_0c3f64bf{ value: 0 }(msg.sender); // call
        require(success);
        require(ret0.length >= 0x20);
        if (0x01 == var_d) {
            require(address(0x7d303477f84b59387b398db7dc93601e5259a91c).code.length);
            (bool success, bytes memory ret0) = address(0x7d303477f84b59387b398db7dc93601e5259a91c).requiredDevSignatures{ value: 0 }(); // call
            require(success);
            require(ret0.length >= 0x20);
            uint256 var_c = var_c + 0x54;
            if (var_d < 0x20) {
                uint256 var_d = msg.data[0:msg.data.length];
                if (!storage_map_e[keccak256(memory[var_c:var_c + (var_c + 0x54 + var_d - var_c)])].field_1) {
                    storage_map_e[keccak256(memory[var_c:var_c + (var_c + 0x54 + var_d - var_c)])] = keccak256(memory[var_c:var_c + (var_c + msg.data.length - var_c)]);
                    storage_map_e[keccak256(memory[var_c:var_c + (var_c + 0x54 + var_d - var_c)])].field_2[msg.sender] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_e[keccak256(memory[var_c:var_c + (var_c + 0x54 + var_d - var_c)])].field_2[msg.sender];
                    storage_map_e[keccak256(memory[var_c:var_c + (var_c + 0x54 + var_d - var_c)])].field_2[msg.sender].field_3[storage_map_e[keccak256(memory[var_c:var_c + (var_c + 0x54 + var_d - var_c)])].field_2[msg.sender].field_1] = msg.sender | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_e[keccak256(memory[var_c:var_c + (var_c + 0x54 + var_d - var_c)])].field_2[msg.sender].field_3[storage_map_e[keccak256(memory[var_c:var_c + (var_c + 0x54 + var_d - var_c)])].field_2[msg.sender].field_1];
                    storage_map_e[keccak256(memory[var_c:var_c + (var_c + 0x54 + var_d - var_c)])].field_2[msg.sender].field_3[storage_map_e[keccak256(memory[var_c:var_c + (var_c + 0x54 + var_d - var_c)])].field_2[msg.sender].field_1].field_1 += 0x01;
                }
            }
        } else {
            address var_j = var_j;
            revert("msg sender is not a dev");
        }
    }
    
    /// @custom:selector    0x3ddd4698
    /// @custom:signature   Unresolved_3ddd4698(uint256 arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_3ddd4698(uint256 arg0, address arg1, uint256 arg2) public payable {
        uint256 var_b = msg.data[0x04 + arg0];
        if (!msg.sender.code.length) {
            if (msg.value >= store_h) {
                require(var_d > 0x20, "string must be between 1 and 32 characters");
                require(var_d <= 0x20, "string must be between 1 and 32 characters");
                if (0 < var_d && 0x2000000000000000000000000000000000000000000000000000000000000000 == (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000))) {
                    require(0x2000000000000000000000000000000000000000000000000000000000000000 != (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)), "string cannot start or end with space");
                    if (0 < var_d && 0x01 < var_d) {
                        require(0x7800000000000000000000000000000000000000000000000000000000000000 != (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_f / 0x0100000000000000000000000000000000000000000000000000000000000000)), "string cannot start with 0x");
                        if (0x01 < var_d) {
                            require(0x5800000000000000000000000000000000000000000000000000000000000000 != (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_f / 0x0100000000000000000000000000000000000000000000000000000000000000)), "string cannot start with 0X");
                            if (0 >= var_d) {
                                require(0 == 0x01, "string cannot be only numbers");
                                if (pIDxAddr_[msg.sender]) {
                                    storage_map_i[storage_map_i[pIDxAddr_[arg1]]].field_2 = storage_map_i[storage_map_i[pIDxAddr_[arg1]]];
                                    require(0x01 == storage_map_l[storage_map_k[var_e]][var_e].field_0, "sorry that names already taken");
                                    storage_map_i[storage_map_l[storage_map_k[var_e]][var_e]].field_1 = var_e;
                                    storage_map_k[var_e] = storage_map_k[var_e];
                                    require(address(0x57fcca4371243c56266a36936a3689f80b981052).code.length);
                                    (bool success, bytes memory ret0) = address(0x57fcca4371243c56266a36936a3689f80b981052).Unresolved_d0e30db0{ value: address(this).balance }(var_j); // call
                                    require(success);
                                    require(ret0.length >= 0x20);
                                    if (arg2 != 0x01) {
                                        emit onNewName(storage_map_i[storage_map_l[storage_map_k[var_e]][var_e]], msg.sender, var_e, 0, storage_map_i[storage_map_l[storage_map_k[var_e]][var_e]], storage_map_i[storage_map_l[storage_map_k[var_e]][var_e]].field_0, storage_map_i[storage_map_l[storage_map_k[var_e]][var_e]].field_1, msg.value, block.timestamp);
                                    } else {
                                        if (0x01 > store_b) {
                                            emit onNewName(storage_map_i[storage_map_l[storage_map_k[var_e]][var_e]], msg.sender, var_e, 0, storage_map_i[storage_map_l[storage_map_k[var_e]][var_e]], storage_map_i[storage_map_l[storage_map_k[var_e]][var_e]].field_0, storage_map_i[storage_map_l[storage_map_k[var_e]][var_e]].field_1, msg.value, block.timestamp);
                                        } else {
                                            var_j = storage_map_c[0x01];
                                            var_r = storage_map_c[0x01];
                                            if (storage_map_c[0x01].field_0.field_0.code.length) {
                                                (bool success, bytes memory ret0) = address(storage_map_c[0x01].field_0).receivePlayerInfo{ value: 0 }(var_j, msg.sender, var_e, var_r); // call
                                            }
                                            revert();
                                        }
                                    }
                                } else {
                                    pID_ += 0x01;
                                    pIDxAddr_[msg.sender] = 0x01 + pID_;
                                    storage_map_i[0x01 + pID_] = msg.sender | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_i[0x01 + pID_];
                                }
                            } else {
                                if (0 < var_d && (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)) > 0x4000000000000000000000000000000000000000000000000000000000000000 && (0 < var_d && ((0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)) >= 0x5b00000000000000000000000000000000000000000000000000000000000000 && (0 < var_d && 0x2000000000000000000000000000000000000000000000000000000000000000 == (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)))))) {
                                    if (0x2000000000000000000000000000000000000000000000000000000000000000 == (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000))) {
                                        require(0x2000000000000000000000000000000000000000000000000000000000000000 == (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)), "string contains invalid characters");
                                        if (0 < var_d && 0x01 < var_d) {
                                            require(0x2000000000000000000000000000000000000000000000000000000000000000 != (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_f / 0x0100000000000000000000000000000000000000000000000000000000000000)), "string cannot contain consecutive spaces");
                                        }
                                    } else {
                                        if (0 < var_d) {
                                            require(0 >= var_d, "string contains invalid characters");
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            } else {
                address var_g = var_g;
                address var_g = var_g;
                revert("umm.....  you have to pay the name fee");
            }
        } else {
            address var_g = var_g;
            revert("sorry humans only");
        }
    }
    
    /// @custom:selector    0x3fda926e
    /// @custom:signature   Unresolved_3fda926e(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_3fda926e(uint256 arg0, uint256 arg1) public {
        uint256 var_a = 0x20 + (var_a + 0x20 * ((msg.data[arg1 + 0x04] + 0x1f) / 0x20));
        uint256 var_c = msg.data[0x24 + arg1:0x24 + arg1 + msg.data[arg1 + 0x04]];
        require(address(0x7d303477f84b59387b398db7dc93601e5259a91c).code.length);
        (bool success, bytes memory ret0) = address(0x7d303477f84b59387b398db7dc93601e5259a91c).Unresolved_0c3f64bf{ value: 0 }(msg.sender); // call
        require(success);
        require(ret0.length >= 0x20);
        if (0x01 == var_f) {
            require(!storage_map_f[address(arg0)], "derp, that games already been registered");
            require(address(0x7d303477f84b59387b398db7dc93601e5259a91c).code.length);
            (bool success, bytes memory ret0) = address(0x7d303477f84b59387b398db7dc93601e5259a91c).requiredDevSignatures{ value: 0 }(); // call
            require(success);
            require(ret0.length >= 0x20);
            uint256 var_a = var_a + 0x54;
            if (var_f < 0x20) {
                uint256 var_f = msg.data[0:msg.data.length];
                if (!storage_map_e[keccak256(memory[var_a:var_a + (var_a + 0x54 + var_f - var_a)])].field_1) {
                    storage_map_e[keccak256(memory[var_a:var_a + (var_a + 0x54 + var_f - var_a)])] = keccak256(memory[var_a:var_a + (var_a + msg.data.length - var_a)]);
                    storage_map_e[keccak256(memory[var_a:var_a + (var_a + 0x54 + var_f - var_a)])].field_2[msg.sender] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_e[keccak256(memory[var_a:var_a + (var_a + 0x54 + var_f - var_a)])].field_2[msg.sender];
                    storage_map_e[keccak256(memory[var_a:var_a + (var_a + 0x54 + var_f - var_a)])].field_2[msg.sender].field_3[storage_map_e[keccak256(memory[var_a:var_a + (var_a + 0x54 + var_f - var_a)])].field_2[msg.sender].field_1] = msg.sender | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_e[keccak256(memory[var_a:var_a + (var_a + 0x54 + var_f - var_a)])].field_2[msg.sender].field_3[storage_map_e[keccak256(memory[var_a:var_a + (var_a + 0x54 + var_f - var_a)])].field_2[msg.sender].field_1];
                    storage_map_e[keccak256(memory[var_a:var_a + (var_a + 0x54 + var_f - var_a)])].field_2[msg.sender].field_3[storage_map_e[keccak256(memory[var_a:var_a + (var_a + 0x54 + var_f - var_a)])].field_2[msg.sender].field_1].field_1 += 0x01;
                }
            }
        } else {
            address var_g = var_g;
            revert("msg sender is not a dev");
        }
    }
    
    /// @custom:selector    0x685ffd83
    /// @custom:signature   Unresolved_685ffd83(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_685ffd83(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        uint256 var_b = msg.data[0x04 + arg0];
        if (!msg.sender.code.length) {
            if (msg.value >= store_h) {
                require(var_d > 0x20, "string must be between 1 and 32 characters");
                require(var_d <= 0x20, "string must be between 1 and 32 characters");
                if (0 < var_d && 0x2000000000000000000000000000000000000000000000000000000000000000 == (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000))) {
                    require(0x2000000000000000000000000000000000000000000000000000000000000000 != (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)), "string cannot start or end with space");
                    if (0 < var_d && 0x01 < var_d) {
                        require(0x7800000000000000000000000000000000000000000000000000000000000000 != (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_f / 0x0100000000000000000000000000000000000000000000000000000000000000)), "string cannot start with 0x");
                        if (0x01 < var_d) {
                            require(0x5800000000000000000000000000000000000000000000000000000000000000 != (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_f / 0x0100000000000000000000000000000000000000000000000000000000000000)), "string cannot start with 0X");
                            if (0 >= var_d) {
                                require(0 == 0x01, "string cannot be only numbers");
                                if (pIDxAddr_[msg.sender]) {
                                    storage_map_i[storage_map_i[storage_map_k[arg1]]].field_2 = storage_map_i[storage_map_i[storage_map_k[arg1]]];
                                    require(0x01 == storage_map_l[storage_map_k[var_e]][var_e].field_0, "sorry that names already taken");
                                    storage_map_i[storage_map_l[storage_map_k[var_e]][var_e]].field_1 = var_e;
                                    storage_map_k[var_e] = storage_map_k[var_e];
                                    require(address(0x57fcca4371243c56266a36936a3689f80b981052).code.length);
                                    (bool success, bytes memory ret0) = address(0x57fcca4371243c56266a36936a3689f80b981052).Unresolved_d0e30db0{ value: address(this).balance }(var_j); // call
                                    require(success);
                                    require(ret0.length >= 0x20);
                                    if (arg2 != 0x01) {
                                        emit onNewName(storage_map_i[storage_map_l[storage_map_k[var_e]][var_e]], msg.sender, var_e, 0, storage_map_i[storage_map_l[storage_map_k[var_e]][var_e]], storage_map_i[storage_map_l[storage_map_k[var_e]][var_e]].field_0, storage_map_i[storage_map_l[storage_map_k[var_e]][var_e]].field_1, msg.value, block.timestamp);
                                    } else {
                                        if (0x01 > store_b) {
                                            emit onNewName(storage_map_i[storage_map_l[storage_map_k[var_e]][var_e]], msg.sender, var_e, 0, storage_map_i[storage_map_l[storage_map_k[var_e]][var_e]], storage_map_i[storage_map_l[storage_map_k[var_e]][var_e]].field_0, storage_map_i[storage_map_l[storage_map_k[var_e]][var_e]].field_1, msg.value, block.timestamp);
                                        } else {
                                            var_j = storage_map_c[0x01];
                                            var_r = storage_map_c[0x01];
                                            if (storage_map_c[0x01].field_0.field_0.code.length) {
                                                (bool success, bytes memory ret0) = address(storage_map_c[0x01].field_0).receivePlayerInfo{ value: 0 }(var_j, msg.sender, var_e, var_r); // call
                                            }
                                            revert();
                                        }
                                    }
                                } else {
                                    pID_ += 0x01;
                                    pIDxAddr_[msg.sender] = 0x01 + pID_;
                                    storage_map_i[0x01 + pID_] = msg.sender | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_i[0x01 + pID_];
                                }
                            } else {
                                if (0 < var_d && (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)) > 0x4000000000000000000000000000000000000000000000000000000000000000 && (0 < var_d && ((0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)) >= 0x5b00000000000000000000000000000000000000000000000000000000000000 && (0 < var_d && 0x2000000000000000000000000000000000000000000000000000000000000000 == (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)))))) {
                                    if (0x2000000000000000000000000000000000000000000000000000000000000000 == (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000))) {
                                        require(0x2000000000000000000000000000000000000000000000000000000000000000 == (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)), "string contains invalid characters");
                                        if (0 < var_d && 0x01 < var_d) {
                                            require(0x2000000000000000000000000000000000000000000000000000000000000000 != (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_f / 0x0100000000000000000000000000000000000000000000000000000000000000)), "string cannot contain consecutive spaces");
                                        }
                                    } else {
                                        if (0 < var_d) {
                                            require(0 >= var_d, "string contains invalid characters");
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            } else {
                address var_g = var_g;
                address var_g = var_g;
                revert("umm.....  you have to pay the name fee");
            }
        } else {
            address var_g = var_g;
            revert("sorry humans only");
        }
    }
    
    /// @custom:selector    0x6c52660d
    /// @custom:signature   Unresolved_6c52660d(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6c52660d(uint256 arg0) public view returns (bool) {
        require(var_d > 0x20, "string must be between 1 and 32 characters");
        require(var_d <= 0x20, "string must be between 1 and 32 characters");
        if (0 < var_d && 0x2000000000000000000000000000000000000000000000000000000000000000 == (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000))) {
            require(0x2000000000000000000000000000000000000000000000000000000000000000 != (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)), "string cannot start or end with space");
            if (0 < var_d && 0x01 < var_d) {
                require(0x7800000000000000000000000000000000000000000000000000000000000000 != (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_f / 0x0100000000000000000000000000000000000000000000000000000000000000)), "string cannot start with 0x");
                if (0x01 < var_d) {
                    require(0x5800000000000000000000000000000000000000000000000000000000000000 != (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_f / 0x0100000000000000000000000000000000000000000000000000000000000000)), "string cannot start with 0X");
                    if (0 >= var_d) {
                        require(0 == 0x01, "string cannot be only numbers");
                        if (storage_map_k[var_e]) {
                            return false;
                        } else {
                            return true;
                        }
                    } else {
                        if (0 < var_d && (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)) > 0x4000000000000000000000000000000000000000000000000000000000000000 && (0 < var_d && ((0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)) >= 0x5b00000000000000000000000000000000000000000000000000000000000000 && (0 < var_d && 0x2000000000000000000000000000000000000000000000000000000000000000 == (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)))))) {
                            if (0x2000000000000000000000000000000000000000000000000000000000000000 == (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000))) {
                                require(0x2000000000000000000000000000000000000000000000000000000000000000 == (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)), "string contains invalid characters");
                                if (0 < var_d && 0x01 < var_d) {
                                    require(0x2000000000000000000000000000000000000000000000000000000000000000 != (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_f / 0x0100000000000000000000000000000000000000000000000000000000000000)), "string cannot contain consecutive spaces");
                                }
                            } else {
                                if (0 < var_d) {
                                    require(0 >= var_d, "string contains invalid characters");
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x745ea0c1
    /// @custom:signature   Unresolved_745ea0c1(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_745ea0c1(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (bool) {
        require(storage_map_f[msg.sender]);
        if (msg.value >= store_h) {
            if (pIDxAddr_[arg0]) {
                storage_map_i[storage_map_i[storage_map_k[arg2]]].field_2 = storage_map_i[storage_map_i[storage_map_k[arg2]]];
                require(0x01 == storage_map_l[storage_map_k[arg1]][arg1].field_0, "sorry that names already taken");
                storage_map_i[storage_map_l[storage_map_k[arg1]][arg1]].field_1 = arg1;
                storage_map_k[arg1] = storage_map_k[arg1];
                require(address(0x57fcca4371243c56266a36936a3689f80b981052).code.length);
                (bool success, bytes memory ret0) = address(0x57fcca4371243c56266a36936a3689f80b981052).Unresolved_d0e30db0{ value: address(this).balance }(var_d); // call
                require(success);
                require(ret0.length >= 0x20);
                if (arg3 != 0x01) {
                    emit onNewName(storage_map_i[storage_map_l[storage_map_k[arg1]][arg1]], arg0, arg1, 0, storage_map_i[storage_map_l[storage_map_k[arg1]][arg1]], storage_map_i[storage_map_l[storage_map_k[arg1]][arg1]].field_0, storage_map_i[storage_map_l[storage_map_k[arg1]][arg1]].field_1, msg.value, block.timestamp);
                    return abi.encodePacked(0, storage_map_i[storage_map_l[storage_map_k[arg1]][arg1]]);
                } else {
                    if (0x01 > store_b) {
                        emit onNewName(storage_map_i[storage_map_l[storage_map_k[arg1]][arg1]], arg0, arg1, 0, storage_map_i[storage_map_l[storage_map_k[arg1]][arg1]], storage_map_i[storage_map_l[storage_map_k[arg1]][arg1]].field_0, storage_map_i[storage_map_l[storage_map_k[arg1]][arg1]].field_1, msg.value, block.timestamp);
                        return abi.encodePacked(0, storage_map_i[storage_map_l[storage_map_k[arg1]][arg1]]);
                    } else {
                        var_d = storage_map_c[0x01];
                        var_l = storage_map_c[0x01];
                        if (storage_map_c[0x01].field_0.field_0.code.length) {
                            (bool success, bytes memory ret0) = address(storage_map_c[0x01].field_0).receivePlayerInfo{ value: 0 }(var_d, arg0, arg1, var_l); // call
                        }
                        revert();
                    }
                }
            } else {
                pID_ = pIDxAddr_[arg0];
                pIDxAddr_[arg0] = pID_;
                storage_map_i[pIDxAddr_[arg0]] = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_i[pIDxAddr_[arg0]];
            }
        } else {
            address var_a = var_a;
            address var_a = var_a;
            revert("umm.....  you have to pay the name fee");
        }
    }
    
    /// @custom:selector    0x921dec21
    /// @custom:signature   Unresolved_921dec21(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_921dec21(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        uint256 var_b = msg.data[0x04 + arg0];
        if (!msg.sender.code.length) {
            if (msg.value >= store_h) {
                require(var_d > 0x20, "string must be between 1 and 32 characters");
                require(var_d <= 0x20, "string must be between 1 and 32 characters");
                if (0 < var_d && 0x2000000000000000000000000000000000000000000000000000000000000000 == (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000))) {
                    require(0x2000000000000000000000000000000000000000000000000000000000000000 != (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)), "string cannot start or end with space");
                    if (0 < var_d && 0x01 < var_d) {
                        require(0x7800000000000000000000000000000000000000000000000000000000000000 != (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_f / 0x0100000000000000000000000000000000000000000000000000000000000000)), "string cannot start with 0x");
                        if (0x01 < var_d) {
                            require(0x5800000000000000000000000000000000000000000000000000000000000000 != (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_f / 0x0100000000000000000000000000000000000000000000000000000000000000)), "string cannot start with 0X");
                            if (0 >= var_d) {
                                require(0 == 0x01, "string cannot be only numbers");
                                if (pIDxAddr_[msg.sender]) {
                                    if (arg1 != storage_map_i[pIDxAddr_[msg.sender]]) {
                                        storage_map_i[storage_map_i[pIDxAddr_[msg.sender]]].field_2 = arg1;
                                        require(0x01 == storage_map_l[storage_map_k[var_e]][var_e].field_0, "sorry that names already taken");
                                        storage_map_i[storage_map_l[storage_map_k[var_e]][var_e]].field_1 = var_e;
                                        storage_map_k[var_e] = storage_map_k[var_e];
                                        require(address(0x57fcca4371243c56266a36936a3689f80b981052).code.length);
                                        (bool success, bytes memory ret0) = address(0x57fcca4371243c56266a36936a3689f80b981052).Unresolved_d0e30db0{ value: address(this).balance }(var_j); // call
                                        require(success);
                                        require(ret0.length >= 0x20);
                                        if (arg2 != 0x01) {
                                            emit onNewName(storage_map_i[arg1], msg.sender, var_e, 0, arg1, storage_map_i[arg1].field_0, storage_map_i[arg1].field_1, msg.value, block.timestamp);
                                        } else {
                                            if (0x01 > store_b) {
                                                emit onNewName(storage_map_i[arg1], msg.sender, var_e, 0, arg1, storage_map_i[arg1].field_0, storage_map_i[arg1].field_1, msg.value, block.timestamp);
                                            } else {
                                                var_j = storage_map_c[0x01];
                                                if (storage_map_c[0x01].field_0.field_0.code.length) {
                                                    (bool success, bytes memory ret0) = address(storage_map_c[0x01].field_0).receivePlayerInfo{ value: 0 }(var_j, msg.sender, var_e, arg1); // call
                                                }
                                                revert();
                                            }
                                        }
                                    }
                                } else {
                                    pID_ += 0x01;
                                    pIDxAddr_[msg.sender] = 0x01 + pID_;
                                    storage_map_i[0x01 + pID_] = msg.sender | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_i[0x01 + pID_];
                                }
                            } else {
                                if (0 < var_d && (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)) > 0x4000000000000000000000000000000000000000000000000000000000000000 && (0 < var_d && ((0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)) >= 0x5b00000000000000000000000000000000000000000000000000000000000000 && (0 < var_d && 0x2000000000000000000000000000000000000000000000000000000000000000 == (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)))))) {
                                    if (0x2000000000000000000000000000000000000000000000000000000000000000 == (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000))) {
                                        require(0x2000000000000000000000000000000000000000000000000000000000000000 == (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)), "string contains invalid characters");
                                        if (0 < var_d && 0x01 < var_d) {
                                            require(0x2000000000000000000000000000000000000000000000000000000000000000 != (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_f / 0x0100000000000000000000000000000000000000000000000000000000000000)), "string cannot contain consecutive spaces");
                                        }
                                    } else {
                                        if (0 < var_d) {
                                            require(0 >= var_d, "string contains invalid characters");
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            } else {
                address var_g = var_g;
                address var_g = var_g;
                revert("umm.....  you have to pay the name fee");
            }
        } else {
            address var_g = var_g;
            revert("sorry humans only");
        }
    }
    
    /// @custom:selector    0xaa4d490b
    /// @custom:signature   Unresolved_aa4d490b(address arg0, uint256 arg1, address arg2, uint256 arg3) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_aa4d490b(address arg0, uint256 arg1, address arg2, uint256 arg3) public payable returns (bool) {
        require(storage_map_f[msg.sender]);
        if (msg.value >= store_h) {
            if (pIDxAddr_[arg0]) {
                storage_map_i[storage_map_i[pIDxAddr_[arg2]]].field_2 = storage_map_i[storage_map_i[pIDxAddr_[arg2]]];
                require(0x01 == storage_map_l[storage_map_k[arg1]][arg1].field_0, "sorry that names already taken");
                storage_map_i[storage_map_l[storage_map_k[arg1]][arg1]].field_1 = arg1;
                storage_map_k[arg1] = storage_map_k[arg1];
                require(address(0x57fcca4371243c56266a36936a3689f80b981052).code.length);
                (bool success, bytes memory ret0) = address(0x57fcca4371243c56266a36936a3689f80b981052).Unresolved_d0e30db0{ value: address(this).balance }(var_d); // call
                require(success);
                require(ret0.length >= 0x20);
                if (arg3 != 0x01) {
                    emit onNewName(storage_map_i[storage_map_l[storage_map_k[arg1]][arg1]], arg0, arg1, 0, storage_map_i[storage_map_l[storage_map_k[arg1]][arg1]], storage_map_i[storage_map_l[storage_map_k[arg1]][arg1]].field_0, storage_map_i[storage_map_l[storage_map_k[arg1]][arg1]].field_1, msg.value, block.timestamp);
                    return abi.encodePacked(0, storage_map_i[storage_map_l[storage_map_k[arg1]][arg1]]);
                } else {
                    if (0x01 > store_b) {
                        emit onNewName(storage_map_i[storage_map_l[storage_map_k[arg1]][arg1]], arg0, arg1, 0, storage_map_i[storage_map_l[storage_map_k[arg1]][arg1]], storage_map_i[storage_map_l[storage_map_k[arg1]][arg1]].field_0, storage_map_i[storage_map_l[storage_map_k[arg1]][arg1]].field_1, msg.value, block.timestamp);
                        return abi.encodePacked(0, storage_map_i[storage_map_l[storage_map_k[arg1]][arg1]]);
                    } else {
                        var_d = storage_map_c[0x01];
                        var_l = storage_map_c[0x01];
                        if (storage_map_c[0x01].field_0.field_0.code.length) {
                            (bool success, bytes memory ret0) = address(storage_map_c[0x01].field_0).receivePlayerInfo{ value: 0 }(var_d, arg0, arg1, var_l); // call
                        }
                        revert();
                    }
                }
            } else {
                pID_ = pIDxAddr_[arg0];
                pIDxAddr_[arg0] = pID_;
                storage_map_i[pIDxAddr_[arg0]] = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_i[pIDxAddr_[arg0]];
            }
        } else {
            address var_a = var_a;
            address var_a = var_a;
            revert("umm.....  you have to pay the name fee");
        }
    }
    
    /// @custom:selector    0xb9291296
    /// @custom:signature   Unresolved_b9291296(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b9291296(uint256 arg0) public {
        if (!msg.sender.code.length) {
            require(var_d > 0x20, "string must be between 1 and 32 characters");
            require(var_d <= 0x20, "string must be between 1 and 32 characters");
            if (0 < var_d && 0x2000000000000000000000000000000000000000000000000000000000000000 == (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000))) {
                require(0x2000000000000000000000000000000000000000000000000000000000000000 != (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)), "string cannot start or end with space");
                if (0 < var_d && 0x01 < var_d) {
                    require(0x7800000000000000000000000000000000000000000000000000000000000000 != (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_f / 0x0100000000000000000000000000000000000000000000000000000000000000)), "string cannot start with 0x");
                    if (0x01 < var_d) {
                        require(0x5800000000000000000000000000000000000000000000000000000000000000 != (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_f / 0x0100000000000000000000000000000000000000000000000000000000000000)), "string cannot start with 0X");
                        if (0 >= var_d) {
                            require(0 == 0x01, "string cannot be only numbers");
                            require(0x01 == storage_map_l[pIDxAddr_[msg.sender]][var_e].field_0, "umm... thats not a name you own");
                            storage_map_i[storage_map_l[pIDxAddr_[msg.sender]][var_e]].field_1 = var_e;
                        } else {
                            if (0 < var_d && (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)) > 0x4000000000000000000000000000000000000000000000000000000000000000 && (0 < var_d && ((0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)) >= 0x5b00000000000000000000000000000000000000000000000000000000000000 && (0 < var_d && 0x2000000000000000000000000000000000000000000000000000000000000000 == (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)))))) {
                                if (0x2000000000000000000000000000000000000000000000000000000000000000 == (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000))) {
                                    require(0x2000000000000000000000000000000000000000000000000000000000000000 == (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)), "string contains invalid characters");
                                    if (0 < var_d && 0x01 < var_d) {
                                        require(0x2000000000000000000000000000000000000000000000000000000000000000 != (0xff00000000000000000000000000000000000000000000000000000000000000 & 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_f / 0x0100000000000000000000000000000000000000000000000000000000000000)), "string cannot contain consecutive spaces");
                                    }
                                } else {
                                    if (0 < var_d) {
                                        require(0 >= var_d, "string contains invalid characters");
                                    }
                                }
                            }
                        }
                    }
                }
            }
        } else {
            uint256 var_g = var_g;
            revert("sorry humans only");
        }
    }
    
    /// @custom:selector    0xc0942dfd
    /// @custom:signature   Unresolved_c0942dfd(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_c0942dfd(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (bool) {
        require(storage_map_f[msg.sender]);
        if (msg.value >= store_h) {
            if (pIDxAddr_[arg0]) {
                if (arg2 != storage_map_i[pIDxAddr_[arg0]]) {
                    storage_map_i[storage_map_i[pIDxAddr_[arg0]]].field_2 = arg2;
                    require(0x01 == storage_map_l[storage_map_k[arg1]][arg1].field_0, "sorry that names already taken");
                    storage_map_i[storage_map_l[storage_map_k[arg1]][arg1]].field_1 = arg1;
                    storage_map_k[arg1] = storage_map_k[arg1];
                    require(address(0x57fcca4371243c56266a36936a3689f80b981052).code.length);
                    (bool success, bytes memory ret0) = address(0x57fcca4371243c56266a36936a3689f80b981052).Unresolved_d0e30db0{ value: address(this).balance }(var_d); // call
                    require(success);
                    require(ret0.length >= 0x20);
                    if (arg3 != 0x01) {
                        emit onNewName(storage_map_i[arg2], arg0, arg1, 0, arg2, storage_map_i[arg2].field_0, storage_map_i[arg2].field_1, msg.value, block.timestamp);
                        return abi.encodePacked(0, arg2);
                    } else {
                        if (0x01 > store_b) {
                            emit onNewName(storage_map_i[arg2], arg0, arg1, 0, arg2, storage_map_i[arg2].field_0, storage_map_i[arg2].field_1, msg.value, block.timestamp);
                            return abi.encodePacked(0, arg2);
                        } else {
                            var_d = storage_map_c[0x01];
                            if (storage_map_c[0x01].field_0.field_0.code.length) {
                                (bool success, bytes memory ret0) = address(storage_map_c[0x01].field_0).receivePlayerInfo{ value: 0 }(var_d, arg0, arg1, arg2); // call
                            }
                            revert();
                        }
                    }
                }
            } else {
                pID_ = pIDxAddr_[arg0];
                pIDxAddr_[arg0] = pID_;
                storage_map_i[pIDxAddr_[arg0]] = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_i[pIDxAddr_[arg0]];
            }
        } else {
            address var_a = var_a;
            address var_a = var_a;
            revert("umm.....  you have to pay the name fee");
        }
    }
}