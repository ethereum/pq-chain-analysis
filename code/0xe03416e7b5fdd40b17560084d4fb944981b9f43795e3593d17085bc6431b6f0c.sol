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
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_i; // storage slot: 0x00
    address store_k; // storage slot: 0x01
    bytes32 store_h; // storage slot: 0x01
    address store_a; // storage slot: 0x02
    address store_b; // storage slot: 0x03
    address store_c; // storage slot: 0x04
    address store_d; // storage slot: 0x05
    address store_e; // storage slot: 0x06
    bytes32 store_p; // storage slot: keccak256(memory[var_a:var_a + (0x20 + (var_a + var_g) - var_a)])
    uint8 store_n; // storage slot: keccak256(memory[var_a:var_a + (0x20 + (var_a + var_g) - var_a)])
    
    mapping(address => bytes32) storage_map_g; // storage slot: 0x08
    mapping(uint256 => address) public unresolved_733f28a8; // storage slot: 0x0a
    mapping(address => mapping(uint256 => bytes32)) storage_map_o; // storage slot: 0x0b
    mapping(address => mapping(uint256 => bytes32)) storage_map_m; // storage slot: 0x0c
    mapping(address => mapping(uint256 => uint256)) public unresolved_d1072ce8; // storage slot: 0x0d
    mapping(address => mapping(uint256 => bytes32)) storage_map_l; // storage slot: 0x0e
    
    error InvalidSignature(address);
    event Event_8be0079c();
    event OwnershipTransferStarted(address, address);
    
    /// @custom:selector    0x5a9b0b89
    /// @custom:signature   getInfo() public view returns (bytes memory)
    function getInfo() public view returns (bytes memory) {
        return abi.encodePacked(store_a, store_b, store_c, store_d, store_e, uint8(store_a / 0x010000000000000000000000000000000000000000), uint32(store_a / 0x01000000000000000000000000000000000000000000));
    }
    
    /// @custom:selector    0xc4767b95
    /// @custom:signature   setToken(address arg0, uint8 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    function setToken(address arg0, uint8 arg1) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
        require(arg1 == uint8(arg1));
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        require(arg0);
        require(uint8(arg1) < 0x13);
        store_a = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_a;
        store_a = uint8(arg1) * 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_a;
    }
    
    /// @custom:selector    0x14d83148
    /// @custom:signature   Unresolved_14d83148(uint32 arg0) public payable
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_14d83148(uint32 arg0) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        store_a = arg0 * 0x01000000000000000000000000000000000000000000 | 0xffffffffffffff00000000ffffffffffffffffffffffffffffffffffffffffff & store_a;
    }
    
    /// @custom:selector    0x1cb4667d
    /// @custom:signature   Unresolved_1cb4667d(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1cb4667d(uint256 arg0, uint256 arg1) public view {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] * 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(arg1 < 0x05);
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
            require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
        }
    }
    
    /// @custom:selector    0x20c8cb19
    /// @custom:signature   Unresolved_20c8cb19(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_20c8cb19(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x80);
        require(true);
    }
    
    /// @custom:selector    0x31cb6105
    /// @custom:signature   Unresolved_31cb6105(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_31cb6105(address arg0, uint256 arg1) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        storage_map_g[arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_g[arg0];
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable
    function Unresolved_715018a6() public payable {
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        store_h = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
        store_i = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x7195e036
    /// @custom:signature   Unresolved_7195e036(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_7195e036(uint256 arg0, uint256 arg1) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] * 0x20 <= 0x04 + (msg.data.length - 0x04));
            if (0x04 + arg0 + 0x20 >= 0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] * 0x20) {
                require(arg1 <= 0xffffffffffffffff);
                require(0x04 + arg1 + 0x1f < 0x04 + (msg.data.length - 0x04));
            } else {
                require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
            }
        }
    }
    
    /// @custom:selector    0x736c0d5b
    /// @custom:signature   Unresolved_736c0d5b(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_736c0d5b(address arg0) public view returns (bool) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        return storage_map_g[arg0].field_0;
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   Unresolved_79ba5097() public payable
    function Unresolved_79ba5097() public payable {
        require(store_k == msg.sender, "Ownable2Step: caller is not the new owner");
        store_h = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
        store_i = msg.sender | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
        emit Event_8be0079c(unresolved_8da5cb5b, msg.sender);
    }
    
    /// @custom:selector    0x7b2fd0f2
    /// @custom:signature   Unresolved_7b2fd0f2(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_7b2fd0f2(uint256 arg0, uint256 arg1) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] * 0x20 <= 0x04 + (msg.data.length - 0x04));
            if (0x04 + arg0 + 0x20 >= 0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] * 0x20) {
                require(arg1 <= 0xffffffffffffffff);
                require(0x04 + arg1 + 0x1f < 0x04 + (msg.data.length - 0x04));
            } else {
                require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
            }
        }
    }
    
    /// @custom:selector    0x8be01517
    /// @custom:signature   Unresolved_8be01517(address arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_8be01517(address arg0, uint256 arg1) public view returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
        require(arg1 < 0x05);
        return storage_map_l[arg0][arg1];
    }
    
    /// @custom:selector    0xa8bd5fa5
    /// @custom:signature   Unresolved_a8bd5fa5(address arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a8bd5fa5(address arg0, uint256 arg1) public view returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
        require(arg1 < 0x05);
        return storage_map_m[arg0][arg1];
    }
    
    /// @custom:selector    0xaa184adf
    /// @custom:signature   Unresolved_aa184adf(uint256 arg0, uint64 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_aa184adf(uint256 arg0, uint64 arg1, uint256 arg2) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60);
        require(arg0 < 0x05);
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        require(0x04 + arg2 + 0x1f < 0x04 + (msg.data.length - 0x04));
        if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_a + ((msg.data[0x04 + arg2] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + ((msg.data[0x04 + arg2] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            uint256 var_a = var_a + ((msg.data[0x04 + arg2] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] <= 0x04 + (msg.data.length - 0x04));
            uint256 var_c = msg.data[0x04 + arg2 + 0x20:0x04 + arg2 + 0x20 + msg.data[0x04 + arg2]];
            if (arg0 <= 0x04 && (arg0 <= 0x04 && (arg0 <= 0x04 && arg0 <= 0x04))) {
                require(!store_n, CustomError_6036f7f2());
                if (arg0 < 0x05) {
                    uint256 var_a = 0x20 + var_a + 0x08 + 0x08 + 0x08 + 0x01 + 0x14 + 0x14 + 0x14 + 0x14;
                    if (var_q <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                        uint256 var_a = 0x20 + var_a;
                        require(memory[0x20]);
                    } else {
                        if (0 <= 0x04 && 0x03 <= 0x04) {
                            if (!0x03) {
                                require(storage_map_g[0].field_0, CustomError_d855c4f4());
                                store_p = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_p;
                                if (arg0 <= 0x04 && (arg0 <= 0x04 && block.timestamp - uint32(store_a / 0x01000000000000000000000000000000000000000000) <= block.timestamp)) {
                                    require(block.timestamp - uint32(store_a / 0x01000000000000000000000000000000000000000000) >= storage_map_l[msg.sender][arg0], CustomError_6d8d08ff());
                                    if (arg0 <= 0x04 && arg0 <= 0x04) {
                                        storage_map_l[msg.sender][arg0] = block.timestamp;
                                        if (!arg1 | 0 == arg1 * 0 / arg1 && (arg0 <= 0x04 && (arg0 <= 0x04 && (arg0 <= 0x04 && (arg0 <= 0x04 && unresolved_d1072ce8[msg.sender][arg0] - arg1 * 0 <= unresolved_d1072ce8[msg.sender][arg0]))))) {
                                            require(unresolved_d1072ce8[msg.sender][arg0] - arg1 * 0 >= unresolved_d1072ce8[msg.sender][arg0], CustomError_99012d6f());
                                            if (arg0 <= 0x04 && (arg0 <= 0x04 && unresolved_d1072ce8[msg.sender][arg0] <= unresolved_d1072ce8[msg.sender][arg0] + arg1 * 0)) {
                                                unresolved_d1072ce8[msg.sender][arg0] += arg1 * 0;
                                                if (arg0 <= 0x04 && (arg0 <= 0x04 && storage_map_o[msg.sender][arg0].field_0.field_0 - 0xffffffffffffffff)) {
                                                    storage_map_o[msg.sender][arg0] = uint64(storage_map_o[msg.sender][arg0].field_0.field_0 + 0x01) | 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 & storage_map_o[msg.sender][arg0];
                                                    var_z = storage_map_o[msg.sender][arg0].field_0.field_0;
                                                    (bool success, bytes memory ret0) = address(store_a).Unresolved_23b872dd{ value: 0 }(var_z, msg.sender, arg1 * 0, var_ac); // call
                                                    revert("TRANSFER_FROM_FAILED");
                                                }
                                            }
                                        }
                                    }
                                }
                            } else {
                                if (0x01 <= 0x04 && 0x03 <= 0x04) {
                                    if (0x02 <= 0x04 && 0x03 <= 0x04) {
                                        if (0x03 <= 0x04) {
                                            require(0x03 > 0x04, "ECDSA: invalid signature 's' value");
                                        }
                                        revert("ECDSA: invalid signature length");
                                    }
                                    revert("ECDSA: invalid signature");
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xe30c3978
    /// @custom:signature   Unresolved_e30c3978() public view returns (address)
    function Unresolved_e30c3978() public view returns (address) {
        return store_k;
    }
    
    /// @custom:selector    0xe7415c76
    /// @custom:signature   Unresolved_e7415c76(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_e7415c76(uint256 arg0, uint256 arg1) public view {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] * 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) - 0x1f);
            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] <= 0xffffffffffffffff);
            require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]);
            uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]) / 0x20 * 0x20);
        }
    }
    
    /// @custom:selector    0xed3218a2
    /// @custom:signature   Unresolved_ed3218a2(address arg0, uint256 arg1) public view returns (uint64)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ed3218a2(address arg0, uint256 arg1) public view returns (uint64) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
        require(arg1 < 0x05);
        return storage_map_o[arg0][arg1].field_0.field_0;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        store_h = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
        emit OwnershipTransferStarted(unresolved_8da5cb5b, arg0);
    }
    
    /// @custom:selector    0xfe6a42f1
    /// @custom:signature   Unresolved_fe6a42f1(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_fe6a42f1(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x80);
        require(true);
    }
    
    /// @custom:selector    0xd8f5bbae
    /// @custom:signature   withdrawsToken(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function withdrawsToken(address arg0) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        (bool success, bytes memory ret0) = address(store_a).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_c + ret0.length - var_c >= 0x20);
        (bool success, bytes memory ret0) = address(store_a).Unresolved_a9059cbb{ value: 0 }(arg0); // call
        if (!(!(var_h == 0x01 & ret0.length > 0x1f) & success)) {
            require(success, "TRANSFER_FAILED");
        } else {
            require(!(!store_a.code.length | ret0.length), "TRANSFER_FAILED");
        }
    }
}