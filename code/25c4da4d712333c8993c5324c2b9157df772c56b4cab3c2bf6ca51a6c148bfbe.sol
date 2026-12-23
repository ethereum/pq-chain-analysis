// Decompiled with heimdall 0.9.2.
// One address that runs this code: 0x668c1dae7b4e5e865b45b0111acc71f0dddede8a
// Runtime code read at Ethereum mainnet block 26,660,000.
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
    uint256 public constant unresolved_a217fddf = 0;
    bytes public constant unresolved_bea293af = ;
    
    mapping(bytes32 => bytes32) storage_map_u;
    mapping(bytes32 => bytes32) storage_map_bd;
    mapping(bytes32 => bytes32) storage_map_am;
    mapping(bytes32 => bytes32) storage_map_aj;
    mapping(bytes32 => bytes32) storage_map_ao;
    mapping(bytes32 => bytes32) storage_map_as;
    mapping(bytes32 => bytes32) storage_map_c;
    bytes32 store_p;
    mapping(bytes32 => bytes32) storage_map_au;
    mapping(bytes32 => bytes32) storage_map_ap;
    mapping(bytes32 => bytes32) storage_map_e;
    mapping(bytes32 => bytes32) storage_map_ak;
    mapping(bytes32 => bytes32) storage_map_t;
    mapping(bytes32 => bytes32) storage_map_at;
    mapping(bytes32 => bytes32) storage_map_ba;
    mapping(bytes32 => bytes32) storage_map_x;
    bytes32 store_aw;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_k;
    mapping(bytes32 => bytes32) storage_map_bc;
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_az;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    mapping(bytes32 => bytes32) storage_map_be;
    mapping(bytes32 => bytes32) storage_map_aa;
    mapping(bytes32 => bytes32) storage_map_av;
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_n;
    mapping(bytes32 => bytes32) storage_map_b;
    uint256 public unresolved_e043b2b2;
    mapping(bytes32 => bytes32) storage_map_ar;
    mapping(bytes32 => bytes32) storage_map_ai;
    mapping(bytes32 => bytes32) storage_map_ah;
    mapping(bytes32 => bytes32) storage_map_z;
    mapping(bytes32 => bytes32) storage_map_w;
    mapping(bytes32 => bytes32) storage_map_s;
    mapping(bytes32 => bytes32) storage_map_ay;
    mapping(bytes32 => bytes32) storage_map_ac;
    bytes32 store_bb;
    mapping(bytes32 => bytes32) storage_map_m;
    mapping(bytes32 => bytes32) storage_map_ax;
    mapping(bytes32 => bytes32) storage_map_y;
    mapping(bytes32 => bytes32) storage_map_ae;
    uint256 storage_map_az[storage_map_a[var_a] - 0x01];
    mapping(bytes32 => bytes32) storage_map_v;
    mapping(bytes32 => bytes32) storage_map_an;
    mapping(bytes32 => bytes32) storage_map_l;
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_r;
    mapping(bytes32 => bytes32) storage_map_ab;
    mapping(bytes32 => bytes32) storage_map_af;
    mapping(bytes32 => bytes32) storage_map_al;
    mapping(bytes32 => bytes32) storage_map_bf;
    mapping(bytes32 => bytes32) storage_map_ag;
    mapping(bytes32 => bytes32) storage_map_o;
    mapping(bytes32 => bytes32) storage_map_aq;
    mapping(bytes32 => bytes32) storage_map_ad;
    
    event Event_f6391f5c();
    event Event_7f26b83f();
    event Event_2f878811();
    
    /// @custom:selector    0x5873898e
    /// @custom:signature   Unresolved_5873898e(address arg0, uint256 arg1) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_5873898e(address arg0, uint256 arg1) public pure {
        require(arg0 == (address(arg0)));
        require(!arg1 > 0xffffffffffffffff);
        require(!((var_a + 0x0100) < var_a) | ((var_a + 0x0100) > 0xffffffffffffffff));
        require(arg1 == (address(arg1)));
    }
    
    /// @custom:selector    0x998f7920
    /// @custom:signature   Unresolved_998f7920(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_998f7920(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xc6548076
    /// @custom:signature   Unresolved_c6548076(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c6548076(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x7168ede2
    /// @custom:signature   Unresolved_7168ede2(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7168ede2(address arg0) public payable {
        require(arg0 == (address(arg0)));
        var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]), "Strings: hex length insufficient");
        var_a = address(arg0);
        storage_map_b[var_a] = block.timestamp;
        require(!(0x02 & (0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)), "Strings: hex length insufficient");
        require(!(0x02 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7), "Strings: hex length insufficient");
        require(!(0x2a > 0xffffffffffffffff), "Strings: hex length insufficient");
        uint256 var_e = var_e + 0x60;
        require(!0x2a, "Strings: hex length insufficient");
        require(!(0x02 & (0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)), "Strings: hex length insufficient");
        require(!(0x01 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7), "Strings: hex length insufficient");
        require(!(0x29 > 0x01), "Strings: hex length insufficient");
        require(!(address(msg.sender)), "Strings: hex length insufficient");
        require(bytes1(address(msg.sender)) < 0x10);
        require(0x29 < var_e.length);
        require(0x29);
    }
    
    /// @custom:selector    0xdae706d1
    /// @custom:signature   Unresolved_dae706d1(address arg0, uint256 arg1) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_dae706d1(address arg0, uint256 arg1) public view {
        require(arg0 == (address(arg0)));
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (arg1 << 0x05)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (arg1 << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        require(!((0x04 + arg1) + 0x20) < (0x20 + ((0x04 + arg1) + (arg1 << 0x05))));
        require((arg1 + 0x20) == (address(arg1 + 0x20)));
        var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]), "Strings: hex length insufficient");
        var_a = address(var_f);
        require(storage_map_a[var_a], "Strings: hex length insufficient");
        require(0x01, "Strings: hex length insufficient");
        require(!(0x02 & (0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)), "Strings: hex length insufficient");
        require(!(0x02 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7), "Strings: hex length insufficient");
        require(!(0x2a > 0xffffffffffffffff), "Strings: hex length insufficient");
        var_c = var_c + 0x60;
        require(!0x2a, "Strings: hex length insufficient");
        require(!(0x02 & (0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)), "Strings: hex length insufficient");
        require(!(0x01 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7), "Strings: hex length insufficient");
        require(!(0x29 > 0x01), "Strings: hex length insufficient");
        require(!(address(msg.sender)), "Strings: hex length insufficient");
        require(bytes1(address(msg.sender)) < 0x10);
        require(0x29 < var_c.length);
        require(0x29);
    }
    
    /// @custom:selector    0x07262b9a
    /// @custom:signature   Unresolved_07262b9a(address arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_07262b9a(address arg0, uint256 arg1) public view returns (bytes memory) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        require(arg1 < storage_map_c[var_b]);
        var_b = keccak256(var_b);
        require(bytes1(storage_map_d[(arg1 * 0x0b) + keccak256(var_b)]));
        require(bytes1(storage_map_d[(arg1 * 0x0b) + keccak256(var_b)]) - ((storage_map_d[(arg1 * 0x0b) + keccak256(var_b)] >> 0x01) < 0x20));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        address var_d = var_d + (0x20 + (((0x1f + (storage_map_d[(arg1 * 0x0b) + keccak256(var_b)] >> 0x01)) / 0x20) * 0x20));
        require(bytes1(storage_map_d[(arg1 * 0x0b) + keccak256(var_b)]));
        require(bytes1(storage_map_d[(arg1 * 0x0b) + keccak256(var_b)]) - ((storage_map_d[(arg1 * 0x0b) + keccak256(var_b)] >> 0x01) < 0x20));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_d[(arg1 * 0x0b) + keccak256(var_b)]) >> 0x01);
        require(0x1f < (storage_map_d[(arg1 * 0x0b) + keccak256(var_b)] >> 0x01));
        var_b = ((arg1 * 0x0b) + keccak256(var_b)) + 0x09;
        require((0x20 + var_d) + (storage_map_d[(arg1 * 0x0b) + keccak256(var_b)] >> 0x01) > (0x20 + (0x20 + var_d)));
        require(bytes1(storage_map_m[(arg1 * 0x0b) + keccak256(var_b)]) < 0x05);
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!0 > var_d.length);
        return abi.encodePacked(storage_map_e[arg1 * 0x0b], address(storage_map_f[(arg1 * 0x0b) + keccak256(var_b)]), storage_map_g[(arg1 * 0x0b) + keccak256(var_b)], address(storage_map_h[(arg1 * 0x0b) + keccak256(var_b)]), address(storage_map_i[(arg1 * 0x0b) + keccak256(var_b)]), address(storage_map_j[(arg1 * 0x0b) + keccak256(var_b)]), storage_map_k[(arg1 * 0x0b) + keccak256(var_b)], storage_map_l[(arg1 * 0x0b) + keccak256(var_b)], bytes1(storage_map_m[(arg1 * 0x0b) + keccak256(var_b)]), 0x0160, storage_map_n[(arg1 * 0x0b) + keccak256(var_b)], var_d.length);
        return abi.encodePacked(storage_map_e[arg1 * 0x0b], address(storage_map_f[(arg1 * 0x0b) + keccak256(var_b)]), storage_map_g[(arg1 * 0x0b) + keccak256(var_b)], address(storage_map_h[(arg1 * 0x0b) + keccak256(var_b)]), address(storage_map_i[(arg1 * 0x0b) + keccak256(var_b)]), address(storage_map_j[(arg1 * 0x0b) + keccak256(var_b)]), storage_map_k[(arg1 * 0x0b) + keccak256(var_b)], storage_map_l[(arg1 * 0x0b) + keccak256(var_b)], bytes1(storage_map_m[(arg1 * 0x0b) + keccak256(var_b)]), 0x0160, storage_map_n[(arg1 * 0x0b) + keccak256(var_b)], var_d.length);
    }
    
    /// @custom:selector    0xa62b48ce
    /// @custom:signature   Unresolved_a62b48ce(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a62b48ce(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return storage_map_c[var_b];
    }
    
    /// @custom:selector    0xb8a8e34c
    /// @custom:signature   Unresolved_b8a8e34c(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b8a8e34c(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x0c9cbf0e
    /// @custom:signature   Unresolved_0c9cbf0e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_0c9cbf0e(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xd547741f
    /// @custom:signature   Unresolved_d547741f(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d547741f(uint256 arg0, address arg1) public payable {
        require(arg1 == (address(arg1)));
        var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]), "Strings: hex length insufficient");
        var_a = address(arg1);
        require(!(bytes1(storage_map_a[var_a])), "Strings: hex length insufficient");
        var_a = address(arg1);
        storage_map_a[var_a] = uint248(storage_map_a[var_a]);
        emit Event_f6391f5c(arg0, address(arg1), msg.sender);
        require(!(0x02 & (0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)), "Strings: hex length insufficient");
        require(!(0x02 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7), "Strings: hex length insufficient");
        require(!(0x2a > 0xffffffffffffffff), "Strings: hex length insufficient");
        uint256 var_e = var_e + 0x60;
        require(!0x2a, "Strings: hex length insufficient");
        require(!(0x02 & (0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)), "Strings: hex length insufficient");
        require(!(0x01 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7), "Strings: hex length insufficient");
        require(!(0x29 > 0x01), "Strings: hex length insufficient");
        require(!(address(msg.sender)), "Strings: hex length insufficient");
        require(bytes1(address(msg.sender)) < 0x10);
        require(0x29 < var_e.length);
        require(0x29);
    }
    
    /// @custom:selector    0xa1f88d4b
    /// @custom:signature   Unresolved_a1f88d4b(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a1f88d4b(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x5d37a8dd
    /// @custom:signature   Unresolved_5d37a8dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_5d37a8dd(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xed2265f8
    /// @custom:signature   Unresolved_ed2265f8(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_ed2265f8(address arg0) public pure {
        require(arg0 == (address(arg0)));
        require(!((var_a + 0xc0) < var_a) | ((var_a + 0xc0) > 0xffffffffffffffff));
    }
    
    /// @custom:selector    0x19ab453c
    /// @custom:signature   Unresolved_19ab453c(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_19ab453c(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(!(!bytes1(store_p / 0x0100)), "Initializable: contract is already initialized");
        require(!(bytes1(store_p / 0x0100)), "Initializable: contract is already initialized");
        require(address(this).code.length, "Initializable: contract is already initialized");
        require(0x01 == (bytes1(store_p)), "Initializable: contract is already initialized");
        store_p = 0x01 | (uint248(store_p));
        require(!(!bytes1(store_p / 0x0100)), "Initializable: contract is already initialized");
        var_a = address(arg0);
        require(bytes1(storage_map_a[var_a]), "Initializable: contract is already initialized");
        unresolved_e043b2b2 = 0x54c9b4c80715cee47dde7f1b62b0c6cd06cacb92458efa077def5f27d03415d4;
        require(!(!bytes1(store_p / 0x0100)), "Initializable: contract is already initialized");
        store_p = uint248(store_p);
        emit Event_7f26b83f(0x01);
        require(!(bytes1(store_p / 0x0100)), "Initializable: contract is already initialized");
    }
    
    /// @custom:selector    0xfb2f3429
    /// @custom:signature   Unresolved_fb2f3429(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_fb2f3429(address arg0) public view returns (bool) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return !(!bytes1(storage_map_c[var_b]));
    }
    
    /// @custom:selector    0xef5ebd08
    /// @custom:signature   Unresolved_ef5ebd08(address arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ef5ebd08(address arg0, uint256 arg1) public view returns (bytes memory) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        require(arg1 < storage_map_c[var_b]);
        var_b = keccak256(var_b);
        require(bytes1(storage_map_d[(arg1 * 0x0b) + keccak256(var_b)]));
        require(bytes1(storage_map_d[(arg1 * 0x0b) + keccak256(var_b)]) - ((storage_map_d[(arg1 * 0x0b) + keccak256(var_b)] >> 0x01) < 0x20));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        address var_d = var_d + (0x20 + (((0x1f + (storage_map_d[(arg1 * 0x0b) + keccak256(var_b)] >> 0x01)) / 0x20) * 0x20));
        require(bytes1(storage_map_d[(arg1 * 0x0b) + keccak256(var_b)]));
        require(bytes1(storage_map_d[(arg1 * 0x0b) + keccak256(var_b)]) - ((storage_map_d[(arg1 * 0x0b) + keccak256(var_b)] >> 0x01) < 0x20));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_d[(arg1 * 0x0b) + keccak256(var_b)]) >> 0x01);
        require(0x1f < (storage_map_d[(arg1 * 0x0b) + keccak256(var_b)] >> 0x01));
        var_b = ((arg1 * 0x0b) + keccak256(var_b)) + 0x09;
        require((0x20 + var_d) + (storage_map_d[(arg1 * 0x0b) + keccak256(var_b)] >> 0x01) > (0x20 + (0x20 + var_d)));
        require(bytes1(storage_map_m[(arg1 * 0x0b) + keccak256(var_b)]) < 0x05);
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!0 > var_d.length);
        return abi.encodePacked(storage_map_e[arg1 * 0x0b], address(storage_map_f[(arg1 * 0x0b) + keccak256(var_b)]), storage_map_g[(arg1 * 0x0b) + keccak256(var_b)], address(storage_map_h[(arg1 * 0x0b) + keccak256(var_b)]), address(storage_map_i[(arg1 * 0x0b) + keccak256(var_b)]), address(storage_map_j[(arg1 * 0x0b) + keccak256(var_b)]), storage_map_k[(arg1 * 0x0b) + keccak256(var_b)], storage_map_l[(arg1 * 0x0b) + keccak256(var_b)], bytes1(storage_map_m[(arg1 * 0x0b) + keccak256(var_b)]), 0x0160, storage_map_n[(arg1 * 0x0b) + keccak256(var_b)], var_d.length);
        return abi.encodePacked(storage_map_e[arg1 * 0x0b], address(storage_map_f[(arg1 * 0x0b) + keccak256(var_b)]), storage_map_g[(arg1 * 0x0b) + keccak256(var_b)], address(storage_map_h[(arg1 * 0x0b) + keccak256(var_b)]), address(storage_map_i[(arg1 * 0x0b) + keccak256(var_b)]), address(storage_map_j[(arg1 * 0x0b) + keccak256(var_b)]), storage_map_k[(arg1 * 0x0b) + keccak256(var_b)], storage_map_l[(arg1 * 0x0b) + keccak256(var_b)], bytes1(storage_map_m[(arg1 * 0x0b) + keccak256(var_b)]), 0x0160, storage_map_n[(arg1 * 0x0b) + keccak256(var_b)], var_d.length);
    }
    
    /// @custom:selector    0x6b8ab97d
    /// @custom:signature   Unresolved_6b8ab97d(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6b8ab97d(address arg0) public payable {
        require(arg0 == (address(arg0)));
        var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]), "Strings: hex length insufficient");
        var_a = address(storage_map_r[var_a]);
        storage_map_a[var_a] = 0;
        require(!(0x02 & (0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)), "Strings: hex length insufficient");
        require(!(0x02 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7), "Strings: hex length insufficient");
        require(!(0x2a > 0xffffffffffffffff), "Strings: hex length insufficient");
        uint256 var_e = var_e + 0x60;
        require(!0x2a, "Strings: hex length insufficient");
        require(!(0x02 & (0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)), "Strings: hex length insufficient");
        require(!(0x01 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7), "Strings: hex length insufficient");
        require(!(0x29 > 0x01), "Strings: hex length insufficient");
        require(!(address(msg.sender)), "Strings: hex length insufficient");
        require(bytes1(address(msg.sender)) < 0x10);
        require(0x29 < var_e.length);
        require(0x29);
    }
    
    /// @custom:selector    0x2075e548
    /// @custom:signature   Unresolved_2075e548(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2075e548(address arg0) public payable {
        require(arg0 == (address(arg0)));
        var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]), "Strings: hex length insufficient");
        var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]), "Strings: hex length insufficient");
        var_a = address(arg0);
        require(!(bytes1(storage_map_a[var_a])), "Strings: hex length insufficient");
        var_a = address(arg0);
        storage_map_a[var_a] = uint248(storage_map_a[var_a]);
        emit Event_f6391f5c(unresolved_e043b2b2, address(arg0), msg.sender);
        require(!(0x02 & (0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)), "Strings: hex length insufficient");
        require(!(0x02 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7), "Strings: hex length insufficient");
        require(!(0x2a > 0xffffffffffffffff), "Strings: hex length insufficient");
        uint256 var_e = var_e + 0x60;
        require(!0x2a, "Strings: hex length insufficient");
        require(!(0x02 & (0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)), "Strings: hex length insufficient");
        require(!(0x01 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7), "Strings: hex length insufficient");
        require(!(0x29 > 0x01), "Strings: hex length insufficient");
        require(!(address(msg.sender)), "Strings: hex length insufficient");
        require(bytes1(address(msg.sender)) < 0x10);
        require(0x29 < var_e.length);
        require(0x29);
    }
    
    /// @custom:selector    0x118ec751
    /// @custom:signature   Unresolved_118ec751(address arg0, uint256 arg1) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_118ec751(address arg0, uint256 arg1) public view returns (bool) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        var_b = arg1;
        return !(!bytes1(storage_map_c[var_b]));
    }
    
    /// @custom:selector    0xe94a3b13
    /// @custom:signature   Unresolved_e94a3b13(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e94a3b13(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xd14a3a0c
    /// @custom:signature   Unresolved_d14a3a0c(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_d14a3a0c(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view {
        require(arg0 == (address(arg0)));
        require(!arg1 > 0xffffffffffffffff);
        require(block.timestamp < (0x20 + (arg1)), "Strings: hex length insufficient");
        require(!0, "Strings: hex length insufficient");
        require(!((arg1 + 0x40) > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff), "Strings: hex length insufficient");
        require(block.timestamp < ((arg1 + 0x40) + 0), "Strings: hex length insufficient");
        require(!(0x02 & (0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)), "Strings: hex length insufficient");
        require(!(0x02 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7), "Strings: hex length insufficient");
        require(!(0x2a > 0xffffffffffffffff), "Strings: hex length insufficient");
        require(!0x2a, "Strings: hex length insufficient");
        require(!(0x02 & (0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)), "Strings: hex length insufficient");
        require(!(0x01 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7), "Strings: hex length insufficient");
        require(!(0x29 > 0x01), "Strings: hex length insufficient");
        require(!msg.sender, "Strings: hex length insufficient");
        require(!(arg1 + (arg1 + 0x60)) > 0xffffffffffffffff);
        if (0 - (0x40 + (arg1))) {
            if (!0x40 + (arg1)) {
                require(0 - (0x40 + (arg1)));
                require(!0x40 + (arg1));
                require(0x01);
                var_a = var_a + 0x20;
                require(0x0a);
                require(!0 > 0xffffffffffffffff);
                require(!0);
                require(!0x40 + (arg1));
                require(!0 < 0x01);
                require(0x0a);
                require(!0x30 > (~((0x40 + (arg1)) % 0x0a)));
                require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff < var_a.length);
                require(0x0a);
                require(0 - (0x20 + (arg1)));
                require(!0x20 + (arg1));
                require(0x01);
                var_a = var_a + 0x20;
                require(0x0a);
                require(!0 > 0xffffffffffffffff);
                require(!0);
                require(!0x20 + (arg1));
                require(!0 < 0x01);
                require(0x0a);
                require(!0x30 > (~((0x20 + (arg1)) % 0x0a)));
                require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff < var_a.length);
                require(0x0a);
            }
        }
        require(bytes1(msg.sender) < 0x10, "Approval not recent enough");
        require(0x29 < var_a.length, "Approval not recent enough");
        require(0x29, "Approval not recent enough");
        require(!0, "Approval not recent enough");
    }
    
    /// @custom:selector    0x07b831e4
    /// @custom:signature   Unresolved_07b831e4(address arg0, uint256 arg1, uint256 arg2) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_07b831e4(address arg0, uint256 arg1, uint256 arg2) public payable returns (bool) {
        require(arg0 == (address(arg0)));
        require(!arg2 > 0xffffffffffffffff);
        require(!(arg2 > 0xffffffffffffffff), "ECDSA: invalid signature");
        require(!(((var_c + (uint248((0x20 + (arg2 + 0x1f)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (arg2 + 0x1f)) + 0x1f))) > 0xffffffffffffffff)), "ECDSA: invalid signature");
        uint256 var_c = var_c + (uint248((0x20 + (arg2 + 0x1f)) + 0x1f));
        var_e = msg.data[36:36];
        var_c = 0x5c + var_c;
        require(0x41 - var_c.length, "ECDSA: invalid signature");
        require(!(var_i > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0), "ECDSA: invalid signature");
        require(!(0x03 > 0x04), "ECDSA: invalid signature");
        require(0x03, "ECDSA: invalid signature");
        return !(!0 == (address(arg0)));
        require(!(0x03 > 0x04), "ECDSA: invalid signature");
        require(0x02, "ECDSA: invalid signature");
        require(!(0x03 > 0x04), "ECDSA: invalid signature length");
        require(0x01, "ECDSA: invalid signature length");
        require(!(0x03 > 0x04), "ECDSA: invalid signature 'v' value");
        require(0, "ECDSA: invalid signature 'v' value");
        require(!(0x03 > 0x04), "ECDSA: invalid signature 'v' value");
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, "ECDSA: invalid signature 'v' value");
        return !(!0 == (address(arg0)));
        require(0x1b == (bytes1(var_o)));
        require(0x1b == (bytes1(var_o)));
        var_c = var_c + 0x20;
        require(var_v);
        if (address(var_w)) {
        }
        require(0x40 - var_c.length);
        require(!0x1b > (~(var_i >> 0xff)));
        require(!(uint256(var_i)) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0);
        require(0x1b == (bytes1(0x1b + (var_i >> 0xff))));
        require(0x1c == (bytes1(0x1b + (var_i >> 0xff))));
        require(var_v);
        if (address(var_w)) {
        }
        if (0x1b == (0x1b + (var_i >> 0xff))) {
        }
    }
    
    /// @custom:selector    0x2b3cf787
    /// @custom:signature   Unresolved_2b3cf787(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2b3cf787(address arg0) public view returns (bool) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        var_c = 0x40 + var_c;
        return abi.encodePacked(!(!bytes1(storage_map_af[var_b] / 0x01)), address(storage_map_af[var_b] / 0x0100), address(storage_map_ag[var_b] / 0x01), address(storage_map_ah[var_b] / 0x01), address(storage_map_ai[var_b] / 0x01), storage_map_aj[var_b], storage_map_ak[var_b], storage_map_al[var_b], var_c.length, var_aq, var_ar, var_as, var_at, !(!var_au), var_c.length, var_aq, var_ar, var_as, var_at, var_c.length, var_aq);
    }
    
    /// @custom:selector    0x20dc27c2
    /// @custom:signature   Unresolved_20dc27c2(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_20dc27c2(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(arg0 == (uint32(arg0)));
        require(0x7965db0b00000000000000000000000000000000000000000000000000000000 == (uint32(arg0)));
        return !(!0x7965db0b00000000000000000000000000000000000000000000000000000000 == (uint32(arg0)));
        return !(!(uint32(arg0)) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x248a9ca3
    /// @custom:signature   Unresolved_248a9ca3(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_248a9ca3(uint256 arg0) public view returns (uint256) {
        uint256 var_a = arg0;
        return storage_map_o[var_a];
    }
    
    /// @custom:selector    0x7b798b4b
    /// @custom:signature   Unresolved_7b798b4b(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_7b798b4b(address arg0, uint256 arg1) public payable {
        require(arg0 == (address(arg0)));
        require(arg1 == arg1);
        var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]), "Strings: hex length insufficient");
        var_a = address(arg0);
        storage_map_a[var_a] = arg1 | (uint248(storage_map_a[var_a]));
        require(!(0x02 & (0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)), "Strings: hex length insufficient");
        require(!(0x02 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7), "Strings: hex length insufficient");
        require(!(0x2a > 0xffffffffffffffff), "Strings: hex length insufficient");
        uint256 var_e = var_e + 0x60;
        require(!0x2a, "Strings: hex length insufficient");
        require(!(0x02 & (0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)), "Strings: hex length insufficient");
        require(!(0x01 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7), "Strings: hex length insufficient");
        require(!(0x29 > 0x01), "Strings: hex length insufficient");
        require(!(address(msg.sender)), "Strings: hex length insufficient");
        require(bytes1(address(msg.sender)) < 0x10);
        require(0x29 < var_e.length);
        require(0x29);
    }
    
    /// @custom:selector    0xdd0b281e
    /// @custom:signature   Unresolved_dd0b281e(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dd0b281e(address arg0) public payable {
        require(arg0 == (address(arg0)));
        var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]), "Strings: hex length insufficient");
        var_a = address(storage_map_r[var_a]);
        storage_map_a[var_a] = block.timestamp;
        require(!(0x02 & (0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)), "Strings: hex length insufficient");
        require(!(0x02 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7), "Strings: hex length insufficient");
        require(!(0x2a > 0xffffffffffffffff), "Strings: hex length insufficient");
        uint256 var_e = var_e + 0x60;
        require(!0x2a, "Strings: hex length insufficient");
        require(!(0x02 & (0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)), "Strings: hex length insufficient");
        require(!(0x01 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7), "Strings: hex length insufficient");
        require(!(0x29 > 0x01), "Strings: hex length insufficient");
        require(!(address(msg.sender)), "Strings: hex length insufficient");
        require(bytes1(address(msg.sender)) < 0x10);
        require(0x29 < var_e.length);
        require(0x29);
    }
    
    /// @custom:selector    0xeb90dde8
    /// @custom:signature   Unresolved_eb90dde8(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_eb90dde8(address arg0) public payable {
        require(arg0 == (address(arg0)));
        var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]), "Strings: hex length insufficient");
        var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]), "Strings: hex length insufficient");
        var_a = address(arg0);
        require(bytes1(storage_map_a[var_a]), "Strings: hex length insufficient");
        var_a = address(arg0);
        storage_map_a[var_a] = 0x01 | (uint248(storage_map_a[var_a]));
        emit Event_2f878811(unresolved_e043b2b2, address(arg0), address(msg.sender));
        require(!(0x02 & (0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)), "Strings: hex length insufficient");
        require(!(0x02 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7), "Strings: hex length insufficient");
        require(!(0x2a > 0xffffffffffffffff), "Strings: hex length insufficient");
        uint256 var_e = var_e + 0x60;
        require(!0x2a, "Strings: hex length insufficient");
        require(!(0x02 & (0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)), "Strings: hex length insufficient");
        require(!(0x01 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7), "Strings: hex length insufficient");
        require(!(0x29 > 0x01), "Strings: hex length insufficient");
        require(!(address(msg.sender)), "Strings: hex length insufficient");
        require(bytes1(address(msg.sender)) < 0x10);
        require(0x29 < var_e.length);
        require(0x29);
    }
    
    /// @custom:selector    0x8ccc0f92
    /// @custom:signature   Unresolved_8ccc0f92(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8ccc0f92(address arg0) public view returns (bytes memory) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        if (!0 < storage_map_a[var_a]) {
            var_a = keccak256(var_a);
            if (!(storage_map_au[keccak256(var_a) + 0]) > 0x04) {
                var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                require(!0 < storage_map_a[var_a]);
                var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                require(!(bytes1(storage_map_au[keccak256(var_a) + 0])) > 0x04);
                require(!(bytes1(storage_map_au[keccak256(var_a) + 0])) > 0x04);
                var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                var_c = var_c + (0x20 + (((0x1f + (storage_map_av[keccak256(var_a) + 0] >> 0x01)) / 0x20) * 0x20));
                require(bytes1(storage_map_av[keccak256(var_a) + 0]));
                require(bytes1(storage_map_av[keccak256(var_a) + 0]) - ((storage_map_av[keccak256(var_a) + 0] >> 0x01) < 0x20));
                var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                require(bytes1(storage_map_av[keccak256(var_a) + 0]));
                require(bytes1(storage_map_av[keccak256(var_a) + 0]) - ((storage_map_av[keccak256(var_a) + 0] >> 0x01) < 0x20));
                var_a = (keccak256(var_a) + 0) + 0x09;
                require(!(storage_map_av[keccak256(var_a) + 0]) >> 0x01);
            }
            require(0x1f < (storage_map_av[keccak256(var_a) + 0] >> 0x01));
            require(var_aa < 0x05);
            require(!0 < (var_ac));
        }
        return abi.encodePacked(0x20, var_c.length);
    }
    
    /// @custom:selector    0x9141dab2
    /// @custom:signature   Unresolved_9141dab2() public view returns (bytes memory)
    function Unresolved_9141dab2() public view returns (bytes memory) {
        uint256 var_a = var_a + (0x20 + (0x20 * store_aw));
        if (!store_aw) {
            var_c = 0xa5;
            if ((0x20 + var_a) + (0x20 * store_aw) > (0x20 + (0x20 + var_a))) {
                return abi.encodePacked(0x20, var_a.length);
            }
        }
    }
    
    /// @custom:selector    0x65ba1061
    /// @custom:signature   Unresolved_65ba1061(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_65ba1061(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x5d77d8d0
    /// @custom:signature   Unresolved_5d77d8d0(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_5d77d8d0(address arg0) public view returns (bytes memory) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        address var_c = var_c + (0x20 + (0x20 * (storage_map_ay[var_a])));
        require(!storage_map_ay[var_a]);
        var_a = 0 + keccak256(var_a);
        require((0x20 + var_c) + (0x20 * (storage_map_ay[var_a])) > (0x20 + (0x20 + var_c)));
        return abi.encodePacked(0x20, var_c.length);
    }
    
    /// @custom:selector    0x2b0229a0
    /// @custom:signature   Unresolved_2b0229a0(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2b0229a0(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x4f6c171d
    /// @custom:signature   Unresolved_4f6c171d(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_4f6c171d(address arg0) public view returns (bool) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return !(!bytes1(storage_map_c[var_b]));
    }
    
    /// @custom:selector    0x05cdac20
    /// @custom:signature   Unresolved_05cdac20(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_05cdac20(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xfd7386e0
    /// @custom:signature   Unresolved_fd7386e0(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_fd7386e0(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x11ce080e
    /// @custom:signature   Unresolved_11ce080e(uint256 arg0, address arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_11ce080e(uint256 arg0, address arg1) public view {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_c = var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f));
        require(!((0x04 + arg0) + 0x20) < (0x20 + ((0x04 + arg0) + (arg0 << 0x05))));
        require((arg0 + 0x20) == (address(arg0 + 0x20)));
        var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]));
        require(var_c.length);
        var_a = address(var_f);
        require(storage_map_a[var_a]);
        require(0x01);
        require(!(0x02 & (0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)), "Strings: hex length insufficient");
        require(!(0x02 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7), "Strings: hex length insufficient");
        require(!(0x2a > 0xffffffffffffffff), "Strings: hex length insufficient");
        var_c = var_c + 0x60;
        require(!0x2a, "Strings: hex length insufficient");
        require(!(0x02 & (0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)), "Strings: hex length insufficient");
        require(!(0x01 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7), "Strings: hex length insufficient");
        require(!(0x29 > 0x01), "Strings: hex length insufficient");
        require(!(address(msg.sender)), "Strings: hex length insufficient");
        require(bytes1(address(msg.sender)) < 0x10);
        require(0x29 < var_c.length);
        require(0x29);
    }
    
    /// @custom:selector    0x6c9e8a0a
    /// @custom:signature   Unresolved_6c9e8a0a(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6c9e8a0a(uint256 arg0, address arg1) public payable {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_c = var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f));
        require(!((0x04 + arg0) + 0x20) < (0x20 + ((0x04 + arg0) + (arg0 << 0x05))));
        require((arg0 + 0x20) == (address(arg0 + 0x20)));
        var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]));
        require(var_c.length);
        var_a = address(var_f);
        require(!storage_map_a[var_a]);
        require(!storage_map_a[var_a] < 0x01);
        require(!store_aw < 0x01);
        require((store_aw - 0x01) == (storage_map_a[var_a] - 0x01));
        require((store_aw - 0x01) < store_aw);
        var_a = 0xa5;
        require((storage_map_a[var_a] - 0x01) < store_aw);
        var_a = 0xa5;
        storage_map_az[storage_map_a[var_a] - 0x01] = storage_map_ba[var_a];
        var_a = storage_map_ba[var_a];
        storage_map_a[var_a] = storage_map_a[var_a];
        require(store_aw);
        var_a = 0xa5;
        storage_map_ba[var_a] = 0;
        store_aw = store_aw - 0x01;
        var_a = address(var_f);
        storage_map_a[var_a] = 0;
        require(0x01);
        require(!(0x02 & (0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)), "Strings: hex length insufficient");
        require(!(0x02 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7), "Strings: hex length insufficient");
        require(!(0x2a > 0xffffffffffffffff), "Strings: hex length insufficient");
        var_c = var_c + 0x60;
        require(!0x2a, "Strings: hex length insufficient");
        require(!(0x02 & (0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)), "Strings: hex length insufficient");
        require(!(0x01 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7), "Strings: hex length insufficient");
        require(!(0x29 > 0x01), "Strings: hex length insufficient");
        require(!(address(msg.sender)), "Strings: hex length insufficient");
        require(bytes1(address(msg.sender)) < 0x10);
        require(0x29 < var_c.length);
        require(0x29);
    }
    
    /// @custom:selector    0xa7b1af59
    /// @custom:signature   Unresolved_a7b1af59(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a7b1af59(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xfd159245
    /// @custom:signature   Unresolved_fd159245(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_fd159245(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xaa6ca808
    /// @custom:signature   Unresolved_aa6ca808() public view returns (bytes memory)
    function Unresolved_aa6ca808() public view returns (bytes memory) {
        uint256 var_a = var_a + (0x20 + (0x20 * store_bb));
        if (!store_bb) {
            var_c = 0xa3;
            if ((0x20 + var_a) + (0x20 * store_bb) > (0x20 + (0x20 + var_a))) {
                return abi.encodePacked(0x20, var_a.length);
            }
        }
    }
    
    /// @custom:selector    0xa6ddce13
    /// @custom:signature   Unresolved_a6ddce13(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a6ddce13(address arg0, uint256 arg1) public payable {
        require(arg0 == (address(arg0)));
        require(arg1 == arg1);
        var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]), "Strings: hex length insufficient");
        var_a = address(arg0);
        storage_map_a[var_a] = arg1 | (uint248(storage_map_a[var_a]));
        require(!(0x02 & (0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)), "Strings: hex length insufficient");
        require(!(0x02 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7), "Strings: hex length insufficient");
        require(!(0x2a > 0xffffffffffffffff), "Strings: hex length insufficient");
        uint256 var_e = var_e + 0x60;
        require(!0x2a, "Strings: hex length insufficient");
        require(!(0x02 & (0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)), "Strings: hex length insufficient");
        require(!(0x01 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7), "Strings: hex length insufficient");
        require(!(0x29 > 0x01), "Strings: hex length insufficient");
        require(!(address(msg.sender)), "Strings: hex length insufficient");
        require(bytes1(address(msg.sender)) < 0x10);
        require(0x29 < var_e.length);
        require(0x29);
    }
    
    /// @custom:selector    0x2f2ff15d
    /// @custom:signature   Unresolved_2f2ff15d(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f2ff15d(uint256 arg0, address arg1) public payable {
        require(arg1 == (address(arg1)));
        var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]), "Strings: hex length insufficient");
        var_a = address(arg1);
        require(bytes1(storage_map_a[var_a]), "Strings: hex length insufficient");
        var_a = address(arg1);
        storage_map_a[var_a] = 0x01 | (uint248(storage_map_a[var_a]));
        emit Event_2f878811(arg0, address(arg1), address(msg.sender));
        require(!(0x02 & (0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)), "Strings: hex length insufficient");
        require(!(0x02 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7), "Strings: hex length insufficient");
        require(!(0x2a > 0xffffffffffffffff), "Strings: hex length insufficient");
        uint256 var_e = var_e + 0x60;
        require(!0x2a, "Strings: hex length insufficient");
        require(!(0x02 & (0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)), "Strings: hex length insufficient");
        require(!(0x01 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7), "Strings: hex length insufficient");
        require(!(0x29 > 0x01), "Strings: hex length insufficient");
        require(!(address(msg.sender)), "Strings: hex length insufficient");
        require(bytes1(address(msg.sender)) < 0x10);
        require(0x29 < var_e.length);
        require(0x29);
    }
    
    /// @custom:selector    0x91d14854
    /// @custom:signature   Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool) {
        require(arg1 == (address(arg1)));
        var_a = address(arg1);
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0xe674a0bd
    /// @custom:signature   Unresolved_e674a0bd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e674a0bd(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x89d186d6
    /// @custom:signature   Unresolved_89d186d6(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_89d186d6(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xfd9b01f9
    /// @custom:signature   Unresolved_fd9b01f9(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_fd9b01f9(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xd1502f88
    /// @custom:signature   Unresolved_d1502f88(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d1502f88(address arg0) public payable {
        require(arg0 == (address(arg0)));
        var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]), "Strings: hex length insufficient");
        var_a = address(arg0);
        storage_map_bc[var_a] = 0;
        require(!(0x02 & (0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)), "Strings: hex length insufficient");
        require(!(0x02 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7), "Strings: hex length insufficient");
        require(!(0x2a > 0xffffffffffffffff), "Strings: hex length insufficient");
        uint256 var_e = var_e + 0x60;
        require(!0x2a, "Strings: hex length insufficient");
        require(!(0x02 & (0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)), "Strings: hex length insufficient");
        require(!(0x01 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7), "Strings: hex length insufficient");
        require(!(0x29 > 0x01), "Strings: hex length insufficient");
        require(!(address(msg.sender)), "Strings: hex length insufficient");
        require(bytes1(address(msg.sender)) < 0x10);
        require(0x29 < var_e.length);
        require(0x29);
    }
    
    /// @custom:selector    0x0dfbe128
    /// @custom:signature   Unresolved_0dfbe128(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_0dfbe128(address arg0, uint256 arg1) public payable {
        require(arg0 == (address(arg0)));
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (arg1 << 0x05)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (arg1 << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        require(!((0x04 + arg1) + 0x20) < (0x20 + ((0x04 + arg1) + (arg1 << 0x05))));
        require((arg1 + 0x20) == (address(arg1 + 0x20)));
        var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]), "Strings: hex length insufficient");
        var_a = address(var_f);
        require(!storage_map_a[var_a], "Strings: hex length insufficient");
        require(!(storage_map_a[var_a] < 0x01), "Strings: hex length insufficient");
        require(!(storage_map_a[var_a] < 0x01), "Strings: hex length insufficient");
        require((storage_map_a[var_a] - 0x01) == (storage_map_a[var_a] - 0x01), "Strings: hex length insufficient");
        require((storage_map_a[var_a] - 0x01) < (storage_map_ay[var_a]), "Strings: hex length insufficient");
        var_a = 0 + keccak256(var_a);
        require((storage_map_a[var_a] - 0x01) < (storage_map_ay[var_a]), "Strings: hex length insufficient");
        var_a = 0 + keccak256(var_a);
        storage_map_az[storage_map_a[var_a] - 0x01] = storage_map_bd[var_a];
        var_a = storage_map_be[var_a];
        storage_map_a[var_a] = storage_map_a[var_a];
        require(storage_map_a[var_a], "Strings: hex length insufficient");
        var_a = keccak256(var_a);
        storage_map_be[var_a] = 0;
        storage_map_a[var_a] = storage_map_a[var_a] - 0x01;
        var_a = address(var_f);
        storage_map_a[var_a] = 0;
        require(0x01, "Strings: hex length insufficient");
        require(!(0x02 & (0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)), "Strings: hex length insufficient");
        require(!(0x02 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7), "Strings: hex length insufficient");
        require(!(0x2a > 0xffffffffffffffff), "Strings: hex length insufficient");
        var_c = var_c + 0x60;
        require(!0x2a, "Strings: hex length insufficient");
        require(!(0x02 & (0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)), "Strings: hex length insufficient");
        require(!(0x01 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7), "Strings: hex length insufficient");
        require(!(0x29 > 0x01), "Strings: hex length insufficient");
        require(!(address(msg.sender)), "Strings: hex length insufficient");
        require(bytes1(address(msg.sender)) < 0x10);
        require(0x29 < var_c.length);
        require(0x29);
    }
    
    /// @custom:selector    0x36568abe
    /// @custom:signature   Unresolved_36568abe(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_36568abe(uint256 arg0, address arg1) public payable {
        require(arg1 == (address(arg1)));
        require(msg.sender == (address(arg1)), "AccessControl: can only renounce roles for self");
        var_f = address(arg1);
        require(!bytes1(storage_map_bf[var_f]));
        var_f = address(arg1);
        storage_map_bf[var_f] = uint248(storage_map_bf[var_f]);
        emit Event_f6391f5c(arg0, address(arg1), msg.sender);
    }
    
    /// @custom:selector    0x51208fb3
    /// @custom:signature   Unresolved_51208fb3(address arg0, uint256 arg1) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_51208fb3(address arg0, uint256 arg1) public pure returns (uint256) {
        require(arg0 == (address(arg0)));
        uint256 var_c = 0x40 + var_c;
        return keccak256(var_e);
    }
    
    /// @custom:selector    0xa9ece1b7
    /// @custom:signature   Unresolved_a9ece1b7(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a9ece1b7(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
}