// heimdall 0.9.2 (decompile), runtime code of 0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b, read at block 26,590,000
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
    uint256 public constant unresolved_c5522af3 = 86400;
    uint256 public constant RESOLVED = 1;
    uint256 public constant MIN_DISPUTE_DEPOSIT = 1000000000000000000;
    uint256 public constant doors = 1002774390784900738628983653545982381114397700453;
    uint256 public constant FIGHT_TIME = 21600;
    uint256 public constant price = 1389380006817033187774081031464605254689759793380;
    uint256 public constant launchpad = 862518998177323937412877333085147193179650499411;
    uint256 public constant unresolved_338e1a2f = 2;
    uint256 public constant unresolved_054a8439 = 3600;
    uint256 public constant CLAIM_WINDOW = 604800;
    uint256 public constant token = 1289837386427056806448624622383713362776891625052;
    uint256 public constant game = 1256135543112586255863999824329286671114671946629;
    uint256 public constant unresolved_efd9a239 = 43824163687117898632900046322874932383211783772969573986348612898611767965052;
    bytes public constant unresolved_b1eb0fb7 = ;
    
    mapping(bytes32 => bytes32) storage_map_l;
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_u;
    bool public wired;
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_p;
    mapping(bytes32 => bytes32) storage_map_s;
    mapping(bytes32 => bytes32) storage_map_w;
    mapping(bytes32 => bytes32) storage_map_f;
    uint256 public disputeCount;
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_e;
    mapping(bytes32 => bytes32) storage_map_m;
    mapping(bytes32 => bytes32) storage_map_n;
    mapping(bytes32 => bytes32) storage_map_b;
    bytes32 store_q;
    mapping(bytes32 => bytes32) storage_map_t;
    mapping(bytes32 => bytes32) storage_map_x;
    mapping(bytes32 => bytes32) storage_map_o;
    mapping(bytes32 => bytes32) storage_map_d;
    bytes32 store_r;
    mapping(bytes32 => bytes32) storage_map_v;
    mapping(bytes32 => bytes32) storage_map_y;
    mapping(bytes32 => bytes32) storage_map_k;
    
    event Event_41176d57();
    event Event_132790cc();
    error InvalidShortString();
    event Wired(address);
    event Funded(address, address, uint256, uint256, uint256, uint256);
    event Event_160d9890();
    
    /// @custom:selector    0x38969482
    /// @custom:signature   Unresolved_38969482(address arg0, uint256 arg1, uint96 arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint96", "bytes12", "int96"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_38969482(address arg0, uint256 arg1, uint96 arg2, uint256 arg3, uint256 arg4) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xa0);
        require(arg0 - (address(arg0)));
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        var_a = address(msg.sender);
        var_a = arg1;
        require(!(uint40(storage_map_a[var_a] >> 0xc0)), "Escrow: a dispute is open");
        require(!(!uint32(storage_map_b[var_a] >> 0x40)), "Escrow: a dispute is open");
        require(!arg2 > (uint96(storage_map_a[var_a] >> 0x60)));
        var_a = address(msg.sender);
        var_a = arg1;
        require(arg1);
        uint256 var_d = arg1;
        (bool success, bytes memory ret0) = address(0x9714b08495fac98bc19fd15b6fc4049c19c1a353).Unresolved_108833d8(var_d); // staticcall
        require(!(uint40(storage_map_a[var_a] >> 0xc0)), "Escrow: above the deposit");
        require(uint40(storage_map_a[var_a] >> 0xc0) > (uint40(storage_map_a[var_a] >> 0xc0) + 0), "Escrow: above the deposit");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(!uint40(storage_map_b[var_a] >> 0xc0)), "Escrow: above the deposit");
        require(uint40(storage_map_b[var_a] >> 0xc0) > (uint40(storage_map_b[var_a] >> 0xc0) + 0x015180), "Escrow: above the deposit");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require((uint40(storage_map_a[var_a] >> 0xc0) + 0) < (uint40(storage_map_b[var_a] >> 0xc0) + 0x015180), "Escrow: above the deposit");
        require(!(block.timestamp < (uint40(storage_map_a[var_a] >> 0xc0) + 0)), "Escrow: above the deposit");
        require(!(arg2 > (uint96(storage_map_a[var_a] >> 0x60))), "Escrow: above the deposit");
        require(arg2 > (uint96(storage_map_a[var_a])), "Escrow: above the deposit");
        require(((var_n + 0xe0) < var_n) | ((var_n + 0xe0) > 0xffffffffffffffff), "Escrow: bad voucher");
        uint256 var_n = var_n + 0xe0;
        require(0x3ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1 == address(this), "Escrow: bad voucher");
        require(!(block.chainid == 0x01), "Escrow: bad voucher");
        require(((var_n + 0xc0) < var_n) | ((var_n + 0xc0) > 0xffffffffffffffff), "Escrow: bad voucher");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_n = var_n + 0xc0;
        require(arg4 - 0x41, "Escrow: bad voucher");
        require(((arg4 + 0x20) + 0x20) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, "Escrow: bad voucher");
        require(0 - (address(arg0)), "Escrow: bad voucher");
        require(arg1, "Escrow: that pay is still held");
        require(!(arg3 > block.timestamp), "Escrow: that pay is still held");
        require(!(!arg3 > block.timestamp), "Escrow: that pay is still held");
        require(!(!uint32(storage_map_b[var_a] >> 0x40)), "Escrow: a dispute holds that pay");
        require(!(!arg2 > (uint96(storage_map_b[var_a] >> 0x60))), "Escrow: a dispute holds that pay");
        var_a = address(msg.sender);
        var_b = keccak256(var_a);
        require(uint96(storage_map_a[var_a]) < 0, "Escrow: its deposit is not locked");
        require((arg2 - (uint96(storage_map_a[var_a] >> 0x60))) > arg2);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_a[var_a] = (uint96(arg2 << 0x60)) | (address(storage_map_a[var_a]));
        require(!(!arg2 - (uint96(storage_map_a[var_a] >> 0x60))) | (((arg2 - (uint96(storage_map_a[var_a] >> 0x60))) * 0) / (arg2 - (uint96(storage_map_a[var_a] >> 0x60))) == 0));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(((arg2 - (uint96(storage_map_a[var_a] >> 0x60))) * 0) / 0x2710);
        uint256 var_y = 0;
        (bool success, bytes memory ret0) = address(0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c).Unresolved_a9059cbb(var_y); // call
        require(!0, "Escrow: transfer failed");
        var_y = 0x20;
        if (0x20 > ret0.length) {
        }
        require((block.timestamp - arg3) > block.timestamp);
        address var_a = ecrecover(keccak256(var_ac), bytes1((arg4 + 0x20) + 0x40), (arg4 + 0x20), ((arg4 + 0x20) + 0x20));
        require(!var_b);
        if (!address(var_a)) {
        }
        if (arg4 - 0x41) {
            if (((arg4 + 0x20) + 0x20) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
            }
            require(arg4 - 0x41, "Escrow: nothing new");
        }
        if (uint40(storage_map_b[var_a] >> 0xc0) > (uint40(storage_map_b[var_a] >> 0xc0) + 0x015180)) {
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            if (uint40(storage_map_b[var_a] >> 0xc0)) {
            }
            require(uint40(storage_map_b[var_a] >> 0xc0) > (uint40(storage_map_b[var_a] >> 0xc0) + 0x015180));
        }
        var_a = address(msg.sender);
        var_a = arg1;
        require(((var_n + 0x0100) > 0xffffffffffffffff) | ((var_n + 0x0100) < var_n));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(uint64(storage_map_b[var_a]));
        require(!address(0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1).code.length);
        address var_ai = 0x04;
        address var_aj = uint64(storage_map_b[var_a]);
        address var_ak = address(arg0);
        address var_al = msg.sender;
        address var_am = storage_map_a[var_a] >> 0xe8;
        (bool success, bytes memory ret0) = address(0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1).Unresolved_d5968035(var_ai, var_aj, var_ak, var_al, var_am, var_y); // delegatecall
    }
    
    /// @custom:selector    0x51ed5f97
    /// @custom:signature   Unresolved_51ed5f97(address arg0, address arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_51ed5f97(address arg0, address arg1, uint256 arg2, uint256 arg3) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(((var_a + 0x80) > 0xffffffffffffffff) | ((var_a + 0x80) < var_a));
    }
    
    /// @custom:selector    0xc23ef28b
    /// @custom:signature   Unresolved_c23ef28b(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint96 arg10, uint256 arg11, uint256 arg12) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint96", "bytes12", "int96"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    function Unresolved_c23ef28b(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint96 arg10, uint256 arg11, uint256 arg12) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x01a0);
        require(0x0120 > (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length));
        require(arg9 > 0xffffffffffffffff);
        require(arg9 > 0xffffffffffffffff);
        require(arg12 > 0xffffffffffffffff);
        require(arg12 > 0xffffffffffffffff);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(arg0)), "Escrow: only the buyer claims");
        require(arg0 - (address(arg0)));
        uint256 var_b = address(arg0);
        (bool success, bytes memory ret0) = address(0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1).Unresolved_0a8fd5fc(var_b); // delegatecall
        require(0x3ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1 == address(this));
        require(!block.chainid == 0x01);
        require(((var_p + 0xc0) < var_p) | ((var_p + 0xc0) > 0xffffffffffffffff));
        uint256 var_p = var_p + 0xc0;
        require(arg9 - 0x41);
        require(((arg9 + 0x20) + 0x20) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0);
        require(!0);
        require(arg0 - (address(arg0)));
        var_q = 0;
        var_q = arg1;
        require(0 == (arg2 == (storage_map_d[var_q] >> 0xe8)), "Escrow: another epoch");
        require(!(arg2 < (storage_map_d[var_q] >> 0xe8)), "Escrow: another epoch");
        require(!uint40(storage_map_d[var_q] >> 0xc0));
        require(!arg10 > (uint96(storage_map_d[var_q] >> 0x60)));
        require(arg0 - (address(arg0)));
        var_q = 0;
        var_q = arg1;
        require(arg1);
        var_h = arg1;
        (bool success, bytes memory ret0) = address(0x9714b08495fac98bc19fd15b6fc4049c19c1a353).Unresolved_108833d8(var_h); // staticcall
        require(!(uint40(storage_map_d[var_q] >> 0xc0)), "Escrow: above the deposit");
        require(uint40(storage_map_d[var_q] >> 0xc0) > (uint40(storage_map_d[var_q] >> 0xc0) + 0), "Escrow: above the deposit");
        var_q = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(!uint40(storage_map_e[var_q] >> 0xc0)), "Escrow: above the deposit");
        require(uint40(storage_map_e[var_q] >> 0xc0) > (uint40(storage_map_e[var_q] >> 0xc0) + 0x015180), "Escrow: above the deposit");
        var_q = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require((uint40(storage_map_d[var_q] >> 0xc0) + 0) < (uint40(storage_map_e[var_q] >> 0xc0) + 0x015180), "Escrow: above the deposit");
        require(!(block.timestamp < (uint40(storage_map_d[var_q] >> 0xc0) + 0)), "Escrow: above the deposit");
        require(!(arg10 > (uint96(storage_map_d[var_q] >> 0x60))), "Escrow: above the deposit");
        require(arg10 > (uint96(storage_map_d[var_q])), "Escrow: above the deposit");
        require(((var_p + 0xe0) < var_p) | ((var_p + 0xe0) > 0xffffffffffffffff), "Escrow: bad voucher");
        var_p = var_p + 0xe0;
        require(0x3ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1 == address(this), "Escrow: bad voucher");
        require(!(block.chainid == 0x01), "Escrow: bad voucher");
        require(((var_p + 0xc0) < var_p) | ((var_p + 0xc0) > 0xffffffffffffffff), "Escrow: bad voucher");
        var_q = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(arg12 - 0x41, "Escrow: bad voucher");
        require(((arg12 + 0x20) + 0x20) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, "Escrow: bad voucher");
        require(0 - (address(arg0)), "Escrow: bad voucher");
        require(arg1, "Escrow: that pay is still held");
        require(!(arg11 > block.timestamp), "Escrow: that pay is still held");
        require(!(!arg11 > block.timestamp), "Escrow: that pay is still held");
        require(!(!uint32(storage_map_e[var_q] >> 0x40)), "Escrow: a dispute holds that pay");
        require(!(!arg10 > (uint96(storage_map_e[var_q] >> 0x60))), "Escrow: a dispute holds that pay");
        var_q = 0;
        var_w = keccak256(var_q);
        require(uint96(storage_map_d[var_q]) < 0, "Escrow: its deposit is not locked");
        require((arg10 - (uint96(storage_map_d[var_q] >> 0x60))) > arg10);
        var_q = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_d[var_q] = (uint96(arg10 << 0x60)) | (address(storage_map_d[var_q]));
        require(!(!arg10 - (uint96(storage_map_d[var_q] >> 0x60))) | (((arg10 - (uint96(storage_map_d[var_q] >> 0x60))) * 0) / (arg10 - (uint96(storage_map_d[var_q] >> 0x60))) == 0));
        var_q = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(((arg10 - (uint96(storage_map_d[var_q] >> 0x60))) * 0) / 0x2710);
        uint256 var_am = 0;
        (bool success, bytes memory ret0) = address(0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c).Unresolved_a9059cbb(var_am); // call
        require(!0, "Escrow: transfer failed");
        if (0x20 > ret0.length) {
        }
        require((block.timestamp - arg11) > block.timestamp);
        address var_q = ecrecover(keccak256(var_aq), bytes1((arg12 + 0x20) + 0x40), (arg12 + 0x20), ((arg12 + 0x20) + 0x20));
        require(!var_w);
        if (!address(var_q)) {
        }
        if (arg12 - 0x41) {
            if (((arg12 + 0x20) + 0x20) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
            }
            require(arg12 - 0x41, "Escrow: nothing new");
        }
        if (uint40(storage_map_e[var_q] >> 0xc0) > (uint40(storage_map_e[var_q] >> 0xc0) + 0x015180)) {
            var_q = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            if (uint40(storage_map_e[var_q] >> 0xc0)) {
            }
            require(uint40(storage_map_e[var_q] >> 0xc0) > (uint40(storage_map_e[var_q] >> 0xc0) + 0x015180), "Escrow: the bill is not paid");
        }
        require(!(!arg5 > (uint96(storage_map_d[var_q] >> 0x60))), "Escrow: the bill is not paid");
        require(!address(0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1).code.length);
        var_h = 0x07;
        var_i = 0x04;
        var_j = 0;
        require(arg0 - (address(arg0)));
        uint256 var_aw = address(arg0);
        uint256 var_ax = arg1;
        uint256 var_ay = arg2;
        uint256 var_az = arg3;
        uint256 var_ba = arg4;
        uint256 var_bb = arg5;
        uint256 var_bc = arg6;
        uint256 var_bd = arg7;
        uint256 var_be = arg8;
        (bool success, bytes memory ret0) = address(0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1).Unresolved_4c3b35a0(var_h, var_i, var_j, var_aw, var_ax, var_ay, var_az, var_ba, var_bb, var_bc, var_bd, var_be, var_bf); // delegatecall
        require(0, "Escrow: another epoch");
        return ;
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0xab5db9a3
    /// @custom:signature   Unresolved_ab5db9a3(uint64 arg0, uint64 arg1, address arg2, address arg3) public payable returns (uint256)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_ab5db9a3(uint64 arg0, uint64 arg1, address arg2, address arg3) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg1 - (uint64(arg1)));
        require(arg2 - (address(arg2)));
        require(arg3 - (address(arg3)));
        require(!0xdc0710dafd655aeeaa5bb0fc2ab245fdf6e6fb85 == msg.sender);
        uint64 var_b = arg0;
        (bool success, bytes memory ret0) = address(0xdc0710dafd655aeeaa5bb0fc2ab245fdf6e6fb85).Unresolved_05bbe8d8(var_b); // staticcall
        require(((var_i + 0xa0) < var_i) | ((var_i + 0xa0) > 0xffffffffffffffff), "Escrow: not a waiting dispute");
        uint256 var_i = var_i + 0xa0;
        var_j = storage_map_f[var_j];
        require(!(!address(storage_map_g[var_j])), "Escrow: not a waiting dispute");
        require(!(0xc5a4a70e55f6d731d743d3b18e27488a9ef443b1 == (address(storage_map_g[var_j]))), "Escrow: not a waiting dispute");
        require(!(0xc5a4a70e55f6d731d743d3b18e27488a9ef443b1 == (address(storage_map_g[var_j]))), "Escrow: not a waiting dispute");
        require(!(!0xc5a4a70e55f6d731d743d3b18e27488a9ef443b1 == (address(storage_map_g[var_j]))), "Escrow: not a waiting dispute");
        require(address(storage_map_h[var_j]) == (address(arg3)), "Escrow: the defender must be the receipt's backer");
        require(!(address(storage_map_h[var_j]) == (address(arg3))), "Escrow: the defender must be the receipt's backer");
        require(block.timestamp > (uint40(storage_map_i[var_j] >> 0xc0)), "Escrow: too late to open the fight");
        storage_map_h[var_j] = (uint64(arg0 << 0xa0)) | (uint192(storage_map_h[var_j]));
        uint64 var_j = arg0;
        storage_map_f[var_j] = storage_map_f[var_j];
        emit Event_160d9890(storage_map_f[var_j], arg0);
        return ;
        require(!(!address(storage_map_g[var_j])), "Escrow: not a waiting dispute");
        require(!(!address(storage_map_g[var_j])), "Escrow: not a waiting dispute");
        require(!(address(storage_map_g[var_j])), "Escrow: not a waiting dispute");
        require(0x0380 > ret0.length);
        require(((var_i + 0x0380) < var_i) | ((var_i + 0x0380) > 0xffffffffffffffff));
        var_i = var_i + 0x0380;
        require(((var_i + 0x0380) - var_i) < 0x0380);
        require(((var_i + 0x0380) < var_i) | ((var_i + 0x0380) > 0xffffffffffffffff));
        var_i = var_i + 0x0380;
        require(var_i.length - (address(var_i.length)));
        require(!(var_l) < 0x04);
        require(var_t - (bytes1(var_t)));
        require(!(var_v) < 0x05);
        require(!(var_x) < 0x06);
        require(var_z - (var_z));
    }
    
    /// @custom:selector    0x16afdf8e
    /// @custom:signature   release(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function release(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(!address(0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1).code.length);
        var_b = 0x04;
        (bool success, bytes memory ret0) = address(0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1).Unresolved_6c7f8e77(var_b); // delegatecall
        return ;
        require(((var_h + 0) < var_h) | ((var_h + 0) > 0xffffffffffffffff));
        require(0);
        return ;
    }
    
    /// @custom:selector    0x77197053
    /// @custom:signature   Unresolved_77197053(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_77197053(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0120);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg8 > 0xffffffffffffffff);
        require(arg8 > 0xffffffffffffffff);
        require(!address(0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1).code.length);
        var_b = 0x07;
        (bool success, bytes memory ret0) = address(0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1).Unresolved_364df8ee(var_b); // delegatecall
        return ;
        require(((var_p + 0) < var_p) | ((var_p + 0) > 0xffffffffffffffff));
        require(0);
        return ;
    }
    
    /// @custom:selector    0xc27641d8
    /// @custom:signature   Unresolved_c27641d8(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c27641d8(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, "Escrow: not a waiting dispute");
        uint256 var_a = arg0;
        require(!(!address(storage_map_k[var_a])), "Escrow: not a waiting dispute");
        require(!(0xc5a4a70e55f6d731d743d3b18e27488a9ef443b1 == (address(storage_map_k[var_a]))), "Escrow: not a waiting dispute");
        require(!(0xc5a4a70e55f6d731d743d3b18e27488a9ef443b1 == (address(storage_map_k[var_a]))), "Escrow: not a waiting dispute");
        require(!(!0xc5a4a70e55f6d731d743d3b18e27488a9ef443b1 == (address(storage_map_k[var_a]))), "Escrow: not a waiting dispute");
        require(!(!storage_map_l[var_a]), "Escrow: it may still open its fight");
        require(!(block.timestamp > (uint40(storage_map_m[var_a] >> 0xc0))), "Escrow: it may still open its fight");
        storage_map_m[var_a] = 0x010000000000000000000000000000000000000000000000000000000000 | (uint248(storage_map_m[var_a]));
        var_a = address(storage_map_b[var_a]);
        require((uint32(storage_map_a[var_a] >> 0x88) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > 0xffffffff, "Escrow: it may still open its fight");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_l[var_a]), "Escrow: it may still open its fight");
        require(!(!address(storage_map_k[var_a])), "Escrow: not a waiting dispute");
        require(!(!address(storage_map_k[var_a])), "Escrow: not a waiting dispute");
        require(!(address(storage_map_k[var_a])), "Escrow: not a waiting dispute");
    }
    
    /// @custom:selector    0x3cee2f4f
    /// @custom:signature   Unresolved_3cee2f4f(address arg0) public pure
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3cee2f4f(address arg0) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (address(arg1)));
        require(((var_a + 0xe0) > 0xffffffffffffffff) | ((var_a + 0xe0) < var_a));
    }
    
    /// @custom:selector    0x01f67d1f
    /// @custom:signature   Unresolved_01f67d1f(address arg0, uint256 arg1, uint256 arg2, uint40 arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint40", "bytes5", "int40"]
    function Unresolved_01f67d1f(address arg0, uint256 arg1, uint256 arg2, uint40 arg3) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg0 - (address(arg0)));
        var_a = address(arg0);
        var_a = arg1;
        require(((var_c + 0x0100) > 0xffffffffffffffff) | ((var_c + 0x0100) < var_c), "Escrow: bad expiry");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_c = var_c + 0x0100;
        require(uint96(storage_map_a[var_a]) > (uint96(storage_map_a[var_a]) + arg2), "Escrow: bad expiry");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(!address(msg.sender)), "Escrow: bad expiry");
        require(!(!address(arg0)), "Escrow: bad expiry");
        require(!(!(address(msg.sender)) == (address(arg0))), "Escrow: bad expiry");
        require(!(!uint40(var_m)), "Escrow: bad expiry");
        require(!(block.timestamp < (uint40(var_m))), "Escrow: bad expiry");
        require(arg3 > block.timestamp, "Escrow: bad expiry");
        require(!(arg3 < (uint40(var_m))), "Escrow: bad expiry");
        require(!(!arg3 < (uint40(var_m))), "Escrow: bad expiry");
        require(!((uint96(storage_map_a[var_a]) + arg2) > (uint96(var_c.length))), "Escrow: too much");
        require(!((uint96(storage_map_a[var_a]) + arg2) > (uint96(var_c.length))), "Escrow: too much");
        require((uint96(storage_map_a[var_a]) + arg2) > 0xffffffffffffffffffffffff, "Escrow: too much");
        require(!uint40(var_m));
        require(arg1);
        require(!address(0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1).code.length);
        var_o = 0x04;
        (bool success, bytes memory ret0) = address(0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1).Unresolved_6cbb1c20(var_o); // delegatecall
        var_a = var_a;
        var_a = address(arg0);
        var_a = arg1;
        storage_map_a[var_a] = (uint96(var_c.length)) | (address(storage_map_a[var_a]));
        var_a = var_a;
        storage_map_a[var_a] = (uint96(var_u << 0x60)) | (address(storage_map_a[var_a]));
        storage_map_a[var_a] = (uint40(var_m << 0xc0)) | (uint216(storage_map_a[var_a]));
        storage_map_a[var_a] = (uint24(var_v << 0xe8)) | (uint232(storage_map_a[var_a]));
        storage_map_n[var_a] = (uint64(var_w)) | (uint192(storage_map_n[var_a]));
        storage_map_n[var_a] = (uint32(var_x << 0x40)) | (uint224(storage_map_n[var_a]));
        storage_map_n[var_a] = (uint96(var_y << 0x60)) | (address(storage_map_n[var_a]));
        storage_map_n[var_a] = (uint40(var_z << 0xc0)) | (uint216(storage_map_n[var_a]));
        emit Funded(address(msg.sender), address(arg0), uint24(var_v), arg1, (uint96(storage_map_a[var_a])) + arg2, arg3);
        require(arg2);
        address var_o = address(msg.sender);
        var_p = address(this);
        var_q = arg2;
        (bool success, bytes memory ret0) = address(0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c).transferFrom(var_o, var_p, var_q); // call
        require(!0, "Escrow: transfer failed");
        require(0x20 > ret0.length);
        require(((var_c + 0x20) < var_c) | ((var_c + 0x20) > 0xffffffffffffffff));
        var_c = var_c + 0x20;
        require(((var_c + 0x20) - var_c) < 0x20);
        require(var_c.length - var_c.length, "Escrow: transfer failed");
        require(!var_c.length, "Escrow: transfer failed");
        require(((var_c + 0) < var_c) | ((var_c + 0) > 0xffffffffffffffff), "Escrow: no such listing");
        require(arg1 > 0xffffffffffffffff, "Escrow: no such listing");
        require(arg3 > block.timestamp, "Escrow: bad expiry");
        require(!(arg3 > block.timestamp), "Escrow: bad expiry");
        require(!(!uint40(var_m)), "Escrow: expired, refund first");
    }
    
    /// @custom:selector    0x82ad6f35
    /// @custom:signature   refund(address arg0, address arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function refund(address arg0, address arg1, uint256 arg2) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        var_a = address(arg1);
        var_a = arg2;
        require(!(uint40(storage_map_a[var_a] >> 0xc0)), "Escrow: a dispute is open");
        require(!(!uint32(storage_map_b[var_a] >> 0x40)), "Escrow: a dispute is open");
        require(arg2);
        uint256 var_d = arg2;
        (bool success, bytes memory ret0) = address(0x9714b08495fac98bc19fd15b6fc4049c19c1a353).Unresolved_108833d8(var_d); // staticcall
        require(!(uint40(storage_map_a[var_a] >> 0xc0)), "Escrow: not expired");
        require(uint40(storage_map_a[var_a] >> 0xc0) > (uint40(storage_map_a[var_a] >> 0xc0) + 0), "Escrow: not expired");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(!uint40(storage_map_b[var_a] >> 0xc0)), "Escrow: not expired");
        require(uint40(storage_map_b[var_a] >> 0xc0) > (uint40(storage_map_b[var_a] >> 0xc0) + 0x015180), "Escrow: not expired");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require((uint40(storage_map_a[var_a] >> 0xc0) + 0) < (uint40(storage_map_b[var_a] >> 0xc0) + 0x015180), "Escrow: not expired");
        require(block.timestamp < (uint40(storage_map_a[var_a] >> 0xc0) + 0), "Escrow: not expired");
        var_a = address(arg1);
        var_a = arg2;
        require(((var_h + 0x0100) > 0xffffffffffffffff) | ((var_h + 0x0100) < var_h));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_h = var_h + 0x0100;
        require(uint64(storage_map_b[var_a]));
        require(!address(0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1).code.length);
        var_q = 0x04;
        (bool success, bytes memory ret0) = address(0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1).Unresolved_d5968035(var_q); // delegatecall
        require(uint96(var_h.length) - (uint96(var_v)) > (uint96(var_h.length)));
        require(uint96(var_w));
        var_a = address(arg1);
        var_a = arg2;
        var_a = uint24(var_x);
        storage_map_a[var_a] = uint96(var_w);
        require(((var_h + 0x0100) > 0xffffffffffffffff) | ((var_h + 0x0100) < var_h));
        var_h = var_h + 0x0100;
        require((uint24(var_x) + 0x01) > 0xffffff);
        var_a = address(arg1);
        var_a = arg2;
        storage_map_a[var_a] = (uint96(var_h.length)) | (address(storage_map_a[var_a]));
        var_a = var_a;
        storage_map_a[var_a] = (uint96(var_w << 0x60)) | (address(storage_map_a[var_a]));
        storage_map_a[var_a] = (uint40(var_af << 0xc0)) | (uint216(storage_map_a[var_a]));
        storage_map_a[var_a] = (uint232(storage_map_a[var_a])) | (uint24(var_x << 0xe8));
        storage_map_b[var_a] = (uint192(storage_map_b[var_a])) | (uint64(var_ag));
        storage_map_b[var_a] = (uint32(var_ah << 0x40)) | (uint224(storage_map_b[var_a]));
        storage_map_b[var_a] = (uint96(var_ai << 0x60)) | (address(storage_map_b[var_a]));
        storage_map_b[var_a] = (uint40(var_aj << 0xc0)) | (uint216(storage_map_b[var_a]));
        emit Event_132790cc(address(arg0), address(arg1), arg2, uint24(var_x), uint96(var_w), (uint96(var_h.length)) - (uint96(var_w)), 0);
        require(uint96(var_h.length) - (uint96(var_v)));
        address var_ap = address(arg0);
        uint256 var_aq = (uint96(var_h.length)) - (uint96(var_v));
        (bool success, bytes memory ret0) = address(0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c).transfer(var_ap, var_aq); // call
        require(!0, "Escrow: transfer failed");
        return ;
        require(0x20 > ret0.length);
        require(((var_h + 0x20) < var_h) | ((var_h + 0x20) > 0xffffffffffffffff));
        var_h = var_h + 0x20;
        require(((var_h + 0x20) - var_h) < 0x20);
        require(var_h.length - var_h.length, "Escrow: transfer failed");
        require(!var_h.length, "Escrow: transfer failed");
        return ;
        return ;
        if (((var_h + 0) < var_h) | ((var_h + 0) > 0xffffffffffffffff)) {
            require(((var_h + 0) < var_h) | ((var_h + 0) > 0xffffffffffffffff));
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(uint40(storage_map_b[var_a] >> 0xc0) > (uint40(storage_map_b[var_a] >> 0xc0) + 0x015180));
        }
        require(0x80 > ret0.length);
        require(((var_h + 0x80) < var_h) | ((var_h + 0x80) > 0xffffffffffffffff));
        var_h = var_h + 0x80;
        require(((var_h + 0x80) - var_h) < 0x80);
        if (var_h.length - (address(var_h.length))) {
            require(var_h.length - (address(var_h.length)));
        }
    }
    
    /// @custom:selector    0x23888bbd
    /// @custom:signature   Unresolved_23888bbd(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_23888bbd(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xc0);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(((var_h + 0xe0) < var_h) | ((var_h + 0xe0) > 0xffffffffffffffff));
        return keccak256(var_l);
    }
    
    /// @custom:selector    0x33289a46
    /// @custom:signature   withdrawDeposit(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function withdrawDeposit(uint256 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!address(0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1).code.length);
        var_b = 0x04;
        (bool success, bytes memory ret0) = address(0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1).Unresolved_8a29fcce(var_b); // delegatecall
        return ;
        require(((var_e + 0) < var_e) | ((var_e + 0) > 0xffffffffffffffff));
        require(0);
        return ;
    }
    
    /// @custom:selector    0xee07dac8
    /// @custom:signature   Unresolved_ee07dac8(address arg0, address arg1, uint256 arg2) public payable returns (uint40)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_ee07dac8(address arg0, address arg1, uint256 arg2) public payable returns (uint40) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        var_a = address(arg1);
        var_a = arg2;
        require(uint64(storage_map_b[var_a]));
        address var_d = uint64(storage_map_b[var_a]);
        (bool success, bytes memory ret0) = address(0x9714b08495fac98bc19fd15b6fc4049c19c1a353).Unresolved_108833d8(var_d); // staticcall
        require(!uint40(storage_map_a[var_a] >> 0xc0));
        require(uint40(storage_map_a[var_a] >> 0xc0) > (uint40(storage_map_a[var_a] >> 0xc0) + 0));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(uint40(storage_map_b[var_a] >> 0xc0));
        require(uint40(storage_map_b[var_a] >> 0xc0) > (uint40(storage_map_b[var_a] >> 0xc0) + 0x015180));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require((uint40(storage_map_a[var_a] >> 0xc0) + 0) < (uint40(storage_map_b[var_a] >> 0xc0) + 0x015180));
        return (uint40(storage_map_a[var_a] >> 0xc0)) + 0;
        require(uint40(storage_map_b[var_a] >> 0xc0) > (uint40(storage_map_b[var_a] >> 0xc0) + 0x015180));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        return (uint40(storage_map_b[var_a] >> 0xc0)) + 0x015180;
        require(uint40(storage_map_b[var_a] >> 0xc0));
        return (uint40(storage_map_a[var_a] >> 0xc0)) + 0;
        return 0;
        require(0x80 > ret0.length);
        require(((var_f + 0x80) < var_f) | ((var_f + 0x80) > 0xffffffffffffffff));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_f = var_f + 0x80;
        require(((var_f + 0x80) - var_f) < 0x80);
        require(var_f.length - (address(var_f.length)));
        require(!uint40(storage_map_a[var_a] >> 0xc0));
        return 0;
    }
    
    /// @custom:selector    0xd92313eb
    /// @custom:signature   Unresolved_d92313eb(uint256 arg0, uint64 arg1, address arg2, address arg3, uint256 arg4, uint256 arg5, address arg6, uint256 arg7) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_d92313eb(uint256 arg0, uint64 arg1, address arg2, address arg3, uint256 arg4, uint256 arg5, address arg6, uint256 arg7) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0100);
        require(arg1 - (uint64(arg1)));
        require(arg2 - (address(arg2)));
        require(arg3 - (address(arg3)));
        require(arg4 - arg4);
        require(arg5 - arg5);
        require(arg6 - (address(arg6)));
        require(!(msg.sender == 0xdc0710dafd655aeeaa5bb0fc2ab245fdf6e6fb85), "Escrow: not the game");
        var_a = storage_map_a[var_a];
        storage_map_m[var_a] = 0x010000000000000000000000000000000000000000000000000000000000 | (uint248(storage_map_m[var_a]));
        var_a = address(storage_map_b[var_a]);
        require((uint32(storage_map_a[var_a] >> 0x88) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > 0xffffffff, "Escrow: not the game");
    }
    
    /// @custom:selector    0x4e76561e
    /// @custom:signature   Unresolved_4e76561e(uint64 arg0) public pure returns (bytes memory)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function Unresolved_4e76561e(uint64 arg0) public pure returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (uint64(arg0)));
        return abi.encodePacked(0, 0);
    }
    
    /// @custom:selector    0x5f66a728
    /// @custom:signature   Unresolved_5f66a728(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_5f66a728(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xe0);
        require(arg0 - (address(arg0)));
        require(((var_j + 0x0120) < var_j) | ((var_j + 0x0120) > 0xffffffffffffffff));
        uint256 var_j = var_j + 0x0120;
        require(0x3ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1 == address(this));
        require(!block.chainid == 0x01);
        require(((var_j + 0xc0) < var_j) | ((var_j + 0xc0) > 0xffffffffffffffff));
        return keccak256(var_w);
        return keccak256(var_w);
        require(!0x3ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1 == address(this));
        return keccak256(var_w);
    }
    
    /// @custom:selector    0x58569570
    /// @custom:signature   Unresolved_58569570(uint256 arg0, uint40 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint40", "bytes5", "int40"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_58569570(uint256 arg0, uint40 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80, "Escrow: not a waiting dispute");
        require(msg.sender - 0xafa5f576cad2d1b89bd5bfe5aa273aee3ebe3165, "Escrow: not a waiting dispute");
        uint256 var_a = arg0;
        require(!(!address(storage_map_k[var_a])), "Escrow: not a waiting dispute");
        require(!(0xc5a4a70e55f6d731d743d3b18e27488a9ef443b1 == (address(storage_map_k[var_a]))), "Escrow: not a waiting dispute");
        require(!(0xc5a4a70e55f6d731d743d3b18e27488a9ef443b1 == (address(storage_map_k[var_a]))), "Escrow: not a waiting dispute");
        require(!(!0xc5a4a70e55f6d731d743d3b18e27488a9ef443b1 == (address(storage_map_k[var_a]))), "Escrow: not a waiting dispute");
        require(arg1, "Escrow: not a waiting dispute");
        require(!arg3, "Escrow: not a waiting dispute");
        storage_map_m[var_a] = (uint40(arg1 << 0xc0)) | (uint216(storage_map_m[var_a]));
        storage_map_l[var_a] = arg3;
        var_a = arg2;
        storage_map_a[var_a] = (uint248(storage_map_a[var_a])) | 0x01;
        return ;
        var_a = arg2;
        storage_map_a[var_a] = arg0;
        return ;
        storage_map_m[var_a] = 0x010000000000000000000000000000000000000000000000000000000000 | (uint248(storage_map_m[var_a]));
        var_a = address(storage_map_b[var_a]);
        require((uint32(storage_map_a[var_a] >> 0x88) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > 0xffffffff, "Escrow: not a waiting dispute");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(!address(storage_map_k[var_a])), "Escrow: not a waiting dispute");
        require(!(!address(storage_map_k[var_a])), "Escrow: not a waiting dispute");
        require(!(address(storage_map_k[var_a])), "Escrow: not a waiting dispute");
    }
    
    /// @custom:selector    0xe07d3b5a
    /// @custom:signature   assign(uint256 arg0, address arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function assign(uint256 arg0, address arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (address(arg1)));
        uint256 var_a = arg0;
        require(0xc5a4a70e55f6d731d743d3b18e27488a9ef443b1 == msg.sender, "Escrow: not the court's waiting dispute");
        require(address(storage_map_k[var_a]) == 0xc5a4a70e55f6d731d743d3b18e27488a9ef443b1, "Escrow: not the court's waiting dispute");
        require(!(!bytes1(storage_map_m[var_a] >> 0xe8)), "Escrow: not the court's waiting dispute");
        require(!(uint96(storage_map_o[var_a])) > 0x0de0b6b3a7640000);
        require(block.timestamp > (block.timestamp + 0x0e10));
        var_a = var_a;
        storage_map_m[var_a] = (uint40((block.timestamp + 0x0e10) << 0xc0)) | (uint216(storage_map_m[var_a]));
        storage_map_k[var_a] = (address(arg1)) | (uint96((storage_map_o[var_a] << 0xa0) | (address(storage_map_k[var_a]))));
        address var_d = address(arg1);
        (bool success, bytes memory ret0) = address(0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c).Unresolved_23b872dd(var_d); // call
        require(!0, "Escrow: transfer failed");
        emit Event_41176d57(arg0, uint64(storage_map_a[var_a] >> 0xa0), address(storage_map_b[var_a]), address(storage_map_a[var_a]), storage_map_p[var_a], address(arg1), uint96(storage_map_o[var_a]), block.timestamp + 0x0e10);
        return ;
        require(0x20 > ret0.length);
        require(((var_m + 0x20) < var_m) | ((var_m + 0x20) > 0xffffffffffffffff));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_m = var_m + 0x20;
        require(((var_m + 0x20) - var_m) < 0x20);
        require(var_m.length - var_m.length, "Escrow: transfer failed");
        require(!var_m.length, "Escrow: transfer failed");
        emit Event_41176d57(arg0, uint64(storage_map_a[var_a] >> 0xa0), address(storage_map_b[var_a]), address(storage_map_a[var_a]), storage_map_p[var_a], address(arg1), uint96(storage_map_o[var_a]), block.timestamp + 0x0e10);
        return ;
        require(block.timestamp > (block.timestamp + 0x0e10));
        var_a = var_a;
        storage_map_m[var_a] = (uint40((block.timestamp + 0x0e10) << 0xc0)) | (uint216(storage_map_m[var_a]));
        storage_map_k[var_a] = (address(arg1)) | (uint96(0x0de0b6b3a76400000000000000000000000000000000000000000000 | (address(storage_map_k[var_a]))));
        var_d = address(arg1);
        var_e = address(this);
        var_f = 0x0de0b6b3a7640000;
        (bool success, bytes memory ret0) = address(0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c).transferFrom(var_d, var_e, var_f); // call
        require(!0, "Escrow: transfer failed");
        emit Event_41176d57(arg0, uint64(storage_map_a[var_a] >> 0xa0), address(storage_map_b[var_a]), address(storage_map_a[var_a]), storage_map_p[var_a], address(arg1), 0x0de0b6b3a7640000, block.timestamp + 0x0e10);
        return ;
        if (0x20 > ret0.length) {
        }
        require(!(address(storage_map_k[var_a]) == 0xc5a4a70e55f6d731d743d3b18e27488a9ef443b1), "Escrow: not the court's waiting dispute");
    }
    
    /// @custom:selector    0xeff0f592
    /// @custom:signature   claims(bytes32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function claims(bytes32 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0xf8ac2c13
    /// @custom:signature   Unresolved_f8ac2c13(address arg0, address arg1, uint256 arg2, uint256 arg3) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_f8ac2c13(address arg0, address arg1, uint256 arg2, uint256 arg3) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        var_a = address(arg1);
        var_a = arg2;
        var_a = arg3;
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0x9c649fee
    /// @custom:signature   bind(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function bind(address arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        var_a = msg.sender;
        var_a = arg1;
        require(arg1);
        require(!block.timestamp < (uint40(storage_map_a[var_a] >> 0xc0)));
        require(!address(0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1).code.length);
        var_d = 0x04;
        (bool success, bytes memory ret0) = address(0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1).Unresolved_584ceb00(var_d); // delegatecall
        return ;
        require(((var_h + 0) < var_h) | ((var_h + 0) > 0xffffffffffffffff));
        require(0);
        return ;
    }
    
    /// @custom:selector    0x7310f49b
    /// @custom:signature   rootsOf(bytes32 arg0) public pure returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function rootsOf(bytes32 arg0) public pure returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        var_a = var_a;
        require(var_a == arg0);
        var_a = var_a;
        return abi.encodePacked(var_a, 0);
        return abi.encodePacked(0, 0);
    }
    
    /// @custom:selector    0x36cee9ed
    /// @custom:signature   voucherDigest(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function voucherDigest(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xa0);
        require(arg0 - (address(arg0)));
        require(((var_h + 0xe0) < var_h) | ((var_h + 0xe0) > 0xffffffffffffffff));
        uint256 var_h = var_h + 0xe0;
        require(0x3ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1 == address(this));
        require(!block.chainid == 0x01);
        require(((var_h + 0xc0) < var_h) | ((var_h + 0xc0) > 0xffffffffffffffff));
        return keccak256(var_u);
        return keccak256(var_u);
        require(!0x3ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1 == address(this));
        return keccak256(var_u);
    }
    
    /// @custom:selector    0xc7b8f490
    /// @custom:signature   Unresolved_c7b8f490(address arg0, uint256 arg1, uint96 arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint96", "bytes12", "int96"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_c7b8f490(address arg0, uint256 arg1, uint96 arg2, uint256 arg3, uint256 arg4) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xa0);
        require(arg0 - (address(arg0)));
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        var_a = address(msg.sender);
        var_a = arg1;
        require(arg1);
        uint256 var_d = arg1;
        (bool success, bytes memory ret0) = address(0x9714b08495fac98bc19fd15b6fc4049c19c1a353).Unresolved_108833d8(var_d); // staticcall
        require(!(uint40(storage_map_a[var_a] >> 0xc0)), "Escrow: above the deposit");
        require(uint40(storage_map_a[var_a] >> 0xc0) > (uint40(storage_map_a[var_a] >> 0xc0) + 0), "Escrow: above the deposit");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(!uint40(storage_map_b[var_a] >> 0xc0)), "Escrow: above the deposit");
        require(uint40(storage_map_b[var_a] >> 0xc0) > (uint40(storage_map_b[var_a] >> 0xc0) + 0x015180), "Escrow: above the deposit");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require((uint40(storage_map_a[var_a] >> 0xc0) + 0) < (uint40(storage_map_b[var_a] >> 0xc0) + 0x015180), "Escrow: above the deposit");
        require(!(block.timestamp < (uint40(storage_map_a[var_a] >> 0xc0) + 0)), "Escrow: above the deposit");
        require(!(arg2 > (uint96(storage_map_a[var_a] >> 0x60))), "Escrow: above the deposit");
        require(arg2 > (uint96(storage_map_a[var_a])), "Escrow: above the deposit");
        require(((var_n + 0xe0) < var_n) | ((var_n + 0xe0) > 0xffffffffffffffff), "Escrow: bad voucher");
        uint256 var_n = var_n + 0xe0;
        require(0x3ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1 == address(this), "Escrow: bad voucher");
        require(!(block.chainid == 0x01), "Escrow: bad voucher");
        require(((var_n + 0xc0) < var_n) | ((var_n + 0xc0) > 0xffffffffffffffff), "Escrow: bad voucher");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(arg4 - 0x41, "Escrow: bad voucher");
        require(((arg4 + 0x20) + 0x20) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, "Escrow: bad voucher");
        require(0 - (address(arg0)), "Escrow: bad voucher");
        require(arg1, "Escrow: that pay is still held");
        require(!(arg3 > block.timestamp), "Escrow: that pay is still held");
        require(!(!arg3 > block.timestamp), "Escrow: that pay is still held");
        require(!(!uint32(storage_map_b[var_a] >> 0x40)), "Escrow: a dispute holds that pay");
        require(!(!arg2 > (uint96(storage_map_b[var_a] >> 0x60))), "Escrow: a dispute holds that pay");
        var_a = address(msg.sender);
        var_b = keccak256(var_a);
        require(uint96(storage_map_a[var_a]) < 0, "Escrow: its deposit is not locked");
        require((arg2 - (uint96(storage_map_a[var_a] >> 0x60))) > arg2);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_a[var_a] = (uint96(arg2 << 0x60)) | (address(storage_map_a[var_a]));
        require(!(!arg2 - (uint96(storage_map_a[var_a] >> 0x60))) | (((arg2 - (uint96(storage_map_a[var_a] >> 0x60))) * 0) / (arg2 - (uint96(storage_map_a[var_a] >> 0x60))) == 0));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(((arg2 - (uint96(storage_map_a[var_a] >> 0x60))) * 0) / 0x2710);
        uint256 var_y = 0;
        (bool success, bytes memory ret0) = address(0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c).Unresolved_a9059cbb(var_y); // call
        require(!0, "Escrow: transfer failed");
        if (0x20 > ret0.length) {
        }
        require((block.timestamp - arg3) > block.timestamp);
        address var_a = ecrecover(keccak256(var_ac), bytes1((arg4 + 0x20) + 0x40), (arg4 + 0x20), ((arg4 + 0x20) + 0x20));
        require(!var_b);
        if (!address(var_a)) {
        }
        if (arg4 - 0x41) {
            if (((arg4 + 0x20) + 0x20) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
            }
            require(arg4 - 0x41, "Escrow: nothing new");
        }
        if (uint40(storage_map_b[var_a] >> 0xc0) > (uint40(storage_map_b[var_a] >> 0xc0) + 0x015180)) {
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            if (uint40(storage_map_b[var_a] >> 0xc0)) {
            }
            require(uint40(storage_map_b[var_a] >> 0xc0) > (uint40(storage_map_b[var_a] >> 0xc0) + 0x015180));
        }
    }
    
    /// @custom:selector    0x27258b22
    /// @custom:signature   isRegistered(bytes32 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function isRegistered(bytes32 arg0) public pure returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        var_a = var_a;
        return arg0 == var_a;
    }
    
    /// @custom:selector    0x2a095279
    /// @custom:signature   Unresolved_2a095279(uint64 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function Unresolved_2a095279(uint64 arg0) public pure returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (uint64(arg0)));
        return 0;
    }
    
    /// @custom:selector    0x6eab61db
    /// @custom:signature   Unresolved_6eab61db(address arg0, address arg1, uint256 arg2, uint96 arg3, uint40 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, bool arg10, uint256 arg11, uint256 arg12) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint96", "bytes12", "int96"]
    /// @param              arg4 ["uint40", "bytes5", "int40"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    function Unresolved_6eab61db(address arg0, address arg1, uint256 arg2, uint96 arg3, uint40 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, bool arg10, uint256 arg11, uint256 arg12) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x01a0);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg7 > 0xffffffffffffffff);
        require(arg7 > 0xffffffffffffffff);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffefc + msg.data.length) < 0xa0, "Escrow: bad fund signature");
        require(block.timestamp > arg6, "Escrow: bad fund signature");
        var_a = address(arg1);
        var_a = arg2;
        require(((var_c + 0x0100) > 0xffffffffffffffff) | ((var_c + 0x0100) < var_c), "Escrow: bad fund signature");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_c = var_c + 0x0100;
        uint96 var_q = arg3;
        require(((var_c + 0x0120) < var_c) | ((var_c + 0x0120) > 0xffffffffffffffff), "Escrow: bad fund signature");
        var_c = var_c + 0x0120;
        require(0x3ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1 == address(this), "Escrow: bad fund signature");
        require(!(block.chainid == 0x01), "Escrow: bad fund signature");
        require(((var_c + 0xc0) < var_c) | ((var_c + 0xc0) > 0xffffffffffffffff), "Escrow: bad fund signature");
        var_c = var_c + 0xc0;
        require(arg7 - 0x41, "Escrow: bad fund signature");
        require(((arg7 + 0x20) + 0x20) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, "Escrow: bad fund signature");
        require(0 - (address(arg0)), "Escrow: bad fund signature");
        require(arg3 < (uint96(var_c.length)), "Escrow: deposit only grows");
        require((arg3 - (uint96(var_c.length))) > arg3, "Escrow: bad expiry");
        require(!(!address(arg0)), "Escrow: bad expiry");
        require(!(!address(arg1)), "Escrow: bad expiry");
        require(!(!(address(arg0)) == (address(arg1))), "Escrow: bad expiry");
        require(!(!uint40(var_ai)), "Escrow: bad expiry");
        require(!(block.timestamp < (uint40(var_ai))), "Escrow: bad expiry");
        require(arg4 > block.timestamp, "Escrow: bad expiry");
        require(!(arg4 < (uint40(var_ai))), "Escrow: bad expiry");
        require(!(!arg4 < (uint40(var_ai))), "Escrow: bad expiry");
        require(!(arg3 > (uint96(var_c.length))), "Escrow: too much");
        require(!(arg3 > (uint96(var_c.length))), "Escrow: too much");
        require(arg3 > 0xffffffffffffffffffffffff, "Escrow: too much");
        require(!uint40(var_ai));
        require(arg2);
        require(!address(0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1).code.length);
        var_af = 0x04;
        (bool success, bytes memory ret0) = address(0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1).Unresolved_6cbb1c20(var_af); // delegatecall
        var_a = address(arg1);
        var_a = arg2;
        var_b = keccak256(var_a);
        storage_map_a[var_a] = (uint96(var_c.length)) | (address(storage_map_a[var_a]));
        var_a = var_a;
        storage_map_a[var_a] = (uint96(var_ad << 0x60)) | (address(storage_map_a[var_a]));
        storage_map_a[var_a] = (uint40(var_ai << 0xc0)) | (uint216(storage_map_a[var_a]));
        storage_map_a[var_a] = (uint24(var_am << 0xe8)) | (uint232(storage_map_a[var_a]));
        storage_map_n[var_a] = (uint64(var_an)) | (uint192(storage_map_n[var_a]));
        storage_map_n[var_a] = (uint32(var_ao << 0x40)) | (uint224(storage_map_n[var_a]));
        storage_map_n[var_a] = (uint96(var_ap << 0x60)) | (address(storage_map_n[var_a]));
        storage_map_n[var_a] = (uint40(var_aq << 0xc0)) | (uint216(storage_map_n[var_a]));
        emit Funded(address(arg0), address(arg1), uint24(var_am), arg2, arg3, arg4);
        require(arg10 - (bytes1(arg10)));
        require(bytes1(arg10));
        require(arg10 - (bytes1(arg10)));
        require(!address(0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c).code.length);
        var_af = address(arg0);
        var_ag = address(this);
        var_ah = arg8;
        (bool success, bytes memory ret0) = address(0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c).watch_tg_invmru_168a06(var_af, var_ag, var_ah); // call
        require(arg3 - (uint96(var_c.length)));
        var_af = address(arg0);
        var_ag = address(this);
        var_ah = var_q - (uint96(var_c.length));
        (bool success, bytes memory ret0) = address(0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c).transferFrom(var_af, var_ag, var_ah); // call
        require(!0, "Escrow: transfer failed");
        require(arg5, "Escrow: transfer failed");
        return ;
        if (0x20 > ret0.length) {
        }
        require(arg2 > 0xffffffffffffffff, "Escrow: no such listing");
        require(arg4 > block.timestamp, "Escrow: bad expiry");
        require(!(arg4 > block.timestamp), "Escrow: bad expiry");
        require(!(!uint40(var_ai)), "Escrow: expired, refund first");
        address var_a = ecrecover(keccak256(var_av), bytes1((arg7 + 0x20) + 0x40), (arg7 + 0x20), ((arg7 + 0x20) + 0x20));
        require(!var_b);
        if (!address(var_a)) {
        }
        if (arg7 - 0x41) {
            if (((arg7 + 0x20) + 0x20) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
            }
            require(arg7 - 0x41, "Escrow: signature expired");
        }
    }
    
    /// @custom:selector    0xc0ae9295
    /// @custom:signature   Unresolved_c0ae9295(uint256 arg0) public payable returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c0ae9295(uint256 arg0) public payable returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!arg0);
        uint256 var_b = arg0;
        (bool success, bytes memory ret0) = address(0x9714b08495fac98bc19fd15b6fc4049c19c1a353).Unresolved_57759fc6(var_b); // staticcall
        return abi.encodePacked(0, 0, 0);
        require(0x60 > ret0.length);
        require(((var_e + 0x60) < var_e) | ((var_e + 0x60) > 0xffffffffffffffff));
        uint256 var_e = var_e + 0x60;
        require(((var_e + 0x60) - var_e) < 0x60);
        return abi.encodePacked(var_e.length, var_m, var_n);
        var_f = var_f;
        return abi.encodePacked(var_f, var_f, 0);
    }
    
    /// @custom:selector    0x93d49fdb
    /// @custom:signature   Unresolved_93d49fdb(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_93d49fdb(address arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(!0xc5a4a70e55f6d731d743d3b18e27488a9ef443b1 == msg.sender);
        address var_b = address(arg0);
        (bool success, bytes memory ret0) = address(0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c).Unresolved_23b872dd(var_b); // call
        require(!0, "Escrow: transfer failed");
        return ;
        require(0x20 > ret0.length);
        require(((var_e + 0x20) < var_e) | ((var_e + 0x20) > 0xffffffffffffffff));
        uint256 var_e = var_e + 0x20;
        require(((var_e + 0x20) - var_e) < 0x20);
        require(var_e.length - var_e.length, "Escrow: transfer failed");
        require(!var_e.length, "Escrow: transfer failed");
        return ;
    }
    
    /// @custom:selector    0x7c339b93
    /// @custom:signature   acquit(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function acquit(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, "Escrow: not the court's waiting dispute");
        uint256 var_a = arg0;
        require(0xc5a4a70e55f6d731d743d3b18e27488a9ef443b1 == msg.sender, "Escrow: not the court's waiting dispute");
        require(address(storage_map_k[var_a]) == 0xc5a4a70e55f6d731d743d3b18e27488a9ef443b1, "Escrow: not the court's waiting dispute");
        require(!(!bytes1(storage_map_m[var_a] >> 0xe8)), "Escrow: not the court's waiting dispute");
        storage_map_m[var_a] = 0x010000000000000000000000000000000000000000000000000000000000 | (uint248(storage_map_m[var_a]));
        var_a = address(storage_map_b[var_a]);
        require((uint32(storage_map_a[var_a] >> 0x88) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > 0xffffffff, "Escrow: not the court's waiting dispute");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(address(storage_map_k[var_a]) == 0xc5a4a70e55f6d731d743d3b18e27488a9ef443b1), "Escrow: not the court's waiting dispute");
    }
    
    /// @custom:selector    0xa4546053
    /// @custom:signature   Unresolved_a4546053(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_a4546053(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0120);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(!address(0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1).code.length);
        var_b = 0x07;
        (bool success, bytes memory ret0) = address(0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1).Unresolved_3beb2aca(var_b); // delegatecall
        return ;
        require(((var_n + 0) < var_n) | ((var_n + 0) > 0xffffffffffffffff));
        require(0);
        return ;
    }
    
    /// @custom:selector    0xac862f51
    /// @custom:signature   Unresolved_ac862f51(uint64 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function Unresolved_ac862f51(uint64 arg0) public pure returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint64(arg0)));
        return 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff;
    }
    
    /// @custom:selector    0x1cd62e74
    /// @custom:signature   Unresolved_1cd62e74(address arg0, address arg1, uint256 arg2) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_1cd62e74(address arg0, address arg1, uint256 arg2) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(((var_a + 0x0100) > 0xffffffffffffffff) | ((var_a + 0x0100) < var_a));
    }
    
    /// @custom:selector    0x67dfd4c9
    /// @custom:signature   leave(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function leave(uint256 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!address(0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1).code.length);
        var_b = 0x04;
        (bool success, bytes memory ret0) = address(0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1).Unresolved_199bd261(var_b); // delegatecall
        return ;
        require(((var_e + 0) < var_e) | ((var_e + 0) > 0xffffffffffffffff));
        require(0);
        return ;
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   eip712Domain() public view returns (uint256)
    function eip712Domain() public view returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(0x44696e65457363726f770000000000000000000000000000000000000000000a == 0xff, CustomError_b3512b0c());
        require(!(bytes1(store_q)), CustomError_b3512b0c());
        require(bytes1(store_q) == ((store_q >> 0x01) < 0x20), CustomError_b3512b0c());
        require(!(bytes1(store_q)), CustomError_b3512b0c());
        require(0x01 == (bytes1(store_q)), CustomError_b3512b0c());
        require(0 < (store_q >> 0x01), CustomError_b3512b0c());
        require(((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) < var_d) | ((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) > 0xffffffffffffffff), CustomError_b3512b0c());
        uint248 var_d = var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f));
        require(0x3100000000000000000000000000000000000000000000000000000000000001 == 0xff, CustomError_b3512b0c());
        require(!(bytes1(store_r)), CustomError_b3512b0c());
        require(bytes1(store_r) == ((store_r >> 0x01) < 0x20), CustomError_b3512b0c());
        require(!(bytes1(store_r)), CustomError_b3512b0c());
        require(0x01 == (bytes1(store_r)), CustomError_b3512b0c());
        require(0 < (store_r >> 0x01), CustomError_b3512b0c());
        require(((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) < var_d) | ((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) > 0xffffffffffffffff), CustomError_b3512b0c());
        var_d = var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f));
        require(((var_d + 0x20) < var_d) | ((var_d + 0x20) > 0xffffffffffffffff), CustomError_b3512b0c());
        var_d = var_d + 0x20;
        return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, (uint248(0x1f + var_d.length) + (var_d + 0xe0) + 0x20) - var_d, block.chainid, address(this), 0, (uint248(0x1f + var_d.length) + (uint248(0x1f + var_d.length) + (var_d + 0xe0) + 0x20) + 0x20) - var_d, var_d.length, var_d.length, var_d.length);
        require(0x01 > 0x1f, CustomError_b3512b0c());
        require(0x0a > 0x1f, CustomError_b3512b0c());
    }
    
    /// @custom:selector    0xa8681888
    /// @custom:signature   wire() public payable returns (uint256)
    function wire() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(bytes1(wired), "Escrow: already wired");
        wired = 0x01 | (uint248(wired));
        require(!address(0xdc0710dafd655aeeaa5bb0fc2ab245fdf6e6fb85).code.length);
        address var_b = address(this);
        var_e = var_e;
        (bool success, bytes memory ret0) = address(0xdc0710dafd655aeeaa5bb0fc2ab245fdf6e6fb85).Unresolved_f2bc2ae2(var_b); // call
        (bool success, bytes memory ret0) = address(0xdc0710dafd655aeeaa5bb0fc2ab245fdf6e6fb85).endSetup(); // call
        emit Wired(0xdc0710dafd655aeeaa5bb0fc2ab245fdf6e6fb85);
        return ;
        require(((var_g + (uint248(ret0.length + 0x1f))) < var_g) | ((var_g + (uint248(ret0.length + 0x1f))) > 0xffffffffffffffff));
        uint256 var_g = var_g + (uint248(ret0.length + 0x1f));
        require(((var_g + ret0.length) - var_g) < 0x20);
        require(var_g.length > 0xffffffffffffffff);
        require(!((var_g + var_g.length) + 0x1f) < (var_g + ret0.length));
        require(var_i > 0xffffffffffffffff);
        require(((var_g + (uint248(((var_j << 0x05) + 0x20) + 0x1f))) < var_g) | ((var_g + (uint248(((var_j << 0x05) + 0x20) + 0x1f))) > 0xffffffffffffffff));
        var_g = var_g + (uint248(((var_j << 0x05) + 0x20) + 0x1f));
        require(((var_g + var_g.length) + (var_j << 0x05) + 0x20) > (var_g + ret0.length));
        require(((var_g + var_g.length) + 0x20) < ((var_g + var_g.length) + (var_j << 0x05) + 0x20));
        require(var_l > 0xffffffffffffffff);
        require(!((var_g + var_g.length) + (var_m) + 0x3f) < (var_g + ret0.length));
        require(var_n > 0xffffffffffffffff);
        require(((var_g + (uint248((0x20 + (var_o + 0x1f)) + 0x1f))) < var_g) | ((var_g + (uint248((0x20 + (var_o + 0x1f)) + 0x1f))) > 0xffffffffffffffff));
        var_g = var_g + (uint248((0x20 + (var_o + 0x1f)) + 0x1f));
        require((var_g + ret0.length) < (var_o + ((var_g + var_g.length) + (var_m)) + 0x40));
        emit Wired(0xdc0710dafd655aeeaa5bb0fc2ab245fdf6e6fb85);
        return ;
    }
    
    /// @custom:selector    0x85a2d247
    /// @custom:signature   Unresolved_85a2d247(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_85a2d247(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0120);
        require(arg0 - (address(arg0)));
        address var_b = address(arg0);
        (bool success, bytes memory ret0) = address(0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1).Unresolved_0a8fd5fc(var_b); // delegatecall
        if (0x3ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1 == address(this)) {
            require(0x3ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1 == address(this));
            require(!block.chainid == 0x01);
            uint256 var_r = var_r + 0xc0;
            return keccak256(var_w);
            return keccak256(var_w);
            require(((var_r + 0xc0) < var_r) | ((var_r + 0xc0) > 0xffffffffffffffff));
            return keccak256(var_w);
            require(!0x3ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1 == address(this));
        }
    }
    
    /// @custom:selector    0x1315229b
    /// @custom:signature   Unresolved_1315229b(address arg0, uint256 arg1, uint256 arg2, uint64 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint96 arg9, uint96 arg10, uint96 arg11, uint256 arg12, uint256 arg13, uint256 arg14, address arg15) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint64", "bytes8", "int64"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint96", "bytes12", "int96"]
    /// @param              arg10 ["uint96", "bytes12", "int96"]
    /// @param              arg11 ["uint96", "bytes12", "int96"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["uint256", "bytes32", "int256"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    /// @param              arg15 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1315229b(address arg0, uint256 arg1, uint256 arg2, uint64 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint96 arg9, uint96 arg10, uint96 arg11, uint256 arg12, uint256 arg13, uint256 arg14, address arg15) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0200);
        require(0x01e0 > (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length));
        require(arg15 - (address(arg15)));
        require(0xc5a4a70e55f6d731d743d3b18e27488a9ef443b1 == msg.sender, "Escrow: not the court");
        require(!(bytes1(wired)), "Escrow: not the court");
        require(arg0 - (address(arg0)));
        var_e = address(arg15);
        var_e = arg3;
        require(disputeCount == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        disputeCount = disputeCount + 0x01;
        var_e = disputeCount + 0x01;
        require(arg0 - (address(arg0)));
        storage_map_s[var_e] = (uint24(arg1 << 0xe0)) | (uint232(storage_map_s[var_e]));
        storage_map_s[var_e] = (uint64(arg3 << 0xa0)) | (uint192(storage_map_s[var_e]));
        storage_map_s[var_e] = (address(arg0)) | (uint96(storage_map_s[var_e]));
        storage_map_t[var_e] = 0xc5a4a70e55f6d731d743d3b18e27488a9ef443b1 | (uint96(storage_map_t[var_e]));
        storage_map_u[var_e] = (address(arg15)) | (uint96(storage_map_u[var_e]));
        storage_map_v[var_e] = 0xffffffffff000000000000000000000000000000000000000000000000 | (uint216(storage_map_v[var_e]));
        storage_map_v[var_e] = (uint96(arg10 << 0x60)) | (address(storage_map_v[var_e]));
        storage_map_v[var_e] = (uint96(arg9)) | (address(storage_map_v[var_e]));
        require(arg0 - (address(arg0)));
        require(((var_x + 0x0220) < var_x) | ((var_x + 0x0220) > 0xffffffffffffffff));
        uint256 var_x = var_x + 0x0220;
        require(0x3ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1 == address(this));
        require(!block.chainid == 0x01);
        require(((var_x + 0xc0) < var_x) | ((var_x + 0xc0) > 0xffffffffffffffff));
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_w[var_e] = keccak256(var_ai);
        storage_map_x[var_e] = (uint96(arg11)) | (address(storage_map_x[var_e]));
        require(uint40(storage_map_s[var_e] >> 0xc0));
        require((storage_map_s[var_e] >> 0xe8) == arg1);
        var_e = address(arg15);
        require((uint32(storage_map_s[var_e] >> 0x88) + 0x01) > 0xffffffff);
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_s[var_e] = (uint32(((storage_map_s[var_e] >> 0x88) + 0x01) << 0x88)) | (uint224(storage_map_s[var_e]));
        require(arg0 - (address(arg0)));
        storage_map_s[var_e] = 0x0100000000000000000000000000000000000000000000000000000000000000 | (uint248(storage_map_s[var_e]));
        if (uint32(storage_map_u[var_e] >> 0x40)) {
            if (uint96(storage_map_u[var_e] >> 0x60) > arg9) {
            }
            if (!uint32(storage_map_u[var_e] >> 0x40)) {
            }
            if (uint40(storage_map_s[var_e] >> 0xc0)) {
            }
            require(!(!uint32(storage_map_u[var_e] >> 0x40)), "Escrow: not the court");
        }
        require(!(0xc5a4a70e55f6d731d743d3b18e27488a9ef443b1 == msg.sender), "Escrow: not the court");
    }
    
    /// @custom:selector    0xcfbe4c06
    /// @custom:signature   Unresolved_cfbe4c06(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_cfbe4c06(uint256 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0x049878f3
    /// @custom:signature   join(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function join(uint256 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!address(0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1).code.length);
        var_b = 0x04;
        (bool success, bytes memory ret0) = address(0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1).Unresolved_13bd2fe4(var_b); // delegatecall
        return ;
        require(((var_f + 0) < var_f) | ((var_f + 0) > 0xffffffffffffffff));
    }
    
    /// @custom:selector    0xfc484a8c
    /// @custom:signature   Unresolved_fc484a8c(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["uint256", "bytes32", "int256"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    function Unresolved_fc484a8c(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x01e0);
        require(arg0 - (address(arg0)));
        require(((var_r + 0x0220) < var_r) | ((var_r + 0x0220) > 0xffffffffffffffff));
        uint256 var_r = var_r + 0x0220;
        require(0x3ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1 == address(this));
        require(!block.chainid == 0x01);
        require(((var_r + 0xc0) < var_r) | ((var_r + 0xc0) > 0xffffffffffffffff));
        return keccak256(var_ae);
        return keccak256(var_ae);
        require(!0x3ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1 == address(this));
        return keccak256(var_ae);
    }
    
    /// @custom:selector    0x746b31c0
    /// @custom:signature   expire(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function expire(address arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        var_a = address(arg0);
        var_a = arg1;
        require(block.timestamp > (block.timestamp + 0x5460), "Escrow: not open, or ending sooner");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(uint40(storage_map_a[var_a] >> 0xc0) > (block.timestamp + 0x5460)), "Escrow: not open, or ending sooner");
        storage_map_a[var_a] = (uint40((block.timestamp + 0x5460) << 0xc0)) | (uint216(storage_map_a[var_a]));
        var_a = var_a;
        emit Funded(msg.sender, address(arg0), storage_map_a[var_a] >> 0xe8, arg1, uint96(storage_map_a[var_a]), block.timestamp + 0x5460);
        return ;
    }
    
    /// @custom:selector    0x9afeacdf
    /// @custom:signature   Unresolved_9afeacdf(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_9afeacdf(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xa0);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(arg0 == (arg1), "Escrow: lengths differ");
        require(arg0 == (arg1), "Escrow: lengths differ");
        require(arg0 == (arg1), "Escrow: lengths differ");
        require(!(arg0 == (arg1)), "Escrow: lengths differ");
        uint256 var_e = 0;
        require(var_e < (arg0));
        require(!var_e < (arg2));
        require(!var_e < (arg0));
        require((var_e << 0x05) + (arg0 + 0x20) - (address((var_e << 0x05) + (arg0 + 0x20))));
        address var_b = address(msg.sender);
        (bool success, bytes memory ret0) = address(0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c).Unresolved_a9059cbb(var_b); // call
        require(!0, "Escrow: transfer failed");
        return ;
        require(0x20 > ret0.length);
        require(((var_h + 0x20) < var_h) | ((var_h + 0x20) > 0xffffffffffffffff));
        uint256 var_h = var_h + 0x20;
        require(((var_h + 0x20) - var_h) < 0x20);
        require(var_h.length - var_h.length, "Escrow: transfer failed");
        require(!var_h.length, "Escrow: transfer failed");
        return ;
    }
    
    /// @custom:selector    0xac74ba87
    /// @custom:signature   Unresolved_ac74ba87(uint256 arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ac74ba87(uint256 arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(!address(0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1).code.length);
        var_b = 0x04;
        (bool success, bytes memory ret0) = address(0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1).Unresolved_13bd2fe4(var_b); // delegatecall
        return ;
        require(((var_f + 0) < var_f) | ((var_f + 0) > 0xffffffffffffffff));
        require(0);
        return ;
    }
    
    /// @custom:selector    0x09c79735
    /// @custom:signature   ticketsOf(uint256 arg0, address arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function ticketsOf(uint256 arg0, address arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (address(arg1)));
        var_b = 0x04;
        (bool success, bytes memory ret0) = address(0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1).Unresolved_1c1795f2(var_b); // delegatecall
        return 0;
        require(0x20 > ret0.length);
        require(((var_e + 0x20) < var_e) | ((var_e + 0x20) > 0xffffffffffffffff));
        uint256 var_e = var_e + 0x20;
        require(((var_e + 0x20) - var_e) < 0x20);
        return var_e.length;
    }
    
    /// @custom:selector    0xa8dbb973
    /// @custom:signature   Unresolved_a8dbb973(uint64 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4) public view returns (uint256)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_a8dbb973(uint64 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xa0);
        require(arg0 - (uint64(arg0)));
        require(arg2 - (address(arg2)));
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(((var_f + 0xa0) < var_f) | ((var_f + 0xa0) > 0xffffffffffffffff));
        var_g = keccak256(var_i);
        require(!storage_map_y[var_g]);
        require(!storage_map_y[var_g]);
        return 0x01;
        return 0;
    }
}