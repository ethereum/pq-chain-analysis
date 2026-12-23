// heimdall 0.9.2 (decompile), runtime code of 0x2a94a7acbadb4aaa3290a72ebed58f086be19e07, read at block 26,660,000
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
    uint256 public constant consistencyLevel = 202;
    uint256 public constant GRACE_PERIOD = 604800;
    uint256 public constant deployer = 949946681155741455645816421326375157087391575677;
    uint256 public constant wormhole = 873203266385920236502535739307761665026134648971;
    uint256 public constant usdt = 1248875146012964071876423320777688075155124985543;
    uint256 public constant remoteChainId = 67;
    
    mapping(bytes32 => bytes32) storage_map_l;
    mapping(bytes32 => bytes32) storage_map_u;
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_p;
    mapping(bytes32 => bytes32) storage_map_r;
    mapping(bytes32 => bytes32) storage_map_s;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    mapping(bytes32 => bytes32) storage_map_m;
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_e;
    mapping(bytes32 => bytes32) storage_map_n;
    bytes32 store_h;
    uint256 public remoteEmitter;
    mapping(bytes32 => bytes32) storage_map_q;
    mapping(bytes32 => bytes32) storage_map_t;
    mapping(bytes32 => bytes32) storage_map_o;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_k;
    
    event Event_07c98cb0();
    event Event_2741f3bd();
    event Event_066d78ad();
    event EmergencyRefund(uint256, address, uint256);
    event Event_1549f793();
    error CustomError_00000000();
    event Event_5da5a5c4();
    event Event_ab499b48();
    
    /// @custom:selector    0x3e0b41b2
    /// @custom:signature   consumedVaas(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function consumedVaas(bytes32 arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0x03988f84
    /// @custom:signature   deals(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function deals(uint256 arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return abi.encodePacked(address(storage_map_a[var_a]), address(storage_map_c[var_a]), storage_map_d[var_a], uint64(storage_map_e[var_a]), storage_map_f[var_a], !(!bytes1(storage_map_g[var_a])), !(!bytes1(storage_map_g[var_a] >> 0x08)), !(!bytes1(storage_map_g[var_a] >> 0x10)), (bytes1(storage_map_g[var_a] >> 0x18)));
    }
    
    /// @custom:selector    0xd179eda6
    /// @custom:signature   Unresolved_d179eda6(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d179eda6(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_db886f3b());
        require(msg.sender - 0xa665151933cfa41b1a28681408ec01efdf69ee7d, CustomError_db886f3b());
        require(remoteEmitter, CustomError_db886f3b());
        require(!arg0, CustomError_bae1f0d8());
        remoteEmitter = arg0;
        emit Event_066d78ad(0x43, arg0);
    }
    
    /// @custom:selector    0xe7c80f17
    /// @custom:signature   depositUSDT(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function depositUSDT(uint256 arg0) public payable {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20, CustomError_3ee5aeb5());
        require(store_h == 0x02, CustomError_3ee5aeb5());
        store_h = 0x02;
        uint256 var_b = arg0;
        require(!(bytes1(storage_map_i[var_b])), CustomError_991b95f9());
        require(bytes1(storage_map_i[var_b] >> 0x08), CustomError_991b95f9());
        require(msg.sender - (address(storage_map_j[var_b])), CustomError_09b4c33d());
        require(block.timestamp > (uint64(storage_map_k[var_b])));
        storage_map_i[var_b] = (uint248(storage_map_i[var_b])) | 0x0100;
        var_d = address(this);
        (bool success, bytes memory ret0) = address(0xdac17f958d2ee523a2206206994597c13d831ec7).Unresolved_70a08231(var_d); // staticcall
        var_b = 0x23b872dd00000000000000000000000000000000000000000000000000000000;
        address var_e = msg.sender;
        (bool success, bytes memory ret0) = address(0xdac17f958d2ee523a2206206994597c13d831ec7).gasprice_bit_ether(var_e); // call
        require(!(success & (var_b == 0x01)), CustomError_5274afe7());
        var_h = var_h;
        var_d = address(this);
        (bool success, bytes memory ret0) = address(0xdac17f958d2ee523a2206206994597c13d831ec7).Unresolved_70a08231(var_d); // staticcall
        require(0 > 0, CustomError_d2d65f00());
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(0 - (storage_map_l[var_b]), CustomError_d2d65f00());
        require(((var_h + 0x40) > 0xffffffffffffffff) | ((var_h + 0x40) < var_h));
        uint256 var_h = var_h + 0x40;
        require(((var_h + 0x40) + (uint248((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc0 + (((0x1f + var_h.length) + (var_h + 0xa0) + 0x20) - var_h)) + 0x1f)) > 0xffffffffffffffff) | ((var_h + 0x40) + (uint248((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc0 + (((0x1f + var_h.length) + (var_h + 0xa0) + 0x20) - var_h)) + 0x1f)) < (var_h + 0x40)));
        var_h = (var_h + 0x40) + (uint248((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc0 + (((0x1f + var_h.length) + (var_h + 0xa0) + 0x20) - var_h)) + 0x1f));
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).messageFee(); // staticcall
        require(msg.value < 0, CustomError_955eeb69());
        var_q = 0;
        require(0 < (var_t));
        uint256 var_u = 0;
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).Unresolved_b19a437e(var_q); // call
        require(0x20 > ret0.length);
        require(((var_h + 0x20) > 0xffffffffffffffff) | ((var_h + 0x20) < var_h));
        var_h = var_h + 0x20;
        require(((var_h + 0x20) - var_h) < 0x20);
        require(var_h.length - (uint64(var_h.length)));
        require(0x20 > ret0.length);
        require(((var_h + 0x20) > 0xffffffffffffffff) | ((var_h + 0x20) < var_h));
        var_h = var_h + 0x20;
        require(((var_h + 0x20) - var_h) < 0x20);
        require(msg.value < var_h.length, CustomError_955eeb69());
        if (0x20 > ret0.length) {
        }
        require(bytes1(!success));
        var_h = var_h;
        require(!((!ret0.length) & (address(0xdac17f958d2ee523a2206206994597c13d831ec7).code.length) & (success)), CustomError_5274afe7());
        require(0x20 > ret0.length);
        require(((var_h + 0x20) > 0xffffffffffffffff) | ((var_h + 0x20) < var_h));
        var_h = var_h + 0x20;
        require(((var_h + 0x20) - var_h) < 0x20);
        var_b = 0x23b872dd00000000000000000000000000000000000000000000000000000000;
        var_e = msg.sender;
        var_f = address(this);
        var_g = storage_map_l[var_b];
        (bool success, bytes memory ret0) = address(0xdac17f958d2ee523a2206206994597c13d831ec7).transferFrom(var_e, var_f, var_g); // call
        require(!(success & (var_b == 0x01)), CustomError_5274afe7());
        var_h = var_h;
        var_j = address(this);
        (bool success, bytes memory ret0) = address(0xdac17f958d2ee523a2206206994597c13d831ec7).balanceOf(var_j); // staticcall
        require((0 - var_h.length) > 0, CustomError_d2d65f00());
        require((0 - var_h.length) - (storage_map_l[var_b]), CustomError_d2d65f00());
        if (0x20 > ret0.length) {
        }
        require(bytes1(!success));
        require(!((!ret0.length) & (address(0xdac17f958d2ee523a2206206994597c13d831ec7).code.length) & (success)), CustomError_5274afe7());
    }
    
    /// @custom:selector    0xf953cec7
    /// @custom:signature   Unresolved_f953cec7(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f953cec7(uint256 arg0) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(!(arg0 + 0x23) < msg.data.length);
        require(arg0 > 0xffffffffffffffff);
        require(((arg0 + (arg0)) + 0x24) > msg.data.length);
        var_a = 0xc0fd8bde00000000000000000000000000000000000000000000000000000000;
        var_b = 0x20;
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).Unresolved_c0fd8bde(var_b); // staticcall
        require(!0, CustomError_8665b3f2());
        require(uint16(var_f) == 0x43, CustomError_8665b3f2());
        require(remoteEmitter, CustomError_8665b3f2());
        require(!(remoteEmitter == var_a), CustomError_8665b3f2());
        var_g = var_h;
        require(bytes1(storage_map_m[var_g]), CustomError_8665b3f2());
        var_g = var_h;
        storage_map_m[var_g] = (uint248(storage_map_m[var_g])) | 0x01;
        require(((var_j + var_k) - var_j) < 0x40);
        require(var_l - (bytes1(var_l)));
        require(var_m > 0xffffffffffffffff);
        require(!((((var_j + (var_n)) + 0x20) + 0x1f) < ((var_j + var_k) + 0x20)), CustomError_0());
        require(var_o > 0xffffffffffffffff, CustomError_0());
        require(((var_p + (uint248((0x20 + (0x1f + (var_o))) + 0x1f))) > 0xffffffffffffffff) | ((var_p + (uint248((0x20 + (0x1f + (var_o))) + 0x1f))) < var_p), CustomError_0());
        uint248 var_p = var_p + (uint248((0x20 + (0x1f + (var_o))) + 0x1f));
        require((0x20 + ((var_j + (var_n)) + 0x20)) + (var_q) > ((var_j + var_k) + 0x20), CustomError_0());
        require(0 < (var_o), CustomError_0());
        require(bytes1(var_l) > 0x03, CustomError_0());
        require(!(bytes1(var_l)) < 0x04);
        require(bytes1(var_l));
        require(((var_p + var_p.length) - var_p) < 0xc0);
        require(var_w - (address(var_w)));
        require(var_x - (address(var_x)));
        var_g = var_y;
        require(bytes1(storage_map_n[var_g]), CustomError_20());
        emit Event_1549f793(var_y);
        require(!(!address(var_w)), CustomError_20());
        require(!(!address(var_x)), CustomError_20());
        require(!(!var_z), CustomError_20());
        require(!(var_aa), CustomError_20());
        storage_map_n[var_g] = (uint248(storage_map_n[var_g])) | 0x01;
        storage_map_m[var_g] = (uint96(storage_map_m[var_g])) | (address(var_w));
        storage_map_o[var_g] = (uint96(storage_map_o[var_g])) | (address(var_x));
        storage_map_p[var_g] = var_z;
        storage_map_q[var_g] = (uint192(storage_map_q[var_g])) | (uint64(var_ab));
        storage_map_r[var_g] = var_aa;
        var_g = var_aa;
        storage_map_m[var_g] = var_y;
        emit Event_5da5a5c4(var_y, address(var_w), address(var_x), var_aa, 0x03);
        require(bytes1(var_l) - 0x02);
        require(((var_p + var_p.length) - var_p) < 0x20);
        var_g = var_y;
        require(!(!bytes1(storage_map_n[var_g])), CustomError_a9059cbb());
        require(!(!bytes1(storage_map_n[var_g] >> 0x08)), CustomError_a9059cbb());
        require(!(bytes1(storage_map_n[var_g] >> 0x10)), CustomError_a9059cbb());
        require(bytes1(storage_map_n[var_g] >> 0x10), CustomError_a9059cbb());
        emit Event_2741f3bd(var_y);
        storage_map_n[var_g] = 0x010000 | (uint248(storage_map_n[var_g]));
        var_g = 0xa9059cbb00000000000000000000000000000000000000000000000000000000;
        address var_v = address(storage_map_o[var_g]);
        uint256 var_ad = storage_map_p[var_g];
        (bool success, bytes memory ret0) = address(0xdac17f958d2ee523a2206206994597c13d831ec7).transfer(var_v, var_ad); // call
        require(!(success & (var_g == 0x01)), CustomError_a9059cbb());
        emit Event_ab499b48(var_y, address(storage_map_o[var_g]), 0xa9059cbb00000000000000000000000000000000000000000000000000000000);
        require(bytes1(!success));
        var_p = var_p;
        require(!((!ret0.length) & (address(0xdac17f958d2ee523a2206206994597c13d831ec7).code.length) & (success)), CustomError_a9059cbb());
        emit Event_ab499b48(var_y, address(storage_map_o[var_g]), 0xa9059cbb00000000000000000000000000000000000000000000000000000000);
        require(bytes1(storage_map_n[var_g] >> 0x08));
        require(!bytes1(storage_map_n[var_g] >> 0x08));
        emit Event_2741f3bd(var_y);
        require(0x03 - (bytes1(var_l)));
        require(((var_p + var_p.length) - var_p) < 0x20);
        var_g = var_y;
        require(!(!bytes1(storage_map_n[var_g])), CustomError_0());
        require(!(!bytes1(storage_map_n[var_g] >> 0x08)), CustomError_0());
        require(!(bytes1(storage_map_n[var_g] >> 0x10)), CustomError_0());
        require(bytes1(storage_map_n[var_g] >> 0x10), CustomError_0());
        emit Event_07c98cb0(var_y);
        require(!(!bytes1(storage_map_n[var_g] >> 0x08)), CustomError_0());
        require(!(bytes1(storage_map_n[var_g] >> 0x08)), CustomError_0());
        emit Event_07c98cb0(var_y);
        var_g = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = 0x9f132600000000000000000000000000000000000000000000000000000000;
        require(0 < var_g, CustomError_8ee2e336());
    }
    
    /// @custom:selector    0x226d3ae2
    /// @custom:signature   Unresolved_226d3ae2() public payable returns (uint256)
    function Unresolved_226d3ae2() public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).messageFee(); // staticcall
        return 0;
        require(0x20 > ret0.length);
        require(((var_b + 0x20) > 0xffffffffffffffff) | ((var_b + 0x20) < var_b));
        uint256 var_b = var_b + 0x20;
        require(((var_b + 0x20) - var_b) < 0x20);
        return var_b.length;
    }
    
    /// @custom:selector    0x82fd5bac
    /// @custom:signature   getDeal(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getDeal(uint256 arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(((var_a + 0x0120) > 0xffffffffffffffff) | ((var_a + 0x0120) < var_a));
        uint256 var_a = var_a + 0x0120;
        require(((var_a + 0x0120) > 0xffffffffffffffff) | ((var_a + 0x0120) < var_a));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        return abi.encodePacked(address(storage_map_j[var_b]), address(var_y), var_aa, uint64(var_ac), var_ae, !(!var_ag), !(!var_ai), !(!var_ak), (var_am));
    }
    
    /// @custom:selector    0x56cf4e55
    /// @custom:signature   Unresolved_56cf4e55(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_56cf4e55(uint256 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0x70e5deb9
    /// @custom:signature   emergencyRefund(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function emergencyRefund(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_3ee5aeb5());
        require(store_h == 0x02, CustomError_3ee5aeb5());
        store_h = 0x02;
        uint256 var_b = arg0;
        require(!(bytes1(storage_map_i[var_b] >> 0x08)), CustomError_8fec535e());
        require(!(bytes1(storage_map_i[var_b] >> 0x10)), CustomError_8fec535e());
        require(bytes1(storage_map_i[var_b] >> 0x10), CustomError_8fec535e());
        require(msg.sender - (address(storage_map_j[var_b])), CustomError_09b4c33d());
        require(uint64(storage_map_k[var_b]) > (uint64(storage_map_k[var_b]) + 0x093a80), CustomError_38f51f06());
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(block.timestamp > (uint64(storage_map_k[var_b]) + 0x093a80)), CustomError_38f51f06());
        storage_map_i[var_b] = (uint248(storage_map_i[var_b])) | 0x01000000;
        var_b = 0xa9059cbb00000000000000000000000000000000000000000000000000000000;
        uint256 var_e = address(storage_map_j[var_b]);
        (bool success, bytes memory ret0) = address(0xdac17f958d2ee523a2206206994597c13d831ec7).many_msg_babbage(var_e); // call
        require(!(success & (var_b == 0x01)), CustomError_5274afe7());
        emit EmergencyRefund(arg0, address(storage_map_j[var_b]), storage_map_t[var_b]);
        store_h = 0x01;
        require(bytes1(!success));
        require(!((!ret0.length) & (address(0xdac17f958d2ee523a2206206994597c13d831ec7).code.length) & (success)), CustomError_5274afe7());
        emit EmergencyRefund(arg0, address(storage_map_j[var_b]), storage_map_t[var_b]);
        store_h = 0x01;
    }
}