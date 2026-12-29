// heimdall 0.9.2 decompile of 0x1e5e0b62f4c630a50222f05d9da8698520c7214c, runtime code at block 26,737,400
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
    uint256 public constant unresolved_be8ea83a = 1;
    uint256 public constant unresolved_c992a133 = 100000;
    uint256 public constant unresolved_22f14e1d = 0;
    uint256 public constant unresolved_3fc4fa28 = 13000;
    uint256 public constant unresolved_397d76a1 = 300000;
    uint256 public constant unresolved_3f9b1577 = 3600;
    uint256 public constant PAYMENT_GAS = 100000;
    uint256 public constant unresolved_9eb04c13 = 256;
    uint256 public constant unresolved_815761f9 = 150000;
    uint256 public constant ROUTE_TAG = 80943166888323993210571735164770637309721775663567163645051962340075464810863;
    
    mapping(bytes32 => bytes32) storage_map_l;
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_e;
    address public unresolved_ecb709c1;
    mapping(bytes32 => bytes32) storage_map_h;
    address store_b;
    bytes32 store_i;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    mapping(bytes32 => bytes32) storage_map_k;
    address public swapExecutor;
    
    event BlockedSet(address, bool);
    event Upgraded(address);
    event Initialized(uint64);
    error UUPSUnsupportedProxiableUUID(bytes32);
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
        require(0x1e5e0b62f4c630a50222f05d9da8698520c7214c == address(this), CustomError_e07c8dba());
        require(!(0x1e5e0b62f4c630a50222f05d9da8698520c7214c == address(this)), CustomError_e07c8dba());
        (bool success, bytes memory ret0) = address(unresolved_ecb709c1).Unresolved_8da5cb5b(var_g); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), CustomError_b00278a9());
        require(var_c.length == (address(var_c.length)), CustomError_b00278a9());
        require(address(msg.sender) == (address(var_c.length)), CustomError_b00278a9());
        (bool success, bytes memory ret0) = address(arg0).proxiableUUID(); // staticcall
        var_a = var_a;
        require(var_c == var_a, CustomError_4c9c8ce3());
        require(0 - address(0x11b7).code.length, CustomError_4c9c8ce3());
        var_i = 0x11b7;
        store_b = var_i | (uint96(store_b));
        emit Upgraded(0x11b7);
        require(!var_j);
        require(!0 < var_j);
        (bool success, bytes memory ret0) = address(0x11b7).Unresolved_(var_k); // delegatecall
        require(ret0.length == 0);
        require(!var_l);
        require(var_l, CustomError_9996b315());
        require(var_l, CustomError_9996b315());
        require(address(0x11b7).code.length, CustomError_9996b315());
        var_c = var_c + (uint248(ret0.length + 0x3f));
        require(!var_c.length, CustomError_1425ea42());
        require(var_c.length, CustomError_9996b315());
        require(address(0x11b7).code.length, CustomError_9996b315());
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), CustomError_4c9c8ce3());
        require(0x01, CustomError_4c9c8ce3());
        var_a = var_a;
        require(var_c.length == var_a, CustomError_4c9c8ce3());
        require(0 - (address(arg0).code.length), CustomError_4c9c8ce3());
        store_b = (address(arg0)) | (uint96(store_b));
        emit Upgraded(address(arg0));
        require(!var_c.length);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_(var_q); // delegatecall
        require(ret0.length == 0);
        require(!var_l);
        require(var_l, CustomError_9996b315());
        require(var_l, CustomError_9996b315());
        require(!(!address(arg0).code.length), CustomError_9996b315());
        var_c = var_c + (uint248(ret0.length + 0x3f));
        require(!var_c.length, CustomError_1425ea42());
        require(var_c.length, CustomError_9996b315());
        require(!(!address(arg0).code.length), CustomError_9996b315());
        require(!(!(address(store_b)) == 0x1e5e0b62f4c630a50222f05d9da8698520c7214c), CustomError_e07c8dba());
    }
    
    /// @custom:selector    0xfdc27e1e
    /// @custom:signature   Unresolved_fdc27e1e(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_fdc27e1e(uint256 arg0) public view {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(address(this) == msg.sender, CustomError_d97d09c1());
        uint256 var_b = var_b + (0x20 + (((0x1f + (arg0)) / 0x20) * 0x20));
        var_c = msg.data[36:36];
        require(!(((0x20 + var_b) + var_b.length) - (0x20 + var_b)) < 0x40);
        require(var_c == (address(var_c)));
        require(!(var_e) > 0xffffffffffffffff);
        require(((0x20 + var_b) + (var_f) + 0x1f) < ((0x20 + var_b) + var_b.length));
        require(!(var_g) > 0xffffffffffffffff);
        require(!((var_b + (uint248((0x20 + (var_j << 0x05)) + 0x1f))) < var_b) | ((var_b + (uint248((0x20 + (var_j << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        var_b = var_b + (uint248((0x20 + (var_j << 0x05)) + 0x1f));
        require(!(0x20 + ((0x20 + var_b) + (var_f) + (var_k << 0x05))) > ((0x20 + var_b) + var_b.length));
        require(!((0x20 + var_b) + (var_f) + 0x20) < (0x20 + ((0x20 + var_b) + (var_f) + (var_k << 0x05))));
        require(!(var_l) > 0xffffffffffffffff);
        require(!0x40 > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 + (((0x20 + var_b) + var_b.length) - ((0x20 + var_b) + (var_f) + (var_m)))));
        require(!((var_b + 0x40) < var_b) | ((var_b + 0x40) > 0xffffffffffffffff));
        var_b = var_b + 0x40;
        require(var_n == (bytes1(var_n)));
        require(!(var_p) > 0xffffffffffffffff);
        require((((0x20 + var_b) + (var_f) + (var_m) + (var_q) + 0x20) + 0x1f) < ((0x20 + var_b) + var_b.length));
        require(!(var_r) > 0xffffffffffffffff);
        address var_h = address(var_c);
        require(!(bytes1(storage_map_c[var_h])), CustomError_33040cdc());
        require(bytes1(var_u));
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (bytes1(var_u)));
        require(address(swapExecutor));
        require(!((0x20 + (var_ab)) + (var_ac) - (0x20 + (var_ab))) < 0xe0);
        require(var_ad == (address(var_ad)));
        require(!((0x20 + (var_ab)) + (var_ac) - (0x20 + (var_ab))) < 0x60);
    }
    
    /// @custom:selector    0x5d00bb12
    /// @custom:signature   isNonceUsed(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function isNonceUsed(uint256 arg0) public view returns (bool) {
        uint256 var_a = arg0;
        return !(!bytes1(storage_map_e[var_a]));
    }
    
    /// @custom:selector    0xfbac3951
    /// @custom:signature   isBlocked(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isBlocked(address arg0) public view returns (bool) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_e[var_a]));
    }
    
    /// @custom:selector    0x73eddccc
    /// @custom:signature   Unresolved_73eddccc(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_73eddccc(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x15970e39
    /// @custom:signature   Unresolved_15970e39(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_15970e39(uint256 arg0, address arg1) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!0 < (arg0));
        require(0 < (arg0));
        require(!(((0 + ((0x04 + arg0) + 0x20)) + 0x20) - (0 + ((0x04 + arg0) + 0x20))) < 0x20);
        require((0 + (arg0 + 0x20)) == (address(0 + (arg0 + 0x20))));
        var_a = address(0 + (arg0 + 0x20));
        storage_map_e[var_a] = uint216(storage_map_e[var_a]);
        storage_map_f[var_a] = 0;
        storage_map_g[var_a] = 0;
        storage_map_h[var_a] = 0;
        require(0 < (arg0));
    }
    
    /// @custom:selector    0x2d701210
    /// @custom:signature   Unresolved_2d701210(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2d701210(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x3cdfa26c
    /// @custom:signature   Unresolved_3cdfa26c(address arg0, uint256 arg1, address arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3cdfa26c(address arg0, uint256 arg1, address arg2) public {
        require(arg0 == (address(arg0)));
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(bytes1(store_i / 0x010000000000000000), CustomError_f92ee8a9());
        require(!(bytes1(store_i / 0x010000000000000000)), CustomError_f92ee8a9());
        store_i = 0x010000000000000000 | (0x02 | (uint184(store_i)));
        var_a = 0x8da5cb5b00000000000000000000000000000000000000000000000000000000;
        (bool success, bytes memory ret0) = address(unresolved_ecb709c1).Unresolved_8da5cb5b(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), CustomError_b00278a9());
        require(var_c.length == (address(var_c.length)), CustomError_b00278a9());
        require(address(msg.sender) == (address(var_c.length)), CustomError_b00278a9());
        require(0 - (address(arg0).code.length), CustomError_998644ce());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_(var_i); // staticcall
        require(ret0.length == 0, CustomError_998644ce());
        swapExecutor = (address(arg0)) | (uint96(swapExecutor));
        require(!0 < (arg1));
        require(0 < (arg1));
        require(!(((0 + ((0x04 + arg1) + 0x20)) + 0x20) - (0 + ((0x04 + arg1) + 0x20))) < 0x20);
        require((0 + (arg1 + 0x20)) == (address(0 + (arg1 + 0x20))));
        require(0 < (arg1));
        require(!(((0x20 + (0 + ((0x04 + arg1) + 0x20))) + 0x20) - (0x20 + (0 + ((0x04 + arg1) + 0x20)))) < 0x20);
        require((0x20 + (0 + (arg1 + 0x20))) == (address(0x20 + (0 + (arg1 + 0x20)))));
        store_i = uint248(store_i);
        emit Initialized(0x02);
        require(!(((0x80 + var_m) - 0x80) < 0x20), CustomError_998644ce());
        require(!(!var_a == (address(this))), CustomError_998644ce());
        if (!0x20 == var_m) {
        }
    }
    
    /// @custom:selector    0xc66c4bca
    /// @custom:signature   Unresolved_c66c4bca(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c66c4bca(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x4f4ed437
    /// @custom:signature   Unresolved_4f4ed437(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_4f4ed437(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x4a0eecdb
    /// @custom:signature   Unresolved_4a0eecdb(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    function Unresolved_4a0eecdb(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!arg11 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x09a4c38b
    /// @custom:signature   Unresolved_09a4c38b(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_09a4c38b(address arg0, uint256 arg1) public {
        require(arg0 == (address(arg0)));
        (bool success, bytes memory ret0) = address(unresolved_ecb709c1).Unresolved_8da5cb5b(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), CustomError_b00278a9());
        require(var_c.length == (address(var_c.length)), CustomError_b00278a9());
        require(address(msg.sender) == (address(var_c.length)), CustomError_b00278a9());
        require(address(arg0), CustomError_55f1e26f());
        address var_e = address(arg0);
        storage_map_j[var_e] = arg1;
        emit Event_b88d5b83(address(arg0), arg1);
    }
    
    /// @custom:selector    0x2267eec9
    /// @custom:signature   Unresolved_2267eec9(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2267eec9(uint256 arg0) public {
        require(arg0 == arg0);
        address var_a = msg.sender;
        storage_map_e[var_a] = (uint248(storage_map_e[var_a])) | arg0;
        emit BlockedSet(msg.sender, arg0);
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   Unresolved_8da5cb5b() public returns (address)
    function Unresolved_8da5cb5b() public returns (address) {
        (bool success, bytes memory ret0) = address(unresolved_ecb709c1).Unresolved_8da5cb5b(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(var_c.length == (address(var_c.length)));
        return address(var_c.length);
    }
    
    /// @custom:selector    0x8a92ea19
    /// @custom:signature   Unresolved_8a92ea19(address arg0, uint256 arg1, uint256 arg2) public returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_8a92ea19(address arg0, uint256 arg1, uint256 arg2) public returns (bytes memory) {
        require(arg0 == (address(arg0)));
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        address var_a = address(arg0);
        if (!storage_map_e[var_a]) {
            require(!bytes1(storage_map_e[var_a]));
            return abi.encodePacked(0x01, 0);
            require(0x01 < 0x07);
            require(!0);
            require(!0 > 0);
            var_a = 0;
            require(!0);
            require(storage_map_e[var_a]);
            require(!(arg1) > (0x01 + (arg1)));
            require(!(0x01 + (arg1)) > 0xffffffffffffffff);
            require(!0x01 + (arg1));
            var_a = 0;
            require(!0);
            require(!bytes1(storage_map_e[var_a]));
            require(!bytes1(storage_map_e[var_a]));
            require(uint32(storage_map_e[var_a] / 0x0100));
            require(storage_map_k[var_a] == (block.timestamp / (uint32(storage_map_e[var_a] / 0x0100))));
            require(0 > (storage_map_l[var_a]));
            require(!0 > (storage_map_l[var_a]));
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(!(storage_map_l[var_a] - 0) > (storage_map_l[var_a]));
        }
        address var_q = address(arg0);
        (bool success, bytes memory ret0) = address(0).Unresolved_dd62ed3e(var_q); // staticcall
        var_f = var_f + (uint248(ret0.length + 0x1f));
        if (!((var_f + ret0.length) - var_f) < 0x20) {
            require(!((var_f + ret0.length) - var_f) < 0x20);
        }
        require(!0 < (arg1));
        require(0 < (arg1));
        require(!0 > 0x01);
        var_f = var_f + 0x0120;
        require(!((((arg1 + 0x20) + 0) + ((0x04 + arg1) + 0x20) + 0x20) - (((arg1 + 0x20) + 0) + ((0x04 + arg1) + 0x20))) < 0x20);
        require(((arg1 + 0x20) + 0) + (arg1 + 0x20) == (bytes1(((arg1 + 0x20) + 0) + (arg1 + 0x20))));
        require(bytes1(((arg1 + 0x20) + 0) + (arg1 + 0x20)) - 0);
        require(!((((arg1 + 0x20) + 0) + ((0x04 + arg1) + 0x20) + 0x20) - (((arg1 + 0x20) + 0) + ((0x04 + arg1) + 0x20))) < 0x20);
        require(((arg1 + 0x20) + 0) + (arg1 + 0x20) == (bytes1(((arg1 + 0x20) + 0) + (arg1 + 0x20))));
        require(bytes1(((arg1 + 0x20) + 0) + (arg1 + 0x20)) - 0x01);
        require(!(((arg1 + 0x20) + 0) + (arg1 + 0x20) + (((arg1 + 0x20) + 0) + (arg1 + 0x20) + 0x20)) > 0xffffffffffffffff);
        if (!0x05 > 0x06) {
            require(!0x05 > 0x06);
        }
        if (!var_s) {
            if (!var_s) {
            }
            if ((var_f.length == ((var_f.length * 0x02) / 0x02)) | !0x02) {
                if (!(var_f.length * 0x02) > 0xffffffffffffffff) {
                    var_f = var_f + (0x20 + (0x20 * (var_f.length * 0x02)));
                    require(!(var_s), CustomError_55f1e26f());
                    require((var_f.length == ((var_f.length * 0x02) / 0x02)) | !0x02, CustomError_55f1e26f());
                    require(!((var_f.length * 0x02) > 0xffffffffffffffff), CustomError_55f1e26f());
                    require(!(var_f.length * 0x02), CustomError_55f1e26f());
                }
                var_f = 0x40 + var_f;
                require(!(0 > 0x06), CustomError_55f1e26f());
                var_f = 0x40 + var_f;
                require(0, CustomError_55f1e26f());
            }
            var_f = var_f + 0x0120;
            require((var_f.length * 0x02) - 0x01, CustomError_55f1e26f());
            var_f = var_f + 0x0120;
            require((0x01 + (arg1)) - 0x01, CustomError_55f1e26f());
        }
        require(!(0 > 0), CustomError_55f1e26f());
    }
    
    /// @custom:selector    0xc4d66de8
    /// @custom:signature   initialize(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function initialize(address arg0) public {
        require(arg0 == (address(arg0)));
        require(!(!uint64(store_i)), CustomError_174f454f());
        require(!(0x01 == (uint64(store_i))), CustomError_174f454f());
        require(!(uint64(store_i)), CustomError_174f454f());
        require(!address(this).code.length, CustomError_174f454f());
        store_i = 0x01 | (uint192(store_i));
        require(!(!bytes1(store_i / 0x010000000000000000)), CustomError_174f454f());
        require(0 - (address(arg0).code.length), CustomError_174f454f());
        var_a = 0x04;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_(var_g); // staticcall
        require(ret0.length == 0, CustomError_174f454f());
        require(!(((0x80 + var_i) - 0x80) < 0x20), CustomError_174f454f());
        require(!var_a, CustomError_174f454f());
        require(var_a, CustomError_174f454f());
        require(bytes1(store_i / 0x010000000000000000), CustomError_d7e6bcf8());
        unresolved_ecb709c1 = (address(arg0)) | (uint96(unresolved_ecb709c1));
        require(!(!bytes1(store_i / 0x010000000000000000)), CustomError_d7e6bcf8());
        store_i = uint248(store_i);
        emit Initialized(0x01);
        require(!(!0x20 == var_i), CustomError_174f454f());
        require(!(uint64(store_i)), CustomError_f92ee8a9());
        require(!(uint64(store_i)), CustomError_f92ee8a9());
        require(!(uint64(store_i)), CustomError_f92ee8a9());
        store_i = 0x01 | (uint192(store_i));
        require(!(!bytes1(store_i / 0x010000000000000000)), CustomError_174f454f());
        require(0 - (address(arg0).code.length), CustomError_174f454f());
        var_f = 0;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_8da5cb5b(var_f); // staticcall
        require(ret0.length == 0, CustomError_174f454f());
        if (!0x01 == (uint64(store_i))) {
        }
    }
    
    /// @custom:selector    0xb0303a8a
    /// @custom:signature   Unresolved_b0303a8a(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b0303a8a(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        return storage_map_e[var_a];
    }
    
    /// @custom:selector    0xd4681b14
    /// @custom:signature   Unresolved_d4681b14(address arg0, uint256 arg1) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_d4681b14(address arg0, uint256 arg1) public pure {
        require(arg0 == (address(arg0)));
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x083779fd
    /// @custom:signature   Unresolved_083779fd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_083779fd(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x3a6ae762
    /// @custom:signature   Unresolved_3a6ae762(uint256 arg0, address arg1, uint256 arg2, uint32 arg3) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint32", "bytes4", "int32"]
    function Unresolved_3a6ae762(uint256 arg0, address arg1, uint256 arg2, uint32 arg3) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!0 < (arg0));
        require(0 < (arg0));
        require(!(((0x40 + (0 + (0x20 + (0x04 + arg0)))) + 0x20) - (0x40 + (0 + (0x20 + (0x04 + arg0))))) < 0x20);
        require((0x40 + (0 + (0x20 + (arg0)))) == (uint32(0x40 + (0 + (0x20 + (arg0))))));
        require(!(uint32(0x40 + (0 + (0x20 + (arg0))))) < 0x0e10);
        require(!(((0 + (0x20 + (0x04 + arg0))) + 0x20) - (0 + (0x20 + (0x04 + arg0)))) < 0x20);
        require((0 + (0x20 + (arg0))) == (address(0 + (0x20 + (arg0)))));
        var_a = address(0 + (0x20 + (arg0)));
        require(!(((0x40 + (0 + (0x20 + (0x04 + arg0)))) + 0x20) - (0x40 + (0 + (0x20 + (0x04 + arg0))))) < 0x20);
        require((0x40 + (0 + (0x20 + (arg0)))) == (uint32(0x40 + (0 + (0x20 + (arg0))))));
        require(uint32(0x40 + (0 + (0x20 + (arg0)))));
        require(!bytes1(storage_map_e[var_a]));
        require(!(((0 + (0x20 + (0x04 + arg0))) + 0x60) - ((0 + (0x20 + (0x04 + arg0))) + 0x40)) < 0x20);
        require(((0 + (0x20 + (arg0))) + 0x40) == (uint32((0 + (0x20 + (arg0))) + 0x40)));
        require(!(uint32((0 + (0x20 + (arg0))) + 0x40)) == (uint32(storage_map_e[var_a] / 0x0100)));
        require(uint32((0 + (0x20 + (arg0))) + 0x40) == (uint32(storage_map_e[var_a] / 0x0100)));
        require(!(((0 + (0x20 + (0x04 + arg0))) + 0x20) - (0 + (0x20 + (0x04 + arg0)))) < 0x20);
        require((0 + (0x20 + (arg0))) == (address(0 + (0x20 + (arg0)))));
        var_a = address(0 + (0x20 + (arg0)));
        require(!storage_map_e[var_a] > (0x01 + storage_map_e[var_a]));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_e[var_a] = 0x01 + storage_map_e[var_a];
        storage_map_e[var_a] = 0x01 | (uint248(storage_map_e[var_a]));
        storage_map_f[var_a] = ((0 + (0x20 + (arg0))) + 0x20);
        require(!(((0 + (0x20 + (0x04 + arg0))) + 0x60) - ((0 + (0x20 + (0x04 + arg0))) + 0x40)) < 0x20);
        require(((0 + (0x20 + (arg0))) + 0x40) == (uint32((0 + (0x20 + (arg0))) + 0x40)));
        storage_map_e[var_a] = (uint224(storage_map_e[var_a])) | (0x0100 * (uint32((0 + (0x20 + (arg0))) + 0x40)));
        storage_map_g[var_a] = block.timestamp / (uint32(0x40 + (0 + (0x20 + (arg0)))));
        if (uint32((0 + (0x20 + (arg0))) + 0x40) == (uint32(storage_map_e[var_a] / 0x0100))) {
        }
        require(!bytes1(storage_map_e[var_a]));
        require(bytes1(storage_map_e[var_a]));
        storage_map_e[var_a] = 0x01 | (uint248(storage_map_e[var_a]));
        storage_map_f[var_a] = ((0 + (0x20 + (arg0))) + 0x20);
        require(!(((0 + (0x20 + (0x04 + arg0))) + 0x60) - ((0 + (0x20 + (0x04 + arg0))) + 0x40)) < 0x20);
        require(((0 + (0x20 + (arg0))) + 0x40) == (uint32((0 + (0x20 + (arg0))) + 0x40)));
        storage_map_e[var_a] = (uint224(storage_map_e[var_a])) | (0x0100 * (uint32((0 + (0x20 + (arg0))) + 0x40)));
        storage_map_g[var_a] = block.timestamp / (uint32(0x40 + (0 + (0x20 + (arg0)))));
        if (storage_map_e[var_a]) {
        }
        require(!(((0 + (0x20 + (0x04 + arg0))) + 0x20) - (0 + (0x20 + (0x04 + arg0)))) < 0x20);
        require((0 + (0x20 + (arg0))) == (address(0 + (0x20 + (arg0)))));
    }
}