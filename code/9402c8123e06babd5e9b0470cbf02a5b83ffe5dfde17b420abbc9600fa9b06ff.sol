// heimdall 0.9.2 (decompile), runtime code of 0x51dabc47e4f17f24b4d3504471c901deb5c45226, read at block 26,660,000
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
    uint256 public constant unresolved_c49f91d3 = 63076024560530113402979550242307453568063438748328787417531900361828837441551;
    
    mapping(bytes32 => bytes32) storage_map_u;
    mapping(bytes32 => bytes32) storage_map_ah;
    mapping(bytes32 => bytes32) storage_map_p;
    mapping(bytes32 => bytes32) storage_map_am;
    uint256 public unresolved_61bc221a;
    mapping(bytes32 => bytes32) storage_map_z;
    mapping(bytes32 => bytes32) storage_map_s;
    mapping(bytes32 => bytes32) storage_map_w;
    uint256 public unresolved_b4d37ac6;
    mapping(bytes32 => bytes32) storage_map_ac;
    mapping(bytes32 => bytes32) storage_map_aj;
    mapping(bytes32 => bytes32) storage_map_ao;
    mapping(bytes32 => bytes32) storage_map_ap;
    mapping(bytes32 => bytes32) storage_map_m;
    mapping(bytes32 => bytes32) storage_map_e;
    uint256 public unresolved_cc7ab483;
    mapping(bytes32 => bytes32) storage_map_t;
    mapping(bytes32 => bytes32) storage_map_q;
    mapping(bytes32 => bytes32) storage_map_y;
    mapping(bytes32 => bytes32) storage_map_x;
    mapping(bytes32 => bytes32) storage_map_ae;
    mapping(bytes32 => bytes32) storage_map_ak;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_v;
    mapping(bytes32 => bytes32) storage_map_k;
    mapping(bytes32 => bytes32) storage_map_an;
    mapping(bytes32 => bytes32) storage_map_l;
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_i;
    address public unresolved_085d4883;
    mapping(bytes32 => bytes32) storage_map_r;
    mapping(bytes32 => bytes32) storage_map_af;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    mapping(bytes32 => bytes32) storage_map_al;
    mapping(bytes32 => bytes32) storage_map_ag;
    mapping(bytes32 => bytes32) storage_map_g;
    uint256 public unresolved_0df63210;
    mapping(bytes32 => bytes32) storage_map_b;
    mapping(bytes32 => bytes32) storage_map_o;
    mapping(bytes32 => bytes32) storage_map_aq;
    mapping(bytes32 => bytes32) storage_map_ai;
    mapping(bytes32 => bytes32) storage_map_ad;
    
    event Event_988254b1();
    event Event_5e9f417f();
    event Event_b0ee7729();
    event Event_a4c53702();
    event Event_1b38d09a();
    event Event_5aebee95();
    event Event_ef003f5d();
    
    /// @custom:selector    0x61d82afe
    /// @custom:signature   Unresolved_61d82afe(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_61d82afe(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public {
        require(!arg3 > 0x0100000000);
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg3)) / 0x20) * 0x20));
        var_c = msg.data[36:36];
        require(!(block.number > arg2), "only user can trigger");
        uint256 var_e = arg0;
        require(!(!(bytes1(storage_map_b[var_e] / 0x01)) == 0x01), "only user can trigger");
        var_e = arg0;
        var_f = 0x04;
        require(!(!(bytes1(storage_map_b[var_e] / 0x01)) == 0x01), "only user can trigger");
        require(!(!(address(msg.sender)) == (address(storage_map_b[var_e] / 0x0100))), "only user can trigger");
        var_a = 0x20 + (0x20 + (0x20 + (0x14 + (0x20 + var_a))));
        require(var_a.length == 0x41);
        require(!(bytes1(var_n)) < 0x1b);
        require(bytes1(var_n) == 0x1b);
        require(bytes1(var_n) == 0x1b);
        uint256 var_o = 0;
        var_a = 0x20 + var_a;
        address var_v = ecrecover(keccak256(var_c), bytes1(var_n), var_s, var_u);
        require(var_f);
        require(!(!(address(var_v)) == (address(unresolved_085d4883 / 0x01))), "invalid provider signature");
        var_y = 0x696e76616c69642070726f7669646572207369676e6174757265000000000000;
        require(storage_map_d[var_e] > arg1);
        require(storage_map_d[var_e] > (storage_map_d[var_e] - arg1));
        require(!(storage_map_d[var_e] - arg1) > 0);
        var_e = address(storage_map_e[var_e] / 0x01);
        storage_map_f[var_e] = storage_map_f[var_e] + (storage_map_d[var_e] - arg1);
        require(!(address(storage_map_e[var_e] / 0x01)) == 0);
        var_w = address(unresolved_085d4883 / 0x01);
        uint256 var_x = (storage_map_d[var_e]) - arg1;
        require(address(storage_map_e[var_e] / 0x01).code.length);
        (bool success, bytes memory ret0) = address(storage_map_e[var_e] / 0x01).{ value: var_o ether }Unresolved_a9059cbb(var_w, var_x, var_y); // call
        require(!(storage_map_d[var_e] - (storage_map_d[var_e] - arg1)) > 0);
        require(!(address(storage_map_e[var_e] / 0x01)) == 0);
        (bool success, bytes memory ret0) = address(storage_map_b[var_e] / 0x0100).transfer(storage_map_d[var_e] - (storage_map_d[var_e] - arg1));
        var_e = address(storage_map_e[var_e] / 0x01);
        storage_map_f[var_e] = 0;
        var_e = arg0;
        storage_map_g[var_e] = uint248(storage_map_g[var_e]);
        storage_map_g[var_e] = uint96(storage_map_g[var_e]);
        storage_map_g[var_e] = uint248(storage_map_g[var_e]);
        storage_map_h[var_e] = 0;
        storage_map_i[var_e] = uint96(storage_map_i[var_e]);
        storage_map_j[var_e] = 0;
        storage_map_k[var_e] = 0;
        storage_map_l[var_e] = 0;
        emit Event_5e9f417f(address(storage_map_b[var_e] / 0x0100), arg0, address(storage_map_e[var_e] / 0x01), arg1, (storage_map_d[var_e]) - arg1, arg2);
        var_e = address(storage_map_e[var_e] / 0x01);
        storage_map_f[var_e] = 0;
        var_e = arg0;
        var_f = 0x04;
        storage_map_g[var_e] = uint248(storage_map_g[var_e]);
        storage_map_g[var_e] = uint96(storage_map_g[var_e]);
        storage_map_g[var_e] = uint248(storage_map_g[var_e]);
        storage_map_h[var_e] = 0;
        storage_map_i[var_e] = uint96(storage_map_i[var_e]);
        storage_map_j[var_e] = 0;
        storage_map_k[var_e] = 0;
        storage_map_l[var_e] = 0;
        emit Event_5e9f417f(address(storage_map_b[var_e] / 0x0100), arg0, address(storage_map_e[var_e] / 0x01), arg1, (storage_map_d[var_e]) - arg1, arg2);
        (bool success, bytes memory ret0) = address(unresolved_085d4883 / 0x01).transfer(storage_map_d[var_e] - arg1);
        require(bytes1(var_n + 0x1b) == 0x1b);
        require(bytes1(var_n + 0x1b) == 0x1b);
        var_a = 0x20 + var_a;
        require(var_f);
    }
    
    /// @custom:selector    0x46b445ed
    /// @custom:signature   Unresolved_46b445ed(address arg0, address arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_46b445ed(address arg0, address arg1) public view returns (uint256) {
        address var_b = address(arg0);
        var_b = address(arg1);
        return storage_map_m[var_b];
    }
    
    /// @custom:selector    0x57a4bfed
    /// @custom:signature   Unresolved_57a4bfed(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_57a4bfed(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public {
        require(!arg4 > 0x0100000000);
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg4)) / 0x20) * 0x20));
        var_c = msg.data[36:36];
        uint256 var_e = arg0;
        require(!(!(bytes1(storage_map_b[var_e] / 0x01)) == 0x02), "only provider can trigger");
        require(!(!(address(msg.sender)) == (address(unresolved_085d4883 / 0x01))), "only provider can trigger");
        var_e = arg0;
        var_f = 0x04;
        require(!(storage_map_o[var_e]) == arg1);
        require(storage_map_o[var_e] == arg1);
        var_a = 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a)))));
        var_a = 0x20 + (0x20 + (0x02 + (0x20 + var_a)));
        var_a = 0x20 + (0x1c + (0x20 + var_a));
        require(var_a.length == 0x41);
        require(!(bytes1(var_w)) < 0x1b);
        require(bytes1(var_w) == 0x1b);
        require(bytes1(var_w) == 0x1b);
        var_a = 0x20 + var_a;
        address var_ae = ecrecover(keccak256(var_c), bytes1(var_w), var_ab, var_ad);
        require(var_f);
        require(!(address(var_ae)) == (address(storage_map_b[var_e] / 0x0100)));
        require(!(address(var_ae)) == (address(unresolved_085d4883 / 0x01)));
        require(var_a.length == 0x41);
        require(!(bytes1(var_w)) < 0x1b);
        require(bytes1(var_w) == 0x1b);
        require(bytes1(var_w) == 0x1b);
        uint256 var_y = 0;
        var_a = 0x20 + var_a;
        address var_ae = ecrecover(keccak256(var_c), bytes1(var_w), var_ab, var_ad);
        require(var_f);
        require(!(address(var_ae) == (address(storage_map_b[var_e] / 0x0100))), "commit block expired");
        require(!(address(var_ae) == (address(unresolved_085d4883 / 0x01))), "commit block expired");
        require(!(0 == 0x01), "commit block expired");
        storage_map_o[var_e] = arg1;
        storage_map_p[var_e] = arg2;
        var_e = arg0;
        require(!(!(bytes1(storage_map_b[var_e] / 0x01)) == 0x02), "commit block expired");
        var_e = arg0;
        require(!(!(address(msg.sender)) == (address(unresolved_085d4883 / 0x01))), "commit block expired");
        require(!(!block.number > (storage_map_q[var_e])), "commit block expired");
        uint256 var_ai = 0x636f6d6d697420626c6f636b2065787069726564000000000000000000000000;
        require(storage_map_d[var_e] > (storage_map_o[var_e]));
        require(storage_map_d[var_e] > (storage_map_d[var_e] - (storage_map_o[var_e])));
        var_e = address(storage_map_e[var_e] / 0x01);
        storage_map_f[var_e] = storage_map_f[var_e] + (storage_map_d[var_e] - (storage_map_d[var_e] - (storage_map_o[var_e])));
        require(!(storage_map_d[var_e] - (storage_map_o[var_e])) > 0);
        require(!(address(storage_map_e[var_e] / 0x01)) == 0);
        var_ag = address(storage_map_b[var_e] / 0x0100);
        var_ah = (storage_map_d[var_e]) - (storage_map_o[var_e]);
        require(address(storage_map_e[var_e] / 0x01).code.length);
        (bool success, bytes memory ret0) = address(storage_map_e[var_e] / 0x01).{ value: var_y ether }Unresolved_a9059cbb(var_ag, var_ah, var_ai); // call
        require(!(storage_map_d[var_e] - (storage_map_d[var_e] - (storage_map_o[var_e]))) > 0);
        require(!(address(storage_map_e[var_e] / 0x01)) == 0);
        (bool success, bytes memory ret0) = address(unresolved_085d4883 / 0x01).transfer(storage_map_d[var_e] - (storage_map_d[var_e] - (storage_map_o[var_e])));
        var_e = address(storage_map_e[var_e] / 0x01);
        storage_map_f[var_e] = 0;
        var_e = arg0;
        storage_map_g[var_e] = uint248(storage_map_g[var_e]);
        storage_map_g[var_e] = uint96(storage_map_g[var_e]);
        storage_map_g[var_e] = uint248(storage_map_g[var_e]);
        storage_map_h[var_e] = 0;
        storage_map_i[var_e] = uint96(storage_map_i[var_e]);
        storage_map_j[var_e] = 0;
        storage_map_k[var_e] = 0;
        storage_map_l[var_e] = 0;
        emit Event_5aebee95(arg0, arg1, arg2, (storage_map_d[var_e]) - (storage_map_o[var_e]), (storage_map_d[var_e]) - (storage_map_d[var_e] - (storage_map_o[var_e])));
        var_e = address(storage_map_e[var_e] / 0x01);
        storage_map_f[var_e] = 0;
        var_e = arg0;
        var_f = 0x04;
        storage_map_g[var_e] = uint248(storage_map_g[var_e]);
        storage_map_g[var_e] = uint96(storage_map_g[var_e]);
        storage_map_g[var_e] = uint248(storage_map_g[var_e]);
        storage_map_h[var_e] = 0;
        storage_map_i[var_e] = uint96(storage_map_i[var_e]);
        storage_map_j[var_e] = 0;
        storage_map_k[var_e] = 0;
        storage_map_l[var_e] = 0;
        emit Event_5aebee95(arg0, arg1, arg2, (storage_map_d[var_e]) - (storage_map_o[var_e]), (storage_map_d[var_e]) - (storage_map_d[var_e] - (storage_map_o[var_e])));
        (bool success, bytes memory ret0) = address(storage_map_b[var_e] / 0x0100).transfer(storage_map_d[var_e] - (storage_map_o[var_e]));
        if (!0x01 == 0x01) {
        }
        require(bytes1(var_w + 0x1b) == 0x1b);
        require(bytes1(var_w + 0x1b) == 0x1b);
        var_a = 0x20 + var_a;
        require(var_f);
    }
    
    /// @custom:selector    0x75af2375
    /// @custom:signature   Unresolved_75af2375(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_75af2375(uint256 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return abi.encodePacked(bytes1(storage_map_r[var_b] / 0x01), address(storage_map_r[var_b] / 0x0100), !(!bytes1(storage_map_r[var_b] / 0x01000000000000000000000000000000000000000000)), storage_map_s[var_b], address(storage_map_t[var_b] / 0x01), storage_map_u[var_b], storage_map_v[var_b], storage_map_w[var_b]);
    }
    
    /// @custom:selector    0x43c8af04
    /// @custom:signature   Unresolved_43c8af04(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_43c8af04(uint256 arg0, uint256 arg1) public payable {
        uint256 var_a = arg0;
        require(bytes1(storage_map_x[var_a] / 0x01) == 0x01);
        var_a = arg0;
        require(!(address(storage_map_y[var_a] / 0x01)) == 0);
        require((arg1 - (storage_map_z[var_a])) > 0);
        address var_d = address(msg.sender);
        require(address(storage_map_y[var_a] / 0x01).code.length);
        (bool success, bytes memory ret0) = address(storage_map_y[var_a] / 0x01).{ value: 0 ether }Unresolved_23b872dd(var_d); // call
        storage_map_z[var_a] = arg1;
        emit Event_a4c53702(arg0, arg1 - (storage_map_z[var_a]), storage_map_z[var_a]);
        require(!(!msg.value > 0), "invalid deposit");
        storage_map_z[var_a] = (storage_map_z[var_a]) + msg.value;
        emit Event_a4c53702(arg0, msg.value, storage_map_z[var_a]);
    }
    
    /// @custom:selector    0x908c1c06
    /// @custom:signature   Unresolved_908c1c06(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_908c1c06(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public {
        require(!arg4 > 0x0100000000);
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg4)) / 0x20) * 0x20));
        var_c = msg.data[36:36];
        uint256 var_e = arg0;
        require(!(!(bytes1(storage_map_b[var_e] / 0x01)) == 0x01), "only provider can trigger");
        require(!arg5, "only provider can trigger");
        require(!(arg1 > 0), "only provider can trigger");
        require(!(!arg2 > 0), "only provider can trigger");
        require(!(!(address(msg.sender)) == (address(unresolved_085d4883 / 0x01))), "only provider can trigger");
        var_e = arg0;
        var_f = 0x04;
        storage_map_b[var_e] = 0 | (uint248(storage_map_b[var_e]));
        require(arg1 > 0);
        require(!arg1 > 0);
        var_a = 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a)))));
        var_a = 0x20 + (0x20 + (0x02 + (0x20 + var_a)));
        var_a = 0x20 + (0x1c + (0x20 + var_a));
        require(var_a.length == 0x41);
        require(!(bytes1(var_w)) < 0x1b);
        require(bytes1(var_w) == 0x1b);
        require(bytes1(var_w) == 0x1b);
        var_a = 0x20 + var_a;
        address var_ae = ecrecover(keccak256(var_c), bytes1(var_w), var_ab, var_ad);
        require(var_f);
        require(!(address(var_ae)) == (address(storage_map_b[var_e] / 0x0100)));
        require(!(address(var_ae)) == (address(unresolved_085d4883 / 0x01)));
        require(var_a.length == 0x41);
        require(!(bytes1(var_w)) < 0x1b);
        require(bytes1(var_w) == 0x1b);
        require(bytes1(var_w) == 0x1b);
        uint256 var_y = 0;
        var_a = 0x20 + var_a;
        address var_ae = ecrecover(keccak256(var_c), bytes1(var_w), var_ab, var_ad);
        require(var_f);
        require(!(address(var_ae)) == (address(storage_map_b[var_e] / 0x0100)));
        require(!(address(var_ae)) == (address(unresolved_085d4883 / 0x01)));
        require(!0 == 0x01);
        require(!arg2 > 0);
        storage_map_o[var_e] = arg1;
        storage_map_p[var_e] = arg2;
        require(storage_map_d[var_e] > arg1);
        require(storage_map_d[var_e] > (storage_map_d[var_e] - arg1));
        var_e = address(storage_map_e[var_e] / 0x01);
        storage_map_f[var_e] = storage_map_f[var_e] + (storage_map_d[var_e] - (storage_map_d[var_e] - arg1));
        require(!(storage_map_d[var_e] - (storage_map_d[var_e] - arg1)) > 0);
        require(!(address(storage_map_e[var_e] / 0x01)) == 0);
        uint256 var_ag = address(unresolved_085d4883 / 0x01);
        uint256 var_ah = (storage_map_d[var_e]) - (storage_map_d[var_e] - arg1);
        require(address(storage_map_e[var_e] / 0x01).code.length);
        (bool success, bytes memory ret0) = address(storage_map_e[var_e] / 0x01).{ value: var_y ether }Unresolved_a9059cbb(var_ag, var_ah, var_ai); // call
        var_e = address(storage_map_e[var_e] / 0x01);
        storage_map_f[var_e] = 0;
        require(!arg5, "invalid settleWindow");
        require(!(!(storage_map_q[var_e]) > unresolved_0df63210a), "invalid settleWindow");
        require(!(storage_map_q[var_e] > unresolved_0df63210a), "invalid settleWindow");
        require(!(!(address(msg.sender)) == (address(unresolved_085d4883 / 0x01))), "msg.sender should be provider");
        var_e = address(storage_map_e[var_e] / 0x01);
        require(!(!storage_map_f[var_e] == 0), "channel already exist");
        unresolved_0df63210b = unresolved_0df63210b + 0x01;
        var_e = address(storage_map_e[var_e] / 0x01);
        storage_map_f[var_e] = unresolved_0df63210b;
        require(!(address(storage_map_b[var_e] / 0x0100) == 0), "channel does not exist");
        var_e = address(storage_map_e[var_e] / 0x01);
        require(!(storage_map_f[var_e] == 0), "channel does not exist");
        var_a = 0x20 + (0x14 + (0x14 + (0x20 + var_a)));
        var_e = keccak256(var_c);
        storage_map_b[var_e] = 0x01 | (uint248(storage_map_b[var_e]));
        storage_map_b[var_e] = (address(storage_map_b[var_e] / 0x0100) * 0x0100) | (uint96(storage_map_b[var_e]));
        storage_map_e[var_e] = (address(storage_map_e[var_e] / 0x01) * 0x01) | (uint96(storage_map_e[var_e]));
        storage_map_q[var_e] = storage_map_q[var_e];
        storage_map_d[var_e] = (storage_map_d[var_e]) - arg1;
        emit Event_ef003f5d(arg0, arg1, arg2, arg5, storage_map_q[var_e], (storage_map_d[var_e]) - arg1, keccak256(var_c));
        var_e = arg0;
        storage_map_g[var_e] = uint248(storage_map_g[var_e]);
        storage_map_g[var_e] = uint96(storage_map_g[var_e]);
        storage_map_g[var_e] = uint248(storage_map_g[var_e]);
        storage_map_h[var_e] = 0;
        storage_map_i[var_e] = uint96(storage_map_i[var_e]);
        storage_map_j[var_e] = 0;
        storage_map_k[var_e] = 0;
        storage_map_l[var_e] = 0;
        require(!(storage_map_d[var_e] - arg1) > 0);
        require(!(address(storage_map_e[var_e] / 0x01)) == 0);
        (bool success, bytes memory ret0) = address(storage_map_b[var_e] / 0x0100).transfer(storage_map_d[var_e] - arg1);
        emit Event_ef003f5d(arg0, arg1, arg2, arg5, storage_map_q[var_e], (storage_map_d[var_e]) - arg1, 0x3078300000000000000000000000000000000000000000000000000000000000);
        var_e = arg0;
        storage_map_g[var_e] = uint248(storage_map_g[var_e]);
        storage_map_g[var_e] = uint96(storage_map_g[var_e]);
        storage_map_g[var_e] = uint248(storage_map_g[var_e]);
        storage_map_h[var_e] = 0;
        storage_map_i[var_e] = uint96(storage_map_i[var_e]);
        storage_map_j[var_e] = 0;
        storage_map_k[var_e] = 0;
        storage_map_l[var_e] = 0;
        emit Event_ef003f5d(arg0, arg1, arg2, arg5, storage_map_q[var_e], (storage_map_d[var_e]) - arg1, 0x3078300000000000000000000000000000000000000000000000000000000000);
        var_e = arg0;
        var_f = 0x04;
        storage_map_g[var_e] = uint248(storage_map_g[var_e]);
        storage_map_g[var_e] = uint96(storage_map_g[var_e]);
        storage_map_g[var_e] = uint248(storage_map_g[var_e]);
        storage_map_h[var_e] = 0;
        storage_map_i[var_e] = uint96(storage_map_i[var_e]);
        storage_map_j[var_e] = 0;
        storage_map_k[var_e] = 0;
        storage_map_l[var_e] = 0;
        (bool success, bytes memory ret0) = address(msg.sender).transfer(storage_map_d[var_e] - (storage_map_d[var_e] - arg1));
        require(!(0x01 == 0x01), "invalid user signature");
        if (!arg2 > 0) {
        }
        require(bytes1(var_w + 0x1b) == 0x1b);
        require(bytes1(var_w + 0x1b) == 0x1b);
        var_a = 0x20 + var_a;
        require(var_f);
    }
    
    /// @custom:selector    0x5a95b4da
    /// @custom:signature   Unresolved_5a95b4da(uint256 arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_5a95b4da(uint256 arg0, uint256 arg1, uint256 arg2) public {
        uint256 var_a = arg0;
        require(!(!(bytes1(storage_map_x[var_a] / 0x01)) == 0x01), "only user can trigger");
        var_a = arg0;
        require(!(!(address(msg.sender)) == (address(storage_map_x[var_a] / 0x0100))), "only user can trigger");
        storage_map_x[var_a] = 0x02 | (uint248(storage_map_x[var_a]));
        storage_map_ac[var_a] = (storage_map_ac[var_a]) + block.number;
        storage_map_x[var_a] = (0x01 * 0x01000000000000000000000000000000000000000000) | (uint248(storage_map_x[var_a]));
        storage_map_ad[var_a] = arg1;
        storage_map_ae[var_a] = arg2;
        emit Event_988254b1(arg0, arg1, arg2);
    }
    
    /// @custom:selector    0xe2c924ad
    /// @custom:signature   Unresolved_e2c924ad(address arg0, address arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e2c924ad(address arg0, address arg1) public view returns (uint256) {
        require(!(address(arg0) == 0), "channel does not exist");
        var_a = address(arg1);
        require(!(storage_map_af[var_a] == 0), "channel does not exist");
        uint256 var_g = 0x20 + (0x14 + (0x14 + (0x20 + var_g)));
        return keccak256(var_i);
    }
    
    /// @custom:selector    0xfd3d3199
    /// @custom:signature   Unresolved_fd3d3199(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_fd3d3199(uint256 arg0) public {
        uint256 var_a = arg0;
        require(!(!(bytes1(storage_map_x[var_a] / 0x01)) == 0x02), "commit block expired");
        var_a = arg0;
        require(!(!(address(msg.sender)) == (address(unresolved_085d4883 / 0x01))), "commit block expired");
        require(!(!block.number > (storage_map_ac[var_a])), "commit block expired");
        require(storage_map_z[var_a] > (storage_map_ad[var_a]));
        require(storage_map_z[var_a] > (storage_map_z[var_a] - (storage_map_ad[var_a])));
        var_a = address(storage_map_y[var_a] / 0x01);
        storage_map_af[var_a] = storage_map_af[var_a] + (storage_map_z[var_a] - (storage_map_z[var_a] - (storage_map_ad[var_a])));
        require(!(storage_map_z[var_a] - (storage_map_ad[var_a])) > 0);
        require(!(address(storage_map_y[var_a] / 0x01)) == 0);
        var_d = address(storage_map_x[var_a] / 0x0100);
        require(address(storage_map_y[var_a] / 0x01).code.length);
        (bool success, bytes memory ret0) = address(storage_map_y[var_a] / 0x01).{ value: 0 ether }Unresolved_a9059cbb(var_d); // call
        require(!(storage_map_z[var_a] - (storage_map_z[var_a] - (storage_map_ad[var_a]))) > 0);
        require(!(address(storage_map_y[var_a] / 0x01)) == 0);
        (bool success, bytes memory ret0) = address(unresolved_085d4883 / 0x01).transfer(storage_map_z[var_a] - (storage_map_z[var_a] - (storage_map_ad[var_a])));
        var_a = address(storage_map_y[var_a] / 0x01);
        storage_map_af[var_a] = 0;
        var_a = arg0;
        storage_map_ag[var_a] = uint248(storage_map_ag[var_a]);
        storage_map_ag[var_a] = uint96(storage_map_ag[var_a]);
        storage_map_ag[var_a] = uint248(storage_map_ag[var_a]);
        storage_map_ah[var_a] = 0;
        storage_map_ai[var_a] = uint96(storage_map_ai[var_a]);
        storage_map_aj[var_a] = 0;
        storage_map_ak[var_a] = 0;
        storage_map_al[var_a] = 0;
        emit Event_1b38d09a(arg0, (storage_map_z[var_a]) - (storage_map_ad[var_a]), (storage_map_z[var_a]) - (storage_map_z[var_a] - (storage_map_ad[var_a])));
        var_a = address(storage_map_y[var_a] / 0x01);
        storage_map_af[var_a] = 0;
        var_a = arg0;
        storage_map_ag[var_a] = uint248(storage_map_ag[var_a]);
        storage_map_ag[var_a] = uint96(storage_map_ag[var_a]);
        storage_map_ag[var_a] = uint248(storage_map_ag[var_a]);
        storage_map_ah[var_a] = 0;
        storage_map_ai[var_a] = uint96(storage_map_ai[var_a]);
        storage_map_aj[var_a] = 0;
        storage_map_ak[var_a] = 0;
        storage_map_al[var_a] = 0;
        emit Event_1b38d09a(arg0, (storage_map_z[var_a]) - (storage_map_ad[var_a]), (storage_map_z[var_a]) - (storage_map_z[var_a] - (storage_map_ad[var_a])));
        (bool success, bytes memory ret0) = address(storage_map_x[var_a] / 0x0100).transfer(storage_map_z[var_a] - (storage_map_ad[var_a]));
    }
    
    /// @custom:selector    0x098fc75e
    /// @custom:signature   Unresolved_098fc75e(uint256 arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_098fc75e(uint256 arg0, address arg1, uint256 arg2) public payable {
        require(!(!arg0 > unresolved_0df63210a), "invalid settleWindow");
        require(!(arg0 > unresolved_0df63210a), "invalid settleWindow");
        var_f = address(arg1);
        require(!(!storage_map_am[var_f] == 0), "channel already exist");
        unresolved_0df63210b = unresolved_0df63210b + 0x01;
        var_f = address(arg1);
        storage_map_am[var_f] = unresolved_0df63210b;
        require(!(address(msg.sender) == 0), "channel does not exist");
        var_f = address(arg1);
        require(!(storage_map_am[var_f] == 0), "channel does not exist");
        uint256 var_c = 0x20 + (0x14 + (0x14 + (0x20 + var_c)));
        var_f = keccak256(var_k);
        storage_map_an[var_f] = 0x01 | (uint248(storage_map_an[var_f]));
        storage_map_an[var_f] = (address(msg.sender) * 0x0100) | (uint96(storage_map_an[var_f]));
        storage_map_ao[var_f] = (address(arg1) * 0x01) | (uint96(storage_map_ao[var_f]));
        storage_map_ap[var_f] = arg0;
        require(!(address(arg1)) == 0);
        require(arg2 > 0);
        address var_m = address(msg.sender);
        require(address(arg1).code.length);
        (bool success, bytes memory ret0) = address(arg1).{ value: 0 ether }Unresolved_23b872dd(var_m); // call
        storage_map_aq[var_f] = arg2;
        emit Event_b0ee7729(address(storage_map_an[var_f] / 0x0100), address(arg1), storage_map_aq[var_f], arg0, keccak256(var_k));
        require(!(!msg.value > 0), "user should deposit eth");
        storage_map_aq[var_f] = msg.value;
        emit Event_b0ee7729(address(storage_map_an[var_f] / 0x0100), address(arg1), storage_map_aq[var_f], arg0, keccak256(var_k));
    }
    
    /// @custom:selector    0x25cd33ab
    /// @custom:signature   Unresolved_25cd33ab(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_25cd33ab(address arg0) public view returns (uint256) {
        address var_b = address(arg0);
        return storage_map_m[var_b];
    }
}