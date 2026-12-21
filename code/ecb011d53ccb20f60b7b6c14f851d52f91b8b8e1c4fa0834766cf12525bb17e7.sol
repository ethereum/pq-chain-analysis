// heimdall 0.9.2 (decompile), runtime code of 0xb8de3e7b6db09b1534dd20e77d237209ebf1c31f, read at block 26,660,000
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
    
    mapping(bytes32 => bytes32) storage_map_ah;
    mapping(bytes32 => bytes32) storage_map_am;
    mapping(bytes32 => bytes32) storage_map_aj;
    mapping(bytes32 => bytes32) storage_map_z;
    mapping(bytes32 => bytes32) storage_map_s;
    mapping(bytes32 => bytes32) storage_map_w;
    mapping(bytes32 => bytes32) storage_map_ao;
    mapping(bytes32 => bytes32) storage_map_ac;
    mapping(bytes32 => bytes32) storage_map_as;
    uint256 public unresolved_cc7ab483;
    mapping(bytes32 => bytes32) storage_map_ap;
    mapping(bytes32 => bytes32) storage_map_au;
    mapping(bytes32 => bytes32) storage_map_m;
    mapping(bytes32 => bytes32) storage_map_ak;
    mapping(bytes32 => bytes32) storage_map_at;
    mapping(bytes32 => bytes32) storage_map_y;
    mapping(bytes32 => bytes32) storage_map_q;
    mapping(bytes32 => bytes32) storage_map_x;
    mapping(bytes32 => bytes32) storage_map_ae;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_v;
    uint256 public unresolved_61bc221a;
    mapping(bytes32 => bytes32) storage_map_k;
    mapping(bytes32 => bytes32) storage_map_an;
    mapping(bytes32 => bytes32) storage_map_l;
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_i;
    address public unresolved_085d4883;
    mapping(bytes32 => bytes32) storage_map_r;
    mapping(bytes32 => bytes32) storage_map_ab;
    uint256 public unresolved_b4d37ac6;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    mapping(bytes32 => bytes32) storage_map_al;
    mapping(bytes32 => bytes32) storage_map_aa;
    mapping(bytes32 => bytes32) storage_map_ag;
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_n;
    uint256 public unresolved_0df63210;
    address public unresolved_f7260d3e;
    mapping(bytes32 => bytes32) storage_map_b;
    mapping(bytes32 => bytes32) storage_map_av;
    mapping(bytes32 => bytes32) storage_map_aw;
    mapping(bytes32 => bytes32) storage_map_ar;
    mapping(bytes32 => bytes32) storage_map_o;
    bytes32 store_t;
    mapping(bytes32 => bytes32) storage_map_ai;
    mapping(bytes32 => bytes32) storage_map_aq;
    mapping(bytes32 => bytes32) storage_map_ad;
    
    event Event_ff26e1bf();
    event Event_b0ee7729();
    event Event_a4c53702();
    event Event_988254b1();
    event Event_5e9f417f();
    event Event_ef003f5d();
    event Event_1b38d09a();
    event Event_5aebee95();
    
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
        require(!(!(bytes1(storage_map_b[var_e] / 0x01)) == 0x01), "only user can trigger");
        require(!(!(address(msg.sender)) == (address(storage_map_b[var_e] / 0x0100))), "only user can trigger");
        var_a = 0x20 + (0x20 + (0x20 + (0x14 + (0x20 + var_a))));
        require(!(!var_a.length == 0x41), "invalid provider signature");
        require(!((var_n / 0x01) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0), "invalid provider signature");
        require(!(!0 == (address(unresolved_085d4883 / 0x01))), "invalid provider signature");
        require(storage_map_d[var_e] > arg1);
        require(storage_map_d[var_e] > (storage_map_d[var_e] - arg1));
        require(!(storage_map_d[var_e] - arg1) > 0);
        var_e = address(storage_map_f[var_e] / 0x01);
        storage_map_g[var_e] = storage_map_g[var_e] + (storage_map_d[var_e] - arg1);
        require(!(address(storage_map_f[var_e] / 0x01)) == 0);
        var_p = address(unresolved_f7260d3e / 0x01);
        require(address(storage_map_f[var_e] / 0x01).code.length);
        (bool success, bytes memory ret0) = address(storage_map_f[var_e] / 0x01).{ value: 0 ether }Unresolved_a9059cbb(var_p); // call
        require(!(storage_map_d[var_e] - (storage_map_d[var_e] - arg1)) > 0);
        require(!(address(storage_map_f[var_e] / 0x01)) == 0);
        (bool success, bytes memory ret0) = address(storage_map_b[var_e] / 0x0100).transfer(storage_map_d[var_e] - (storage_map_d[var_e] - arg1));
        var_e = address(storage_map_f[var_e] / 0x01);
        storage_map_g[var_e] = 0;
        var_e = arg0;
        storage_map_h[var_e] = uint248(storage_map_h[var_e]);
        storage_map_h[var_e] = uint96(storage_map_h[var_e]);
        storage_map_h[var_e] = uint248(storage_map_h[var_e]);
        storage_map_i[var_e] = 0;
        storage_map_j[var_e] = uint96(storage_map_j[var_e]);
        storage_map_k[var_e] = 0;
        storage_map_l[var_e] = 0;
        storage_map_m[var_e] = 0;
        storage_map_n[var_e] = 0;
        emit Event_5e9f417f(address(storage_map_b[var_e] / 0x0100), arg0, address(storage_map_f[var_e] / 0x01), arg1, (storage_map_d[var_e]) - arg1, arg2);
        var_e = address(storage_map_f[var_e] / 0x01);
        storage_map_g[var_e] = 0;
        var_e = arg0;
        var_f = 0x38;
        storage_map_h[var_e] = uint248(storage_map_h[var_e]);
        storage_map_h[var_e] = uint96(storage_map_h[var_e]);
        storage_map_h[var_e] = uint248(storage_map_h[var_e]);
        storage_map_i[var_e] = 0;
        storage_map_j[var_e] = uint96(storage_map_j[var_e]);
        storage_map_k[var_e] = 0;
        storage_map_l[var_e] = 0;
        storage_map_m[var_e] = 0;
        storage_map_n[var_e] = 0;
        emit Event_5e9f417f(address(storage_map_b[var_e] / 0x0100), arg0, address(storage_map_f[var_e] / 0x01), arg1, (storage_map_d[var_e]) - arg1, arg2);
        (bool success, bytes memory ret0) = address(unresolved_f7260d3e / 0x01).transfer(storage_map_d[var_e] - arg1);
        require(bytes1(var_v) == 0x1b);
        require(bytes1(var_v) == 0x1b);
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
        return storage_map_o[var_b];
    }
    
    /// @custom:selector    0x718da7ee
    /// @custom:signature   Unresolved_718da7ee(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_718da7ee(address arg0) public {
        require(!(!(address(msg.sender)) == (address(unresolved_f7260d3e / 0x01))), "should receiver call!");
        unresolved_f7260d3e = (address(arg0) * 0x01) | (uint96(unresolved_f7260d3e));
        emit Event_ff26e1bf(address(unresolved_f7260d3e / 0x01), address(arg0));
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
        require(!(storage_map_q[var_e] == arg1), "commit block expired");
        require(!(!(storage_map_q[var_e]) == arg1), "commit block expired");
        var_a = 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a)))));
        var_a = 0x20 + (0x20 + (0x02 + (0x20 + var_a)));
        var_a = 0x20 + (0x1c + (0x20 + var_a));
        require(!(!var_a.length == 0x41), "commit block expired");
        require(!((var_w / 0x01) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0), "commit block expired");
        require(!(0 == (address(storage_map_b[var_e] / 0x0100))), "commit block expired");
        require(!(0 == (address(unresolved_085d4883 / 0x01))), "commit block expired");
        require(!(!var_a.length == 0x41), "commit block expired");
        require(!((var_w / 0x01) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0), "commit block expired");
        require(!(0 == (address(storage_map_b[var_e] / 0x0100))), "commit block expired");
        require(!(0 == (address(unresolved_085d4883 / 0x01))), "commit block expired");
        require(!(0 == 0x01), "commit block expired");
        storage_map_q[var_e] = arg1;
        storage_map_r[var_e] = arg2;
        var_e = arg0;
        require(!(!(bytes1(storage_map_b[var_e] / 0x01)) == 0x02), "commit block expired");
        var_e = arg0;
        require(!(!(address(msg.sender)) == (address(unresolved_085d4883 / 0x01))), "commit block expired");
        require(!(!block.number > (storage_map_s[var_e])), "commit block expired");
        require(storage_map_d[var_e] > (storage_map_q[var_e]));
        require(storage_map_d[var_e] > (storage_map_d[var_e] - (storage_map_q[var_e])));
        var_e = address(storage_map_f[var_e] / 0x01);
        storage_map_g[var_e] = storage_map_g[var_e] + (storage_map_d[var_e] - (storage_map_d[var_e] - (storage_map_q[var_e])));
        require(!(storage_map_d[var_e] - (storage_map_q[var_e])) > 0);
        require(!(address(storage_map_f[var_e] / 0x01)) == 0);
        var_y = address(storage_map_b[var_e] / 0x0100);
        require(address(storage_map_f[var_e] / 0x01).code.length);
        (bool success, bytes memory ret0) = address(storage_map_f[var_e] / 0x01).{ value: 0 ether }Unresolved_a9059cbb(var_y); // call
        require(!(storage_map_d[var_e] - (storage_map_d[var_e] - (storage_map_q[var_e]))) > 0);
        require(!(address(storage_map_f[var_e] / 0x01)) == 0);
        (bool success, bytes memory ret0) = address(unresolved_f7260d3e / 0x01).transfer(storage_map_d[var_e] - (storage_map_d[var_e] - (storage_map_q[var_e])));
        var_e = address(storage_map_f[var_e] / 0x01);
        storage_map_g[var_e] = 0;
        var_e = arg0;
        storage_map_h[var_e] = uint248(storage_map_h[var_e]);
        storage_map_h[var_e] = uint96(storage_map_h[var_e]);
        storage_map_h[var_e] = uint248(storage_map_h[var_e]);
        storage_map_i[var_e] = 0;
        storage_map_j[var_e] = uint96(storage_map_j[var_e]);
        storage_map_k[var_e] = 0;
        storage_map_l[var_e] = 0;
        storage_map_m[var_e] = 0;
        storage_map_n[var_e] = 0;
        emit Event_5aebee95(arg0, arg1, arg2, (storage_map_d[var_e]) - (storage_map_q[var_e]), (storage_map_d[var_e]) - (storage_map_d[var_e] - (storage_map_q[var_e])));
        var_e = address(storage_map_f[var_e] / 0x01);
        storage_map_g[var_e] = 0;
        var_e = arg0;
        var_f = 0x38;
        storage_map_h[var_e] = uint248(storage_map_h[var_e]);
        storage_map_h[var_e] = uint96(storage_map_h[var_e]);
        storage_map_h[var_e] = uint248(storage_map_h[var_e]);
        storage_map_i[var_e] = 0;
        storage_map_j[var_e] = uint96(storage_map_j[var_e]);
        storage_map_k[var_e] = 0;
        storage_map_l[var_e] = 0;
        storage_map_m[var_e] = 0;
        storage_map_n[var_e] = 0;
        emit Event_5aebee95(arg0, arg1, arg2, (storage_map_d[var_e]) - (storage_map_q[var_e]), (storage_map_d[var_e]) - (storage_map_d[var_e] - (storage_map_q[var_e])));
        (bool success, bytes memory ret0) = address(storage_map_b[var_e] / 0x0100).transfer(storage_map_d[var_e] - (storage_map_q[var_e]));
        if (!0x01 == 0x01) {
        }
        require(bytes1(var_ae) == 0x1b);
        require(bytes1(var_ae) == 0x1b);
        var_a = 0x20 + var_a;
        require(var_f);
    }
    
    /// @custom:selector    0xd13f90b4
    /// @custom:signature   Unresolved_d13f90b4(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_d13f90b4(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public {
        require(bytes1(store_t / 0x0100), "settleWindowMax should greater than settleWindowMin");
        require(bytes1(store_t / 0x0100), "settleWindowMax should greater than settleWindowMin");
        require(!(!bytes1(store_t / 0x0100)), "settleWindowMax should greater than settleWindowMin");
        require(!(!bytes1(store_t / 0x0100)), "settleWindowMax should greater than settleWindowMin");
        require(!(!arg2 > 0), "settleWindowMax should greater than settleWindowMin");
        require(!(!arg3 > arg2), "settleWindowMax should greater than settleWindowMin");
        unresolved_085d4883 = (address(arg0) * 0x01) | (uint96(unresolved_085d4883));
        unresolved_f7260d3e = (address(arg1) * 0x01) | (uint96(unresolved_f7260d3e));
        unresolved_cc7ab483 = arg2;
        unresolved_b4d37ac6 = arg3;
        uint256 var_h = 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_h)))));
        unresolved_0df63210 = keccak256(var_i);
        require(!(!bytes1(store_t / 0x0100)), "settleWindowMax should greater than settleWindowMin");
        store_t = (0 * 0x0100) | (uint248(store_t));
        require(!(bytes1(store_t / 0x01)), "Contract instance has already been initialized");
    }
    
    /// @custom:selector    0x43c8af04
    /// @custom:signature   Unresolved_43c8af04(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_43c8af04(uint256 arg0, uint256 arg1) public payable {
        uint256 var_a = arg0;
        require(bytes1(storage_map_v[var_a] / 0x01) == 0x01);
        var_a = arg0;
        require(!(address(storage_map_w[var_a] / 0x01)) == 0);
        require((arg1 - (storage_map_x[var_a])) > 0);
        address var_d = address(msg.sender);
        require(address(storage_map_w[var_a] / 0x01).code.length);
        (bool success, bytes memory ret0) = address(storage_map_w[var_a] / 0x01).{ value: 0 ether }Unresolved_23b872dd(var_d); // call
        storage_map_x[var_a] = arg1;
        emit Event_a4c53702(arg0, arg1 - (storage_map_x[var_a]), storage_map_x[var_a]);
        require(!(!msg.value > 0), "invalid deposit");
        storage_map_x[var_a] = (storage_map_x[var_a]) + msg.value;
        emit Event_a4c53702(arg0, msg.value, storage_map_x[var_a]);
    }
    
    /// @custom:selector    0x75af2375
    /// @custom:signature   Unresolved_75af2375(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_75af2375(uint256 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return abi.encodePacked(bytes1(storage_map_y[var_b] / 0x01), address(storage_map_y[var_b] / 0x0100), !(!bytes1(storage_map_y[var_b] / 0x01000000000000000000000000000000000000000000)), storage_map_z[var_b], address(storage_map_aa[var_b] / 0x01), storage_map_ab[var_b], storage_map_ac[var_b], storage_map_ad[var_b], storage_map_ae[var_b]);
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
        storage_map_b[var_e] = 0 | (uint248(storage_map_b[var_e]));
        require(arg1 > 0);
        require(!arg1 > 0);
        var_a = 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a)))));
        var_a = 0x20 + (0x20 + (0x02 + (0x20 + var_a)));
        var_a = 0x20 + (0x1c + (0x20 + var_a));
        require(var_a.length == 0x41);
        require(!(var_w / 0x01) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0);
        require(!0 == (address(storage_map_b[var_e] / 0x0100)));
        require(!0 == (address(unresolved_085d4883 / 0x01)));
        require(var_a.length == 0x41);
        require(!(var_w / 0x01) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0);
        require(!0 == (address(storage_map_b[var_e] / 0x0100)));
        require(!0 == (address(unresolved_085d4883 / 0x01)));
        require(!0 == 0x01);
        require(!arg2 > 0);
        storage_map_q[var_e] = arg1;
        storage_map_r[var_e] = arg2;
        require(storage_map_d[var_e] > arg1);
        require(storage_map_d[var_e] > (storage_map_d[var_e] - arg1));
        var_e = address(storage_map_f[var_e] / 0x01);
        storage_map_g[var_e] = storage_map_g[var_e] + (storage_map_d[var_e] - (storage_map_d[var_e] - arg1));
        require(!(storage_map_d[var_e] - (storage_map_d[var_e] - arg1)) > 0);
        require(!(address(storage_map_f[var_e] / 0x01)) == 0);
        address var_y = address(unresolved_f7260d3e / 0x01);
        require(address(storage_map_f[var_e] / 0x01).code.length);
        (bool success, bytes memory ret0) = address(storage_map_f[var_e] / 0x01).{ value: 0 ether }Unresolved_a9059cbb(var_y); // call
        var_e = address(storage_map_f[var_e] / 0x01);
        storage_map_g[var_e] = 0;
        require(!arg5, "invalid settleWindow");
        require(!(!(storage_map_s[var_e]) > unresolved_b4d37ac6), "invalid settleWindow");
        require(!(storage_map_s[var_e] > unresolved_b4d37ac6), "invalid settleWindow");
        require(!(!(address(msg.sender)) == (address(unresolved_085d4883 / 0x01))), "msg.sender should be provider");
        var_e = address(storage_map_f[var_e] / 0x01);
        require(!(!storage_map_g[var_e] == 0), "channel already exist");
        unresolved_0df63210f = unresolved_0df63210f + 0x01;
        var_e = address(storage_map_f[var_e] / 0x01);
        storage_map_g[var_e] = unresolved_0df63210f;
        require(!(address(storage_map_b[var_e] / 0x0100) == 0), "channel does not exist");
        var_e = address(storage_map_f[var_e] / 0x01);
        require(!(storage_map_g[var_e] == 0), "channel does not exist");
        var_a = 0x20 + (0x14 + (0x14 + (0x20 + var_a)));
        var_e = keccak256(var_c);
        storage_map_b[var_e] = 0x01 | (uint248(storage_map_b[var_e]));
        storage_map_b[var_e] = (address(storage_map_b[var_e] / 0x0100) * 0x0100) | (uint96(storage_map_b[var_e]));
        storage_map_f[var_e] = (address(storage_map_f[var_e] / 0x01) * 0x01) | (uint96(storage_map_f[var_e]));
        storage_map_s[var_e] = storage_map_s[var_e];
        storage_map_d[var_e] = (storage_map_d[var_e]) - arg1;
        emit Event_ef003f5d(arg0, arg1, arg2, arg5, storage_map_s[var_e], (storage_map_d[var_e]) - arg1, keccak256(var_c));
        var_e = arg0;
        storage_map_h[var_e] = uint248(storage_map_h[var_e]);
        storage_map_h[var_e] = uint96(storage_map_h[var_e]);
        storage_map_h[var_e] = uint248(storage_map_h[var_e]);
        storage_map_i[var_e] = 0;
        storage_map_j[var_e] = uint96(storage_map_j[var_e]);
        storage_map_k[var_e] = 0;
        storage_map_l[var_e] = 0;
        storage_map_m[var_e] = 0;
        storage_map_n[var_e] = 0;
        require(!(storage_map_d[var_e] - arg1) > 0);
        require(!(address(storage_map_f[var_e] / 0x01)) == 0);
        (bool success, bytes memory ret0) = address(storage_map_b[var_e] / 0x0100).transfer(storage_map_d[var_e] - arg1);
        emit Event_ef003f5d(arg0, arg1, arg2, arg5, storage_map_s[var_e], (storage_map_d[var_e]) - arg1, 0x3078300000000000000000000000000000000000000000000000000000000000);
        var_e = arg0;
        storage_map_h[var_e] = uint248(storage_map_h[var_e]);
        storage_map_h[var_e] = uint96(storage_map_h[var_e]);
        storage_map_h[var_e] = uint248(storage_map_h[var_e]);
        storage_map_i[var_e] = 0;
        storage_map_j[var_e] = uint96(storage_map_j[var_e]);
        storage_map_k[var_e] = 0;
        storage_map_l[var_e] = 0;
        storage_map_m[var_e] = 0;
        storage_map_n[var_e] = 0;
        emit Event_ef003f5d(arg0, arg1, arg2, arg5, storage_map_s[var_e], (storage_map_d[var_e]) - arg1, 0x3078300000000000000000000000000000000000000000000000000000000000);
        var_e = arg0;
        var_f = 0x38;
        storage_map_h[var_e] = uint248(storage_map_h[var_e]);
        storage_map_h[var_e] = uint96(storage_map_h[var_e]);
        storage_map_h[var_e] = uint248(storage_map_h[var_e]);
        storage_map_i[var_e] = 0;
        storage_map_j[var_e] = uint96(storage_map_j[var_e]);
        storage_map_k[var_e] = 0;
        storage_map_l[var_e] = 0;
        storage_map_m[var_e] = 0;
        storage_map_n[var_e] = 0;
        (bool success, bytes memory ret0) = address(unresolved_f7260d3e / 0x01).transfer(storage_map_d[var_e] - (storage_map_d[var_e] - arg1));
        require(!(0x01 == 0x01), "invalid user signature");
        if (!arg2 > 0) {
        }
        require(bytes1(var_aq) == 0x1b);
        require(bytes1(var_aq) == 0x1b);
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
        require(!(!(bytes1(storage_map_v[var_a] / 0x01)) == 0x01), "only user can trigger");
        var_a = arg0;
        require(!(!(address(msg.sender)) == (address(storage_map_v[var_a] / 0x0100))), "only user can trigger");
        storage_map_v[var_a] = 0x02 | (uint248(storage_map_v[var_a]));
        storage_map_ag[var_a] = (storage_map_ag[var_a]) + block.number;
        storage_map_v[var_a] = (0x01 * 0x01000000000000000000000000000000000000000000) | (uint248(storage_map_v[var_a]));
        storage_map_ah[var_a] = arg1;
        storage_map_ai[var_a] = arg2;
        emit Event_988254b1(arg0, arg1, arg2);
    }
    
    /// @custom:selector    0xe2c924ad
    /// @custom:signature   Unresolved_e2c924ad(address arg0, address arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e2c924ad(address arg0, address arg1) public view returns (uint256) {
        require(!(address(arg0) == 0), "channel does not exist");
        var_a = address(arg1);
        require(!(storage_map_aj[var_a] == 0), "channel does not exist");
        uint256 var_g = 0x20 + (0x14 + (0x14 + (0x20 + var_g)));
        return keccak256(var_i);
    }
    
    /// @custom:selector    0x8c7711c7
    /// @custom:signature   Unresolved_8c7711c7(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_8c7711c7(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public {
        require(!arg3 > 0x0100000000);
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg3)) / 0x20) * 0x20));
        var_c = msg.data[36:36];
        require(!(block.number > arg2), "only user can trigger");
        uint256 var_e = arg0;
        require(!(!(bytes1(storage_map_b[var_e] / 0x01)) == 0x01), "only user can trigger");
        var_e = arg0;
        var_f = 0x38;
        require(!(!(address(msg.sender)) == (address(storage_map_b[var_e] / 0x0100))), "only user can trigger");
        var_a = 0x20 + (0x20 + (0x20 + (0x14 + (0x20 + var_a))));
        require(!(!var_a.length == 0x41), "invalid provider signature");
        require(!((var_n / 0x01) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0), "invalid provider signature");
        require(!(!0 == (address(unresolved_085d4883 / 0x01))), "invalid provider signature");
        require(!(!(storage_map_ak[var_e]) < arg1), "invalid user balance");
        require(arg1 > (storage_map_ak[var_e]), "invalid user balance");
        require(storage_map_d[var_e] > (storage_map_q[var_e]), "invalid user balance");
        require(!(storage_map_d[var_e] - (storage_map_q[var_e]) < (arg1 - (storage_map_ak[var_e]))), "invalid user balance");
        require(bytes1(var_s) == 0x1b);
        require(bytes1(var_s) == 0x1b);
        var_a = 0x20 + var_a;
        require(var_f);
    }
    
    /// @custom:selector    0xe3cb93f9
    /// @custom:signature   Unresolved_e3cb93f9(address arg0, address arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e3cb93f9(address arg0, address arg1) public view returns (uint256) {
        address var_b = address(arg0);
        var_b = address(arg1);
        return storage_map_o[var_b];
    }
    
    /// @custom:selector    0xfd3d3199
    /// @custom:signature   Unresolved_fd3d3199(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_fd3d3199(uint256 arg0) public {
        uint256 var_a = arg0;
        require(!(!(bytes1(storage_map_v[var_a] / 0x01)) == 0x02), "commit block expired");
        var_a = arg0;
        require(!(!(address(msg.sender)) == (address(unresolved_085d4883 / 0x01))), "commit block expired");
        require(!(!block.number > (storage_map_ag[var_a])), "commit block expired");
        require(storage_map_x[var_a] > (storage_map_ah[var_a]));
        require(storage_map_x[var_a] > (storage_map_x[var_a] - (storage_map_ah[var_a])));
        var_a = address(storage_map_w[var_a] / 0x01);
        storage_map_aj[var_a] = storage_map_aj[var_a] + (storage_map_x[var_a] - (storage_map_x[var_a] - (storage_map_ah[var_a])));
        require(!(storage_map_x[var_a] - (storage_map_ah[var_a])) > 0);
        require(!(address(storage_map_w[var_a] / 0x01)) == 0);
        var_d = address(storage_map_v[var_a] / 0x0100);
        require(address(storage_map_w[var_a] / 0x01).code.length);
        (bool success, bytes memory ret0) = address(storage_map_w[var_a] / 0x01).{ value: 0 ether }Unresolved_a9059cbb(var_d); // call
        require(!(storage_map_x[var_a] - (storage_map_x[var_a] - (storage_map_ah[var_a]))) > 0);
        require(!(address(storage_map_w[var_a] / 0x01)) == 0);
        (bool success, bytes memory ret0) = address(unresolved_f7260d3e / 0x01).transfer(storage_map_x[var_a] - (storage_map_x[var_a] - (storage_map_ah[var_a])));
        var_a = address(storage_map_w[var_a] / 0x01);
        storage_map_aj[var_a] = 0;
        var_a = arg0;
        storage_map_al[var_a] = uint248(storage_map_al[var_a]);
        storage_map_al[var_a] = uint96(storage_map_al[var_a]);
        storage_map_al[var_a] = uint248(storage_map_al[var_a]);
        storage_map_am[var_a] = 0;
        storage_map_an[var_a] = uint96(storage_map_an[var_a]);
        storage_map_ao[var_a] = 0;
        storage_map_ap[var_a] = 0;
        storage_map_aq[var_a] = 0;
        storage_map_ar[var_a] = 0;
        emit Event_1b38d09a(arg0, (storage_map_x[var_a]) - (storage_map_ah[var_a]), (storage_map_x[var_a]) - (storage_map_x[var_a] - (storage_map_ah[var_a])));
        var_a = address(storage_map_w[var_a] / 0x01);
        storage_map_aj[var_a] = 0;
        var_a = arg0;
        storage_map_al[var_a] = uint248(storage_map_al[var_a]);
        storage_map_al[var_a] = uint96(storage_map_al[var_a]);
        storage_map_al[var_a] = uint248(storage_map_al[var_a]);
        storage_map_am[var_a] = 0;
        storage_map_an[var_a] = uint96(storage_map_an[var_a]);
        storage_map_ao[var_a] = 0;
        storage_map_ap[var_a] = 0;
        storage_map_aq[var_a] = 0;
        storage_map_ar[var_a] = 0;
        emit Event_1b38d09a(arg0, (storage_map_x[var_a]) - (storage_map_ah[var_a]), (storage_map_x[var_a]) - (storage_map_x[var_a] - (storage_map_ah[var_a])));
        (bool success, bytes memory ret0) = address(storage_map_v[var_a] / 0x0100).transfer(storage_map_x[var_a] - (storage_map_ah[var_a]));
    }
    
    /// @custom:selector    0x098fc75e
    /// @custom:signature   Unresolved_098fc75e(uint256 arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_098fc75e(uint256 arg0, address arg1, uint256 arg2) public payable {
        require(!(!arg0 > unresolved_b4d37ac6), "invalid settleWindow");
        require(!(arg0 > unresolved_b4d37ac6), "invalid settleWindow");
        var_f = address(arg1);
        require(!(!storage_map_as[var_f] == 0), "channel already exist");
        unresolved_0df63210f = unresolved_0df63210f + 0x01;
        var_f = address(arg1);
        storage_map_as[var_f] = unresolved_0df63210f;
        require(!(address(msg.sender) == 0), "channel does not exist");
        var_f = address(arg1);
        require(!(storage_map_as[var_f] == 0), "channel does not exist");
        uint256 var_c = 0x20 + (0x14 + (0x14 + (0x20 + var_c)));
        var_f = keccak256(var_k);
        storage_map_at[var_f] = 0x01 | (uint248(storage_map_at[var_f]));
        storage_map_at[var_f] = (address(msg.sender) * 0x0100) | (uint96(storage_map_at[var_f]));
        storage_map_au[var_f] = (address(arg1) * 0x01) | (uint96(storage_map_au[var_f]));
        storage_map_av[var_f] = arg0;
        require(!(address(arg1)) == 0);
        require(arg2 > 0);
        address var_m = address(msg.sender);
        require(address(arg1).code.length);
        (bool success, bytes memory ret0) = address(arg1).{ value: 0 ether }Unresolved_23b872dd(var_m); // call
        storage_map_aw[var_f] = arg2;
        emit Event_b0ee7729(address(storage_map_at[var_f] / 0x0100), address(arg1), storage_map_aw[var_f], arg0, keccak256(var_k));
        require(!(!msg.value > 0), "user should deposit eth");
        storage_map_aw[var_f] = msg.value;
        emit Event_b0ee7729(address(storage_map_at[var_f] / 0x0100), address(arg1), storage_map_aw[var_f], arg0, keccak256(var_k));
    }
}