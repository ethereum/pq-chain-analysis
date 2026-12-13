// heimdall 0.9.2 (decompile), runtime code of 0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a, read at block 26,590,000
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
    uint256 public constant unresolved_a7ba6def = 30000;
    uint256 public constant unresolved_397d76a1 = 300000;
    bytes public constant UPGRADE_INTERFACE_VERSION = 0xBytes([53, 46, 48, 46, 48]);
    uint256 public constant PAYMENT_GAS = 100000;
    uint256 public constant unresolved_9eb04c13 = 256;
    uint256 public constant unresolved_815761f9 = 150000;
    uint256 public constant ROUTE_TAG = 22369102249754273526919114923871916231938973371438955393254621922651627873139;
    
    address store_a;
    bytes32 store_c;
    mapping(bytes32 => bytes32) storage_map_b;
    address store_d;
    
    event Upgraded(address);
    event Event_084e0166();
    event Initialized(uint64);
    event Event_16fda43a();
    error ERC1967NonPayable();
    event Event_b88d5b83();
    
    /// @custom:selector    0x4f1ef286
    /// @custom:signature   Unresolved_4f1ef286(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f1ef286(address arg0, uint256 arg1) public {
        require(arg0 == (address(arg0)));
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1 > 0xffffffffffffffff), CustomError_e07c8dba());
        require(!(((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) > 0xffffffffffffffff)), CustomError_e07c8dba());
        require(0x2270a342162a2c1a186eb6e5e67d6a67d1500c35 == address(this), CustomError_e07c8dba());
        require(!(0x2270a342162a2c1a186eb6e5e67d6a67d1500c35 == address(this)), CustomError_e07c8dba());
        (bool success, bytes memory ret0) = address(store_a).owner(); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), CustomError_b00278a9());
        require(var_c.length == (address(var_c.length)), CustomError_b00278a9());
        require(address(msg.sender) == (address(var_c.length)), CustomError_b00278a9());
        (bool success, bytes memory ret0) = address(arg0).proxiableUUID(); // staticcall
        var_a = var_a;
        require(var_c == var_a, CustomError_4c9c8ce3());
        require(0 - address(0x05dc).code.length, CustomError_4c9c8ce3());
        var_h = 0x05dc;
        store_a = var_h | (uint96(store_a));
        emit Upgraded(0x05dc);
        require(!var_i);
        require(!0 < var_i);
        (bool success, bytes memory ret0) = address(0x05dc).Unresolved_(var_j); // delegatecall
        require(ret0.length == 0);
        require(!var_k);
        require(var_k, CustomError_9996b315());
        require(var_k, CustomError_9996b315());
        require(address(0x05dc).code.length, CustomError_9996b315());
        var_c = var_c + (uint248(ret0.length + 0x3f));
        require(!var_c.length, CustomError_1425ea42());
        require(var_c.length, CustomError_9996b315());
        require(address(0x05dc).code.length, CustomError_9996b315());
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), CustomError_4c9c8ce3());
        require(0x01, CustomError_4c9c8ce3());
        var_a = var_a;
        require(var_c.length == var_a, CustomError_4c9c8ce3());
        require(0 - (address(arg0).code.length), CustomError_4c9c8ce3());
        store_a = (address(arg0)) | (uint96(store_a));
        emit Upgraded(address(arg0));
        require(!var_c.length);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_(var_p); // delegatecall
        require(ret0.length == 0);
        require(!var_k);
        require(var_k, CustomError_9996b315());
        require(var_k, CustomError_9996b315());
        require(!(!address(arg0).code.length), CustomError_9996b315());
        var_c = var_c + (uint248(ret0.length + 0x3f));
        require(!var_c.length, CustomError_1425ea42());
        require(var_c.length, CustomError_9996b315());
        require(!(!address(arg0).code.length), CustomError_9996b315());
        require(!(!(address(store_a)) == 0x2270a342162a2c1a186eb6e5e67d6a67d1500c35), CustomError_e07c8dba());
    }
    
    /// @custom:selector    0xf53b9e99
    /// @custom:signature   Unresolved_f53b9e99(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    function Unresolved_f53b9e99(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!arg10 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xfdc27e1e
    /// @custom:signature   Unresolved_fdc27e1e(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_fdc27e1e(uint256 arg0) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(address(this) == msg.sender, CustomError_d97d09c1());
        uint256 var_b = var_b + (0x20 + (((0x1f + (arg0)) / 0x20) * 0x20));
        var_c = msg.data[36:36];
        require(!(((0x20 + var_b) + var_b.length) - (0x20 + var_b)) < 0x60);
        require(var_c == (address(var_c)));
        require(!(var_e) > 0xffffffffffffffff);
        require(((0x20 + var_b) + (var_f) + 0x1f) < ((0x20 + var_b) + var_b.length));
        require(!(var_g) > 0xffffffffffffffff);
        require(!((var_b + (uint248((0x20 + (var_j << 0x05)) + 0x1f))) < var_b) | ((var_b + (uint248((0x20 + (var_j << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        var_b = var_b + (uint248((0x20 + (var_j << 0x05)) + 0x1f));
        require(!(0x20 + ((0x20 + var_b) + (var_f) + (var_k << 0x05))) > ((0x20 + var_b) + var_b.length));
        require(!(0x20 + ((0x20 + var_b) + (var_f))) < (0x20 + ((0x20 + var_b) + (var_f) + (var_k << 0x05))));
        require(!(var_l) > 0xffffffffffffffff);
        require(((0x20 + var_b) + (var_m) + 0x1f) < ((0x20 + var_b) + var_b.length));
        require(!(var_n) > 0xffffffffffffffff);
        require(!((var_b + (uint248((0x20 + (var_o << 0x05)) + 0x1f))) < var_b) | ((var_b + (uint248((0x20 + (var_o << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        var_b = var_b + (uint248((0x20 + (var_o << 0x05)) + 0x1f));
        require(!(0x20 + ((0x20 + var_b) + (var_m) + (var_q << 0x05))) > ((0x20 + var_b) + var_b.length));
        require(!((0x20 + var_b) + (var_m) + 0x20) < (0x20 + ((0x20 + var_b) + (var_m) + (var_q << 0x05))));
        require(!(var_r) > 0xffffffffffffffff);
        require((((0x20 + var_b) + (var_m) + (var_s) + 0x20) + 0x1f) < ((0x20 + var_b) + var_b.length));
        require(!(var_t) > 0xffffffffffffffff);
        var_b = 0x40 + var_b;
        require(!(var_b.length < 0x20), CustomError_a040ca29());
        require(var_c == (var_aa & (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff << ((0x20 - var_b.length) << 0x03))), CustomError_a040ca29());
        require(!(var_ad - 0x34) > (var_ad));
        uint256 var_ag = address(var_ah >> 0x60);
        require(!0 < (var_aj));
        (bool success, bytes memory ret0) = address(var_c).Panic(var_ag); // call
        var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!((var_b + ret0.length) - var_b) < 0x20);
        require(var_b.length == var_b.length);
        require(var_b.length, CustomError_0());
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   owner() public returns (address)
    function owner() public returns (address) {
        (bool success, bytes memory ret0) = address(store_a).owner(); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(var_c.length == (address(var_c.length)));
        return address(var_c.length);
    }
    
    /// @custom:selector    0x6717e41c
    /// @custom:signature   usedNonces(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function usedNonces(uint256 arg0) public view returns (bool) {
        uint256 var_a = arg0;
        return !(!bytes1(storage_map_b[var_a]));
    }
    
    /// @custom:selector    0xb0303a8a
    /// @custom:signature   Unresolved_b0303a8a(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b0303a8a(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        return storage_map_b[var_a];
    }
    
    /// @custom:selector    0xc4d66de8
    /// @custom:signature   initialize(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function initialize(address arg0) public {
        require(arg0 == (address(arg0)));
        require(!(!uint64(store_c)), CustomError_174f454f());
        require(!(0x01 == (uint64(store_c))), CustomError_174f454f());
        require(!(uint64(store_c)), CustomError_174f454f());
        require(!address(this).code.length, CustomError_174f454f());
        store_c = 0x01 | (uint192(store_c));
        require(!(!bytes1(store_c / 0x010000000000000000)), CustomError_174f454f());
        require(!(address(arg0).code.length), CustomError_174f454f());
        require(!(!address(arg0).code.length), CustomError_174f454f());
        require(bytes1(store_c / 0x010000000000000000), CustomError_d7e6bcf8());
        store_d = (address(arg0)) | (uint96(store_d));
        require(!(!bytes1(store_c / 0x010000000000000000)), CustomError_d7e6bcf8());
        store_c = uint248(store_c);
        emit Initialized(0x01);
        (bool success, bytes memory ret0) = address(arg0).owner(); // staticcall
        uint256 var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!(((var_d + ret0.length) - var_d) < 0x20), CustomError_174f454f());
        require(var_d.length == (address(var_d.length)), CustomError_174f454f());
        require(!(address(var_d.length) == 0), CustomError_174f454f());
        require(!(uint64(store_c)), CustomError_f92ee8a9());
        require(!(uint64(store_c)), CustomError_f92ee8a9());
        require(!(uint64(store_c)), CustomError_f92ee8a9());
        store_c = 0x01 | (uint192(store_c));
        require(!(!bytes1(store_c / 0x010000000000000000)), CustomError_174f454f());
        require(!(address(arg0).code.length), CustomError_174f454f());
        require(!(!address(arg0).code.length), CustomError_174f454f());
        require(bytes1(store_c / 0x010000000000000000), CustomError_d7e6bcf8());
        store_d = (address(arg0)) | (uint96(store_d));
        require(!(!bytes1(store_c / 0x010000000000000000)), CustomError_d7e6bcf8());
        store_c = uint248(store_c);
        emit Initialized(0x01);
        (bool success, bytes memory ret0) = address(arg0).owner(); // staticcall
        var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!(((var_d + ret0.length) - var_d) < 0x20), CustomError_174f454f());
        require(var_d.length == (address(var_d.length)), CustomError_174f454f());
        require(!(address(var_d.length) == 0), CustomError_174f454f());
        if (!0x01 == (uint64(store_c))) {
        }
    }
    
    /// @custom:selector    0x8e7a7de5
    /// @custom:signature   Unresolved_8e7a7de5(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_8e7a7de5(uint256 arg0, uint256 arg1) public {
        require(arg1 == arg1);
        (bool success, bytes memory ret0) = address(store_a).owner(); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), CustomError_b00278a9());
        require(var_c.length == (address(var_c.length)), CustomError_b00278a9());
        require(address(msg.sender) == (address(var_c.length)), CustomError_b00278a9());
        uint256 var_a = arg0;
        storage_map_b[var_a] = arg1 | (uint248(storage_map_b[var_a]));
        emit Event_084e0166(arg0, arg1);
    }
    
    /// @custom:selector    0xe6cb6d3d
    /// @custom:signature   Unresolved_e6cb6d3d(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_e6cb6d3d(uint256 arg0) public view returns (bool) {
        uint256 var_a = arg0;
        return !(!bytes1(storage_map_b[var_a]));
    }
    
    /// @custom:selector    0xc66c4bca
    /// @custom:signature   Unresolved_c66c4bca(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c66c4bca(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xecb709c1
    /// @custom:signature   Unresolved_ecb709c1() public view returns (address)
    function Unresolved_ecb709c1() public view returns (address) {
        return address(store_a);
    }
    
    /// @custom:selector    0xe66893bb
    /// @custom:signature   Unresolved_e66893bb(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_e66893bb(address arg0, uint256 arg1) public {
        require(arg0 == (address(arg0)));
        require(arg1 == arg1);
        (bool success, bytes memory ret0) = address(store_a).owner(); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), CustomError_b00278a9());
        require(var_c.length == (address(var_c.length)), CustomError_b00278a9());
        require(address(msg.sender) == (address(var_c.length)), CustomError_b00278a9());
        address var_a = address(arg0);
        storage_map_b[var_a] = arg1 | (uint248(storage_map_b[var_a]));
        emit Event_16fda43a(address(arg0), arg1);
    }
    
    /// @custom:selector    0x083779fd
    /// @custom:signature   Unresolved_083779fd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_083779fd(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x09a4c38b
    /// @custom:signature   Unresolved_09a4c38b(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_09a4c38b(address arg0, uint256 arg1) public {
        require(arg0 == (address(arg0)));
        (bool success, bytes memory ret0) = address(store_a).owner(); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), CustomError_b00278a9());
        require(var_c.length == (address(var_c.length)), CustomError_b00278a9());
        require(address(msg.sender) == (address(var_c.length)), CustomError_b00278a9());
        address var_a = address(arg0);
        storage_map_b[var_a] = arg1;
        emit Event_b88d5b83(address(arg0), arg1);
    }
    
    /// @custom:selector    0x242a44bf
    /// @custom:signature   Unresolved_242a44bf(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_242a44bf(address arg0) public view returns (bool) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_b[var_a]));
    }
}