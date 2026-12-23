// heimdall 0.9.2 (decompile), runtime code of 0x8584d863e0764c01b44ef504bf2436d21a6ad6f7, read at block 26,660,000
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
    bytes public constant unresolved_715018a6 = 82b42900;
    uint256 public constant unresolved_b0d691fe = 383729706848401342124629491441490834404733931529;
    uint256 public constant unresolved_3e413bee = 917551056842671309452305380979543736893630245704;
    uint256 public constant unresolved_c89e4361 = 509632181879762114407139524199312938083644905759;
    uint256 public constant unresolved_fbfc8ddc = 1284304991053315965723083428585912484853498168684;
    
    mapping(bytes32 => bytes32) storage_map_l;
    mapping(bytes32 => bytes32) storage_map_p;
    mapping(bytes32 => bytes32) storage_map_c;
    uint256 public unresolved_bd6e480d;
    bytes32 store_o;
    bytes public unresolved_81cb3082;
    address public unresolved_f413bdb3;
    address store_k;
    address public unresolved_8da5cb5b;
    uint16 public unresolved_cb427069;
    address public unresolved_e30c3978;
    uint16 public unresolved_c4aa7395;
    bytes32 store_i;
    bytes32 store_g;
    bytes32 store_n;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_q;
    bytes32 store_r;
    
    event Event_9019badd();
    event Event_0f414fff();
    event Event_e34dc7a6();
    error CustomError_00000000();
    event Event_14168f47();
    event Event_10100caf();
    event Event_6121791d();
    event Event_62e78cea();
    event Event_8ce31b68();
    event Event_723cdeec();
    event Event_be80daa1();
    event Event_38d16b8c();
    event Event_5db9ee0a();
    event Event_8be0079c();
    
    /// @custom:selector    0xc399ec88
    /// @custom:signature   Unresolved_c399ec88() public payable returns (uint256)
    function Unresolved_c399ec88() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(0x433709009b8330fda32311df1c2afa402ed8d009).Unresolved_70a08231(var_b); // staticcall
        return 0;
        require(0x20 > ret0.length);
        require(((var_c + 0x20) > 0xffffffffffffffff) | ((var_c + 0x20) < var_c));
        uint256 var_c = var_c + 0x20;
        require(((var_c + 0x20) - var_c) < 0x20);
        return var_c.length;
    }
    
    /// @custom:selector    0x95a31f56
    /// @custom:signature   Unresolved_95a31f56(address arg0, address arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg1 ["address", "uint128", "bytes16", "int128"]
    function Unresolved_95a31f56(address arg0, address arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(!(bytes1(unresolved_e30c3978 >> 0xa0)), CustomError_d06b96b1());
        address var_a = address(this);
        require(storage_map_c[var_a] == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_d06b96b1());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_c[var_a] = 0x01 + storage_map_c[var_a];
        require(!(!address(arg0)), CustomError_d06b96b1());
        require(!(!(address(arg1)) > (address(arg0))), CustomError_d06b96b1());
        require(address(arg1) > 0xffffffffffffffffffffffffffff, CustomError_d06b96b1());
        require(((var_d + 0x60) > 0xffffffffffffffff) | ((var_d + 0x60) < var_d), CustomError_d06b96b1());
        uint256 var_d = var_d + 0x60;
        var_a = var_a;
        var_a = address(this);
        storage_map_c[var_a] = (address(var_d.length)) | (uint96(storage_map_c[var_a]));
        storage_map_d[var_a] = (address(var_h)) | (address(var_i << 0x80));
        var_a = address(this);
        emit Event_6121791d(address(arg0), address(arg1), storage_map_c[var_a]);
        return ;
        require(!(address(arg1) > (address(arg0))), CustomError_d06b96b1());
    }
    
    /// @custom:selector    0xcfbd2f16
    /// @custom:signature   Unresolved_cfbd2f16(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_cfbd2f16(address arg0) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(0 == (bytes1(storage_map_c[var_a] >> 0x40)));
        require((uint64(storage_map_c[var_a]) + 0x01) > 0xffffffffffffffff);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(uint64(storage_map_c[var_a] + 0x01) + (uint64(unresolved_cb427069)) > 0xffffffffffffffff);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        return abi.encodePacked(0, uint64((storage_map_c[var_a] + 0x01) + (unresolved_cb427069)), 0xffffffffffff);
        require((uint64(storage_map_c[var_a]) + 0x01) > 0xffffffffffffffff);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(uint64(storage_map_c[var_a] + 0x01) + (uint64(unresolved_cb427069)) > 0xffffffffffffffff);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        return abi.encodePacked(0xffffffffffffffffffffffffffffffff, uint64((storage_map_c[var_a] + 0x01) + (unresolved_cb427069)), 0xffffffffffff);
    }
    
    /// @custom:selector    0x0396cb60
    /// @custom:signature   Unresolved_0396cb60(uint32 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_0396cb60(uint32 arg0) public payable returns (uint256) {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint32(arg0)));
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(!address(0x433709009b8330fda32311df1c2afa402ed8d009).code.length);
        uint32 var_d = uint32(arg0);
        (bool success, bytes memory ret0) = address(0x433709009b8330fda32311df1c2afa402ed8d009).{ value: msg.value }Unresolved_0396cb60(var_d); // call
        return ;
        require(((var_e + 0) > 0xffffffffffffffff) | ((var_e + 0) < var_e));
    }
    
    /// @custom:selector    0xce513b6f
    /// @custom:signature   Unresolved_ce513b6f(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_ce513b6f(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(address(arg0) - address(this), CustomError_d06b96b1());
        address var_d = address(this);
        var_a = var_a;
        (bool success, bytes memory ret0) = address(var_a).Unresolved_70a08231(var_d); // staticcall
        require((0 - store_g) > 0);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        return (storage_map_c[var_a] ^ (0 - store_g) * (storage_map_c[var_a] < (0 - store_g))) ^ (0 - store_g);
        require(0x20 > ret0.length);
        require(((var_f + 0x20) > 0xffffffffffffffff) | ((var_f + 0x20) < var_f));
        uint256 var_f = var_f + 0x20;
        require(((var_f + 0x20) - var_f) < 0x20);
    }
    
    /// @custom:selector    0xa37b3546
    /// @custom:signature   Unresolved_a37b3546(address arg0, uint256 arg1, uint256 arg2, uint48 arg3, uint48 arg4, uint256 arg5, uint256 arg6) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint48", "bytes6", "int48"]
    /// @param              arg4 ["uint48", "bytes6", "int48"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_a37b3546(address arg0, uint256 arg1, uint256 arg2, uint48 arg3, uint48 arg4, uint256 arg5, uint256 arg6) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xe0);
        require(arg0 - (address(arg0)));
        require(arg3 - (uint48(arg3)));
        require(arg4 - (uint48(arg4)));
        require(arg6 > 0xffffffffffffffff);
        require(arg6 > 0xffffffffffffffff);
        require(store_i == 0x02, CustomError_3ee5aeb5());
        store_i = 0x02;
        require(((var_c + 0x60) > 0xffffffffffffffff) | ((var_c + 0x60) < var_c), CustomError_f8618030());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_c = var_c + 0x60;
        require(address(arg0) == address(this), CustomError_f8618030());
        require(!(!(address(arg0)) == address(this)), CustomError_f8618030());
        require(!(!(address(arg0)) == address(this)), CustomError_f8618030());
        require(!(!(address(arg0)) == address(this)), CustomError_f8618030());
        require(!(!(address(arg0)) == address(this)), CustomError_f8618030());
        require(!(!(address(arg0)) == address(this)), CustomError_f8618030());
        require(!(address(arg0) == address(this)), CustomError_f8618030());
        address var_i = address(arg0);
        (bool success, bytes memory ret0) = address(0x433709009b8330fda32311df1c2afa402ed8d009).Unresolved_70a08231(var_i); // staticcall
        require((0x2710 - (uint16(unresolved_c4aa7395 >> 0xa0))) > 0xffff, CustomError_ea97485e());
        var_d = 0x11;
        require(((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - (arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) == (((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < (arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0))))), CustomError_ea97485e());
        require(!(0x2710 > (((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - (arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) - (((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < (arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0))))))), CustomError_ea97485e());
        require((((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) - ((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0x2710) / 0x10) | (((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - (arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) - (((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < (arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0))))) - (((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0x2710) > (arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0))))) * 0x1000000000000000000000000000000000000000000000000000000000000000) * 0xbc01a36e2eb1c432ca57a786c226809d495182a9930be0ded288ce703afb7e91) > ((((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) - ((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0x2710) / 0x10) | (((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - (arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) - (((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < (arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0))))) - (((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0x2710) > (arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0))))) * 0x1000000000000000000000000000000000000000000000000000000000000000) * 0xbc01a36e2eb1c432ca57a786c226809d495182a9930be0ded288ce703afb7e91) + ((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0x2710)), CustomError_ea97485e());
        require(!(bytes1(unresolved_e30c3978 >> 0xa0)), CustomError_ea97485e());
        require(!(bytes1(unresolved_e30c3978 >> 0xa0)), CustomError_ea97485e());
        require(!(bytes1(unresolved_e30c3978 >> 0xa0)), CustomError_ea97485e());
        require(bytes1(unresolved_e30c3978 >> 0xa0), CustomError_ea97485e());
        require(!(!(((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) - ((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0x2710) / 0x10) | (((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - (arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) - (((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < (arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0))))) - (((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0x2710) > (arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0))))) * 0x1000000000000000000000000000000000000000000000000000000000000000) * 0xbc01a36e2eb1c432ca57a786c226809d495182a9930be0ded288ce703afb7e91) + ((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0x2710)), CustomError_8c613a90());
        require((address(var_j) - 0) > (address(var_j)), CustomError_8c613a90());
        require(!((address(var_j) - 0) < arg2), CustomError_8c613a90());
        require((address(var_j) - 0) < arg2, CustomError_8c613a90());
        require(arg5 > (arg5 + 0x01));
        var_a = address(arg0);
        storage_map_c[var_a] = arg5 + 0x01;
        var_i = address(this);
        var_a = var_a;
        (bool success, bytes memory ret0) = address(var_a).Unresolved_70a08231(var_i); // staticcall
        var_a = var_a;
        require((storage_map_c[var_a] - arg1) > storage_map_c[var_a]);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_c[var_a] = storage_map_c[var_a] - arg1;
        var_l = 0xe592427a0aece92de3edee1f18e0157c05861564;
        require(((var_c + 0x80) > 0xffffffffffffffff) | ((var_c + 0x80) < var_c));
        var_c = var_c + 0x80;
        var_a = var_a;
        (bool success, bytes memory ret0) = address(var_a).Unresolved_095ea7b3(var_l); // call
        address var_o = address(this);
        var_a = var_a;
        (bool success, bytes memory ret0) = address(var_a).Unresolved_70a08231(var_o); // staticcall
        require(((var_c + 0x0100) > 0xffffffffffffffff) | ((var_c + 0x0100) < var_c));
        var_c = var_c + 0x0100;
        var_a = var_a;
        var_a = var_a;
        uint256 var_x = address(var_c.length);
        (bool success, bytes memory ret0) = address(0xe592427a0aece92de3edee1f18e0157c05861564).Unresolved_414bf389(var_x); // call
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
        if (ret0.length) {
            if (!0x01 == var_a) {
            }
            require(ret0.length, CustomError_8c613a90());
        }
        require(!(((tx.gasprice * (uint32(unresolved_c4aa7395 >> 0x70))) / tx.gasprice) == (uint32(unresolved_c4aa7395 >> 0x70)) | !tx.gasprice), CustomError_8c613a90());
        require(!(!(((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) - ((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0x2710) / 0x10) | (((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - (arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) - (((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < (arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0))))) - (((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0x2710) > (arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0))))) * 0x1000000000000000000000000000000000000000000000000000000000000000) * 0xbc01a36e2eb1c432ca57a786c226809d495182a9930be0ded288ce703afb7e91) + ((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0x2710)), CustomError_8c613a90());
        require(!((((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) - ((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0x2710) / 0x10) | (((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - (arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) - (((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < (arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0))))) - (((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0x2710) > (arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0))))) * 0x1000000000000000000000000000000000000000000000000000000000000000) * 0xbc01a36e2eb1c432ca57a786c226809d495182a9930be0ded288ce703afb7e91) + ((arg2 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0x2710)), CustomError_8c613a90());
        require(address(arg0) - address(this), CustomError_d06b96b1());
        var_i = address(this);
        var_a = var_a;
        (bool success, bytes memory ret0) = address(var_a).Unresolved_70a08231(var_i, var_l); // staticcall
        require((0 - store_g) > 0);
        require(0x20 > ret0.length);
        require(((var_c + 0x20) > 0xffffffffffffffff) | ((var_c + 0x20) < var_c));
        var_c = var_c + 0x20;
        require(((var_c + 0x20) - var_c) < 0x20);
        require(arg1, CustomError_ea97485e());
        require(!arg1, CustomError_ea97485e());
        if (0 < (address(var_z))) {
        }
        if (!0x2710) {
            if (0x20 > ret0.length) {
            }
            require(!0x2710, CustomError_f8618030());
            var_c = var_c + 0x0100;
            require(((var_c + 0x0100) > 0xffffffffffffffff) | ((var_c + 0x0100) < var_c), CustomError_f8618030());
            require(0x8584d863e0764c01b44ef504bf2436d21a6ad6f7 == address(this), CustomError_f8618030());
            require(!(block.chainid == 0x01), CustomError_f8618030());
            var_c = var_c + 0xc0;
            require(((var_c + 0xc0) > 0xffffffffffffffff) | ((var_c + 0xc0) < var_c), CustomError_f8618030());
            require(arg6 > 0xffffffffffffffff, CustomError_f8618030());
            require(arg6 > 0xffffffffffffffff, CustomError_f8618030());
        }
        require(uint48(arg4) - (uint48(arg3)) > (uint48(arg4)), CustomError_f8618030());
        require(!(uint48(arg4) < block.timestamp), CustomError_f8618030());
        require(!(uint48(arg4) < block.timestamp), CustomError_f8618030());
        require(!(uint48(arg4) < block.timestamp), CustomError_f8618030());
        require(!(uint48(arg4) < block.timestamp), CustomError_f8618030());
        require(uint48(arg4) < block.timestamp, CustomError_f8618030());
    }
    
    /// @custom:selector    0xcb7e8feb
    /// @custom:signature   Unresolved_cb7e8feb(address arg0, address arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_cb7e8feb(address arg0, address arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(!(bytes1(unresolved_e30c3978 >> 0xa0)), CustomError_d06b96b1());
        require(!(address(arg1) == (address(arg0))), CustomError_d06b96b1());
        require(!(!address(arg0)), CustomError_d06b96b1());
        require(!(!address(arg1)), CustomError_d06b96b1());
        require(!(address(unresolved_8da5cb5b) == (address(arg0))), CustomError_d06b96b1());
        require(!(address(arg1) == (address(unresolved_8da5cb5b))), CustomError_d06b96b1());
        require(!address(arg0).code.length, CustomError_d06b96b1());
        require(address(arg1).code.length, CustomError_d06b96b1());
        unresolved_f413bdb3 = (address(arg0 << 0x40)) | (uint96(unresolved_f413bdb3));
        store_k = (uint96(store_k)) | (address(arg1));
        address var_a = address(this);
        require(storage_map_c[var_a] == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_d06b96b1());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_c[var_a] = 0x01 + storage_map_c[var_a];
        require(uint64(unresolved_f413bdb3) == 0xffffffffffffffff, CustomError_d06b96b1());
        unresolved_f413bdb3 = (uint64(0x01 + (unresolved_f413bdb3))) | (uint192(unresolved_f413bdb3));
        emit Event_14168f47(uint64(0x01 + (unresolved_f413bdb3)), address(uint64(0x01 + (uint64(uint64(unresolved_f413bdb3)))) | (uint192(unresolved_f413bdb3)) >> 0x40), address(store_k));
        return ;
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   Unresolved_79ba5097() public payable returns (uint256)
    function Unresolved_79ba5097() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(address(unresolved_e30c3978) - msg.sender, CustomError_118cdaa7());
        address var_b = msg.sender;
        unresolved_e30c3978 = uint96(unresolved_e30c3978);
        unresolved_8da5cb5b = var_b | (uint96(unresolved_8da5cb5b));
        emit Event_8be0079c(address(unresolved_8da5cb5b), msg.sender);
        return ;
    }
    
    /// @custom:selector    0x4e87347d
    /// @custom:signature   Unresolved_4e87347d(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4e87347d(address arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - arg1);
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        address var_a = address(arg0);
        require(!(!address(arg0)), CustomError_0256965f());
        require((bytes1(storage_map_c[var_a] >> 0x40)) == arg1, CustomError_0256965f());
        storage_map_c[var_a] = (uint248(storage_map_c[var_a])) | (bytes1(arg1 << 0x40));
        require(uint64(storage_map_c[var_a]) == 0xffffffffffffffff, CustomError_0256965f());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_c[var_a] = (uint192(storage_map_c[var_a])) | (uint64(0x01 + (storage_map_c[var_a])));
        require((uint64(storage_map_c[var_a]) + 0x01) > 0xffffffffffffffff, CustomError_0256965f());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(uint64(storage_map_c[var_a] + 0x01) + (uint64(unresolved_cb427069)) > 0xffffffffffffffff, CustomError_0256965f());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        emit Event_9019badd(address(arg0), uint64((storage_map_c[var_a] + 0x01) + (unresolved_cb427069)), arg1);
        return ;
    }
    
    /// @custom:selector    0x645a1158
    /// @custom:signature   Unresolved_645a1158(bool arg0) public view returns (bool)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_645a1158(bool arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (bytes1(arg0)));
        return !(!(0x01 << (bytes1(arg0))) & (unresolved_bd6e480d));
    }
    
    /// @custom:selector    0x2d3c6244
    /// @custom:signature   Unresolved_2d3c6244(uint256 arg0) public view returns (uint16)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2d3c6244(uint256 arg0) public view returns (uint16) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require((0x2710 - (uint16(unresolved_c4aa7395 >> 0xa0))) > 0xffff);
        var_b = 0x11;
        require(((arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - (arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) == (((arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < (arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0))))));
        require(!0x2710 > (((arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - (arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) - (((arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < (arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))))));
        require((((arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) - ((arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0x2710) / 0x10) | (((arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - (arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) - (((arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < (arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0))))) - (((arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0x2710) > (arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0))))) * 0x1000000000000000000000000000000000000000000000000000000000000000) * 0xbc01a36e2eb1c432ca57a786c226809d495182a9930be0ded288ce703afb7e91) > ((((arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) - ((arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0x2710) / 0x10) | (((arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - (arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) - (((arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < (arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0))))) - (((arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0x2710) > (arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0))))) * 0x1000000000000000000000000000000000000000000000000000000000000000) * 0xbc01a36e2eb1c432ca57a786c226809d495182a9930be0ded288ce703afb7e91) + ((arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0x2710)));
        return (((arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) - ((arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0x2710) / 0x10) | (((arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - (arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) - (((arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < (arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0))))) - (((arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0x2710) > (arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0))))) * 0x1000000000000000000000000000000000000000000000000000000000000000) * 0xbc01a36e2eb1c432ca57a786c226809d495182a9930be0ded288ce703afb7e91) + ((arg0 * (uint16(0x2710 - (unresolved_c4aa7395 >> 0xa0)))) % 0x2710);
        require(!0x2710);
    }
    
    /// @custom:selector    0xc4a8048d
    /// @custom:signature   Unresolved_c4a8048d(address arg0, address arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c4a8048d(address arg0, address arg1) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        var_a = address(arg1);
        return storage_map_c[var_a];
    }
    
    /// @custom:selector    0x205c2878
    /// @custom:signature   Unresolved_205c2878(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_205c2878(address arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(!address(0x433709009b8330fda32311df1c2afa402ed8d009).code.length);
        address var_d = address(arg0);
        (bool success, bytes memory ret0) = address(0x433709009b8330fda32311df1c2afa402ed8d009).Unresolved_205c2878(var_d); // call
        return ;
        require(((var_f + 0) > 0xffffffffffffffff) | ((var_f + 0) < var_f));
        require(0);
        return ;
    }
    
    /// @custom:selector    0x0cd55abf
    /// @custom:signature   Unresolved_0cd55abf(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_0cd55abf(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_c[var_a];
    }
    
    /// @custom:selector    0xbb9fe6bf
    /// @custom:signature   Unresolved_bb9fe6bf() public payable returns (uint256)
    function Unresolved_bb9fe6bf() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(!address(0x433709009b8330fda32311df1c2afa402ed8d009).code.length);
        (bool success, bytes memory ret0) = address(0x433709009b8330fda32311df1c2afa402ed8d009).Unresolved_bb9fe6bf(var_d); // call
        return ;
        require(((var_e + 0) > 0xffffffffffffffff) | ((var_e + 0) < var_e));
        require(0);
        return ;
    }
    
    /// @custom:selector    0x9ba372c2
    /// @custom:signature   Unresolved_9ba372c2(address arg0, uint256 arg1, address arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9ba372c2(address arg0, uint256 arg1, address arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg2 - (address(arg2)));
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(store_i == 0x02, CustomError_3ee5aeb5());
        store_i = 0x02;
        require(address(arg0));
        require(!address(this) == (address(arg0)));
        require(arg1);
        var_a = var_a;
        require(!(address(arg2)) == var_a);
        require(!(address(arg2)) == var_a);
        address var_e = address(this);
        (bool success, bytes memory ret0) = address(arg2).Unresolved_70a08231(var_e); // staticcall
        var_a = address(arg2);
        require((0 - storage_map_c[var_a]) > 0, CustomError_4dd23c8b());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(arg1 > (storage_map_c[var_a] ^ (0 - storage_map_c[var_a]) * (storage_map_c[var_a] < (0 - storage_map_c[var_a])) ^ (0 - storage_map_c[var_a])), CustomError_4dd23c8b());
        require(0x20 > ret0.length);
        require(((var_f + 0x20) > 0xffffffffffffffff) | ((var_f + 0x20) < var_f));
        uint256 var_f = var_f + 0x20;
        require(((var_f + 0x20) - var_f) < 0x20);
        require(!arg1, CustomError_4dd23c8b());
    }
    
    /// @custom:selector    0xdf36819a
    /// @custom:signature   Unresolved_df36819a(bool arg0) public view returns (bytes memory)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_df36819a(bool arg0) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (bytes1(arg0)));
        bool var_a = bytes1(arg0);
        return abi.encodePacked(address(storage_map_c[var_a]), storage_map_l[var_a]);
    }
    
    /// @custom:selector    0xc23a5cea
    /// @custom:signature   Unresolved_c23a5cea(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c23a5cea(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(!address(0x433709009b8330fda32311df1c2afa402ed8d009).code.length);
        address var_d = address(arg0);
        (bool success, bytes memory ret0) = address(0x433709009b8330fda32311df1c2afa402ed8d009).Unresolved_c23a5cea(var_d); // call
        return ;
        require(((var_e + 0) > 0xffffffffffffffff) | ((var_e + 0) < var_e));
        require(0);
        return ;
    }
    
    /// @custom:selector    0xde5c9264
    /// @custom:signature   Unresolved_de5c9264(uint16 arg0, uint16 arg1, uint16 arg2) public payable returns (uint256)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    /// @param              arg1 ["uint16", "bytes2", "int16"]
    /// @param              arg2 ["uint16", "bytes2", "int16"]
    function Unresolved_de5c9264(uint16 arg0, uint16 arg1, uint16 arg2) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (uint16(arg0)));
        require(arg1 - (uint16(arg1)));
        require(arg2 - (uint16(arg2)));
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(!(bytes1(unresolved_e30c3978 >> 0xa0)), CustomError_0256965f());
        require(!(uint16(arg0) > 0x2710), CustomError_0256965f());
        require(!(uint16(arg0) > 0x2710), CustomError_0256965f());
        require(!(uint16(arg0) > 0x2710), CustomError_0256965f());
        require(uint16(arg0) > 0x2710, CustomError_0256965f());
        emit Event_723cdeec(uint16(arg0), uint16(arg1), uint16(arg2));
        require(uint64((arg1 << 0x50) & (0) | (uint208(unresolved_cb427069) | (uint16(arg0 << 0x40)))) == 0xffffffffffffffff, CustomError_0256965f());
        unresolved_cb427069 = (uint16(arg2 << 0x60) | (uint16(arg1 << 0x50) | (uint192(uint208(unresolved_cb427069) | (uint16(arg0 << 0x40)))))) | (uint64(0x01 + ((arg1 << 0x50) & (0) | (uint208(unresolved_cb427069) | (uint16(arg0 << 0x40))))));
        emit Event_0f414fff(uint64(0x01 + ((arg1 << 0x50) & (0) | (uint208(unresolved_cb427069) | (uint16(arg0 << 0x40))))));
        return ;
        require(uint16(arg0) == (uint16(unresolved_cb427069 >> 0x40)), CustomError_0256965f());
        require(uint16(arg0) == (uint16(unresolved_cb427069 >> 0x40)), CustomError_0256965f());
        require(uint16(arg0) == (uint16(unresolved_cb427069 >> 0x40)), CustomError_0256965f());
    }
    
    /// @custom:selector    0xc0510212
    /// @custom:signature   Unresolved_c0510212(uint32 arg0, uint32 arg1, uint16 arg2, uint32 arg3, uint32 arg4, uint16 arg5, uint16 arg6, uint32 arg7) public payable returns (uint256)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    /// @param              arg2 ["uint16", "bytes2", "int16"]
    /// @param              arg3 ["uint32", "bytes4", "int32"]
    /// @param              arg4 ["uint32", "bytes4", "int32"]
    /// @param              arg5 ["uint16", "bytes2", "int16"]
    /// @param              arg6 ["uint16", "bytes2", "int16"]
    /// @param              arg7 ["uint32", "bytes4", "int32"]
    function Unresolved_c0510212(uint32 arg0, uint32 arg1, uint16 arg2, uint32 arg3, uint32 arg4, uint16 arg5, uint16 arg6, uint32 arg7) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0100);
        require(arg0 - (uint32(arg0)));
        require(arg1 - (uint32(arg1)));
        require(arg2 - (uint16(arg2)));
        require(arg3 - (uint32(arg3)));
        require(arg4 - (uint32(arg4)));
        require(arg5 - (uint16(arg5)));
        require(arg6 - (uint16(arg6)));
        require(arg7 - (uint32(arg7)));
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(!(bytes1(unresolved_e30c3978 >> 0xa0)), CustomError_d06b96b1());
        require(!(!uint32(arg0)), CustomError_d06b96b1());
        require(!(uint32(arg1) > (uint32(arg0))), CustomError_d06b96b1());
        require(!(uint32(arg1) > (uint32(arg0))), CustomError_d06b96b1());
        require(!(uint32(arg1) > (uint32(arg0))), CustomError_d06b96b1());
        require(!(uint32(arg1) > (uint32(arg0))), CustomError_d06b96b1());
        require(!(uint32(arg1) > (uint32(arg0))), CustomError_d06b96b1());
        require(uint32(arg1) > (uint32(arg0)), CustomError_d06b96b1());
        unresolved_c4aa7395 = (uint32(arg7 << 0xb0)) | (uint32(arg4 << 0x70) | (uint32(arg3 << 0x50) | (uint16(arg2 << 0x40) | (uint32(arg1 << 0x20) | (uint48(unresolved_c4aa7395) | (address(uint32(arg0))))))) | (uint16(arg5 << 0x90)) | (uint16(arg6 << 0xa0)));
        address var_a = address(this);
        require(storage_map_c[var_a] == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_d06b96b1());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_c[var_a] = 0x01 + storage_map_c[var_a];
        require(uint64(unresolved_f413bdb3) == 0xffffffffffffffff, CustomError_d06b96b1());
        unresolved_f413bdb3 = (uint64(0x01 + (unresolved_f413bdb3))) | (uint192(unresolved_f413bdb3));
        emit Event_14168f47(uint64(0x01 + (unresolved_f413bdb3)), address(uint64(0x01 + (uint64(uint64(unresolved_f413bdb3)))) | (uint192(unresolved_f413bdb3)) >> 0x40), address(store_k));
        return ;
        require(!(uint32(arg7)), CustomError_d06b96b1());
        if (uint16(arg5)) {
            if (uint16(arg5)) {
            }
        }
        if (uint32(arg4)) {
        }
        if (uint32(arg0)) {
            if (uint32(arg0)) {
            }
        }
    }
    
    /// @custom:selector    0x968db694
    /// @custom:signature   Unresolved_968db694(uint256 arg0, uint48 arg1, uint64 arg2, address arg3, uint64 arg4, address arg5, uint256 arg6, uint24 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint248 arg11) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint48", "bytes6", "int48"]
    /// @param              arg2 ["uint64", "bytes8", "int64"]
    /// @param              arg3 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg4 ["uint64", "bytes8", "int64"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint24", "bytes3", "int24"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["uint248", "bytes31", "int248"]
    function Unresolved_968db694(uint256 arg0, uint48 arg1, uint64 arg2, address arg3, uint64 arg4, address arg5, uint256 arg6, uint24 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint248 arg11) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120);
        require(arg1 - (uint48(arg1)));
        require(arg2 - (uint64(arg2)));
        require(arg3 - (address(arg3)));
        require(((var_a + 0xa0) > 0xffffffffffffffff) | ((var_a + 0xa0) < var_a));
        uint256 var_a = var_a + 0xa0;
        require(arg0 + (arg0 + 0x60) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x60) < 0x04);
        require(0x04 > (arg0 + (arg0 + 0x60)));
        require(uint32(0x20 + (arg0 + (arg0 + 0x60))) == 0x8c52158000000000000000000000000000000000000000000000000000000000);
        require(!(arg0 + (arg0 + 0x60)) == 0x84);
        require(0x04 > (arg0 + (arg0 + 0x60)));
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + ((0x20 + ((0x04 + arg0) + (arg0 + 0x60))) + (arg0 + (arg0 + 0x60)) - (0x20 + ((0x04 + arg0) + (arg0 + 0x60))))) < 0x80);
        require((0x20 + (arg0 + (arg0 + 0x60))) - (uint64((0x20 + (arg0 + (arg0 + 0x60))) )));
        require(((0x20 + (arg0 + (arg0 + 0x60))) + 0x24) - (address((0x20 + (arg0 + (arg0 + 0x60))) + 0x24)));
        require(!((0x20 + (arg0 + (arg0 + 0x60))) + 0x64), CustomError_0256965f());
        var_b = var_b;
        require(!(address(var_a.length) == var_b), CustomError_0256965f());
        require(!(!(address(var_a.length)) == var_b), CustomError_0256965f());
        require(!(!var_i), CustomError_0256965f());
        require(!(0xffffffffffffffffffffffff < (var_i)), CustomError_0256965f());
        require(0xffffffffffffffffffffffff < (var_i), CustomError_0256965f());
        require(!(var_j), CustomError_0256965f());
        require(!(var_j), CustomError_0256965f());
        require(!(var_j), CustomError_0256965f());
        if (var_i) {
        }
        require(!(uint32(0x20 + (arg0 + (arg0 + 0x60)))) == 0xdf2f4ee700000000000000000000000000000000000000000000000000000000);
        require(!(uint32(0x20 + (arg0 + (arg0 + 0x60)))) == 0xdf2f4ee700000000000000000000000000000000000000000000000000000000);
        require(!(uint32(0x20 + (arg0 + (arg0 + 0x60)))) == 0xdf2f4ee700000000000000000000000000000000000000000000000000000000);
        require(arg0 + (arg0 + 0x60) - 0x84);
        require(0x04 > (arg0 + (arg0 + 0x60)));
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + ((0x20 + ((0x04 + arg0) + (arg0 + 0x60))) + (arg0 + (arg0 + 0x60)) - (0x20 + ((0x04 + arg0) + (arg0 + 0x60))))) < 0x80);
        require(arg0 + (arg0 + 0x60) - 0xa4);
        require(0x04 > (arg0 + (arg0 + 0x60)));
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + ((0x20 + ((0x04 + arg0) + (arg0 + 0x60))) + (arg0 + (arg0 + 0x60)) - (0x20 + ((0x04 + arg0) + (arg0 + 0x60))))) < 0xa0);
        require(uint32(0x20 + (arg0 + (arg0 + 0x60))) == 0x64244d1400000000000000000000000000000000000000000000000000000000, CustomError_0256965f());
        require(!(arg0 + (arg0 + 0x60) < 0xe4), CustomError_0256965f());
        require(!(!(arg0 + (arg0 + 0x60)) > 0x0804), CustomError_0256965f());
        require(uint32(0x20 + (arg0 + (arg0 + 0x60))) - 0xebe299ad00000000000000000000000000000000000000000000000000000000, CustomError_0256965f());
        require(arg0 + (arg0 + 0x60) == 0x01a4, CustomError_0256965f());
        require(0x0124 > (arg0 + (arg0 + 0x60)), CustomError_0256965f());
        require(!(!((0x20 + (arg0 + (arg0 + 0x60))) + 0x0104) == 0x0120), CustomError_0256965f());
        require(0x0144 > (arg0 + (arg0 + 0x60)), CustomError_0256965f());
        require(!(!((0x20 + (arg0 + (arg0 + 0x60))) + 0x0124) == 0x41), CustomError_0256965f());
        require(0x01a4 > (arg0 + (arg0 + 0x60)), CustomError_0256965f());
        require(!(!uint248((0x20 + (arg0 + (arg0 + 0x60))) + 0x0185)), CustomError_0256965f());
        require(0x44 > (arg0 + (arg0 + 0x60)));
        require(((0x20 + ((0x04 + arg0) + (arg0 + 0x60))) + 0x44) - ((0x20 + ((0x04 + arg0) + (arg0 + 0x60))) + 0x04) < 0x40);
        require(!(((0x20 + (arg0 + (arg0 + 0x60))) + 0x0124) == 0x41), CustomError_0256965f());
        require(uint32(0x20 + (arg0 + (arg0 + 0x60))) == 0x2ca383d500000000000000000000000000000000000000000000000000000000);
        require(!(arg0 + (arg0 + 0x60)) == 0xc4);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + ((0x20 + ((0x04 + arg0) + (arg0 + 0x60))) + (arg0 + (arg0 + 0x60)) - (0x20 + ((0x04 + arg0) + (arg0 + 0x60))))) < 0xc0);
        require(!(arg0 + (arg0 + 0x60)) < 0xc4);
        require(!(uint32(0x20 + (arg0 + (arg0 + 0x60)))) == 0x6389ba3000000000000000000000000000000000000000000000000000000000);
        require(uint32(0x20 + (arg0 + (arg0 + 0x60))) == 0x6389ba3000000000000000000000000000000000000000000000000000000000);
        require(!(uint32(0x20 + (arg0 + (arg0 + 0x60)))) == 0x6389ba3000000000000000000000000000000000000000000000000000000000);
        require(0xc4 > (arg0 + (arg0 + 0x60)));
        require((0x20 + (arg0 + (arg0 + 0x60))) - (address((0x20 + (arg0 + (arg0 + 0x60))) )));
        require(((0x20 + (arg0 + (arg0 + 0x60))) + 0x64) - (uint64((0x20 + (arg0 + (arg0 + 0x60))) + 0x64)));
        require(((0x20 + (arg0 + (arg0 + 0x60))) + 0x84) - (address((0x20 + (arg0 + (arg0 + 0x60))) + 0x84)));
        require(uint32(0x20 + (arg0 + (arg0 + 0x60))) == 0xf26e42e600000000000000000000000000000000000000000000000000000000);
        require(!(arg0 + (arg0 + 0x60)) == 0x0104);
        require(0xc4 > (arg0 + (arg0 + 0x60)));
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff3c + ((0x20 + ((0x04 + arg0) + (arg0 + 0x60))) + (arg0 + (arg0 + 0x60)) - (0x20 + ((0x04 + arg0) + (arg0 + 0x60))))) < 0x40);
        require(((0x20 + (arg0 + (arg0 + 0x60))) + 0xc4) - (uint24((0x20 + (arg0 + (arg0 + 0x60))) + 0xc4)));
        require(((0x20 + (arg0 + (arg0 + 0x60))) + 0xe4) - ((0x20 + (arg0 + (arg0 + 0x60))) + 0xe4));
        uint256 var_l = address((0x20 + (arg0 + (arg0 + 0x60))) );
        (bool success, bytes memory ret0) = address(0x5944b288fe039775e7cf64431d45e2920194991f).Unresolved_0139a3de(var_l); // staticcall
        require(!(var_j > 0xffffffffffffffff), CustomError_0256965f());
        require(!(var_j > 0xffffffffffffffff), CustomError_0256965f());
        require(var_j > 0xffffffffffffffff, CustomError_0256965f());
        require(uint64((0x20 + (arg0 + (arg0 + 0x60))) + 0x64) < 0x02, CustomError_0256965f());
        if ((0x20 + (arg0 + (arg0 + 0x60))) + 0x44) {
        }
        require(0x20 > ret0.length);
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a));
        var_a = var_a + 0x20;
        require(((var_a + 0x20) - var_a) < 0x20);
        require(var_a.length - (address(var_a.length)));
        require(uint32(0x20 + (arg0 + (arg0 + 0x60))) == 0x6389ba3000000000000000000000000000000000000000000000000000000000);
        require(!(arg0 + (arg0 + 0x60)) == 0xc4);
        var_l = address((0x20 + (arg0 + (arg0 + 0x60))) );
        (bool success, bytes memory ret0) = address(0x5944b288fe039775e7cf64431d45e2920194991f).Unresolved_b3952b35(var_l); // staticcall
        if (0x20 > ret0.length) {
        }
        require(uint32(0x20 + (arg0 + (arg0 + 0x60))) == 0x654a802500000000000000000000000000000000000000000000000000000000);
        require(!(arg0 + (arg0 + 0x60)) == 0xe4);
        require(((0x20 + ((0x04 + arg0) + (arg0 + 0x60))) + (arg0 + (arg0 + 0x60)) - (0x20 + ((0x04 + arg0) + (arg0 + 0x60))) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff3c) < 0x20);
        require(0x44 > (arg0 + (arg0 + 0x60)));
        require(((0x20 + ((0x04 + arg0) + (arg0 + 0x60))) + 0x44) - ((0x20 + ((0x04 + arg0) + (arg0 + 0x60))) + 0x04) < 0x40);
        require((0x20 + (arg0 + (arg0 + 0x60))) - (address((0x20 + (arg0 + (arg0 + 0x60))) )));
        require(arg0 - (address(arg0)));
        require(0x04 > (arg0 + (arg0 + 0x60)));
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + ((0x20 + ((0x04 + arg0) + (arg0 + 0x60))) + (arg0 + (arg0 + 0x60)) - (0x20 + ((0x04 + arg0) + (arg0 + 0x60))))) < 0xc0);
        if (arg0 + (arg0 + 0x60) < 0xe4) {
        }
    }
    
    /// @custom:selector    0x16c38b3c
    /// @custom:signature   Unresolved_16c38b3c(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_16c38b3c(uint256 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - arg0);
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(!arg0, CustomError_d93c0665());
        require(bytes1(unresolved_e30c3978 >> 0xa0), CustomError_d93c0665());
        unresolved_e30c3978 = 0x010000000000000000000000000000000000000000 | (uint248(unresolved_e30c3978));
        emit Event_62e78cea(msg.sender);
        return ;
        require(!(bytes1(unresolved_e30c3978 >> 0xa0)), CustomError_8dfc202b());
        unresolved_e30c3978 = uint248(unresolved_e30c3978);
        emit Event_5db9ee0a(msg.sender);
        return ;
    }
    
    /// @custom:selector    0x935471ba
    /// @custom:signature   Unresolved_935471ba(address arg0, address arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_935471ba(address arg0, address arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(!(bytes1(unresolved_e30c3978 >> 0xa0)), CustomError_0256965f());
        var_a = 0x01;
        require(address(arg0) == (address(storage_map_c[var_a])), CustomError_0256965f());
        require(address(arg0) == (address(storage_map_c[var_a])), CustomError_0256965f());
        require(!(!address(arg0)), CustomError_0256965f());
        require(!(address(arg0) == (address(arg1))), CustomError_0256965f());
        require(address(arg0).code.length, CustomError_0256965f());
        require(address(arg0).code.length, CustomError_0256965f());
        require(!address(arg0).code.length, CustomError_0256965f());
        require(!address(arg0).code.length, CustomError_0256965f());
        require(address(arg1), CustomError_0256965f());
        require(address(arg1).code.length, CustomError_0256965f());
        require(address(arg1).code.length, CustomError_0256965f());
        require(address(arg1).code.length, CustomError_0256965f());
        require(address(arg1).code.length, CustomError_0256965f());
        require(address(arg1).code.length, CustomError_0256965f());
        require(!address(arg1).code.length, CustomError_0256965f());
        (bool success, bytes memory ret0) = address(arg1).Unresolved_7de1e536(var_e); // staticcall
        require(address(0).code.length, CustomError_0256965f());
        require(address(0).code.length, CustomError_0256965f());
        require(address(0).code.length, CustomError_0256965f());
        var_a = 0x02;
        if (address(arg1) == (address(storage_map_c[var_a]))) {
            require(address(arg1) == (address(storage_map_c[var_a])), CustomError_0256965f());
            var_a = 0x04;
            storage_map_c[var_a] = 0;
            storage_map_l[var_a] = 0;
            var_a = var_a;
            emit Event_8ce31b68(0, 0);
            require(!(address(arg1) == (address(storage_map_c[var_a]))), CustomError_0256965f());
            uint256 var_f = var_f + 0x40;
            require(((var_f + 0x40) > 0xffffffffffffffff) | ((var_f + 0x40) < var_f), CustomError_0256965f());
        }
        require(!(0 == (address(arg0))), CustomError_0256965f());
        if (!(address(arg1)) == 0) {
        }
        require(0x20 > ret0.length);
        require(((var_f + 0x20) > 0xffffffffffffffff) | ((var_f + 0x20) < var_f));
        var_f = var_f + 0x20;
        require(((var_f + 0x20) - var_f) < 0x20);
        require(var_f.length - (address(var_f.length)));
        (bool success, bytes memory ret0) = address(arg1).Unresolved_f1da76a7(var_e); // staticcall
        require(!0, CustomError_0256965f());
        require(0x20 > ret0.length);
        require(((var_f + 0x20) > 0xffffffffffffffff) | ((var_f + 0x20) < var_f));
        var_f = var_f + 0x20;
        require(((var_f + 0x20) - var_f) < 0x20);
        (bool success, bytes memory ret0) = address(arg1).Unresolved_8ce4e41b(var_e); // staticcall
        if (0) {
        }
        if (0x20 > ret0.length) {
        }
        (bool success, bytes memory ret0) = address(arg1).Unresolved_fbfc8ddc(var_e); // staticcall
        if (0 == 0xe0f63a424a4439cbe457d80e4f4b51ad25b2c56c) {
        }
        if (0x20 > ret0.length) {
        }
        (bool success, bytes memory ret0) = address(arg1).Unresolved_3e413bee(var_e); // staticcall
        var_a = var_a;
        if (0 == var_a) {
        }
        if (0x20 > ret0.length) {
        }
        var_a = 0x04;
        if (!(address(arg1)) == (address(storage_map_c[var_a]))) {
        }
        var_a = 0x04;
        require(address(arg0) == (address(storage_map_c[var_a])), CustomError_0256965f());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_fc0c546a(var_e); // staticcall
        if (!0 == 0xe0f63a424a4439cbe457d80e4f4b51ad25b2c56c) {
        }
        if (0x20 > ret0.length) {
        }
        (bool success, bytes memory ret0) = address(arg0).Unresolved_04064ce9(var_e); // staticcall
        if (0x20 > ret0.length) {
        }
        if (!(address(arg0)) == (address(arg1))) {
            if (!(address(arg0)) == (address(arg1))) {
            }
        }
    }
    
    /// @custom:selector    0x200081bf
    /// @custom:signature   Unresolved_200081bf(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_200081bf(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_c[var_a];
    }
    
    /// @custom:selector    0x3d66da8e
    /// @custom:signature   Unresolved_3d66da8e(address arg0, address arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3d66da8e(address arg0, address arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(store_i == 0x02, CustomError_3ee5aeb5());
        store_i = 0x02;
        var_a = address(arg1);
        require(!storage_map_c[var_a]);
        var_a = address(arg1);
        storage_map_c[var_a] = 0;
        var_a = address(arg1);
        require(storage_map_c[var_a] - storage_map_c[var_a] > storage_map_c[var_a]);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_c[var_a] = storage_map_c[var_a] - storage_map_c[var_a];
        address var_e = address(arg0);
        require(((var_h + (uint248(((0x40 + (var_h + 0x24)) - var_h) + 0x1f))) > 0xffffffffffffffff) | ((var_h + (uint248(((0x40 + (var_h + 0x24)) - var_h) + 0x1f))) < var_h));
        (bool success, bytes memory ret0) = address(arg1).Unresolved_a9059cbb(var_e); // call
        require(ret0.length, CustomError_5274afe7());
        require(!(address(arg1).code.length), CustomError_5274afe7());
        var_a = 0x5274afe700000000000000000000000000000000000000000000000000000000;
        emit Event_e34dc7a6(address(arg0), address(arg1), storage_map_c[var_a]);
        store_i = 0x01;
        return ;
        require(!(0x01 == var_a), CustomError_5274afe7());
        emit Event_e34dc7a6(address(arg0), address(arg1), storage_map_c[var_a]);
        store_i = 0x01;
        return ;
    }
    
    /// @custom:selector    0x49dc0f30
    /// @custom:signature   Unresolved_49dc0f30(address arg0) public view returns (uint16)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_49dc0f30(address arg0) public view returns (uint16) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        var_a = var_a;
        require(address(arg0) == var_a, CustomError_0256965f());
        return uint16(unresolved_cb427069 >> 0x40);
        require(address(arg0) == 0xe0f63a424a4439cbe457d80e4f4b51ad25b2c56c, CustomError_0256965f());
        return uint16(unresolved_cb427069 >> 0x50);
        require(!(address(arg0)), CustomError_0256965f());
        return uint16(unresolved_cb427069 >> 0x60);
    }
    
    /// @custom:selector    0x5ab171f9
    /// @custom:signature   Unresolved_5ab171f9(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_5ab171f9(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(!(bytes1(unresolved_e30c3978 >> 0xa0)), CustomError_0256965f());
        var_a = 0x04;
        require(address(arg0) == (address(storage_map_c[var_a])), CustomError_0256965f());
        require(address(arg0), CustomError_0256965f());
        require(((var_d + 0x40) > 0xffffffffffffffff) | ((var_d + 0x40) < var_d), CustomError_0256965f());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_d = var_d + 0x40;
        require(address(storage_map_c[var_a]).codehash == (storage_map_l[var_a]), CustomError_0256965f());
        require(!(address(storage_map_c[var_a]).codehash == (storage_map_l[var_a])), CustomError_0256965f());
        var_a = 0x01;
        require(!address(0x5944b288fe039775e7cf64431d45e2920194991f).code.length);
        address var_h = address(arg0);
        (bool success, bytes memory ret0) = address(0x5944b288fe039775e7cf64431d45e2920194991f).Unresolved_fabf85ac(var_h); // staticcall
        if (((var_d + 0x40) > 0xffffffffffffffff) | ((var_d + 0x40) < var_d)) {
            var_d = var_d + 0x40;
            require(((var_d + 0x40) > 0xffffffffffffffff) | ((var_d + 0x40) < var_d));
        }
        require(((var_d + 0) > 0xffffffffffffffff) | ((var_d + 0) < var_d));
        require(0);
    }
    
    /// @custom:selector    0x879f2f48
    /// @custom:signature   Unresolved_879f2f48(uint0 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint0", "bytes0", "int0"]
    function Unresolved_879f2f48(uint0 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_118cdaa7());
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(!(bytes1(unresolved_e30c3978 >> 0xa0)), CustomError_0256965f());
        require(!(bytes1(arg0)), CustomError_0256965f());
        require(!(!bytes1(arg0)), CustomError_0256965f());
        unresolved_bd6e480d = arg0;
        emit Event_be80daa1(arg0);
        require(uint64(unresolved_cb427069) == 0xffffffffffffffff, CustomError_0256965f());
        unresolved_cb427069 = (uint192(unresolved_cb427069)) | (uint64(0x01 + (unresolved_cb427069)));
        emit Event_0f414fff(uint64(0x01 + (unresolved_cb427069)));
        return ;
        require(arg0 == unresolved_bd6e480d, CustomError_0256965f());
    }
    
    /// @custom:selector    0x76c362af
    /// @custom:signature   Unresolved_76c362af(address arg0, uint256 arg1, uint256 arg2, uint48 arg3, uint48 arg4, uint256 arg5) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint48", "bytes6", "int48"]
    /// @param              arg4 ["uint48", "bytes6", "int48"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_76c362af(address arg0, uint256 arg1, uint256 arg2, uint48 arg3, uint48 arg4, uint256 arg5) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xc0);
        require(arg0 - (address(arg0)));
        require(arg3 - (uint48(arg3)));
        require(arg4 - (uint48(arg4)));
        require(((var_i + 0x0100) > 0xffffffffffffffff) | ((var_i + 0x0100) < var_i));
        uint256 var_i = var_i + 0x0100;
        require(0x8584d863e0764c01b44ef504bf2436d21a6ad6f7 == address(this));
        require(!block.chainid == 0x01);
        require(((var_i + 0xc0) > 0xffffffffffffffff) | ((var_i + 0xc0) < var_i));
        return keccak256(var_v);
        return keccak256(var_v);
        require(!0x8584d863e0764c01b44ef504bf2436d21a6ad6f7 == address(this));
        return keccak256(var_v);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        unresolved_e30c3978 = (address(arg0)) | (uint96(unresolved_e30c3978));
        emit Event_38d16b8c(address(unresolved_8da5cb5b), address(arg0));
        return ;
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(0x446967694465636b207061796d617374657220726566696c6c00000000000019 == 0xff, CustomError_b3512b0c());
        require(!(bytes1(store_n)), CustomError_b3512b0c());
        require(bytes1(store_n) == ((store_n >> 0x01) < 0x20), CustomError_b3512b0c());
        require(!(bytes1(store_n)), CustomError_b3512b0c());
        require(0x01 == (bytes1(store_n)), CustomError_b3512b0c());
        require(0 < (store_n >> 0x01), CustomError_b3512b0c());
        require(((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) < var_d), CustomError_b3512b0c());
        uint248 var_d = var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f));
        require(0x3100000000000000000000000000000000000000000000000000000000000001 == 0xff, CustomError_b3512b0c());
        require(!(bytes1(store_o)), CustomError_b3512b0c());
        require(bytes1(store_o) == ((store_o >> 0x01) < 0x20), CustomError_b3512b0c());
        require(!(bytes1(store_o)), CustomError_b3512b0c());
        require(0x01 == (bytes1(store_o)), CustomError_b3512b0c());
        require(0 < (store_o >> 0x01), CustomError_b3512b0c());
        require(((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) < var_d), CustomError_b3512b0c());
        var_d = var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f));
        require(((var_d + 0x20) > 0xffffffffffffffff) | ((var_d + 0x20) < var_d), CustomError_b3512b0c());
        var_d = var_d + 0x20;
        return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, (uint248(0x1f + var_d.length) + (var_d + 0xe0) + 0x20) - var_d, block.chainid, address(this), 0, (uint248(0x1f + var_d.length) + (uint248(0x1f + var_d.length) + (var_d + 0xe0) + 0x20) + 0x20) - var_d, var_d.length, var_d.length, var_d.length);
        require(0x01 > 0x1f, CustomError_b3512b0c());
        require(0x19 > 0x1f, CustomError_b3512b0c());
    }
    
    /// @custom:selector    0xd0e30db0
    /// @custom:signature   Unresolved_d0e30db0() public payable returns (uint256)
    function Unresolved_d0e30db0() public payable returns (uint256) {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(!address(0x433709009b8330fda32311df1c2afa402ed8d009).code.length);
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(0x433709009b8330fda32311df1c2afa402ed8d009).{ value: msg.value }Unresolved_b760faf9(var_b); // call
        return ;
        require(((var_c + 0) > 0xffffffffffffffff) | ((var_c + 0) < var_c));
        require(0);
        return ;
    }
    
    /// @custom:selector    0x52b7512c
    /// @custom:signature   Unresolved_52b7512c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_52b7512c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120, CustomError_d93c0665());
        require(msg.sender - 0x433709009b8330fda32311df1c2afa402ed8d009, CustomError_d93c0665());
        require(bytes1(unresolved_e30c3978 >> 0xa0), CustomError_d93c0665());
        require(arg0 + (arg0 + 0xe0) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0xe0) == 0xd5);
        require(arg0 + (arg0 + 0xe0) == 0xd5);
        require(arg0 + (arg0 + 0xe0) == 0xd5);
        require(arg0 - (address(arg0)));
        require(!(!0xd12fc5411f0af162cbca0f6c793542d3a2f0f0ad70b209c1648eb9c83e18e804 == address(arg0).codehash), CustomError_0256965f());
        require(arg1, CustomError_0256965f());
        uint256 var_a = arg1;
        require(!(!address(storage_map_c[var_a])), CustomError_0256965f());
        require(!arg1, CustomError_0256965f());
    }
    
    /// @custom:selector    0x931b10d5
    /// @custom:signature   Unresolved_931b10d5(address arg0) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_931b10d5(address arg0) public pure returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        var_a = var_a;
        require(address(arg0) == var_a, CustomError_0256965f());
        return 0x0f4240;
        require(0xe0f63a424a4439cbe457d80e4f4b51ad25b2c56c == (address(arg0)), CustomError_0256965f());
        return 0x05f5e100;
    }
    
    /// @custom:selector    0x7c627b21
    /// @custom:signature   Unresolved_7c627b21(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, address arg4, address arg5, address arg6, uint32 arg7, uint16 arg8) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg5 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["uint32", "bytes4", "int32"]
    /// @param              arg8 ["uint16", "bytes2", "int16"]
    function Unresolved_7c627b21(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, address arg4, address arg5, address arg6, uint32 arg7, uint16 arg8) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(!arg0 < 0x03);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(msg.sender - 0x433709009b8330fda32311df1c2afa402ed8d009);
        require(((0x04 + arg1) + 0x20) + (arg1) - ((0x04 + arg1) + 0x20) < 0x0100);
        require(((var_a + 0x0100) > 0xffffffffffffffff) | ((var_a + 0x0100) < var_a));
        uint256 var_a = var_a + 0x0100;
        require(((arg1 + 0x20) + 0x20) - (address((arg1 + 0x20) + 0x20)));
        require(((arg1 + 0x20) + 0x60) - (address((arg1 + 0x20) + 0x60)));
        require(((arg1 + 0x20) + 0x80) - (address((arg1 + 0x20) + 0x80)));
        require(((arg1 + 0x20) + 0xa0) - (address((arg1 + 0x20) + 0xa0)));
        require(((arg1 + 0x20) + 0xc0) - (uint32((arg1 + 0x20) + 0xc0)));
        require(((arg1 + 0x20) + 0xe0) - (uint16((arg1 + 0x20) + 0xe0)));
        require(!(((uint32((arg1 + 0x20) + 0xc0) * arg3) / (uint32((arg1 + 0x20) + 0xc0)) == arg3) | (!uint32((arg1 + 0x20) + 0xc0))), CustomError_0256965f());
        require(arg2 > (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3)), CustomError_0256965f());
        var_c = 0x11;
        require(0 == !arg0, CustomError_0256965f());
        var_b = var_b;
        require(address(var_l) == var_b, CustomError_0256965f());
        require(((address((arg1 + 0x20) + 0x80) ^ (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3)) * (address((arg1 + 0x20) + 0x80) < (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3))) ^ (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3)) * 0x0f4240) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - (address((arg1 + 0x20) + 0x80) ^ (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3)) * (address((arg1 + 0x20) + 0x80) < (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3))) ^ (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3)) * 0x0f4240) == (((address((arg1 + 0x20) + 0x80) ^ (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3)) * (address((arg1 + 0x20) + 0x80) < (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3))) ^ (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3)) * 0x0f4240) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < (address((arg1 + 0x20) + 0x80) ^ (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3)) * (address((arg1 + 0x20) + 0x80) < (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3))) ^ (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3)) * 0x0f4240)), CustomError_0256965f());
        require(!(address(var_m) > (((address((arg1 + 0x20) + 0x80) ^ (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3)) * (address((arg1 + 0x20) + 0x80) < (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3))) ^ (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3)) * 0x0f4240) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - (address((arg1 + 0x20) + 0x80) ^ (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3)) * (address((arg1 + 0x20) + 0x80) < (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3))) ^ (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3)) * 0x0f4240) - (((address((arg1 + 0x20) + 0x80) ^ (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3)) * (address((arg1 + 0x20) + 0x80) < (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3))) ^ (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3)) * 0x0f4240) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < (address((arg1 + 0x20) + 0x80) ^ (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3)) * (address((arg1 + 0x20) + 0x80) < (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3))) ^ (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3)) * 0x0f4240)))), CustomError_0256965f());
        require(!(address(var_m)), CustomError_0256965f());
        require(!(address(var_m)), CustomError_0256965f());
        require((address((arg1 + 0x20) + 0x80) ^ (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3)) * (address((arg1 + 0x20) + 0x80) < (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3))) ^ (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3)) * 0x0f4240) / (address(var_m)) > ((address((arg1 + 0x20) + 0x80) ^ (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3)) * (address((arg1 + 0x20) + 0x80) < (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3))) ^ (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3)) * 0x0f4240) / (address(var_m)) + ((address((arg1 + 0x20) + 0x80) ^ (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3)) * (address((arg1 + 0x20) + 0x80) < (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3))) ^ (arg2 + (uint32((arg1 + 0x20) + 0xc0) * arg3)) * 0x0f4240) % (address(var_m)))), CustomError_0256965f());
        require(0xe0f63a424a4439cbe457d80e4f4b51ad25b2c56c == (address(var_l)), CustomError_0256965f());
        require(var_o - (var_o) > (var_o));
        uint256 var_b = var_a.length;
        storage_map_p[var_b] = 0;
        storage_map_q[var_b] = 0;
        var_b = address(var_l);
        require(storage_map_p[var_b] - (var_o) > storage_map_p[var_b]);
    }
    
    /// @custom:selector    0xd7409659
    /// @custom:signature   Unresolved_d7409659(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d7409659(address arg0) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return abi.encodePacked(address(storage_map_c[var_a]), address(storage_map_l[var_a]), (storage_map_l[var_a]) >> 0x80);
    }
    
    /// @custom:selector    0xe50855be
    /// @custom:signature   Unresolved_e50855be(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_e50855be(uint256 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_8438726f());
        require(((var_c + 0x80) > 0xffffffffffffffff) | ((var_c + 0x80) < var_c), CustomError_8438726f());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_c = var_c + 0x80;
        uint256 var_e = address(storage_map_c[var_a]);
        require(!(!address(storage_map_c[var_a])), CustomError_8438726f());
        require(block.timestamp < (uint48(storage_map_c[var_a] >> 0xa0)), CustomError_8438726f());
        var_a = arg0;
        storage_map_c[var_a] = 0;
        storage_map_l[var_a] = 0;
        var_a = address(var_i);
        require(storage_map_c[var_a] - (uint96(var_j)) > storage_map_c[var_a]);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_c[var_a] = storage_map_c[var_a] - (uint96(var_j));
        uint256 var_l = address(var_c.length);
        require(((var_c + (uint248(((0x40 + (var_c + 0x24)) - var_c) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248(((0x40 + (var_c + 0x24)) - var_c) + 0x1f))) < var_c));
        var_c = var_c + (uint248(((0x40 + (var_c + 0x24)) - var_c) + 0x1f));
        (bool success, bytes memory ret0) = address(var_i).{ gas: 0xc350 }Unresolved_a9059cbb(var_l); // call
        require(!ret0.length);
        var_a = address(var_i);
        require(storage_map_c[var_a] > (storage_map_c[var_a] + (uint96(var_j))));
        emit Event_10100caf(arg0, address(var_c.length), address(var_p), uint96(var_q));
        return ;
        require(var_r);
        require(var_r == 0x20);
        require(((0x60 + var_r) - 0x60) < 0x20);
        require(!0x01 == var_e);
        emit Event_10100caf(arg0, address(var_c.length), address(var_p), uint96(var_q));
        return ;
        require(ret0.length > 0xffffffffffffffff, CustomError_8438726f());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(address(storage_map_c[var_a])), CustomError_8438726f());
    }
    
    /// @custom:selector    0x29a2fafe
    /// @custom:signature   Unresolved_29a2fafe(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_29a2fafe(uint256 arg0) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return abi.encodePacked(address(storage_map_c[var_a]), uint48(storage_map_c[var_a] >> 0xa0), uint96(storage_map_l[var_a]), (storage_map_l[var_a]) >> 0x60);
    }
}