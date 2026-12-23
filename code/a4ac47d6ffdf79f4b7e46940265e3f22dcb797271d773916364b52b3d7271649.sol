// heimdall 0.9.2 (decompile), runtime code of 0xcbe0d91b7fbd8cc9fa207759b6c659c2b781c04c, read at block 26,660,000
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
    
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_e;
    address public owner;
    bytes32 store_b;
    uint256 store_i;
    uint256 public validatorSetHash;
    mapping(bytes32 => bytes32) storage_map_c;
    uint64 public totalValidatorPower;
    bytes32 store_d;
    
    event Unpaused(address);
    event Deposit(address, address, uint256, uint8);
    event Paused(address);
    event TokenAdded(address, bool);
    event Upgraded(address);
    error OwnableUnauthorizedAccount(address);
    event TokenRemoved(address);
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0xf062b884
    /// @custom:signature   Unresolved_f062b884(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f062b884(uint256 arg0, address arg1) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!((var_a + 0x40) < var_a) | ((var_a + 0x40) > 0xffffffffffffffff));
        uint256 var_a = var_a + 0x40;
        require(!(arg0) > 0xffffffffffffffff);
        require(!(arg0 + (arg0)) > 0xffffffffffffffff);
        require(!((var_a + (uint248((0x20 + (arg0 + (arg0) << 0x05)) + 0x1f))) < var_a) | ((var_a + (uint248((0x20 + (arg0 + (arg0) << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        var_a = var_a + (uint248((0x20 + (arg0 + (arg0) << 0x05)) + 0x1f));
        require(!((0x04 + arg0) + (arg0) + 0x20) < ((0x04 + arg0) + (arg0) + (arg0 + (arg0) << 0x05) + 0x20));
        require((arg0 + (arg0) + 0x20) == (address(arg0 + (arg0) + 0x20)));
        require(!(arg0 + 0x20) > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   pause() public
    function pause() public {
        require(address(owner) == msg.sender, CustomError_118cdaa7());
        require(!(bytes1(store_b)), CustomError_d93c0665());
        store_b = 0x01 | (uint248(store_b));
        emit Paused(address(msg.sender));
    }
    
    /// @custom:selector    0x5a028400
    /// @custom:signature   usedMessages(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function usedMessages(bytes32 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_c[var_b]));
    }
    
    /// @custom:selector    0x20241c08
    /// @custom:signature   Unresolved_20241c08(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_20241c08(uint256 arg0, address arg1) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_c = var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f));
        require(!((0x04 + arg0) + 0x20) < ((0x04 + arg0) + (arg0 << 0x08) + 0x20));
        require(!((var_c + 0xc0) < var_c) | ((var_c + 0xc0) > 0xffffffffffffffff));
        require((arg0 + 0x20) == (address(arg0 + 0x20)));
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe + store_d, CustomError_3ee5aeb5());
        store_d = 0x02;
        require(!(bytes1(store_d)), CustomError_1f2a2005());
        require(0 - (var_f), CustomError_1f2a2005());
        address var_a = address(var_g);
        require(!(address(storage_map_e[var_a])), "Cannot use permit for native token");
        require(!(!var_l), "Cannot use permit for native token");
        require(!(var_m), "Cannot use permit for native token");
        address var_o = address(var_s);
        require(address(var_g).code.length);
        (bool success, bytes memory ret0) = address(var_g).Unresolved_d505accf(var_o); // call
        var_o = address(this);
        (bool success, bytes memory ret0) = address(var_g).Unresolved_70a08231(var_o); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        address var_q = address(var_s);
        (bool success, bytes memory ret0) = address(var_g).Unresolved_23b872dd(var_q); // call
        require(!ret0.length, CustomError_5274afe7());
        require(!(!address(var_g).code.length), CustomError_5274afe7());
        var_ae = address(this);
        (bool success, bytes memory ret0) = address(var_g).balanceOf(var_ae); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), CustomError_1f2a2005());
        require(!((var_c.length - var_c.length) > var_c.length), CustomError_1f2a2005());
        require(0 - (var_c.length - var_c.length), CustomError_1f2a2005());
        emit Deposit(address(var_ah), address(var_ai), var_c.length - var_c.length, bytes1(var_aj));
        require(0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000001, CustomError_1f2a2005());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(!0x01 == var_a), CustomError_5274afe7());
        store_d = 0x01;
    }
    
    /// @custom:selector    0x4f1ef286
    /// @custom:signature   Unresolved_4f1ef286(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f1ef286(address arg0, uint256 arg1) public {
        require(arg0 == (address(arg0)));
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1 > 0xffffffffffffffff), CustomError_e07c8dba());
        require(!(((var_c + (uint248((0x20 + (arg1 + 0x1f)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (arg1 + 0x1f)) + 0x1f))) > 0xffffffffffffffff)), CustomError_e07c8dba());
        uint256 var_c = var_c + (uint248((0x20 + (arg1 + 0x1f)) + 0x1f));
        require(0xcbe0d91b7fbd8cc9fa207759b6c659c2b781c04c == address(this), CustomError_e07c8dba());
        require(!(0xcbe0d91b7fbd8cc9fa207759b6c659c2b781c04c == address(this)), CustomError_e07c8dba());
        require(address(owner) == msg.sender, CustomError_118cdaa7());
        (bool success, bytes memory ret0) = address(arg0).proxiableUUID(); // staticcall
        var_a = var_a;
        require(var_c == var_a, CustomError_4c9c8ce3());
        require(0 - address(0x0bfc).code.length, CustomError_4c9c8ce3());
        var_g = 0x0bfc;
        store_d = var_g | (uint96(store_d));
        emit Upgraded(0x0bfc);
        require(!var_h);
        (bool success, bytes memory ret0) = address(0x0bfc).Unresolved_(var_i); // delegatecall
        require(ret0.length == 0);
        require(!var_j);
        require(var_j, CustomError_9996b315());
        require(var_j, CustomError_9996b315());
        require(address(0x0bfc).code.length, CustomError_9996b315());
        var_c = var_c + (uint248(ret0.length + 0x3f));
        require(!var_c.length, CustomError_d6bda275());
        require(var_c.length, CustomError_9996b315());
        require(address(0x0bfc).code.length, CustomError_9996b315());
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), CustomError_4c9c8ce3());
        require(0x01, CustomError_4c9c8ce3());
        var_a = var_a;
        require(var_c.length == var_a, CustomError_4c9c8ce3());
        require(0 - (address(arg0).code.length), CustomError_4c9c8ce3());
        store_d = (address(arg0)) | (uint96(store_d));
        emit Upgraded(address(arg0));
        require(!var_c.length);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_(var_o); // delegatecall
        require(ret0.length == 0);
        require(!var_j);
        require(var_j, CustomError_9996b315());
        require(var_j, CustomError_9996b315());
        require(!(!address(arg0).code.length), CustomError_9996b315());
        var_c = var_c + (uint248(ret0.length + 0x3f));
        require(!var_c.length, CustomError_d6bda275());
        require(var_c.length, CustomError_9996b315());
        require(!(!address(arg0).code.length), CustomError_9996b315());
        require(!(!(address(store_d)) == 0xcbe0d91b7fbd8cc9fa207759b6c659c2b781c04c), CustomError_e07c8dba());
    }
    
    /// @custom:selector    0xf698da25
    /// @custom:signature   domainSeparator() public view returns (uint256)
    function domainSeparator() public view returns (uint256) {
        return keccak256(var_i);
    }
    
    /// @custom:selector    0x609d9e82
    /// @custom:signature   Unresolved_609d9e82(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_609d9e82(uint256 arg0, uint256 arg1) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_c = var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f));
        require(!((0x04 + arg0) + 0x20) < ((0x04 + arg0) + (arg0 << 0x05) + 0x20));
        require(!(arg0 + 0x20) > 0xffffffffffffffff);
        require(!((var_c + 0xc0) < var_c) | ((var_c + 0xc0) > 0xffffffffffffffff));
        require((arg0 + (arg0 + 0x20) + 0x20) == (address(arg0 + (arg0 + 0x20) + 0x20)));
        require(!arg1 > 0xffffffffffffffff);
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe + store_d, CustomError_3ee5aeb5());
        store_d = 0x02;
        require(!(bytes1(store_d)), "Message already used");
        require(address(var_f), "Message already used");
        var_a = 0xfdae1ba7c826abdc4c99903c8056f82a1a04a615;
        var_c = var_c + 0x80;
        require(!(address(storage_map_e[var_a])), "Message already used");
        require(!(!var_k), "Message already used");
        require(0 - (var_l), "Message already used");
        var_c = 0xa0 + (0x20 + var_c);
        var_c = 0xc0 + var_c;
        var_c = 0x62 + var_c;
        var_a = keccak256(var_ad);
        require(!(bytes1(storage_map_e[var_a])), "Message already used");
        require(!((var_c + 0x40) < var_c) | ((var_c + 0x40) > 0xffffffffffffffff));
        var_c = var_c + 0x40;
        require(!(arg1) > 0xffffffffffffffff);
        require(!(arg1 + (arg1)) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (arg1 + (arg1) << 0x05)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (arg1 + (arg1) << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        var_c = var_c + (uint248((0x20 + (arg1 + (arg1) << 0x05)) + 0x1f));
        require(!((0x04 + arg1) + (arg1) + 0x20) < ((0x04 + arg1) + (arg1) + (arg1 + (arg1) << 0x05) + 0x20));
        require((arg1 + (arg1) + 0x20) == (address(arg1 + (arg1) + 0x20)));
        require(!(arg1 + 0x20) > 0xffffffffffffffff);
        address var_a = address(var_f);
        if (!address(storage_map_e[var_a])) {
        }
        store_d = 0x01;
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   paused() public view returns (bool)
    function paused() public view returns (bool) {
        return !(!bytes1(store_d));
    }
    
    /// @custom:selector    0xf19ed6be
    /// @custom:signature   deposit(address arg0, uint256 arg1, uint8 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["bool", "uint8", "bytes1", "int8"]
    function deposit(address arg0, uint256 arg1, uint8 arg2) public {
        require(arg0 == (address(arg0)));
        require(arg2 == (bytes1(arg2)));
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe + store_d, CustomError_3ee5aeb5());
        store_d = 0x02;
        require(!(bytes1(store_d)), "Use depositNative() for native token deposits");
        require(0 - arg1, "Use depositNative() for native token deposits");
        address var_a = address(arg0);
        require(!(address(storage_map_e[var_a])), "Use depositNative() for native token deposits");
        require(!(!var_h), "Use depositNative() for native token deposits");
        require(!(var_i), "Use depositNative() for native token deposits");
        address var_k = address(this);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(var_k); // staticcall
        var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!((var_d + ret0.length) - var_d) < 0x20);
        address var_m = address(msg.sender);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd(var_m); // call
        require(!ret0.length, CustomError_5274afe7());
        require(!(!address(arg0).code.length), CustomError_5274afe7());
        var_t = address(this);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(var_t); // staticcall
        var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!(((var_d + ret0.length) - var_d) < 0x20), CustomError_1f2a2005());
        require(!((var_d.length - var_d.length) > var_d.length), CustomError_1f2a2005());
        require(0 - (var_d.length - var_d.length), CustomError_1f2a2005());
        emit Deposit(msg.sender, address(arg0), var_d.length - var_d.length, bytes1(arg2));
        var_a = var_a;
        store_d = 0x01;
        require(!(!0x01 == var_a), CustomError_5274afe7());
    }
    
    /// @custom:selector    0xc75f2dd2
    /// @custom:signature   Unresolved_c75f2dd2(address arg0, uint256 arg1, bool arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_c75f2dd2(address arg0, uint256 arg1, bool arg2) public {
        require(arg0 == (address(arg0)));
        require(arg1 == arg1);
        require(arg2 == (bytes1(arg2)));
        require(address(owner) == msg.sender, CustomError_118cdaa7());
        require(arg1, CustomError_15ef3a57());
        require(arg1, CustomError_15ef3a57());
        require(arg1, CustomError_15ef3a57());
        var_c = 0xfdae1ba7c826abdc4c99903c8056f82a1a04a615;
        require(!(address(storage_map_h[var_c])), CustomError_15ef3a57());
        require(!arg1, "Cannot determine token decimals");
        uint256 var_e = var_e + 0x80;
        store_i = (uint240(address(var_e.length) | (uint88(store_i)) | (0x010000000000000000000000000000000000000000 * (var_i))) | (uint248(0x01000000000000000000000000000000000000000000 * (var_j)))) | (0x0100000000000000000000000000000000000000000000 * (bytes1(var_k)));
        emit TokenAdded(0xfdae1ba7c826abdc4c99903c8056f82a1a04a615, 0x01);
        require(0 - (bytes1(arg2)), "Cannot determine token decimals");
        var_e = var_e + 0x80;
        address var_c = address(arg0);
        storage_map_h[var_c] = (uint240(address(var_e.length) | (uint88(storage_map_h[var_c])) | (0x010000000000000000000000000000000000000000 * (var_i))) | (uint248(0x01000000000000000000000000000000000000000000 * (var_j)))) | (0x0100000000000000000000000000000000000000000000 * (bytes1(var_k)));
        emit TokenAdded(address(arg0), 0);
        (bool success, bytes memory ret0) = address(arg0).decimals(); // staticcall
        var_e = var_e + 0x80;
        var_c = 0x0154;
        storage_map_h[var_c] = (uint240(address(var_e.length) | (uint88(storage_map_h[var_c])) | (0x010000000000000000000000000000000000000000 * (var_i))) | (uint248(0x01000000000000000000000000000000000000000000 * (var_j)))) | (0x0100000000000000000000000000000000000000000000 * (bytes1(var_k)));
        emit TokenAdded(0x0154, 0);
        var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!(((var_e + ret0.length) - var_e) < 0x20), "Cannot determine token decimals");
        require(var_e.length == (bytes1(var_e.length)), "Cannot determine token decimals");
        require(0x01, "Cannot determine token decimals");
        var_e = var_e + 0x80;
        var_c = address(arg0);
        storage_map_h[var_c] = (uint240(address(var_e.length) | (uint88(storage_map_h[var_c])) | (0x010000000000000000000000000000000000000000 * (var_i))) | (uint248(0x01000000000000000000000000000000000000000000 * (var_j)))) | (0x0100000000000000000000000000000000000000000000 * (bytes1(var_k)));
        emit TokenAdded(address(arg0), 0);
    }
    
    /// @custom:selector    0x68c4ac26
    /// @custom:signature   supportedTokens(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function supportedTokens(address arg0) public view returns (bool) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return abi.encodePacked(address(storage_map_c[var_b]), !(!bytes1(storage_map_c[var_b] / 0x010000000000000000000000000000000000000000)), !(!bytes1(storage_map_c[var_b] / 0x01000000000000000000000000000000000000000000)), bytes1(storage_map_c[var_b] / 0x0100000000000000000000000000000000000000000000));
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public
    function renounceOwnership() public {
        require(address(owner) == msg.sender, CustomError_118cdaa7());
        owner = 0 | (uint96(owner));
        emit OwnershipTransferred(address(owner), 0);
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   unpause() public
    function unpause() public {
        require(address(owner) == msg.sender, CustomError_118cdaa7());
        require(bytes1(store_b), CustomError_8dfc202b());
        store_b = uint248(store_b);
        emit Unpaused(address(msg.sender));
    }
    
    /// @custom:selector    0x0ccd9329
    /// @custom:signature   depositNative(uint8 arg0) public payable
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function depositNative(uint8 arg0) public payable {
        require(arg0 == (bytes1(arg0)));
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe + store_d, CustomError_3ee5aeb5());
        store_d = 0x02;
        require(!(bytes1(store_d)), CustomError_d93c0665());
        require(0 - msg.value, CustomError_06439c6b());
        require(!(address(store_i)), CustomError_06439c6b());
        require(!(!var_h), CustomError_06439c6b());
        emit Deposit(msg.sender, 0xfdae1ba7c826abdc4c99903c8056f82a1a04a615, msg.value, bytes1(arg0));
        store_d = 0x01;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public {
        require(arg0 == (address(arg0)));
        require(address(owner) == msg.sender, CustomError_118cdaa7());
        require(address(arg0), CustomError_1e4fbdf7());
        owner = (address(arg0)) | (uint96(owner));
        emit OwnershipTransferred(address(owner), address(arg0));
    }
    
    /// @custom:selector    0x5fa7b584
    /// @custom:signature   removeToken(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function removeToken(address arg0) public {
        require(arg0 == (address(arg0)));
        require(address(owner) == msg.sender, CustomError_118cdaa7());
        require(address(arg0), CustomError_06439c6b());
        address var_c = address(arg0);
        require(address(storage_map_h[var_c]), CustomError_06439c6b());
        var_c = address(arg0);
        storage_map_h[var_c] = uint72(storage_map_h[var_c]);
        emit TokenRemoved(address(arg0));
    }
    
    /// @custom:selector    0x0af53054
    /// @custom:signature   Unresolved_0af53054(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_0af53054(uint256 arg0, address arg1) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        require(!((0x04 + arg0) + 0x20) < ((0x04 + arg0) + (arg0 << 0x05) + 0x20));
        require((arg0 + 0x20) == (address(arg0 + 0x20)));
        require(!arg1 > 0xffffffffffffffff);
    }
}