// heimdall 0.9.2 (decompile), runtime code of 0x2982e4b5d3ccb14ea22c4fbb4c48fa038e5b6953, read at block 26,660,000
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
    uint256 public constant unresolved_b0d691fe = 547733466371960611141041528242004465362790066057;
    
    mapping(bytes32 => bytes32) storage_map_g;
    address public unresolved_8da5cb5b;
    bytes32 store_c;
    bool public unresolved_5c975abb;
    uint256 public unresolved_d087d288;
    mapping(bytes32 => bytes32) storage_map_f;
    uint256 public unresolved_3408e470;
    
    event Event_5db9ee0a();
    event Event_a7b6bdc5();
    event Event_67f7992f();
    event Event_01040e20();
    event Event_62e78cea();
    error CustomError_00000000();
    event Event_7f26b83f();
    event Event_8be0079c();
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public payable
    function Unresolved_8456cb59() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - (address(unresolved_8da5cb5b)), "Ownable: caller is not the owner");
        require(bytes1(unresolved_5c975abb), "Pausable: paused");
        unresolved_5c975abb = (uint248(unresolved_5c975abb)) | 0x01;
        emit Event_62e78cea(msg.sender);
    }
    
    /// @custom:selector    0xc399ec88
    /// @custom:signature   Unresolved_c399ec88() public payable returns (uint256)
    function Unresolved_c399ec88() public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).Unresolved_70a08231(var_b); // staticcall
        return 0;
        require(0x20 > ret0.length);
        require(((var_c + 0x20) > 0xffffffffffffffff) | ((var_c + 0x20) < var_c));
        uint256 var_c = var_c + 0x20;
        require(((var_c + 0x20) - var_c) < 0x20);
        return var_c.length;
    }
    
    /// @custom:selector    0x47e1da2a
    /// @custom:signature   Unresolved_47e1da2a(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_47e1da2a(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(!(msg.sender == 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789), "ReentrancyGuard: reentrant call");
        require(!(msg.sender == 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789), "ReentrancyGuard: reentrant call");
        require(store_c == 0x02, "ReentrancyGuard: reentrant call");
        store_c = 0x02;
        require(bytes1(unresolved_5c975abb), "Pausable: paused");
        require(arg0 == (arg1), CustomError_82d5d76a());
        require(!(arg0 == (arg1)), CustomError_82d5d76a());
        require(0 < (arg0));
        require(!0 < (arg0));
        require(address(0 + (arg0 + 0x20)) - (0 + (arg0 + 0x20)));
        require(!0 < (arg1));
        require(!0 < (arg2));
        require((arg2 + 0x20) + ((arg2 + 0x20) + 0) > 0xffffffffffffffff);
        require((arg2 + 0x20) + ((arg2 + 0x20) + 0) > 0xffffffffffffffff, CustomError_82d5d76a());
        require(((var_g + (uint248((0x20 + (0x1f + ((arg2 + 0x20) + ((arg2 + 0x20) + 0)))) + 0x1f))) > 0xffffffffffffffff) | ((var_g + (uint248((0x20 + (0x1f + ((arg2 + 0x20) + ((arg2 + 0x20) + 0)))) + 0x1f))) < var_g), CustomError_82d5d76a());
        uint256 var_g = var_g + (uint248((0x20 + (0x1f + ((arg2 + 0x20) + ((arg2 + 0x20) + 0)))) + 0x1f));
        require(!(address(0 + (arg0 + 0x20))), CustomError_82d5d76a());
        (bool success, bytes memory ret0) = address(0 + (arg0 + 0x20)).transfer(0 + (arg1 + 0x20));
        require(!ret0.length, CustomError_82d5d76a());
        require(ret0.length > 0xffffffffffffffff, CustomError_82d5d76a());
        require(((var_g + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_g + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_g), CustomError_82d5d76a());
        store_c = 0x01;
        require(!(msg.sender == (address(unresolved_8da5cb5b))), CustomError_7f5117bb());
    }
    
    /// @custom:selector    0x4a58db19
    /// @custom:signature   Unresolved_4a58db19() public payable returns (uint256)
    function Unresolved_4a58db19() public payable returns (uint256) {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(!address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).code.length);
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).{ value: msg.value }Unresolved_b760faf9(var_b); // call
        return ;
        if (var_c > 0xffffffffffffffff) {
            return ;
        }
    }
    
    /// @custom:selector    0x5d00bb12
    /// @custom:signature   Unresolved_5d00bb12(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5d00bb12(uint256 arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return !(!bytes1(storage_map_f[var_a]));
    }
    
    /// @custom:selector    0x18891544
    /// @custom:signature   Unresolved_18891544() public view returns (bytes memory)
    function Unresolved_18891544() public view returns (bytes memory) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        var_a = unresolved_3408e470;
        if (!storage_map_f[var_a]) {
            if (((storage_map_f[var_a] >> 0x01) < 0x20) == (storage_map_f[var_a])) {
                var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                if (!storage_map_f[var_a]) {
                    if (0x01 == (storage_map_f[var_a])) {
                        var_a = keccak256(var_a);
                        if (0 < (storage_map_f[var_a] >> 0x01)) {
                            if (((var_e + (uint248((((var_e + 0) + 0x20) - var_e) + 0x1f))) > 0xffffffffffffffff) | ((var_e + (uint248((((var_e + 0) + 0x20) - var_e) + 0x1f))) < var_e)) {
                                uint248 var_e = var_e + (uint248((((var_e + 0) + 0x20) - var_e) + 0x1f));
                                return abi.encodePacked(0x20, var_e.length);
                                if (((var_e + (uint248((0 - var_e) + 0x1f))) > 0xffffffffffffffff) | ((var_e + (uint248((0 - var_e) + 0x1f))) < var_e)) {
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x4d44560d
    /// @custom:signature   Unresolved_4d44560d(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4d44560d(address arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(address(arg0) - arg0);
        require(msg.sender - (address(unresolved_8da5cb5b)), "Ownable: caller is not the owner");
        require(!(address(arg0)), CustomError_acfdb444());
        (bool success, bytes memory ret0) = address(arg0).transfer(arg1);
        require(!ret0.length, CustomError_acfdb444());
        return ;
        require(ret0.length > 0xffffffffffffffff, CustomError_82d5d76a());
        require(((var_g + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_g + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_g), CustomError_82d5d76a());
    }
    
    /// @custom:selector    0x85cf4bda
    /// @custom:signature   Unresolved_85cf4bda() public view returns (bool)
    function Unresolved_85cf4bda() public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        var_a = unresolved_3408e470;
        if (!storage_map_f[var_a]) {
            if (((storage_map_f[var_a] >> 0x01) < 0x20) == (storage_map_f[var_a])) {
                var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                return !(!storage_map_f[var_a] >> 0x01);
            }
        }
    }
    
    /// @custom:selector    0xc4d66de8
    /// @custom:signature   Unresolved_c4d66de8(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c4d66de8(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(address(arg0) - arg0);
        require(!(bytes1(unresolved_5c975abb >> 0x10)), CustomError_82d5d76a());
        require(!(!bytes1(unresolved_5c975abb >> 0x10)), CustomError_82d5d76a());
        require(!address(this).code.length, CustomError_82d5d76a());
        require(!(0x01 == (bytes1(unresolved_5c975abb >> 0x08))), CustomError_82d5d76a());
        unresolved_5c975abb = (uint248(unresolved_5c975abb)) | 0x0100;
        require(!(bytes1(unresolved_5c975abb >> 0x10)), CustomError_82d5d76a());
        require(!(address(arg0)), CustomError_82d5d76a());
        unresolved_8da5cb5b = (address(arg0)) | (uint96(unresolved_8da5cb5b));
        emit Event_8be0079c(address(unresolved_8da5cb5b), address(arg0));
        emit Event_01040e20(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789, address(arg0), unresolved_3408e470);
        require(!(bytes1(unresolved_5c975abb >> 0x10)), CustomError_82d5d76a());
        unresolved_5c975abb = uint248(unresolved_5c975abb);
        emit Event_7f26b83f(0x01);
        require(!(!bytes1(unresolved_5c975abb >> 0x10)), "Initializable: contract is already initialized");
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable returns (uint256)
    function Unresolved_715018a6() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(msg.sender - (address(unresolved_8da5cb5b)), "Ownable: caller is not the owner");
        unresolved_8da5cb5b = uint96(unresolved_8da5cb5b);
        emit Event_8be0079c(address(unresolved_8da5cb5b), 0);
        return ;
    }
    
    /// @custom:selector    0x3a871cdd
    /// @custom:signature   Unresolved_3a871cdd(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    function Unresolved_3a871cdd(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0160, CustomError_756688fe());
        require(msg.sender - 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789, CustomError_756688fe());
        require(msg.data[arg0 + 0x24] - unresolved_d087d288, CustomError_756688fe());
        uint256 var_b = msg.data[arg0 + 0x24];
        require(bytes1(storage_map_g[var_b]), CustomError_1fb09b80());
        require(arg0 + (arg0 + 0x0140) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x0140) > 0xffffffffffffffff, CustomError_acfdb444());
        require(((var_f + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x0140)))) + 0x1f))) > 0xffffffffffffffff) | ((var_f + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x0140)))) + 0x1f))) < var_f), CustomError_acfdb444());
        uint256 var_f = var_f + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x0140)))) + 0x1f));
        var_g = msg.data[36:36];
        require(0 == (var_f.length == 0x41), CustomError_acfdb444());
        require(var_i > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, CustomError_acfdb444());
        require(!(0x05 > 0x03), CustomError_acfdb444());
        require(0x03, CustomError_acfdb444());
        require(0 - (address(unresolved_8da5cb5b)), CustomError_acfdb444());
        var_b = msg.data[arg0 + 0x24];
        var_c = 0x04;
        storage_map_g[var_b] = 0x01 | (uint248(storage_map_g[var_b]));
        require(unresolved_d087d288 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_acfdb444());
        unresolved_d087d288 = 0x01 + unresolved_d087d288;
        require(arg2, CustomError_acfdb444());
        (bool success, bytes memory ret0) = address(msg.sender).transfer(arg2);
        require(!ret0.length, CustomError_acfdb444());
        emit Event_67f7992f(arg1, msg.data[arg0 + 0x24], unresolved_3408e470);
        return 0x01;
        emit Event_67f7992f(arg1, msg.data[arg0 + 0x24], unresolved_3408e470);
        return 0x01;
        require(!(0x05 > 0x03), "ECDSA: invalid signature");
        require(0x02, "ECDSA: invalid signature");
        require(!(0x05 > 0x03), "ECDSA: invalid signature length");
        require(0x01, "ECDSA: invalid signature length");
        require(!(0x05 > 0x03), "ECDSA: invalid signature 's' value");
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(0x03 == 0x03, "ECDSA: invalid signature 's' value");
        address var_b = ecrecover(keccak256(var_b), bytes1(var_o), var_g, var_i);
        require(!var_c);
        if (!address(var_b)) {
        }
    }
    
    /// @custom:selector    0xd9caed12
    /// @custom:signature   Unresolved_d9caed12(address arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_d9caed12(address arg0, address arg1, uint256 arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(address(arg0) - arg0);
        require(address(arg1) - arg1);
        require(!(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789 == msg.sender), "ReentrancyGuard: reentrant call");
        require(!(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789 == msg.sender), "ReentrancyGuard: reentrant call");
        require(store_c == 0x02, "ReentrancyGuard: reentrant call");
        store_c = 0x02;
        require(bytes1(unresolved_5c975abb));
        require(!address(arg1));
        require(!arg2);
        require(address(arg0));
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(var_b); // staticcall
        require(0 < arg2, CustomError_f4d678b8());
        address var_c = address(arg1);
        var_a = 0x44;
        require(((var_f + 0x80) > 0xffffffffffffffff) | ((var_f + 0x80) < var_f));
        uint256 var_f = var_f + 0x80;
        require(((var_f + 0x40) > 0xffffffffffffffff) | ((var_f + 0x40) < var_f));
        var_f = var_f + 0x40;
        (bool success, bytes memory ret0) = address(arg0).{ value: 0 ether }Unresolved_a9059cbb(var_c); // call
        require(!ret0.length);
        require(!var_k);
        require(!var_k, "SafeERC20: ERC20 operation did not succeed");
        require(var_k, "SafeERC20: ERC20 operation did not succeed");
        require(((0x60 + var_k) - 0x60) < 0x20, "SafeERC20: ERC20 operation did not succeed");
        require(var_a - var_a, "SafeERC20: ERC20 operation did not succeed");
        require(!var_a, "SafeERC20: ERC20 operation did not succeed");
        emit Event_a7b6bdc5(address(arg0), address(arg1), arg2, unresolved_3408e470);
        store_c = 0x01;
        require(!(address(arg0).code.length), "Address: call to non-contract");
        require(ret0.length > 0xffffffffffffffff);
        require(((var_f + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_f + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_f));
        var_f = var_f + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f));
        require(!var_f.length);
        require(!var_f.length, "Address: call to non-contract");
        require(!(address(arg0).code.length), "Address: call to non-contract");
        require(var_f.length, "SafeERC20: ERC20 operation did not succeed");
        require(var_f.length, "SafeERC20: ERC20 operation did not succeed");
        emit Event_a7b6bdc5(address(arg0), address(arg1), arg2, unresolved_3408e470);
        store_c = 0x01;
        if (0x20 > ret0.length) {
        }
        require(address(this).balance < arg2, CustomError_f4d678b8());
        require(!(msg.sender == (address(unresolved_8da5cb5b))), CustomError_7f5117bb());
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public payable
    function Unresolved_3f4ba83a() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - (address(unresolved_8da5cb5b)), "Ownable: caller is not the owner");
        require(!(bytes1(unresolved_5c975abb)), "Pausable: not paused");
        unresolved_5c975abb = uint248(unresolved_5c975abb);
        emit Event_5db9ee0a(msg.sender);
    }
    
    /// @custom:selector    0x3fdbe58b
    /// @custom:signature   Unresolved_3fdbe58b(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_3fdbe58b(uint256 arg0) public view returns (bytes memory) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        uint256 var_a = arg0;
        require(!bytes1(storage_map_f[var_a]));
        require(((storage_map_f[var_a] >> 0x01) < 0x20) == (bytes1(storage_map_f[var_a])));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!bytes1(storage_map_f[var_a]));
        require(0x01 == (bytes1(storage_map_f[var_a])));
        var_a = keccak256(var_a);
        require(0 < (storage_map_f[var_a] >> 0x01));
        require(((var_e + (uint248((((var_e + 0) + 0x20) - var_e) + 0x1f))) > 0xffffffffffffffff) | ((var_e + (uint248((((var_e + 0) + 0x20) - var_e) + 0x1f))) < var_e));
        uint248 var_e = var_e + (uint248((((var_e + 0) + 0x20) - var_e) + 0x1f));
        return abi.encodePacked(0x20, var_e.length);
        require(((var_e + (uint248((0 - var_e) + 0x1f))) > 0xffffffffffffffff) | ((var_e + (uint248((0 - var_e) + 0x1f))) < var_e));
    }
    
    /// @custom:selector    0xb61d27f6
    /// @custom:signature   Unresolved_b61d27f6(address arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_b61d27f6(address arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(address(arg0) - arg0);
        require(arg2 > 0xffffffffffffffff);
        require(!(arg2 + 0x23) < msg.data.length);
        require(arg2 > 0xffffffffffffffff);
        require(((arg2 + (arg2)) + 0x24) > msg.data.length, "ReentrancyGuard: reentrant call");
        require(!(msg.sender == 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789), "ReentrancyGuard: reentrant call");
        require(!(msg.sender == 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789), "ReentrancyGuard: reentrant call");
        require(store_c == 0x02, "ReentrancyGuard: reentrant call");
        store_c = 0x02;
        require(bytes1(unresolved_5c975abb), CustomError_82d5d76a());
        require(arg2 > 0xffffffffffffffff, CustomError_82d5d76a());
        require(((var_g + (uint248((0x20 + (0x1f + (arg2))) + 0x1f))) > 0xffffffffffffffff) | ((var_g + (uint248((0x20 + (0x1f + (arg2))) + 0x1f))) < var_g), CustomError_82d5d76a());
        uint256 var_g = var_g + (uint248((0x20 + (0x1f + (arg2))) + 0x1f));
        uint256 var_a = (arg2);
        require((arg2 + 0x24) + var_a > msg.data.length, CustomError_82d5d76a());
        require(!(address(arg0)), CustomError_82d5d76a());
        (bool success, bytes memory ret0) = address(arg0).transfer(arg1);
        require(!ret0.length, CustomError_82d5d76a());
        require(ret0.length > 0xffffffffffffffff, CustomError_82d5d76a());
        require(((var_g + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_g + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_g), CustomError_82d5d76a());
        require(!(msg.sender == (address(unresolved_8da5cb5b))), CustomError_7f5117bb());
    }
    
    /// @custom:selector    0x04a6e098
    /// @custom:signature   Unresolved_04a6e098(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_04a6e098(uint256 arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        require(!bytes1(storage_map_f[var_a]));
        require(((storage_map_f[var_a] >> 0x01) < 0x20) == (bytes1(storage_map_f[var_a])));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        return !(!storage_map_f[var_a] >> 0x01);
    }
}