// heimdall 0.9.2 (decompile), runtime code of 0x056445da2c701b1cc014d3cf8dc1ee16eee2cde5, read at block 26,660,000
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
    uint256 public constant proxiableUUID = e07c8dba;
    bytes public constant UPGRADE_INTERFACE_VERSION = 0xBytes([53, 46, 48, 46, 48]);
    uint256 public constant CURRENT_VERSION = 4;
    
    bytes32 store_j;
    bytes32 store_a;
    bytes32 store_e;
    uint256 public getApplicationContract;
    bytes32 store_h;
    mapping(bytes32 => bytes32) storage_map_i;
    bytes32 store_g;
    mapping(bytes32 => bytes32) storage_map_c;
    bytes32 store_f;
    bytes32 store_d;
    
    error SafeERC20FailedOperation(address);
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   supportsInterface(bytes4 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function supportsInterface(bytes4 arg0) public pure returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint32(arg0)));
        require(!(uint32(arg0)) == 0x4e2312e000000000000000000000000000000000000000000000000000000000);
        return !(!(uint32(arg0)) == 0x4e2312e000000000000000000000000000000000000000000000000000000000);
        return !(!0x01ffc9a700000000000000000000000000000000000000000000000000000000 == (uint32(arg0)));
    }
    
    /// @custom:selector    0x4f1ef286
    /// @custom:signature   Unresolved_4f1ef286(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f1ef286(address arg0, uint256 arg1) public payable {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(address(arg0) - arg0);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(!(address(this) == 0x056445da2c701b1cc014d3cf8dc1ee16eee2cde5), CustomError_e07c8dba());
        require(address(this) == 0x056445da2c701b1cc014d3cf8dc1ee16eee2cde5, CustomError_e07c8dba());
        require(arg1 > 0xffffffffffffffff);
        require(((var_d + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) < var_d));
        uint256 var_d = var_d + (uint248((0x20 + (0x1f + (arg1))) + 0x1f));
        uint256 var_a = (arg1);
        var_e = msg.data[36:36];
        require(((var_d + 0x0160) > 0xffffffffffffffff) | ((var_d + 0x0160) < var_d));
        var_d = var_d + 0x0160;
        uint256 var_k = 0;
        var_r = 0x20;
        (bool success, bytes memory ret0) = address(store_a).Unresolved_c0fd8bde(var_r); // staticcall
        require(!0, "Invalid Emitter Address!");
        require(!(var_a == getApplicationContract), "Invalid Emitter Address!");
        uint256 var_b = var_k;
        require(!(!bytes1(storage_map_c[var_b])), "Message already processed");
        var_b = var_k;
        storage_map_c[var_b] = 0x01 | (uint248(storage_map_c[var_b]));
        require(!(!var_v < 0x08), "actionType is not upgrade");
        require((var_d + 0x08) < (var_d + 0x10), "actionType is not upgrade");
        var_d = uint248(0x1f + (var_d + 0x08));
        require(((var_d + 0x40) > 0xffffffffffffffff) | ((var_d + 0x40) < var_d), "actionType is not upgrade");
        var_d = var_d + 0x40;
        require(0x01 == (var_d.length == var_d.length), "actionType is not upgrade");
        require(!0, "actionType is not upgrade");
        require(((var_d + 0x20) < ((var_d + var_d.length) + 0x20) + 0x01) == 0x02, "actionType is not upgrade");
        require(!0x01, "actionType is not upgrade");
        if (var_e - (var_e)) {
            if (((0x20 + (var_d + 0x20)) < ((var_d + var_d.length) + 0x20) + 0x01) == 0x02) {
            }
            require(var_e - (var_e), "slice_outOfBounds");
        }
        require(!(address(store_d) == 0x056445da2c701b1cc014d3cf8dc1ee16eee2cde5), CustomError_e07c8dba());
    }
    
    /// @custom:selector    0xdb82deab
    /// @custom:signature   Unresolved_db82deab(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_db82deab(uint256 arg0, uint256 arg1) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(store_e == 0x02, CustomError_3ee5aeb5());
        store_e = 0x02;
        (bool success, bytes memory ret0) = address(store_a).chainId(); // staticcall
        require(!(0 == (uint16(store_a >> 0xa0))), "not rebalancer chain");
        require(arg0 < 0x01c8);
        address var_c = address(this);
        (bool success, bytes memory ret0) = address(store_a).Unresolved_70a08231(var_c); // staticcall
        var_c = 0x40;
        (bool success, bytes memory ret0) = address(store_a).Unresolved_57ecfd28(var_c); // call
        require(!0);
        var_c = address(this);
        (bool success, bytes memory ret0) = address(store_a).Unresolved_70a08231(var_c); // staticcall
        require(0 > 0, "toBytes32_outOfBounds");
        require(arg0 > 0xffffffffffffffff, "toBytes32_outOfBounds");
        require(((var_h + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff) | ((var_h + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_h), "toBytes32_outOfBounds");
        uint256 var_h = var_h + (uint248((0x20 + (0x1f + (arg0))) + 0x1f));
        require(!(!var_h.length < 0x01c8), "toBytes32_outOfBounds");
        require((var_h + 0x10) < (var_h + 0x60), "toBytes32_outOfBounds");
        var_h = uint248(0x1f + (var_h + 0x10));
        require(var_h.length < 0x20, "toBytes32_outOfBounds");
        require(var_h.length < 0x40, "toBytes32_outOfBounds");
        require(var_h.length < 0x48, "toUint64_outOfBounds");
        require(var_h.length < 0x50, "toUint64_outOfBounds");
        require(((var_h + (uint248(((0x40 + (var_h + 0x20)) - var_h) + 0x1f))) > 0xffffffffffffffff) | ((var_h + (uint248(((0x40 + (var_h + 0x20)) - var_h) + 0x1f))) < var_h), "slice_outOfBounds");
        var_h = var_h + (uint248(((0x40 + (var_h + 0x20)) - var_h) + 0x1f));
        require(ret0.length < 0x20);
        require(((var_h + 0x20) > 0xffffffffffffffff) | ((var_h + 0x20) < var_h));
        var_h = var_h + 0x20;
        require(((var_h + 0x20) - var_h) < 0x20);
        require(0x20 > ret0.length);
        require(((var_h + 0x20) > 0xffffffffffffffff) | ((var_h + 0x20) < var_h));
        var_h = var_h + 0x20;
        require(((var_h + 0x20) - var_h) < 0x20);
        require(var_h.length - var_h.length, "CCTP receiveMessage failed");
        require(!var_h.length, "CCTP receiveMessage failed");
        var_d = address(this);
        (bool success, bytes memory ret0) = address(store_a).balanceOf(var_d); // staticcall
        if (ret0.length < 0x20) {
        }
        require(0x20 > ret0.length);
        require(((var_h + 0x20) > 0xffffffffffffffff) | ((var_h + 0x20) < var_h));
        var_h = var_h + 0x20;
        require(((var_h + 0x20) - var_h) < 0x20);
        var_d = 0x40;
        var_g = (arg0);
        var_e = (uint248(0x1f + (arg0)) + ((var_h + 0x04) + 0x40) + 0x20) - (var_h + 0x04);
        var_j = (arg1);
        (bool success, bytes memory ret0) = address(store_a).Unresolved_57ecfd28(var_d, var_e, var_g, var_j); // call
        require(!0);
        var_d = address(this);
        (bool success, bytes memory ret0) = address(store_a).balanceOf(var_d); // staticcall
        if ((0 - var_h.length) > 0) {
            require((0 - var_h.length) > 0, "CCTP receiveMessage failed");
            require(arg0 > 0xffffffffffffffff, "CCTP receiveMessage failed");
        }
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x4ac6fe2d
    /// @custom:signature   depositGasTokenToCodex(bytes32 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function depositGasTokenToCodex(bytes32 arg0, uint256 arg1) public {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40, CustomError_3ee5aeb5());
        require(store_e == 0x02, CustomError_3ee5aeb5());
        store_e = 0x02;
        require(!address(store_g).code.length);
        (bool success, bytes memory ret0) = address(store_g).{ value: msg.value }deposit(); // call
        require(address(store_g) - (address(store_a)));
        require(((var_g + (uint248(((var_g + 0xa0) - var_g) + 0x1f))) > 0xffffffffffffffff) | ((var_g + (uint248(((var_g + 0xa0) - var_g) + 0x1f))) < var_g));
        uint248 var_g = var_g + (uint248(((var_g + 0xa0) - var_g) + 0x1f));
        require(((var_g + 0x40) > 0xffffffffffffffff) | ((var_g + 0x40) < var_g));
        require(var_g > 0xffffffffffffffff);
        var_g = var_g;
        require((var_g - var_g) < 0);
    }
    
    /// @custom:selector    0x8251ae10
    /// @custom:signature   Unresolved_8251ae10(uint256 arg0, uint256 arg1, uint64 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint64", "bytes8", "int64"]
    function Unresolved_8251ae10(uint256 arg0, uint256 arg1, uint64 arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(uint64(arg2) - arg2);
        require(store_e == 0x02, CustomError_3ee5aeb5());
        store_e = 0x02;
        (bool success, bytes memory ret0) = address(store_a).chainId(); // staticcall
        require(!(0 == (uint16(store_a >> 0xa0))), "not rebalancher chain");
        address var_c = address(this);
        (bool success, bytes memory ret0) = address(store_a).Unresolved_70a08231(var_c); // staticcall
        var_c = 0x40;
        (bool success, bytes memory ret0) = address(store_a).Unresolved_57ecfd28(var_c); // call
        require(!0);
        var_c = address(this);
        (bool success, bytes memory ret0) = address(store_a).Unresolved_70a08231(var_c); // staticcall
        require(0 > 0, "toUint64_outOfBounds");
        require(arg0 > 0xffffffffffffffff, "toUint64_outOfBounds");
        require(((var_h + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff) | ((var_h + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_h), "toUint64_outOfBounds");
        uint256 var_h = var_h + (uint248((0x20 + (0x1f + (arg0))) + 0x1f));
        require(var_h.length < 0xc0, "toUint64_outOfBounds");
        require(0x20 > ret0.length);
        require(((var_h + 0x20) > 0xffffffffffffffff) | ((var_h + 0x20) < var_h));
        var_h = var_h + 0x20;
        require(((var_h + 0x20) - var_h) < 0x20);
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x496d76ff
    /// @custom:signature   Unresolved_496d76ff(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_496d76ff(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(store_e == 0x02, CustomError_3ee5aeb5());
        store_e = 0x02;
        require(arg0 > 0xffffffffffffffff);
        require(((var_d + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_d));
        uint256 var_d = var_d + (uint248((0x20 + (0x1f + (arg0))) + 0x1f));
        uint256 var_a = (arg0);
        var_e = msg.data[36:36];
        require(((var_d + 0x0160) > 0xffffffffffffffff) | ((var_d + 0x0160) < var_d));
        var_d = var_d + 0x0160;
        uint256 var_k = 0;
        var_r = 0x20;
        (bool success, bytes memory ret0) = address(store_a).Unresolved_c0fd8bde(var_r); // staticcall
        require(!0, "Invalid Emitter Address!");
        require(!(var_a == getApplicationContract), "Invalid Emitter Address!");
        uint256 var_b = var_k;
        require(!(!bytes1(storage_map_c[var_b])), "Message already processed");
        var_b = var_k;
        var_u = 0x5876f1aa74e2d28df746efa7b20990eb6fa4763dcaf382aeb00c3fd55dfffb09;
        storage_map_c[var_b] = 0x01 | (uint248(storage_map_c[var_b]));
        require(!(!var_v < 0x08), "toUint64_outOfBounds");
        require((var_d + 0x08) < (var_d + 0x10), "toUint64_outOfBounds");
        var_d = uint248(0x1f + (var_d + 0x08));
        require(((var_d + 0x40) > 0xffffffffffffffff) | ((var_d + 0x40) < var_d), "toUint64_outOfBounds");
        var_d = var_d + 0x40;
        require(0x01 == (var_d.length == var_d.length), "toUint64_outOfBounds");
        require(!0, "toUint64_outOfBounds");
        require(!(!var_v < 0x10), "toUint64_outOfBounds");
        require((var_d + 0x08) < (var_d + 0x10), "toUint64_outOfBounds");
        var_d = uint248(0x1f + (var_d + 0x08));
        require(var_d.length < 0x08, "toUint64_outOfBounds");
        (bool success, bytes memory ret0) = address(store_a).chainId(); // staticcall
        require(!(uint64(var_ad) == 0), "Chain does not correct");
        require(var_v < 0x30);
        require((var_d + 0x20) < (var_d + 0x40));
        var_d = uint248(0x1f + (var_d + 0x20));
        require(((var_d + var_d.length) + 0x20) - (var_d + 0x20) < 0x20);
        require(address(var_e) - (var_e));
        require(!(address(this) == (address(var_e))), "token manager does not correct");
        require(uint32(var_u) > (uint32(var_u) + 0x278d00), "Too old message");
        require(block.timestamp > (uint32(var_u) + 0x278d00), "Too old message");
        if ((0x20 + (var_d + 0x20)) < (var_d + 0x40)) {
        }
        require(0x20 > ret0.length);
        require(((var_d + 0x20) > 0xffffffffffffffff) | ((var_d + 0x20) < var_d));
        var_d = var_d + 0x20;
        require(((var_d + 0x20) - var_d) < 0x20);
        require(uint16(var_d.length) - var_d.length);
        if (((var_d + 0x08) + 0x20) < (var_d + 0x10)) {
        }
        if (((var_d + 0x20) < ((var_d + var_d.length) + 0x20) + 0x01) == 0x02) {
            if (!0x01) {
            }
            if (var_e - (var_e)) {
                require(((var_d + 0x20) < ((var_d + var_d.length) + 0x20) + 0x01) == 0x02, "slice_outOfBounds");
            }
            require(var_e - (var_e), "slice_outOfBounds");
        }
    }
    
    /// @custom:selector    0xa0c4e485
    /// @custom:signature   depositToCodex(address arg0, uint256 arg1, bytes32 arg2, uint256 arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function depositToCodex(address arg0, uint256 arg1, bytes32 arg2, uint256 arg3) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(address(arg0) - arg0);
        require(store_e == 0x02, CustomError_3ee5aeb5());
        store_e = 0x02;
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(var_b); // staticcall
        require(!arg1);
        var_b = msg.sender;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_dd62ed3e(var_b); // staticcall
        require(!(!0 < arg1), "Check the token allowance");
        var_c = address(msg.sender);
        var_a = 0x64;
        require(((var_g + 0xa0) > 0xffffffffffffffff) | ((var_g + 0xa0) < var_g));
        uint256 var_g = var_g + 0xa0;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd(var_c); // call
        require(!ret0.length);
        require(!var_j);
        require(!var_j, CustomError_5274afe7());
        require(!var_j, CustomError_5274afe7());
        require(var_j, CustomError_5274afe7());
        require((((0x60 + var_j) + 0x20) - 0x80) < 0x20, CustomError_5274afe7());
        require(var_a - var_a, CustomError_5274afe7());
        require(!var_a, CustomError_5274afe7());
        var_l = address(this);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(var_l); // staticcall
        require(0 > 0, "Token is not transferred");
        require(!0, "Token is not transferred");
        require(address(arg0) - (address(store_h)), "Token is not transferred");
        require(((var_g + (uint248(((var_g + 0xa0) - var_g) + 0x1f))) > 0xffffffffffffffff) | ((var_g + (uint248(((var_g + 0xa0) - var_g) + 0x1f))) < var_g), "Token is not transferred");
        var_g = var_g + (uint248(((var_g + 0xa0) - var_g) + 0x1f));
        require(((var_g + 0x40) > 0xffffffffffffffff) | ((var_g + 0x40) < var_g), "Token is not transferred");
        if (ret0.length < 0x20) {
        }
        require(!(address(arg0).code.length), CustomError_9996b315());
        if (ret0.length > 0xffffffffffffffff) {
            require(ret0.length > 0xffffffffffffffff, "You need to transfer at least some tokens");
        }
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x5c9e2199
    /// @custom:signature   getCCTPDomain(uint16 arg0) public view returns (uint32)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function getCCTPDomain(uint16 arg0) public view returns (uint32) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(uint16(arg0) - arg0);
        var_a = var_a;
        return uint32(storage_map_i[var_a]);
    }
    
    /// @custom:selector    0x3050151b
    /// @custom:signature   initialize(address arg0, address arg1, address arg2, address arg3, address arg4, bytes32 arg5, uint16 arg6, bytes32 arg7) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint16", "bytes2", "int16"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function initialize(address arg0, address arg1, address arg2, address arg3, address arg4, bytes32 arg5, uint16 arg6, bytes32 arg7) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0100);
        require(address(arg0) - arg0);
        require(address(arg1) - arg1);
        require(address(arg2) - arg2);
        require(address(arg3) - arg3);
        require(address(arg4) - arg4);
        require(uint16(arg6) - arg6);
        require(!(uint64(store_j)), CustomError_d7e6bcf8());
        require(0x01 == (uint64(store_j)), CustomError_d7e6bcf8());
        require(!(!uint64(store_j)), CustomError_d7e6bcf8());
        require(address(this).code.length, CustomError_d7e6bcf8());
        store_j = 0x01 | (uint192(store_j));
        require(!(bytes1(store_j >> 0x40)), CustomError_d7e6bcf8());
        require(!(bytes1(store_j >> 0x40)), CustomError_d7e6bcf8());
        require(!(bytes1(store_j >> 0x40)), CustomError_d7e6bcf8());
        store_j = 0x010000000000000000 | (uint248(store_j));
        require(!(bytes1(store_j >> 0x40)), CustomError_d7e6bcf8());
        require(!(bytes1(store_j >> 0x40)), CustomError_d7e6bcf8());
        require(!(!uint64(store_j)), CustomError_f92ee8a9());
        if (uint64(store_j)) {
        }
        if (0x01 == (uint64(store_j))) {
        }
    }
    
    /// @custom:selector    0xbc197c81
    /// @custom:signature   Unresolved_bc197c81(address arg0, address arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_bc197c81(address arg0, address arg1, uint256 arg2, uint256 arg3) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xa0);
        require(address(arg0) - arg0);
        require(address(arg1) - arg1);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg2 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg2 << 0x05)) + 0x1f))) < var_c));
        require((0x20 + (0x04 + arg2)) < ((0x04 + arg2) + (arg2 << 0x05) + 0x20));
        require(arg3 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x7c92f219
    /// @custom:signature   Unresolved_7c92f219(uint32 arg0, uint256 arg1, uint32 arg2, uint256 arg3) public pure returns (uint256)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint32", "bytes4", "int32"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_7c92f219(uint32 arg0, uint256 arg1, uint32 arg2, uint256 arg3) public pure returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x80);
        require(uint32(arg0) - arg0);
        require(uint32(arg2) - arg2);
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        return 0x01;
    }
    
    /// @custom:selector    0xf23a6e61
    /// @custom:signature   Unresolved_f23a6e61(address arg0, address arg1, uint256 arg2) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_f23a6e61(address arg0, address arg1, uint256 arg2) public pure returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xa0);
        require(address(arg0) - arg0);
        require(address(arg1) - arg1);
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg4))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg4))) + 0x1f))) < var_c));
        return 0xf23a6e6100000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x11cffb67
    /// @custom:signature   Unresolved_11cffb67(uint32 arg0, uint256 arg1, uint32 arg2, uint256 arg3) public pure returns (uint256)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint32", "bytes4", "int32"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_11cffb67(uint32 arg0, uint256 arg1, uint32 arg2, uint256 arg3) public pure returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x80);
        require(uint32(arg0) - arg0);
        require(uint32(arg2) - arg2);
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        return 0;
    }
}