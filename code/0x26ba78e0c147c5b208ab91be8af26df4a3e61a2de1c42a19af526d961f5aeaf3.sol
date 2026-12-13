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
    uint256 public constant MAX_NFTS = 50;
    string public constant NAME = 0xBytes([77, 97, 120, 71, 117, 97, 114, 100]);
    uint256 public constant unresolved_b9add4b7 = 50;
    uint256 public constant unresolved_f47c84c5 = 50;
    
    address public autoForwardRecipient; // storage slot: 0xbc92482753fec7511a2845b338dc74f9a71ac96c4a26f56f54b3628bda0ed802
    bytes32 store_f; // storage slot: 0xbc92482753fec7511a2845b338dc74f9a71ac96c4a26f56f54b3628bda0ed802
    address store_c; // storage slot: var_a
    bytes32 store_g; // storage slot: var_a
    uint256 tstore_a; // storage slot: unknown
    uint8 store_d; // storage slot: var_a
    
    mapping(address => mapping(address => bytes32)) storage_map_a; // storage slot: 0x00
    mapping(address => bytes32) storage_map_e; // storage slot: 0xbc92482753fec7511a2845b338dc74f9a71ac96c4a26f56f54b3628bda0ed801
    
    error ExecuteFailed(bytes);
    event AccountBlocked(address);
    event AccountUnblocked(address);
    event AutoForwardRecipientUpdated(address, address);
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_8be0079c();
    event Rescued(address, address, address, uint256);
    
    /// @custom:selector    0xbe0c742c
    /// @custom:signature   accountNonces(address arg0, address arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function accountNonces(address arg0, address arg1) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        var_c = storage_map_a[arg0][arg1];
        return var_c;
    }
    
    /// @custom:selector    0x7c0a893d
    /// @custom:signature   blockAccount(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function blockAccount(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(address(this) - 0xfe19cc85d172085b60836ec91a6d035ddead), CustomError_82b42900());
        require(!(msg.sender - store_c), CustomError_82b42900());
        require(!store_d, CustomError_ab35696f());
        storage_map_e[arg0] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_e[arg0];
        emit AccountBlocked(arg0);
    }
    
    /// @custom:selector    0xe5962195
    /// @custom:signature   blocked(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function blocked(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_e[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x14c0f80c
    /// @custom:signature   executeMoveERC20(address arg0, address[] arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function executeMoveERC20(address arg0, address[] arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(!(msg.sender - 0xfe19cc85d172085b60836ec91a6d035ddead), CustomError_82b42900());
        if (0 < msg.data[0x04 + arg1]) {
            if (0 < msg.data[0x04 + arg1]) {
                require(!(address(msg.data[0x04 + arg1 + 0x20]) - msg.data[0x04 + arg1 + 0x20]));
                uint256 var_e = var_f + 0x44 - var_f + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0;
                if (!(var_f + (var_f + 0x44 - var_f + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_f + (var_f + 0x44 - var_f + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_f)) {
                    (bool success, bytes memory ret0) = address(msg.data[0x04 + arg1 + 0x20]).Unresolved_70a08231(address(this)); // staticcall
                    if (!ret0.length && !success) {
                        if (!success) {
                            if (0 < msg.data[0x04 + arg1]) {
                                require(address(msg.data[0x04 + arg1 + 0x20]) - msg.data[0x04 + arg1 + 0x20]);
                            }
                        } else {
                            require(0x60 + var_g + 0x20 - 0x80 >= 0x20);
                            if (var_e) {
                                (bool success, bytes memory ret0) = address(msg.data[0x04 + arg1 + 0x20]).Unresolved_a9059cbb(arg0); // call
                            }
                        }
                    }
                }
            }
        } else {
            require(!address(this).balance, CustomError_c2caa2a6());
            require(0, CustomError_c2caa2a6());
        }
    }
    
    /// @custom:selector    0x0771b0c4
    /// @custom:signature   setAutoForwardRecipient(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setAutoForwardRecipient(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(address(this) - 0xfe19cc85d172085b60836ec91a6d035ddead), CustomError_82b42900());
        require(!(msg.sender - store_c), CustomError_82b42900());
        require(!store_d, CustomError_ab35696f());
        require(arg0 != 0xfe19cc85d172085b60836ec91a6d035ddead, CustomError_9c8d2cd2());
        store_f = arg0 | store_f & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit AutoForwardRecipientUpdated(autoForwardRecipient, arg0);
    }
    
    /// @custom:selector    0x4d78fdc6
    /// @custom:signature   unblockAccount(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function unblockAccount(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(address(this) - 0xfe19cc85d172085b60836ec91a6d035ddead), CustomError_82b42900());
        require(!(msg.sender - store_c), CustomError_82b42900());
        require(!store_d, CustomError_ab35696f());
        storage_map_e[arg0] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_e[arg0];
        emit AccountUnblocked(arg0);
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)));
        if ((arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) != 0x01ffc9a700000000000000000000000000000000000000000000000000000000) {
            return 0x1626ba7e00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        } else {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x07e4293f
    /// @custom:signature   Unresolved_07e4293f(address arg0, uint256 arg1, address arg2, uint256 arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_07e4293f(address arg0, uint256 arg1, address arg2, uint256 arg3) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(!(arg2 - arg2));
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require(!(msg.sender - 0xfe19cc85d172085b60836ec91a6d035ddead), CustomError_82b42900());
        uint256 var_c = msg.data[0x04 + arg3 + 0x20:0x04 + arg3 + 0x20 + msg.data[0x04 + arg3]];
        payable(address(arg2)).transfer(msg.value);
        require(success, CustomError_360e42e1());
        if (0 < msg.data[0x04 + arg1]) {
            if (0 < msg.data[0x04 + arg1]) {
                require(!(address(msg.data[0x04 + arg1 + 0x20]) - msg.data[0x04 + arg1 + 0x20]));
                (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg1 + 0x20])).Unresolved_70a08231(address(this)); // staticcall
                require(success);
                if (success) {
                    if (!(var_b + 0x20 > 0xffffffffffffffff | var_b + 0x20 < var_b)) {
                        uint256 var_b = var_b + 0x20;
                        require(var_b + 0x20 - var_b >= 0x20);
                        if (var_c) {
                            (bool success, bytes memory ret0) = address(msg.data[0x04 + arg1 + 0x20]).Unresolved_a9059cbb(arg0); // call
                            revert CustomError_90b8ec18();
                        } else {
                            if (0 < msg.data[0x04 + arg1]) {
                                require(address(msg.data[0x04 + arg1 + 0x20]) - msg.data[0x04 + arg1 + 0x20]);
                            }
                        }
                    }
                } else {
                    (bool success, bytes memory ret0) = address(msg.data[0x04 + arg1 + 0x20]).Unresolved_a9059cbb(arg0, 0); // call
                    require((!ret0.length | ret0.length > 0x1f & 0x4e487b7100000000000000000000000000000000000000000000000000000000 == 0x01) & success, CustomError_90b8ec18());
                    if (0 < msg.data[0x04 + arg1]) {
                        require(address(msg.data[0x04 + arg1 + 0x20]) - msg.data[0x04 + arg1 + 0x20]);
                    }
                }
            }
        } else {
            if (address(this).balance) {
                require(address(this).balance, CustomError_c2caa2a6());
                payable(address(arg0)).transfer(address(this).balance);
                if (!ret0.length) {
                    require(success, CustomError_90b8ec18());
                    emit Rescued(address(this), arg0, 0, address(this).balance);
                    require(0x01, CustomError_c2caa2a6());
                }
            } else {
                require(0, CustomError_c2caa2a6());
            }
        }
    }
    
    /// @custom:selector    0x13cfc55e
    /// @custom:signature   Unresolved_13cfc55e(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_13cfc55e(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg0] << 0x05) + (0x04 + arg0) + 0x20 <= msg.data.length);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(!(msg.sender - 0xfe19cc85d172085b60836ec91a6d035ddead), CustomError_82b42900());
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(!(address(msg.data[0x04 + arg0 + 0x20]) - msg.data[0x04 + arg0 + 0x20]));
            if (0 < msg.data[0x04 + arg1] && 0 < msg.data[0x04 + arg2]) {
                require(msg.data[0x04 + arg2 + 0x20] < msg.data.length - (0x04 + arg2 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]] <= 0xffffffffffffffff);
                require(0x20 + (0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]) <= msg.data.length - msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]]);
                uint256 var_d = msg.data[0x20 + (0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]):0x20 + (0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]) + msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]]];
                payable(address(msg.data[0x04 + arg0 + 0x20])).transfer(msg.data[0x04 + arg1 + 0x20]);
                if (!ret0.length) {
                    require(var_f, CustomError_d4a7b93f());
                } else {
                    if (ret0.length <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                        require(var_d, CustomError_d4a7b93f());
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x150b7a02
    /// @custom:signature   Unresolved_150b7a02(address arg0, address arg1, uint256 arg2) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_150b7a02(address arg0, address arg1, uint256 arg2) public pure returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require(0xfe19cc85d172085b60836ec91a6d035ddead != address(this), CustomError_82b42900());
        return 0x150b7a0200000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(0xfe19cc85d172085b60836ec91a6d035ddead != address(this), CustomError_82b42900());
        if (msg.data[0x04 + arg1 + 0x20 + 0x40] >= 0x1b) {
            if (msg.data[0x04 + arg1 + 0x20 + 0x20] > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                if (0 == address(this)) {
                    return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                } else {
                    return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                }
            } else {
                uint8 var_d = uint8(msg.data[0x04 + arg1 + 0x20 + 0x40]);
                uint256 var_e = msg.data[0x04 + arg1 + 0x20];
                uint256 var_f = msg.data[0x04 + arg1 + 0x20 + 0x20];
                revert();
            }
        }
    }
    
    /// @custom:selector    0x325ac9d4
    /// @custom:signature   Unresolved_325ac9d4(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_325ac9d4(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require(!tstore_a, CustomError_ab143c06());
        tstore_a = 0x01;
        require(!store_d, CustomError_ab35696f());
        require(!(address(this) - 0xfe19cc85d172085b60836ec91a6d035ddead), CustomError_82b42900());
        require(arg1, CustomError_9c8d2cd2());
        require(arg0 != arg1, CustomError_952612f5());
        require(msg.data[0x04 + arg2], CustomError_c1ab6dc1());
        require(0x32 >= msg.data[0x04 + arg2], CustomError_748e67b2());
        require(block.timestamp <= arg3, CustomError_0819bdcd());
        if (0 < msg.data[0x04 + arg2]) {
            if (0 < msg.data[0x04 + arg2]) {
                require(address(msg.data[0x04 + arg2 + 0x20]) - msg.data[0x04 + arg2 + 0x20], CustomError_c1ab6dc1());
            }
        } else {
            address var_d = arg0.code[0:0x17];
            uint256 var_c = var_c + 0x20;
            require(var_d >> 0xe8 == 0xef0100 & var_e >> 0x60 == 0xfe19cc85d172085b60836ec91a6d035ddead, CustomError_4121bb0b());
            require(!storage_map_e[arg0].field_0, CustomError_a4dedaeb());
        }
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public payable
    function Unresolved_3f4ba83a() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(!(address(this) - 0xfe19cc85d172085b60836ec91a6d035ddead), CustomError_82b42900());
        require(!(msg.sender - store_c), CustomError_82b42900());
        if (store_d) {
            store_g = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_g;
            emit Event_5db9ee0a(address(this));
        }
    }
    
    /// @custom:selector    0x443bf3fe
    /// @custom:signature   Unresolved_443bf3fe(address arg0, address arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_443bf3fe(address arg0, address arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xe0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(!(arg3 - arg3));
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require(arg6 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg6] <= 0xffffffffffffffff);
        require(!tstore_a, CustomError_ab143c06());
        tstore_a = 0x01;
        require(!store_d, CustomError_ab35696f());
        require(!(address(this) - 0xfe19cc85d172085b60836ec91a6d035ddead), CustomError_82b42900());
        require(arg1, CustomError_9c8d2cd2());
        require(arg0 != arg1, CustomError_952612f5());
        require(msg.data[0x04 + arg2] <= 0x32, CustomError_748e67b2());
        require(arg5 >= block.timestamp, CustomError_0819bdcd());
        if (0 < msg.data[0x04 + arg2]) {
            if (0 < msg.data[0x04 + arg2]) {
                require(address(msg.data[0x04 + arg2 + 0x20]) - msg.data[0x04 + arg2 + 0x20], CustomError_c1ab6dc1());
            }
        } else {
            require(arg3, CustomError_73812dbe());
            require(0xfe19cc85d172085b60836ec91a6d035ddead != arg3, CustomError_73812dbe());
            address var_d = arg0.code[0:0x17];
            uint256 var_c = var_c + 0x20;
            require(var_d >> 0xe8 == 0xef0100 & var_e >> 0x60 == 0xfe19cc85d172085b60836ec91a6d035ddead, CustomError_4121bb0b());
            require(!storage_map_e[arg0].field_0, CustomError_a4dedaeb());
        }
    }
    
    /// @custom:selector    0x53a4f893
    /// @custom:signature   Unresolved_53a4f893(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_53a4f893(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xc0);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg3] << 0x05) + (0x04 + arg3) + 0x20 <= msg.data.length);
        require(arg5 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg5] <= 0xffffffffffffffff);
        require(!tstore_a, CustomError_ab143c06());
        tstore_a = 0x01;
        require(!store_d, CustomError_ab35696f());
        require(!(address(this) - 0xfe19cc85d172085b60836ec91a6d035ddead), CustomError_82b42900());
        require(msg.data[0x04 + arg1], CustomError_73812dbe());
        require(msg.data[0x04 + arg1] == msg.data[0x04 + arg2], CustomError_73812dbe());
        require(msg.data[0x04 + arg1] <= 0x32, CustomError_748e67b2());
        require(arg4 >= block.timestamp, CustomError_0819bdcd());
        if (0 < msg.data[0x04 + arg1]) {
            if (0 < msg.data[0x04 + arg1]) {
                require(address(msg.data[0x04 + arg1 + 0x20]) - msg.data[0x04 + arg1 + 0x20], CustomError_73812dbe());
            }
        } else {
            address var_d = arg0.code[0:0x17];
            uint256 var_c = var_c + 0x20;
            require(var_d >> 0xe8 == 0xef0100 & var_e >> 0x60 == 0xfe19cc85d172085b60836ec91a6d035ddead, CustomError_4121bb0b());
            require(!storage_map_e[arg0].field_0, CustomError_a4dedaeb());
            if (msg.data[0x04 + arg3] <= 0xffffffffffffffff && !(var_c + (0x20 + (msg.data[0x04 + arg3] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (msg.data[0x04 + arg3] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                uint256 var_c = var_c + (0x20 + (var_g << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                uint256 var_g = msg.data[0x04 + arg3];
                if (msg.data[0x04 + arg3] <= 0xffffffffffffffff && (0 < msg.data[0x04 + arg3] && 0 < msg.data[0x04 + arg3])) {
                    require(msg.data[0x04 + arg3 + 0x20] < msg.data.length - (0x04 + arg3 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                    require(msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]] <= 0xffffffffffffffff);
                    require(0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]) <= msg.data.length - msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]]);
                }
            }
        }
    }
    
    /// @custom:selector    0x53be6747
    /// @custom:signature   Unresolved_53be6747(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_53be6747(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0100);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg3] << 0x05) + (0x04 + arg3) + 0x20 <= msg.data.length);
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg4] << 0x05) + (0x04 + arg4) + 0x20 <= msg.data.length);
        require(arg5 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg5] <= 0xffffffffffffffff);
        require(arg7 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg7] <= 0xffffffffffffffff);
        require(!tstore_a, CustomError_ab143c06());
        tstore_a = 0x01;
        require(!store_d, CustomError_ab35696f());
        require(!(address(this) - 0xfe19cc85d172085b60836ec91a6d035ddead), CustomError_82b42900());
        require(arg1, CustomError_9c8d2cd2());
        require(arg0 != arg1, CustomError_952612f5());
        require(msg.data[0x04 + arg2], CustomError_c1ab6dc1());
        require(0x32 >= msg.data[0x04 + arg2], CustomError_748e67b2());
        require(block.timestamp <= arg6, CustomError_0819bdcd());
        require(msg.data[0x04 + arg2] == msg.data[0x04 + arg3], CustomError_c1ab6dc1());
        if (0 < msg.data[0x04 + arg2]) {
            if (0 < msg.data[0x04 + arg2]) {
                require(address(msg.data[0x04 + arg2 + 0x20]) - msg.data[0x04 + arg2 + 0x20], CustomError_c1ab6dc1());
            }
        } else {
            address var_d = arg0.code[0:0x17];
            uint256 var_c = var_c + 0x20;
            require(var_d >> 0xe8 == 0xef0100 & var_e >> 0x60 == 0xfe19cc85d172085b60836ec91a6d035ddead, CustomError_4121bb0b());
            require(!storage_map_e[arg0].field_0, CustomError_a4dedaeb());
        }
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_d;
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public payable
    function Unresolved_8456cb59() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(!(address(this) - 0xfe19cc85d172085b60836ec91a6d035ddead), CustomError_82b42900());
        require(!(msg.sender - store_c), CustomError_82b42900());
        require(!store_d, CustomError_ab35696f());
        store_g = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_g;
        emit Event_62e78cea(address(this));
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   Unresolved_8da5cb5b() public view returns (address)
    function Unresolved_8da5cb5b() public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_c;
    }
    
    /// @custom:selector    0x9db1fa0a
    /// @custom:signature   Unresolved_9db1fa0a(address arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_9db1fa0a(address arg0, uint256 arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(!(msg.sender - 0xfe19cc85d172085b60836ec91a6d035ddead), CustomError_82b42900());
        if (0 < msg.data[0x04 + arg1] && 0 < msg.data[0x04 + arg1]) {
            require(!(address(msg.data[0x04 + arg1 + 0x20]) - msg.data[0x04 + arg1 + 0x20]));
            if (0 < msg.data[0x04 + arg2] && !(var_h + (var_h + 0x84 - var_h + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_h + (var_h + 0x84 - var_h + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_h)) {
                (bool success, bytes memory ret0) = address(msg.data[0x04 + arg1 + 0x20]).Unresolved_42842e0e(address(this)); // call
                if (!ret0.length && !success) {
                    require(var_i, CustomError_d4a7b93f());
                }
            }
        }
    }
    
    /// @custom:selector    0xabb17265
    /// @custom:signature   Unresolved_abb17265(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_abb17265(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg3] << 0x05) + (0x04 + arg3) + 0x20 <= msg.data.length);
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require(!(msg.sender - 0xfe19cc85d172085b60836ec91a6d035ddead), CustomError_82b42900());
        if (0 < msg.data[0x04 + arg1] && 0 < msg.data[0x04 + arg1]) {
            require(address(msg.data[0x04 + arg1 + 0x20]) - msg.data[0x04 + arg1 + 0x20]);
        }
    }
    
    /// @custom:selector    0xbc197c81
    /// @custom:signature   Unresolved_bc197c81(address arg0, address arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_bc197c81(address arg0, address arg1, uint256 arg2, uint256 arg3) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(arg3 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xd828435d
    /// @custom:signature   Unresolved_d828435d(address arg0, address arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d828435d(address arg0, address arg1) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        var_c = storage_map_a[arg0][arg1];
        return var_c;
    }
    
    /// @custom:selector    0xf23a6e61
    /// @custom:signature   Unresolved_f23a6e61(address arg0, address arg1, uint256 arg2) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_f23a6e61(address arg0, address arg1, uint256 arg2) public pure returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require(0xfe19cc85d172085b60836ec91a6d035ddead != address(this), CustomError_82b42900());
        return 0xf23a6e6100000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(address(this) - 0xfe19cc85d172085b60836ec91a6d035ddead), CustomError_82b42900());
        require(!(msg.sender - store_c), CustomError_82b42900());
        require(!store_d, CustomError_ab35696f());
        require(arg0, CustomError_9c8d2cd2());
        store_g = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g;
        emit Event_8be0079c(store_c, arg0);
    }
    
    /// @custom:selector    0xf5fc7202
    /// @custom:signature   Unresolved_f5fc7202(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_f5fc7202(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xc0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg3] << 0x05) + (0x04 + arg3) + 0x20 <= msg.data.length);
        require(arg5 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg5] <= 0xffffffffffffffff);
        require(!tstore_a, CustomError_ab143c06());
        tstore_a = 0x01;
        require(!store_d, CustomError_ab35696f());
        require(!(address(this) - 0xfe19cc85d172085b60836ec91a6d035ddead), CustomError_82b42900());
        require(arg1, CustomError_9c8d2cd2());
        require(arg0 != arg1, CustomError_952612f5());
        require(msg.data[0x04 + arg2], CustomError_c1ab6dc1());
        require(0x32 >= msg.data[0x04 + arg2], CustomError_748e67b2());
        require(block.timestamp <= arg4, CustomError_0819bdcd());
        require(msg.data[0x04 + arg2] == msg.data[0x04 + arg3], CustomError_c1ab6dc1());
        if (0 < msg.data[0x04 + arg2]) {
            if (0 < msg.data[0x04 + arg2]) {
                require(address(msg.data[0x04 + arg2 + 0x20]) - msg.data[0x04 + arg2 + 0x20], CustomError_c1ab6dc1());
            }
        } else {
            address var_d = arg0.code[0:0x17];
            uint256 var_c = var_c + 0x20;
            require(var_d >> 0xe8 == 0xef0100 & var_e >> 0x60 == 0xfe19cc85d172085b60836ec91a6d035ddead, CustomError_4121bb0b());
            require(!storage_map_e[arg0].field_0, CustomError_a4dedaeb());
        }
    }
    
    /// @custom:selector    0xfe1f0c5c
    /// @custom:signature   Unresolved_fe1f0c5c(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_fe1f0c5c(address arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        if (store_d) {
            return 0;
        } else {
            return autoForwardRecipient;
        }
    }
}