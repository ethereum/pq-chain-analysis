// heimdall 0.9.2 (decompile), runtime code of 0xf2b58333b0da44b407efb0178f4d9052957bb05a, read at block 26,680,000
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
    uint256 public constant SELL_INTENT_TYPEHASH = 57650275255563416264860037285534509375027726931350431995719243391446205179397;
    
    mapping(bytes32 => bytes32) storage_map_e;
    address public user;
    bytes32 store_c;
    address public factory;
    mapping(bytes32 => bytes32) storage_map_f;
    uint256 public unresolved_332fd165;
    
    error IntentExpired();
    event Refunded(address, address, uint256);
    event Event_0d66d447();
    
    /// @custom:selector    0x61fa91de
    /// @custom:signature   Unresolved_61fa91de(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    function Unresolved_61fa91de(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10) public payable {
        require(!arg6 > 0xffffffffffffffff);
        require(!(arg6) > 0xffffffffffffffff);
        require(arg7 == (bytes1(arg7)));
        require(!arg10 > 0xffffffffffffffff);
        require(!(arg10) > 0xffffffffffffffff);
        (bool success, bytes memory ret0) = address(factory).operator(); // staticcall
        uint256 var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!(((var_b + ret0.length) - var_b) < 0x20), CustomError_7c214f04());
        require(var_b.length == (address(var_b.length)), CustomError_7c214f04());
        require(address(msg.sender) == (address(var_b.length)), CustomError_7c214f04());
        require(store_c - 0x02, CustomError_3ee5aeb5());
        store_c = 0x02;
        require(!0x20 < 0x20);
        require(arg0 == (address(arg0)));
        uint256 var_d = address(arg0);
        (bool success, bytes memory ret0) = address(factory).Unresolved_f039e9aa(var_d); // staticcall
        var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!(((var_b + ret0.length) - var_b) < 0x20), CustomError_85b351cb());
        require(var_b.length == var_b.length, CustomError_85b351cb());
        require(var_b.length, CustomError_85b351cb());
        require(!(block.timestamp > arg4), CustomError_4bd574ec());
        require(arg5 == unresolved_332fd165, CustomError_4bd574ec());
        require(!0x20 < 0x20);
        require(arg0 == (address(arg0)));
        require(!0x20 < 0x20);
        require(arg3 == (address(arg3)));
        var_b = 0x0100 + var_b;
        var_b = 0xc0 + var_b;
        var_y = msg.data[36:36];
        require(0x41 - (var_aa), CustomError_977ed14b());
        require(!(var_ab > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0), CustomError_977ed14b());
        require(!(0x03 > 0x03), CustomError_977ed14b());
        require(0x03, CustomError_977ed14b());
        require(0 == (address(user)), CustomError_977ed14b());
        require(!(0x01 > (arg5 + 0x01)), CustomError_f645eedf());
        require(!(0x03 > 0x03), CustomError_f645eedf());
        require(0x02, CustomError_f645eedf());
        require(!(0x03 > 0x03), CustomError_fce698f7());
        require(0x01, CustomError_fce698f7());
        require(!(0x03 > 0x03), CustomError_d78bce0c());
        require(0, CustomError_d78bce0c());
        require(var_al);
        if (address(var_am)) {
        }
    }
    
    /// @custom:selector    0x07a2792e
    /// @custom:signature   Unresolved_07a2792e() public payable
    function Unresolved_07a2792e() public payable {
        require(msg.sender == (address(user)), CustomError_7aafae97());
        if (unresolved_332fd165 + 0x01) {
            unresolved_332fd165 = 0x01 + unresolved_332fd165;
            emit Event_0d66d447(0x01 + unresolved_332fd165);
        }
    }
    
    /// @custom:selector    0xffc5668e
    /// @custom:signature   Unresolved_ffc5668e(address arg0, uint256 arg1, uint256 arg2, bool arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_ffc5668e(address arg0, uint256 arg1, uint256 arg2, bool arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public payable {
        require(arg0 == (address(arg0)));
        require(arg3 == (bytes1(arg3)));
        require(!arg6 > 0xffffffffffffffff);
        require(!(arg6) > 0xffffffffffffffff);
        (bool success, bytes memory ret0) = address(factory).operator(); // staticcall
        uint256 var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!(((var_b + ret0.length) - var_b) < 0x20), CustomError_7c214f04());
        require(var_b.length == (address(var_b.length)), CustomError_7c214f04());
        require(address(msg.sender) == (address(var_b.length)), CustomError_7c214f04());
        require(store_c - 0x02, CustomError_3ee5aeb5());
        store_c = 0x02;
        address var_d = address(arg0);
        (bool success, bytes memory ret0) = address(factory).Unresolved_f039e9aa(var_d); // staticcall
        var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!(((var_b + ret0.length) - var_b) < 0x20), CustomError_85b351cb());
        require(var_b.length == var_b.length, CustomError_85b351cb());
        require(var_b.length, CustomError_85b351cb());
        require(!block.timestamp > arg2);
        address var_f = address(user);
        require(address(arg0).code.length);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_d505accf(var_f); // call
        var_f = address(user);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_7ecebe00(var_f); // staticcall
        var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!(((var_b + ret0.length) - var_b) < 0x20), CustomError_b78cb0dd());
        require(0 - var_b.length, CustomError_b78cb0dd());
        require(!(var_b.length - 0x01) > var_b.length);
        var_o = 0x11;
        (bool success, bytes memory ret0) = address(arg0).fopwCDKKK(); // staticcall
        var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!(((var_b + ret0.length) - var_b) < 0x20), CustomError_b78cb0dd());
        require(0, CustomError_b78cb0dd());
        var_n = keccak256(var_z);
        require(!(bytes1(storage_map_e[var_n])), CustomError_b78cb0dd());
        var_n = keccak256(var_z);
        storage_map_e[var_n] = 0x01 | (uint248(storage_map_e[var_n]));
        address var_ad = address(user);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_dd62ed3e(var_ad); // staticcall
        var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!(((var_b + ret0.length) - var_b) < 0x20), CustomError_b78cb0dd());
        require(!(var_b.length < arg1), CustomError_b78cb0dd());
        address var_ag = address(user);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd(var_ag); // call
        require(!ret0.length, CustomError_5274afe7());
        require(!(!address(arg0).code.length), CustomError_5274afe7());
        (bool success, bytes memory ret0) = address(arg0).pricePerShare(); // staticcall
        var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!((var_b + ret0.length) - var_b) < 0x40);
        require(var_ak == (var_ak));
        require(var_ak, CustomError_19abf40e());
        require(!(var_ak), CustomError_19abf40e());
        require(0 - (((arg1 * var_b.length) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - (var_b.length * arg1) - (((arg1 * var_b.length) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < (var_b.length * arg1))));
        require(0x0c9f2c9cd04674edea40000000 > (((arg1 * var_b.length) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - (var_b.length * arg1) - (((arg1 * var_b.length) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < (var_b.length * arg1))));
        uint256 var_ab = var_o ^ (!0x0c9f2c9cd04674edea40000000 * 0x03);
        (bool success, bytes memory ret0) = address(arg0).exitFeeBps(); // staticcall
        var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!((var_b + ret0.length) - var_b) < 0x20);
        require(var_b.length == (uint16(var_b.length)));
        require(!(0x2710 - (uint16(var_b.length))) > 0xffff);
        require(uint16(0x2710 - (var_b.length)) == (uint16(0x2710 - (var_b.length)) * (((var_b.length * arg1) - ((arg1 * var_b.length) % 0x0c9f2c9cd04674edea40000000) / 0x40000000) | (((arg1 * var_b.length) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - (var_b.length * arg1) - (((arg1 * var_b.length) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < (var_b.length * arg1)) - (((arg1 * var_b.length) % 0x0c9f2c9cd04674edea40000000) > (var_b.length * arg1)) * 0x0400000000000000000000000000000000000000000000000000000000) * 0x7d33c22789773a07feda8b6f0930e26fa397c439f1d5cf4b2eb27d7306d2dc99) / (((var_b.length * arg1) - ((arg1 * var_b.length) % 0x0c9f2c9cd04674edea40000000) / 0x40000000) | (((arg1 * var_b.length) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - (var_b.length * arg1) - (((arg1 * var_b.length) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < (var_b.length * arg1)) - (((arg1 * var_b.length) % 0x0c9f2c9cd04674edea40000000) > (var_b.length * arg1)) * 0x0400000000000000000000000000000000000000000000000000000000) * 0x7d33c22789773a07feda8b6f0930e26fa397c439f1d5cf4b2eb27d7306d2dc99)) | (!(((var_b.length * arg1) - ((arg1 * var_b.length) % 0x0c9f2c9cd04674edea40000000) / 0x40000000) | (((arg1 * var_b.length) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - (var_b.length * arg1) - (((arg1 * var_b.length) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < (var_b.length * arg1)) - (((arg1 * var_b.length) % 0x0c9f2c9cd04674edea40000000) > (var_b.length * arg1)) * 0x0400000000000000000000000000000000000000000000000000000000)) * 0x7d33c22789773a07feda8b6f0930e26fa397c439f1d5cf4b2eb27d7306d2dc99));
        require(0x2710);
        (bool success, bytes memory ret0) = address(factory / 0x01).maxSlippageBps(); // staticcall
        require(0x0c9f2c9cd04674edea40000000);
        var_n = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        (bool success, bytes memory ret0) = address(arg0).exitFeeBps(); // staticcall
        require(!(!0x01 == var_n), CustomError_5274afe7());
        require(!(arg5 > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0), CustomError_b78cb0dd());
        require(address(user) == 0, CustomError_b78cb0dd());
        require(var_ab);
        if (address(var_as)) {
        }
        var_f = address(user);
        (bool success, bytes memory ret0) = address(arg0).nonces(var_f); // staticcall
    }
    
    /// @custom:selector    0xfa89401a
    /// @custom:signature   refund(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function refund(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(store_c - 0x02, CustomError_3ee5aeb5());
        store_c = 0x02;
        require(msg.sender == (address(user)));
        (bool success, bytes memory ret0) = address(factory / 0x01).operator(); // staticcall
        uint256 var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!(((var_b + ret0.length) - var_b) < 0x20), CustomError_ea8e4eb5());
        require(var_b.length == (address(var_b.length)), CustomError_ea8e4eb5());
        require(!(!(address(msg.sender)) == (address(var_b.length))), CustomError_ea8e4eb5());
        address var_d = address(this);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(var_d); // staticcall
        var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!((var_b + ret0.length) - var_b) < 0x20);
        address var_e = address(user);
        var_b = 0x64 + var_b;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(var_e); // call
        require(!ret0.length, CustomError_5274afe7());
        require(!(!address(arg0).code.length), CustomError_5274afe7());
        emit Refunded(address(user), address(arg0), var_b.length);
        store_c = 0x01;
        require(!(!0x01 == var_l), CustomError_5274afe7());
        emit Refunded(address(user), address(arg0), var_b.length);
        store_c = 0x01;
    }
    
    /// @custom:selector    0xf698da25
    /// @custom:signature   domainSeparator() public view returns (uint256)
    function domainSeparator() public view returns (uint256) {
        return keccak256(var_i);
    }
    
    /// @custom:selector    0x485cc955
    /// @custom:signature   Unresolved_485cc955(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_485cc955(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x0d8dd2d3
    /// @custom:signature   Unresolved_0d8dd2d3(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_0d8dd2d3(uint256 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_f[var_b]));
    }
    
    /// @custom:selector    0x1cb6851d
    /// @custom:signature   Unresolved_1cb6851d(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_1cb6851d(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(arg0 == (address(arg0)));
        require(!arg2 > 0xffffffffffffffff);
        require(!(arg2) > 0xffffffffffffffff);
        (bool success, bytes memory ret0) = address(factory).operator(); // staticcall
        uint256 var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!(((var_b + ret0.length) - var_b) < 0x20), CustomError_7c214f04());
        require(var_b.length == (address(var_b.length)), CustomError_7c214f04());
        require(address(msg.sender) == (address(var_b.length)), CustomError_7c214f04());
        require(store_c - 0x02, CustomError_3ee5aeb5());
        store_c = 0x02;
        address var_d = address(arg0);
        (bool success, bytes memory ret0) = address(factory).Unresolved_f039e9aa(var_d); // staticcall
        var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!(((var_b + ret0.length) - var_b) < 0x20), CustomError_85b351cb());
        require(var_b.length == var_b.length, CustomError_85b351cb());
        require(var_b.length, CustomError_85b351cb());
        (bool success, bytes memory ret0) = address(arg0).pricePerShare(); // staticcall
        var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!((var_b + ret0.length) - var_b) < 0x40);
        require(var_f == (var_f));
        require(var_f, CustomError_19abf40e());
        require(!(var_f), CustomError_19abf40e());
        require((arg1 == ((arg1 * 0xe8d4a51000) / 0xe8d4a51000)) | !0xe8d4a51000);
        var_i = 0x11;
        require(0 - ((((arg1 * 0xe8d4a51000) * 0x0de0b6b3a7640000) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - (0x0de0b6b3a7640000 * (arg1 * 0xe8d4a51000)) - ((((arg1 * 0xe8d4a51000) * 0x0de0b6b3a7640000) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < (0x0de0b6b3a7640000 * (arg1 * 0xe8d4a51000)))));
        require(var_b.length > ((((arg1 * 0xe8d4a51000) * 0x0de0b6b3a7640000) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - (0x0de0b6b3a7640000 * (arg1 * 0xe8d4a51000)) - ((((arg1 * 0xe8d4a51000) * 0x0de0b6b3a7640000) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < (0x0de0b6b3a7640000 * (arg1 * 0xe8d4a51000)))));
        require(var_b.length);
        (bool success, bytes memory ret0) = address(arg0).entryFeeBps(); // staticcall
        var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!((var_b + ret0.length) - var_b) < 0x20);
        require(var_b.length == (uint16(var_b.length)));
        require(!(0x2710 - (uint16(var_b.length))) > 0xffff);
        require(uint16(0x2710 - (var_b.length)) == (uint16(0x2710 - (var_b.length)) * ((0x0de0b6b3a7640000 * (arg1 * 0xe8d4a51000)) / var_b.length) / ((0x0de0b6b3a7640000 * (arg1 * 0xe8d4a51000)) / var_b.length)) | (!(0x0de0b6b3a7640000 * (arg1 * 0xe8d4a51000)) / var_b.length));
        require(0x2710);
        (bool success, bytes memory ret0) = address(factory / 0x01).maxSlippageBps(); // staticcall
    }
}