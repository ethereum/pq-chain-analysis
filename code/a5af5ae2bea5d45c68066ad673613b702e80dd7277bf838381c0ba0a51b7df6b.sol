// heimdall 0.9.2 (decompile), runtime code of 0x0a189dd1b9e5fac0a12084bc2b32cc2496596a7c, read at block 26,590,000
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
    uint256 public constant proxiableUUID = 42459766349414752420336520987607954800726740007790870385191405346151978762240;
    uint256 public constant unresolved_c6578e5c = 3;
    uint256 public constant version = 1;
    
    uint16 store_c;
    address public implementation;
    bytes32 store_o;
    uint256 store_m;
    address store_p;
    bytes32 store_j;
    bytes32 store_k;
    address public owner;
    address store_e;
    address public guardian;
    bytes32 store_l;
    bytes32 store_h;
    bytes32 store_g;
    bytes32 store_i;
    mapping(bytes32 => bytes32) storage_map_d;
    bytes32 store_n;
    
    event UpgradeCancelled(address);
    event GuardianSet(address);
    event CallerSet(address, bool);
    event UpgradeScheduled(address, bytes32, uint256);
    error CustomError_00000000();
    event PauseSet(bool);
    event Event_545475ca();
    event Event_785b042e();
    event RestrictedSet(bool);
    event Event_de2dce27();
    event ProtectedTokenSet(address, bool);
    event Event_c05c46dc();
    event Event_39518d1b();
    event Upgraded(address);
    event Event_b59a2551();
    event Event_bac0dad4();
    event OwnershipTransferStarted(address, address);
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0x2f3b71c1
    /// @custom:signature   pauseAdapter(uint16 arg0) public payable
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function pauseAdapter(uint16 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint16(arg0)));
        require(!(msg.sender == (address(owner))), CustomError_8e4a23d6());
        require(!(msg.sender == (address(guardian))), CustomError_8e4a23d6());
        require(!address(store_c));
        uint16 var_a = uint16(arg0);
        storage_map_d[var_a] = (uint96(storage_map_d[var_a])) | (address(store_c));
        store_c = 0;
        emit Event_39518d1b(uint16(arg0), address(store_c));
    }
    
    /// @custom:selector    0x2766532b
    /// @custom:signature   Unresolved_2766532b(uint256 arg0, address arg1, uint256 arg2) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_2766532b(uint256 arg0, address arg1, uint256 arg2) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg1 - (address(arg1)));
        return keccak256(var_g);
    }
    
    /// @custom:selector    0x4f1ef286
    /// @custom:signature   Unresolved_4f1ef286(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f1ef286(address arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(msg.sender - (address(owner)), CustomError_8e4a23d6());
        require(address(this) == 0x398e1603c4f2aa8c7745001be9898be45e8ee214, CustomError_ab6534a1());
        require(!(!address(arg0)), CustomError_f8911cc8());
        require(!(address(store_e) == (address(arg0))), CustomError_f8911cc8());
        require(block.timestamp < (store_e >> 0xa0), CustomError_d8002218());
        var_a = 0x52d1902d00000000000000000000000000000000000000000000000000000000;
        (bool success, bytes memory ret0) = address(arg0).proxiableUUID(); // staticcall
        require(!((ret0.length == 0x20) & (var_a == 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc)) & (success));
        store_e = 0;
        implementation = arg0;
        emit Upgraded(address(arg0));
        require(arg1);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_(var_e); // delegatecall
        require(!ret0.length);
        require(ret0.length > 0xffffffffffffffff);
        require(((var_f + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_f + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_f));
        require(!(address(arg0)), CustomError_f8911cc8());
    }
    
    /// @custom:selector    0x7072c6b1
    /// @custom:signature   restricted() public view returns (bool)
    function restricted() public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return !(!bytes1(store_g));
    }
    
    /// @custom:selector    0xa73fe67f
    /// @custom:signature   Unresolved_a73fe67f(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a73fe67f(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        var_a = var_a;
        return storage_map_d[var_a] >> 0x80;
    }
    
    /// @custom:selector    0x1d8d7c66
    /// @custom:signature   withdrawReserve(address arg0, uint256 arg1, address arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function withdrawReserve(address arg0, uint256 arg1, address arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg2 - (address(arg2)));
        require(msg.sender - (address(owner)), CustomError_8e4a23d6());
        require(!(!address(arg2)), CustomError_ab143c06());
        require(address(this) == (address(arg2)), CustomError_ab143c06());
        var_a = var_a;
        require(transient[var_a], CustomError_ab143c06());
        var_a = var_a;
        transient[var_a] = 0x01;
        var_a = var_a;
        require(arg1 > (address(storage_map_d[var_a])), CustomError_fcfd0f63());
        var_a = 0xfcfd0f6300000000000000000000000000000000000000000000000000000000;
        require((storage_map_d[var_a] - arg1) > storage_map_d[var_a]);
        var_a = var_a;
        storage_map_d[var_a] = storage_map_d[var_a] - arg1;
        require(!address(arg0));
        var_b = address(this);
        (bool success, bytes memory ret0) = address(arg0).balanceOf(var_b); // staticcall
        require(!(ret0.length > 0x1f) & (success));
        var_a = var_a;
        require(!var_a > (address(storage_map_d[var_a])));
        require(0 < arg1);
        require((arg1 - 0) > arg1);
        require(!(arg1 - 0) > 0x02);
        require(arg1);
        require(!address(arg0));
        address var_e = address(arg2);
        require(((var_h + 0x80) > 0xffffffffffffffff) | ((var_h + 0x80) < var_h));
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(var_e); // call
        require(!ret0.length, CustomError_5917ecae());
        require(!address(arg0).code.length, CustomError_5917ecae());
        var_a = var_a;
        require(!(!address(store_h)), CustomError_fcfd0f63());
        require(!(!address(store_h)), CustomError_fcfd0f63());
        var_a = var_a;
        require(!(!address(store_i)), CustomError_fcfd0f63());
        require(!(!address(store_i)), CustomError_fcfd0f63());
        var_a = var_a;
        require(!(!address(store_j)), CustomError_fcfd0f63());
        require(!(!address(store_j)), CustomError_fcfd0f63());
        var_a = var_a;
        require(!(!address(store_k)), CustomError_fcfd0f63());
        require(!(!address(store_k)), CustomError_fcfd0f63());
        var_a = var_a;
        require(!(!address(store_l)), CustomError_fcfd0f63());
        require(!(!address(store_l)), CustomError_fcfd0f63());
        var_a = var_a;
        transient[var_a] = 0;
        require(!((ret0.length > 0x1f) & (var_a == 0x01)), CustomError_5917ecae());
        (bool success, bytes memory ret0) = address(arg2).transfer(arg1);
        if (0 < arg1) {
        }
    }
    
    /// @custom:selector    0x5cdc717b
    /// @custom:signature   Unresolved_5cdc717b(uint16 arg0, address arg1) public payable
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_5cdc717b(uint16 arg0, address arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (uint16(arg0)));
        require(arg1 - (address(arg1)));
        require(msg.sender - (address(owner)), CustomError_8e4a23d6());
        require(!address(arg1).code.length, CustomError_55366198());
        require(block.timestamp > (block.timestamp + store_m));
        uint16 var_a = uint16(arg0);
        storage_map_d[var_a] = (address(arg1)) | ((block.timestamp + store_m) << 0xa0);
        emit Event_785b042e(uint16(arg0), address(arg1), address(arg1).codehash, block.timestamp + store_m);
    }
    
    /// @custom:selector    0x55f29166
    /// @custom:signature   cancelUpgrade() public payable
    function cancelUpgrade() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(!(msg.sender == (address(owner))), CustomError_8e4a23d6());
        require(!(msg.sender == (address(guardian))), CustomError_8e4a23d6());
        emit UpgradeCancelled(address(store_e));
        store_e = 0;
    }
    
    /// @custom:selector    0x8cf0e409
    /// @custom:signature   quoteReserve(address arg0) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function quoteReserve(address arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        var_a = var_a;
        return address(storage_map_d[var_a]);
    }
    
    /// @custom:selector    0x61461954
    /// @custom:signature   Unresolved_61461954(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg18446744073709551615 ["uint256", "bytes32", "int256"]
    function Unresolved_61461954(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        var_a = var_a;
        require(!transient[var_a], CustomError_fcfd0f63());
        require(!transient[0x0ac74420a562600b3dda5195b8d413f21a640b134d4651233e4777409cebb2c9], CustomError_fcfd0f63());
        transient[0x0ac74420a562600b3dda5195b8d413f21a640b134d4651233e4777409cebb2c9] = 0;
        address var_b = bytes1(arg0 >> 0xf0);
        require(!transient[var_a], CustomError_fcfd0f63());
        require(!transient[var_a], CustomError_fcfd0f63());
        require(0x03 - (arg0 >> 0xf8), CustomError_fcfd0f63());
        require(bytes1(arg0 >> 0xe8) - ((bytes1(arg0 >> 0xe8) * 0x14) / 0x14), CustomError_fcfd0f63());
        require(0x84 > (0x84 + (bytes1(arg0 >> 0xe8) * 0x14)), CustomError_fcfd0f63());
        require(!((arg0 >> 0xf8) == 0x03), CustomError_fcfd0f63());
        var_d = var_e;
        require(((var_d + 0xa0) > 0xffffffffffffffff) | ((var_d + 0xa0) < var_d), CustomError_fcfd0f63());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_e = var_d + 0xa0;
        require((arg0 >> 0xf8) == 0x03, CustomError_fcfd0f63());
        require(transient[var_a], CustomError_fcfd0f63());
        require(!(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (arg0 >> 0xf8)), CustomError_fcfd0f63());
        require(!(!var_k), CustomError_fcfd0f63());
        require(block.chainid == 0x01, CustomError_fcfd0f63());
        require(!(!block.chainid == 0x01), CustomError_fcfd0f63());
        require(!(!block.chainid == 0x01), CustomError_fcfd0f63());
        require(!(block.chainid == 0x01), CustomError_fcfd0f63());
        require(!(block.chainid == 0x01), CustomError_fcfd0f63());
        require(uint248(var_b), CustomError_aec9e790());
        var_a = 0xaec9e79000000000000000000000000000000000000000000000000000000000;
        require(!(!uint0(var_b)), CustomError_aec9e790());
        require(!(bytes1(var_b) == 0x08), CustomError_aec9e790());
        require(transient[var_a], CustomError_aec9e790());
        require(transient[var_a], CustomError_aec9e790());
        require(!(!uint0(var_b)), CustomError_aec9e790());
        require(!(!bytes1(arg0 >> 0xe8)), CustomError_aec9e790());
        require(bytes1(arg0 >> 0xe8) > 0x40, CustomError_aec9e790());
        require(!(!var_l), CustomError_aec9e790());
        require(var_l > 0x80, CustomError_aec9e790());
        require(bytes1(arg0 >> 0xd8) < (bytes1(arg0 >> 0xe8)), CustomError_9e87fac8());
        require(!(!(bytes1(arg0 >> 0xd0)) < (bytes1(arg0 >> 0xe8))), CustomError_9e87fac8());
        require(bytes1(arg0 >> 0xd8) == (bytes1(arg0 >> 0xd0)), CustomError_9e87fac8());
        require(!(!address(var_m)), CustomError_9e87fac8());
        require(address(this) == (address(var_m)), CustomError_9e87fac8());
        require(bytes1(store_g), CustomError_9e87fac8());
        var_a = 0x9e87fac800000000000000000000000000000000000000000000000000000000;
        require(!transient[var_a], CustomError_aec9e790());
        require(!transient[var_a], CustomError_aec9e790());
        require(0 < (bytes1(store_g >> 0x10)), CustomError_aec9e790());
        require(0 < (bytes1(arg0 >> 0xe8)), CustomError_aec9e790());
        require(0 > 0x04, CustomError_aec9e790());
        require(0x03 - (arg0 >> 0xf8), CustomError_aec9e790());
        require(address(arg4 >> 0x60) == (address(store_n)), CustomError_aec9e790());
        require(block.timestamp > (uint48(arg0 >> 0xa0)), CustomError_aec9e790());
        require(((var_e + 0x80) > 0xffffffffffffffff) | ((var_e + 0x80) < var_e), CustomError_aec9e790());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_e = var_e + 0x80;
        require(!transient[var_a], CustomError_aec9e790());
        require(transient[var_a], CustomError_aec9e790());
        var_r = msg.data.length;
        require(transient[var_a], CustomError_aec9e790());
        var_s = transient[var_a];
        require(var_l - (uint256(var_l)), CustomError_aec9e790());
        require(var_t > (var_t + (var_l << 0x05)), CustomError_aec9e790());
        require(var_r < (var_t + (var_l << 0x05)), CustomError_aec9e790());
        uint256 var_u = 0;
        uint256 var_v = 0;
        require(!(var_v < (var_l)), CustomError_aec9e790());
        require(var_v - (uint256(var_v)), CustomError_aec9e790());
        require(var_t > (var_t + (var_v << 0x05)), CustomError_aec9e790());
        require((msg.data[var_t + (var_v << 0x05)] >> 0xf0) == 0x0701, CustomError_aec9e790());
        require(!((msg.data[var_t + (var_v << 0x05)] >> 0xf0) < 0x0101), CustomError_fcfd0f63());
        require(!(!(msg.data[var_t + (var_v << 0x05)] >> 0xf0) > 0x0103), CustomError_fcfd0f63());
        require(!((msg.data[var_t + (var_v << 0x05)] >> 0xf0) == 0x0110), CustomError_fcfd0f63());
        require(!((msg.data[var_t + (var_v << 0x05)] >> 0xf0) == 0x0110), CustomError_fcfd0f63());
        require(!((msg.data[var_t + (var_v << 0x05)] >> 0xf0) == 0x0110), CustomError_fcfd0f63());
        require(!((msg.data[var_t + (var_v << 0x05)] >> 0xf0) == 0x0110), CustomError_fcfd0f63());
        require(!((msg.data[var_t + (var_v << 0x05)] >> 0xf0) == 0x0110), CustomError_fcfd0f63());
        require(!((msg.data[var_t + (var_v << 0x05)] >> 0xf0) == 0x0110), CustomError_fcfd0f63());
        require(!((msg.data[var_t + (var_v << 0x05)] >> 0xf0) == 0x0110), CustomError_fcfd0f63());
        require(!((msg.data[var_t + (var_v << 0x05)] >> 0xf0) == 0x0110), CustomError_fcfd0f63());
        require(!(!var_k), CustomError_fcfd0f63());
        require(!(!uint0(msg.data[var_t + (var_v << 0x05)] >> 0xd0)), CustomError_fcfd0f63());
        uint256 var_w = (bytes1(msg.data[var_t + (var_v << 0x05)] >> 0xde)) == 0x03;
        require(var_w, CustomError_aec9e790());
        require(!(uint0(var_b)), CustomError_aec9e790());
        var_w = !(!uint0(var_b));
        require(var_w, CustomError_aec9e790());
        require(var_s, CustomError_aec9e790());
        require(!(!bytes1(msg.data[var_t + (var_v << 0x05)] >> 0xd0)), CustomError_aec9e790());
        var_x = 0;
        require(bytes1(msg.data[var_t + (var_v << 0x05)] >> 0xe8) < (bytes1(arg0 >> 0xe8)), CustomError_aec9e790());
        require(!(!(bytes1(msg.data[var_t + (var_v << 0x05)] >> 0xe0)) < (bytes1(arg0 >> 0xe8))), CustomError_aec9e790());
        require(bytes1(msg.data[var_t + (var_v << 0x05)] >> 0xe8) == (bytes1(msg.data[var_t + (var_v << 0x05)] >> 0xe0)), CustomError_aec9e790());
        require(bytes1(msg.data[var_t + (var_v << 0x05)] >> 0xd0), CustomError_aec9e790());
        require(bytes1(msg.data[var_t + (var_v << 0x05)] >> 0xde) - 0x01, CustomError_aec9e790());
        require(!(!uint32(msg.data[var_t + (var_v << 0x05)] >> 0xb0)), CustomError_aec9e790());
        require(uint32(msg.data[var_t + (var_v << 0x05)] >> 0xb0) > 0x3b9aca00, CustomError_aec9e790());
        require(!(!bytes1(msg.data[var_t + (var_v << 0x05)] >> 0xde)), CustomError_aec9e790());
        require(!var_w, CustomError_aec9e790());
        require(!(uint0(msg.data[var_t + (var_v << 0x05)] >> 0xd0)), CustomError_aec9e790());
        require(0x40 > 0xff, CustomError_aec9e790());
        require(uint16(msg.data[var_t + (var_v << 0x05)] >> 0xa0) < 0x40, CustomError_aec9e790());
        require(0 > (0 + (uint16(msg.data[var_t + (var_v << 0x05)] >> 0xa0))), CustomError_aec9e790());
        require(uint0(msg.data[var_t + (var_v << 0x05)] >> 0xd0), CustomError_aec9e790());
        require(!0, CustomError_aec9e790());
        require(var_u > (var_u + 0x01), CustomError_aec9e790());
        var_y = var_u + 0x01;
        require(!(var_y > 0x02), CustomError_aec9e790());
        require(!(!(uint16(msg.data[var_t + (var_v << 0x05)] >> 0xd0)) | 0), CustomError_aec9e790());
        require((bytes1(var_x)) - (bytes1(uint16(msg.data[var_t + (var_v << 0x05)] >> 0xd0))), CustomError_aec9e790());
        require(!0, CustomError_aec9e790());
        var_v = 0x01 + var_v;
        require(!(var_v < (var_l)), CustomError_aec9e790());
        require(var_v - (uint256(var_v)), CustomError_aec9e790());
        require(bytes1(msg.data[var_t + (var_v << 0x05)] >> 0xd0), CustomError_aec9e790());
        require(!(!bytes1(uint16(msg.data[var_t + (var_v << 0x05)] >> 0xd0))), CustomError_aec9e790());
        require(var_v, CustomError_aec9e790());
        require(!(!(bytes1(msg.data[var_t + (var_v << 0x05)] >> 0xde)) == 0x02), CustomError_aec9e790());
        require(!(bytes1(msg.data[var_t + (var_v << 0x05)] >> 0xe8) == 0), CustomError_aec9e790());
        require(!(!bytes1(var_x)), CustomError_aec9e790());
        require(!(uint0(uint16(msg.data[var_t + (var_v << 0x05)] >> 0xd0))), CustomError_aec9e790());
        require(uint0(uint16(msg.data[var_t + (var_v << 0x05)] >> 0xd0)), CustomError_aec9e790());
        require(!(!bytes1(var_x)), CustomError_aec9e790());
        require(!(bytes1(uint16(msg.data[var_t + (var_v << 0x05)] >> 0xd0))), CustomError_aec9e790());
        require(!(bytes1(uint16(msg.data[var_t + (var_v << 0x05)] >> 0xd0))), CustomError_aec9e790());
        require(!(bytes1(uint16(msg.data[var_t + (var_v << 0x05)] >> 0xd0))), CustomError_aec9e790());
        require(!(bytes1(uint16(msg.data[var_t + (var_v << 0x05)] >> 0xd0))), CustomError_aec9e790());
        require(!(!bytes1(uint16(msg.data[var_t + (var_v << 0x05)] >> 0xd0))), CustomError_aec9e790());
        require(!(!uint0(uint16(msg.data[var_t + (var_v << 0x05)] >> 0xd0))), CustomError_aec9e790());
        require(!(bytes1(uint16(msg.data[var_t + (var_v << 0x05)] >> 0xd0))), CustomError_aec9e790());
        require(!(!bytes1(uint16(msg.data[var_t + (var_v << 0x05)] >> 0xd0))), CustomError_aec9e790());
        require(!(!bytes1(uint16(msg.data[var_t + (var_v << 0x05)] >> 0xd0))), CustomError_aec9e790());
        require(!(!uint0(uint16(msg.data[var_t + (var_v << 0x05)] >> 0xd0))), CustomError_aec9e790());
        require(bytes1(msg.data[var_t + (var_v << 0x05)] >> 0xe0) == (bytes1(arg0 >> 0xd0)), CustomError_aec9e790());
        require(!(bytes1(msg.data[var_t + (var_v << 0x05)] >> 0xe0) == (bytes1(arg0 >> 0xd0))), CustomError_aec9e790());
        require(0x03 == (bytes1(msg.data[var_t + (var_v << 0x05)] >> 0xde)), CustomError_aec9e790());
        require(!(!uint256(uint16(msg.data[var_t + (var_v << 0x05)] >> 0xd0))), CustomError_aec9e790());
        require(!(!bytes1(uint16(msg.data[var_t + (var_v << 0x05)] >> 0xd0))), CustomError_aec9e790());
        require(!(!bytes1(uint16(msg.data[var_t + (var_v << 0x05)] >> 0xd0))), CustomError_aec9e790());
        require(!0x01, CustomError_aec9e790());
        if (uint0(uint16(msg.data[var_t + (var_v << 0x05)] >> 0xd0))) {
        }
        if ((msg.data[var_t + (var_v << 0x05)] >> 0xde) == 0x02) {
            if ((msg.data[var_t + (var_v << 0x05)] >> 0xde) == 0x02) {
                if ((msg.data[var_t + (var_v << 0x05)] >> 0xde) == 0x02) {
                    if (!(msg.data[var_t + (var_v << 0x05)] >> 0xde) == 0x02) {
                    }
                    require(!(!(bytes1(msg.data[var_t + (var_v << 0x05)] >> 0xde)) == 0x02), CustomError_aec9e790());
                }
                require(!(!(bytes1(msg.data[var_t + (var_v << 0x05)] >> 0xde)) == 0x02), CustomError_aec9e790());
            }
            require(!(!(bytes1(msg.data[var_t + (var_v << 0x05)] >> 0xde)) == 0x02), CustomError_aec9e790());
        }
        if (msg.data[var_t + (var_v << 0x05)] >> 0xde) {
        }
        require(!(uint32(msg.data[var_t + (var_v << 0x05)] >> 0xb0)), CustomError_aec9e790());
        require(!var_s, CustomError_aec9e790());
        var_w = !(bytes1(var_b));
        require(var_w, CustomError_aec9e790());
        if (!(msg.data[var_t + (var_v << 0x05)] >> 0xf0) < 0x0401) {
            if ((msg.data[var_t + (var_v << 0x05)] >> 0xf0) > 0x0406) {
                if ((msg.data[var_t + (var_v << 0x05)] >> 0xf0) > 0x0406) {
                }
            }
            if (!(msg.data[var_t + (var_v << 0x05)] >> 0xf0) < 0x0201) {
                if ((msg.data[var_t + (var_v << 0x05)] >> 0xf0) > 0x0206) {
                    if ((msg.data[var_t + (var_v << 0x05)] >> 0xf0) > 0x0206) {
                    }
                }
                if ((msg.data[var_t + (var_v << 0x05)] >> 0xf0) > 0x0103) {
                    if ((msg.data[var_t + (var_v << 0x05)] >> 0xf0) > 0x0103) {
                        if ((msg.data[var_t + (var_v << 0x05)] >> 0xf0) > 0x0103) {
                            require(!((msg.data[var_t + (var_v << 0x05)] >> 0xf0) < 0x0401), CustomError_aec9e790());
                        }
                    }
                }
            }
            require(!((msg.data[var_t + (var_v << 0x05)] >> 0xf0) < 0x0201), CustomError_aec9e790());
        }
        require(!(var_l), CustomError_aec9e790());
        require(!(bytes1(arg0 >> 0xe8)), CustomError_aec9e790());
        var_a = 0xaec9e79000000000000000000000000000000000000000000000000000000000;
        require(!transient[var_a], CustomError_aec9e790());
        require(!transient[var_a], CustomError_aec9e790());
        require(!(!uint0(var_b)), CustomError_aec9e790());
        var_a = 0xaec9e79000000000000000000000000000000000000000000000000000000000;
        require(!transient[var_a], CustomError_fcfd0f63());
        require(!transient[var_a], CustomError_fcfd0f63());
        if (address(var_m) == 0x9008d19f58aabd9ed0d60971565aa8510560ab41) {
        }
        if (msg.sender == 0x9008d19f58aabd9ed0d60971565aa8510560ab41) {
        }
        require(msg.data.length < 0xc8, CustomError_0d44954f());
        require((msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff9c) > msg.data.length, CustomError_0d44954f());
        require((msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff9c) > (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length), CustomError_0d44954f());
        require((msg.data[0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length] >> 0xe0) - 0x54525347, CustomError_0d44954f());
        require(block.number > (msg.data[msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff9c]), CustomError_0d44954f());
        require((msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff9c) > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length), CustomError_0d44954f());
        require(!(!uint256(msg.data[0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length])), CustomError_0d44954f());
        require(uint256(msg.data[0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length]) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, CustomError_0d44954f());
        require((msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff98) > 0xffffffffffffffff);
        require(((var_e + (uint248((0x20 + (0x1f + (msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff98))) + 0x1f))) > 0xffffffffffffffff) | ((var_e + (uint248((0x20 + (0x1f + (msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff98))) + 0x1f))) < var_e));
        var_z = msg.data[4:115792089237316195423570985008687907853269984665640564039457584007913129639840];
        require(0x1b > (0x1b + (msg.data[0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length] >> 0xff)));
        require((msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff9c) > (msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbc));
        address var_a = ecrecover(keccak256(var_ac), bytes1(0x1b + (msg.data[0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length] >> 0xff)), msg.data[msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbc], uint256(msg.data[0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length]));
        require(!var_ae);
        if (address(var_a)) {
            var_a = address(var_a);
            require(!(!address(var_a)), CustomError_0d44954f());
            require(!(bytes1(storage_map_d[var_a])), CustomError_0d44954f());
        }
        require(!(uint256(msg.data[0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length])), CustomError_0d44954f());
        if (!(arg0 >> 0xf8) == 0x03) {
        }
        require(bytes1(arg0 >> 0xe8) - ((bytes1(arg0 >> 0xe8) * 0x14) / 0x14), CustomError_ab143c06());
        require(!(!uint0(arg0 >> 0xf0)), CustomError_ab143c06());
        require(0x03 - (arg0 >> 0xf8), CustomError_ab143c06());
        require(bytes1(arg0 >> 0xe8) - ((bytes1(arg0 >> 0xe8) * 0x14) / 0x14), CustomError_ab143c06());
        require(bytes1(arg0 >> 0xe8) - ((bytes1(arg0 >> 0xe8) * 0x14) / 0x14), CustomError_ab143c06());
    }
    
    /// @custom:selector    0x39001d41
    /// @custom:signature   Unresolved_39001d41(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_39001d41(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xc0);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg3 - arg3);
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(arg5 > 0xffffffffffffffff);
        require(arg5 > 0xffffffffffffffff);
        require(store_o, CustomError_4547d84d());
        require(!(address(arg0)), CustomError_df731354());
        require(arg4 - (arg5), CustomError_df731354());
        store_o = 0x01;
        owner = (uint96(owner)) | (address(arg0));
        guardian = (uint96(guardian)) | (address(arg1));
        store_m = arg2;
        require(arg3);
        store_g = 0x0100;
        require(0 < (arg4));
        require(!0 < (arg5));
        require((0 + (arg5 + 0x20)) - (address(0 + (arg5 + 0x20))));
        require(!address(0 + (arg5 + 0x20)).code.length);
        require(!0 < (arg5));
        require(!0 < (arg4));
        require((0 + (arg4 + 0x20)) - (uint16(0 + (arg4 + 0x20))));
        require(!0 < (arg5));
        require((0 + (arg5 + 0x20)) - (address(0 + (arg5 + 0x20))));
        emit OwnershipTransferred(0, address(arg0));
        emit GuardianSet(address(arg1));
        emit RestrictedSet(arg3);
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   acceptOwnership() public payable
    function acceptOwnership() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - (address(store_p)), CustomError_8e4a23d6());
        address var_b = msg.sender;
        emit OwnershipTransferred(address(owner), msg.sender);
        owner = var_b | (uint96(owner));
        store_p = uint96(store_p);
    }
    
    /// @custom:selector    0x8a0dac4a
    /// @custom:signature   setGuardian(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setGuardian(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_8e4a23d6());
        guardian = (uint96(guardian)) | (address(arg0));
        emit GuardianSet(address(arg0));
    }
    
    /// @custom:selector    0x476b5323
    /// @custom:signature   Unresolved_476b5323(address arg0, address arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint128", "bytes16", "int128"]
    function Unresolved_476b5323(address arg0, address arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(msg.sender - (address(owner)), CustomError_8e4a23d6());
        require(!(address(arg0) == 0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48), CustomError_ab143c06());
        require(!(address(arg0) == 0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48), CustomError_ab143c06());
        require(!(address(arg0) == 0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48), CustomError_ab143c06());
        require(!(address(arg0) == 0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48), CustomError_ab143c06());
        require(!(address(arg0) == 0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48), CustomError_ab143c06());
        var_a = var_a;
        require(transient[var_a], CustomError_ab143c06());
        var_a = var_a;
        var_a = var_a;
        storage_map_d[var_a] = (address(arg1 << 0x80)) | (address(storage_map_d[var_a]));
        emit Event_de2dce27(address(arg0), address(arg1));
        require(!(!address(arg0)), CustomError_fcfd0f63());
        require(!(!address(arg0)), CustomError_fcfd0f63());
    }
    
    /// @custom:selector    0x0c80447a
    /// @custom:signature   scheduleUpgrade(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function scheduleUpgrade(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_8e4a23d6());
        require(!address(arg0).code.length, CustomError_55366198());
        store_e = (address(arg0)) | (block.timestamp << 0xa0);
        emit UpgradeScheduled(address(arg0), address(arg0).codehash, block.timestamp);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_8e4a23d6());
        store_p = (uint96(store_p)) | (address(arg0));
        emit OwnershipTransferStarted(msg.sender, address(arg0));
        return ;
    }
    
    /// @custom:selector    0xe5e1f877
    /// @custom:signature   Unresolved_e5e1f877(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e5e1f877(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_d[var_a]));
    }
    
    /// @custom:selector    0xf54d15bf
    /// @custom:signature   activateAdapter(uint16 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function activateAdapter(uint16 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint16(arg0)));
        require(msg.sender - (address(owner)), CustomError_8e4a23d6());
        uint16 var_a = uint16(arg0);
        require(!(address(storage_map_d[var_a])), CustomError_d8002218());
        require(block.timestamp < (storage_map_d[var_a] >> 0xa0), CustomError_d8002218());
        var_a = 0xd800221800000000000000000000000000000000000000000000000000000000;
        var_a = uint16(arg0);
        storage_map_d[var_a] = 0;
        var_a = uint16(arg0);
        storage_map_d[var_a] = uint96(storage_map_d[var_a]);
        store_c = address(storage_map_d[var_a]);
        emit Event_c05c46dc(uint16(arg0), address(storage_map_d[var_a]));
        return ;
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   pause() public payable
    function pause() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(!(msg.sender == (address(owner))), CustomError_8e4a23d6());
        require(!(msg.sender == (address(guardian))), CustomError_8e4a23d6());
        store_g = store_g | 0x01;
        emit PauseSet(0x01);
    }
    
    /// @custom:selector    0xaaa8ade8
    /// @custom:signature   Unresolved_aaa8ade8(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg18446744073709551615 ["uint256", "bytes32", "int256"]
    function Unresolved_aaa8ade8(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(block.chainid == 0x01, CustomError_8e4a23d6());
        require(!(block.chainid == 0x01), CustomError_8e4a23d6());
        var_a = var_a;
        require(transient[var_a], CustomError_aec9e790());
        var_a = var_a;
        transient[var_a] = 0x01;
        require(0x03 - (arg0 >> 0xf8), CustomError_aec9e790());
        require(0x84 > 0xac, CustomError_aec9e790());
        require((arg0 >> 0xf8) == 0x03, CustomError_aec9e790());
        require(!(!(bytes1(arg0 >> 0xf0)) == 0x01), CustomError_aec9e790());
        require(!(!(bytes1(arg0 >> 0xe8)) == 0x02), CustomError_aec9e790());
        require(!(!(bytes1(arg0 >> 0xe0)) == 0x01), CustomError_aec9e790());
        require(!(bytes1(arg0 >> 0xd8) > 0x01), CustomError_aec9e790());
        require(!(bytes1(arg0 >> 0xd8) > 0x01), CustomError_aec9e790());
        require(!(bytes1(arg0 >> 0xd8) > 0x01), CustomError_aec9e790());
        require(bytes1(arg0 >> 0xd8) > 0x01, CustomError_aec9e790());
        require(msg.data.length < 0xc8, CustomError_0d44954f());
        require((msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff9c) > msg.data.length, CustomError_0d44954f());
        require((msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff9c) > (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length), CustomError_0d44954f());
        require((msg.data[0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length] >> 0xe0) - 0x54525347, CustomError_0d44954f());
        require(block.number > (msg.data[msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff9c]), CustomError_0d44954f());
        require((msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff9c) > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length), CustomError_0d44954f());
        require(!(!uint256(msg.data[0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length])), CustomError_0d44954f());
        require(uint256(msg.data[0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length]) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, CustomError_0d44954f());
        require((msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff98) > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff98))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff98))) + 0x1f))) < var_c));
        var_e = msg.data[4:115792089237316195423570985008687907853269984665640564039457584007913129639840];
        require(0x1b > (0x1b + (msg.data[0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length] >> 0xff)));
        require((msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff9c) > (msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbc));
        address var_a = ecrecover(keccak256(var_l), bytes1(0x1b + (msg.data[0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length] >> 0xff)), msg.data[msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbc], uint256(msg.data[0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length]));
        require(!var_n);
        require(!(!address(var_a)), CustomError_9e87fac8());
        var_a = address(var_a);
        require(!(bytes1(storage_map_d[var_a])), CustomError_9e87fac8());
        require(0xac > 0xcc, CustomError_9e87fac8());
        require((msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff9c) - 0xcc, CustomError_9e87fac8());
        require((arg5 >> 0xa0) - (bytes1(arg0 >> 0x90) | (bytes1(arg0 >> 0x90)) | 0x011000008080000000000000), CustomError_9e87fac8());
        require(bytes1(store_g), CustomError_9e87fac8());
        require(0 < (bytes1(store_g >> 0x10)), CustomError_aec9e790());
        require(0 < 0x02, CustomError_aec9e790());
        require(0 > 0x04, CustomError_aec9e790());
        require(0x03 - (arg0 >> 0xf8), CustomError_aec9e790());
        require(address(arg4 >> 0x60) == (address(store_n)), CustomError_aec9e790());
        require(block.timestamp > (uint48(arg0 >> 0xa0)), CustomError_f80dbaea());
        require(!(uint256(msg.data[0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length])), CustomError_0d44954f());
        require(!(!(bytes1(arg0 >> 0xd0)) == (bytes1(arg0 >> 0xd8) ^ 0x01)), CustomError_aec9e790());
        require(!(!(bytes1(arg0 >> 0xd0)) == (bytes1(arg0 >> 0xd8) ^ 0x01)), CustomError_aec9e790());
        require(!(bytes1(arg0 >> 0xd0) == (bytes1(arg0 >> 0xd8) ^ 0x01)), CustomError_aec9e790());
        if ((arg0 >> 0xe0) == 0x01) {
        }
        require(!(msg.sender == 0x9008d19f58aabd9ed0d60971565aa8510560ab41), CustomError_8e4a23d6());
    }
    
    /// @custom:selector    0x24daddc5
    /// @custom:signature   Unresolved_24daddc5(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_24daddc5(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - arg0);
        require(msg.sender - (address(owner)), CustomError_8e4a23d6());
        require(!arg0);
        store_g = store_g | 0x0100;
        emit RestrictedSet(arg0);
        store_g = uint256(store_g);
        emit RestrictedSet(arg0);
    }
    
    /// @custom:selector    0xcda5a3ae
    /// @custom:signature   Unresolved_cda5a3ae(address arg0, address arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint128", "bytes16", "int128"]
    function Unresolved_cda5a3ae(address arg0, address arg1) public payable {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(msg.sender - (address(owner)), CustomError_8e4a23d6());
        var_a = var_a;
        require(!(address(arg0) == 0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48), CustomError_fcfd0f63());
        require(!(address(arg0) == 0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48), CustomError_fcfd0f63());
        require(!(address(arg0) == 0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48), CustomError_fcfd0f63());
        require(!(address(arg0) == 0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48), CustomError_fcfd0f63());
        require(!(!(address(arg0)) == 0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48), CustomError_fcfd0f63());
        require(!(!address(arg1)), CustomError_fcfd0f63());
        require(address(arg1) > (address(arg1) + (address(storage_map_d[var_a]))), CustomError_fcfd0f63());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(address(arg1) + (address(storage_map_d[var_a])) > 0xffffffffffffffffffffffffffffffff, CustomError_fcfd0f63());
        var_a = var_a;
        require(transient[var_a], CustomError_fcfd0f63());
        var_a = var_a;
        transient[var_a] = 0x01;
        require(address(arg0), CustomError_fcfd0f63());
        require(msg.value, CustomError_fcfd0f63());
        require(!address(arg0));
        var_b = address(this);
        (bool success, bytes memory ret0) = address(arg0).balanceOf(var_b); // staticcall
        require(!(ret0.length > 0x1f) & (success));
        address var_e = address(msg.sender);
        require(((var_i + 0xa0) > 0xffffffffffffffff) | ((var_i + 0xa0) < var_i));
        uint256 var_i = var_i + 0xa0;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd(var_e); // call
        require(!ret0.length, CustomError_5917ecae());
        require(!address(arg0).code.length, CustomError_5917ecae());
        require(!(address(arg0)), CustomError_5917ecae());
        var_b = address(this);
        (bool success, bytes memory ret0) = address(arg0).balanceOf(var_b); // staticcall
        require(!((ret0.length > 0x1f) & (success)), CustomError_5917ecae());
        var_a = 0x5917ecae00000000000000000000000000000000000000000000000000000000;
        require(!((ret0.length > 0x1f) & (var_a == 0x01)), CustomError_5917ecae());
        var_e = address(msg.sender);
        require(((var_i + 0xa0) > 0xffffffffffffffff) | ((var_i + 0xa0) < var_i));
        (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd(var_e); // call
        require(!ret0.length, CustomError_5917ecae());
        require(!address(arg0).code.length, CustomError_5917ecae());
        require(!(address(arg0)), CustomError_5917ecae());
        var_b = address(this);
        (bool success, bytes memory ret0) = address(arg0).balanceOf(var_b); // staticcall
        require(!((ret0.length > 0x1f) & (success)), CustomError_5917ecae());
        var_a = 0x5917ecae00000000000000000000000000000000000000000000000000000000;
        require(!((ret0.length > 0x1f) & (var_a == 0x01)), CustomError_5917ecae());
        require(msg.value - (address(arg1)), CustomError_fcfd0f63());
        require(!(address(arg1)), CustomError_fcfd0f63());
        if (address(arg0)) {
            if (!address(arg0)) {
                require(address(arg0));
            }
        }
    }
    
    /// @custom:selector    0xa9c7920b
    /// @custom:signature   protectedTokens() public view
    function protectedTokens() public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if ((store_g >> 0x10) > 0xffffffffffffffff) {
            if (((var_c + (uint248((0x20 + ((store_g >> 0x10) << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + ((store_g >> 0x10) << 0x05)) + 0x1f))) < var_c)) {
            }
        }
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   paused() public view returns (bool)
    function paused() public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return !(!bytes1(store_g));
    }
    
    /// @custom:selector    0x64387b11
    /// @custom:signature   Unresolved_64387b11(address arg0, address arg1, address arg2, address arg3, uint256 arg4, uint256 arg5) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_64387b11(address arg0, address arg1, address arg2, address arg3, uint256 arg4, uint256 arg5) public payable returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xc0);
        require(arg1 - (address(arg1)));
        require(arg2 - (address(arg2)));
        require(arg3 - (address(arg3)));
        require(arg5 > 0xffffffffffffffff);
        require(arg5 > 0xffffffffffffffff);
        require(msg.sender - address(this), CustomError_8e4a23d6());
        require(((0x04 + arg5) + 0x20) > (((0x04 + arg5) + 0x20) + (arg5)));
        require(uint0(arg0 >> 0xd0));
        require(((0x04 + arg5) + 0x20) > (((0x04 + arg5) + 0x20) + 0x20));
        require(bytes1(arg0 >> 0xd0));
        require(!address(arg2));
        var_a = 0x70a0823100000000000000000000000000000000000000000000000000000000;
        var_b = arg3;
        (bool success, bytes memory ret0) = address(arg2).Unresolved_70a08231(var_b); // staticcall
        require(!(ret0.length > 0x1f) & (success));
        require(((0x04 + arg5) + 0x20) + (arg5) - (((0x04 + arg5) + 0x20) + 0x20) > (((0x04 + arg5) + 0x20) + (arg5)));
        address var_d = arg1;
        (bool success, bytes memory ret0) = address(transient[0x287b3b53ea20bc0b6e4e78f738f71d1ea6318c9cb71f3c1be752eb20aa1caf6a]).Unresolved_657c307b(var_d); // delegatecall
        require(bytes1(arg0 >> 0xd0));
        require(!var_a > arg4);
        require(!var_a > arg4);
        require(var_a > arg4);
        return abi.encodePacked(var_a, var_n);
        require(var_n);
        require(!var_n);
        return abi.encodePacked(var_a, var_n);
        require(!ret0.length == 0x40);
        require(((0x04 + arg5) + 0x20) + (arg5) - (((0x04 + arg5) + 0x20) + 0x20) > (((0x04 + arg5) + 0x20) + (arg5)));
        var_d = arg1;
        var_e = arg2;
        (bool success, bytes memory ret0) = address(transient[0x287b3b53ea20bc0b6e4e78f738f71d1ea6318c9cb71f3c1be752eb20aa1caf6a]).Unresolved_657c307b(var_d, var_e); // delegatecall
        if (arg0 >> 0xd0) {
        }
        require(!ret0.length == 0x40);
    }
    
    /// @custom:selector    0x6a32a0b1
    /// @custom:signature   Unresolved_6a32a0b1(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_6a32a0b1(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xa0);
        require(arg1 - (address(arg1)));
        require(arg2 - (address(arg2)));
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(msg.sender - address(this), CustomError_8e4a23d6());
        require(((0x04 + arg4) + 0x20) > (((0x04 + arg4) + 0x20) + (arg4)), CustomError_17080d7e());
        require(uint0(arg0 >> 0xd0), CustomError_17080d7e());
        require(((0x04 + arg4) + 0x20) > (((0x04 + arg4) + 0x20) + 0x20), CustomError_17080d7e());
        address var_d = arg1;
        (bool success, bytes memory ret0) = address(transient[0x287b3b53ea20bc0b6e4e78f738f71d1ea6318c9cb71f3c1be752eb20aa1caf6a]).Unresolved_19bcd26d(var_d); // delegatecall
        require((ret0.length == 0x20) & (success), CustomError_17080d7e());
    }
    
    /// @custom:selector    0x9cae6eae
    /// @custom:signature   Unresolved_9cae6eae(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_9cae6eae(address arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - arg1);
        require(msg.sender - (address(owner)), CustomError_8e4a23d6());
        address var_a = address(arg0);
        storage_map_d[var_a] = (bytes1(arg1)) | (uint248(storage_map_d[var_a]));
        emit CallerSet(address(arg0), arg1);
    }
    
    /// @custom:selector    0x4ac64c39
    /// @custom:signature   Unresolved_4ac64c39(uint16 arg0) public payable
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function Unresolved_4ac64c39(uint16 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint16(arg0)));
        require(msg.sender - (address(owner)), CustomError_8e4a23d6());
        uint16 var_a = uint16(arg0);
        require(!(address(storage_map_d[var_a])), CustomError_2cd1c0ba());
        var_a = uint16(arg0);
        storage_map_d[var_a] = uint96(storage_map_d[var_a]);
        store_c = address(storage_map_d[var_a]);
        emit Event_545475ca(uint16(arg0), address(storage_map_d[var_a]));
    }
    
    /// @custom:selector    0xbb629a48
    /// @custom:signature   adapters(uint16 arg0) public view returns (address)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function adapters(uint16 arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint16(arg0)));
        return address(store_c);
    }
    
    /// @custom:selector    0x16f9b61f
    /// @custom:signature   Unresolved_16f9b61f(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_16f9b61f(address arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - arg1);
        require(msg.sender - (address(owner)), CustomError_8e4a23d6());
        if (!address(arg0)) {
            require(!(address(arg0)), CustomError_b357a72b());
            require(0 < (bytes1(store_g >> 0x10)), CustomError_b357a72b());
            require(!(0 < 0x08), CustomError_b357a72b());
        }
        require(arg1, CustomError_b357a72b());
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_b357a72b());
        address var_a = address(arg0);
        storage_map_d[var_a] = 0;
        emit ProtectedTokenSet(address(arg0), 0x01);
        require(bytes1(store_g >> 0x10) == 0x08, CustomError_b357a72b());
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_d8002218());
        var_a = address(arg0);
        require(!storage_map_d[var_a], CustomError_d8002218());
        require(block.timestamp < storage_map_d[var_a], CustomError_d8002218());
        var_a = 0xd800221800000000000000000000000000000000000000000000000000000000;
        require((bytes1(store_g >> 0x10) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > (bytes1(store_g >> 0x10)), CustomError_b7f57784());
        require(!((bytes1(store_g >> 0x10) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < 0x08), CustomError_b7f57784());
        require(block.timestamp > (block.timestamp + store_m), CustomError_b7f57784());
        var_a = address(arg0);
        storage_map_d[var_a] = block.timestamp + store_m;
        emit Event_b59a2551(address(arg0), block.timestamp + store_m);
    }
    
    /// @custom:selector    0x33778b84
    /// @custom:signature   Unresolved_33778b84(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_33778b84(uint256 arg0, uint256 arg1) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 - arg1);
        require(msg.sender - (address(owner)), CustomError_8e4a23d6());
        require(0 < (arg0));
        require(!0 < (arg0));
        require((0 + (arg0 + 0x20)) - (address(0 + (arg0 + 0x20))));
        require(!address(0 + (arg0 + 0x20)));
        require(!0 < (arg0));
        require((0 + (arg0 + 0x20)) - (address(0 + (arg0 + 0x20))));
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   unpause() public payable
    function unpause() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - (address(owner)), CustomError_8e4a23d6());
        store_g = uint256(store_g);
        emit PauseSet(0);
    }
    
    /// @custom:selector    0x67743903
    /// @custom:signature   Unresolved_67743903(address arg0, uint32 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_67743903(address arg0, uint32 arg1, uint256 arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 - (uint32(arg1)));
        require(arg2 - arg2);
        require(msg.sender - (address(owner)), CustomError_8e4a23d6());
        require(((var_f + 0x40) > 0xffffffffffffffff) | ((var_f + 0x40) < var_f));
        require(arg2);
        var_a = keccak256(var_g);
        require(storage_map_d[var_a]);
        var_a = keccak256(var_g);
        storage_map_d[var_a] = storage_map_d[var_a];
        emit Event_bac0dad4(address(arg0), uint32(arg1), storage_map_d[var_a]);
        require(block.timestamp > (block.timestamp + store_m));
        var_a = keccak256(var_g);
        storage_map_d[var_a] = block.timestamp + store_m;
        emit Event_bac0dad4(address(arg0), uint32(arg1), block.timestamp + store_m);
        var_a = keccak256(var_g);
        storage_map_d[var_a] = 0;
        emit Event_bac0dad4(address(arg0), uint32(arg1), 0);
    }
}