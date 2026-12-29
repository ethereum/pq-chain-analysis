// heimdall 0.9.2 (decompile), runtime code of 0x575d7aaf4518fbd9e637b4d17ae6a1fae2f59471, read at block 26,590,000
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
    uint256 public constant executioner = 954521070727300649503332017496692221168604282187;
    uint256 public constant MAX_FEE_BPS = 2000;
    uint256 public constant MAX_ORDER_AMOUNT = 1000000000000000000000000000000;
    uint256 public constant MIN_ORDER_AMOUNT = 1000;
    uint256 public constant MAX_PERMIT_DURATION = 604800;
    uint256 public constant permit2 = 180847076211518657644945212059388835;
    
    mapping(bytes32 => bytes32) storage_map_l;
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_p;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    mapping(bytes32 => bytes32) storage_map_m;
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_e;
    address public unresolved_8da5cb5b;
    address public pendingOwner;
    mapping(bytes32 => bytes32) storage_map_b;
    mapping(bytes32 => bytes32) storage_map_n;
    mapping(bytes32 => bytes32) storage_map_o;
    bytes32 store_d;
    
    event OwnershipTransferred(address, address);
    event Event_28c6d4ba();
    event OwnershipTransferStarted(address, address);
    event Event_df4ce663();
    error InvalidInterval();
    event OrderCancelled(uint256, address, address, uint256);
    
    /// @custom:selector    0xd09ef241
    /// @custom:signature   Unresolved_d09ef241() public view
    function Unresolved_d09ef241() public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_118cdaa7());
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a), CustomError_118cdaa7());
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
    }
    
    /// @custom:selector    0xa85c38ef
    /// @custom:signature   orders(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function orders(uint256 arg0) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        require(!(bytes1(storage_map_c[var_a] >> 0xa0)) < 0x02);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!0x03 > (bytes1(storage_map_c[var_a] >> 0xa8)));
    }
    
    /// @custom:selector    0xf5ef84a9
    /// @custom:signature   Unresolved_f5ef84a9(address arg0, uint256 arg1, address arg2, address arg3, address arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, address arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["uint256", "bytes32", "int256"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    function Unresolved_f5ef84a9(address arg0, uint256 arg1, address arg2, address arg3, address arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, address arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x01e0);
        require(arg0 - (address(arg0)));
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length) < 0xe0);
        require(((var_a + 0xe0) > 0xffffffffffffffff) | ((var_a + 0xe0) < var_a));
        uint256 var_a = var_a + 0xe0;
        require(arg2 - (address(arg2)));
        require(arg3 - (address(arg3)));
        require(arg4 - (address(arg4)));
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffefc + msg.data.length) < 0x40);
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require(!arg9 < 0x03);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffebc + msg.data.length) < 0x80);
        require(((var_a + 0x60) > 0xffffffffffffffff) | ((var_a + 0x60) < var_a));
        var_a = var_a + 0x60;
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffebc + msg.data.length) < 0x40);
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require(arg10 - (address(arg10)));
        require(arg14 > 0xffffffffffffffff);
        require(arg14 > 0xffffffffffffffff, CustomError_118cdaa7());
        require(((var_a + (uint248((0x20 + (arg14 + 0x1f)) + 0x1f))) > 0xffffffffffffffff) | ((var_a + (uint248((0x20 + (arg14 + 0x1f)) + 0x1f))) < var_a), CustomError_118cdaa7());
        var_a = var_a + (uint248((0x20 + (arg14 + 0x1f)) + 0x1f));
        var_s = msg.data[36:36];
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(store_d == 0x02, CustomError_3ee5aeb5());
        store_d = 0x02;
        require(!(address(arg0)), CustomError_1eb00b06());
        require(!(address(var_s)), CustomError_1eb00b06());
        require(!(address(var_u)), CustomError_1eb00b06());
        require(!(address(var_u).code.length), CustomError_1eb00b06());
        require(!(address(var_v)), CustomError_1eb00b06());
        require(!(address(var_v).code.length), CustomError_1eb00b06());
        require(address(var_u) == (address(var_v)), CustomError_06250401());
        require(var_w < 0x03e8, CustomError_06250401());
        require(var_w > 0x0c9f2c9cd04674edea40000000, CustomError_06250401());
        require(!(var_x), CustomError_52338c80());
        require(!var_a.length, CustomError_52338c80());
        require(var_y < 0, CustomError_52338c80());
        require(var_y == 0x8000000000000000000000000000000000000000000000000000000000000000, CustomError_52338c80());
        require(!((!0 - (var_y)) | (0x2710 == (((0 - (var_y)) * 0x2710) / (0 - (var_y))))), CustomError_52338c80());
        require(!(var_w), CustomError_52338c80());
        require(((0 - (var_y)) * 0x2710) / (var_w) > 0x07d0, CustomError_52338c80());
        require(!var_a.length, CustomError_b4f1f8c9());
        require(var_w < var_a.length, CustomError_b4f1f8c9());
        require(var_a.length < 0x03e8, CustomError_b58916d0());
        require(!(0x03 > (var_s)), CustomError_b58916d0());
        require(!(0x03 > (var_s)), CustomError_b58916d0());
        require(var_s > 0x02, CustomError_b58916d0());
        uint256 var_b = var_a.length;
        require(address(storage_map_e[var_b]), CustomError_966753c5());
        require(!(0x03 > (var_s)), CustomError_c2f5625a());
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a), CustomError_c2f5625a());
    }
    
    /// @custom:selector    0xad30a41b
    /// @custom:signature   Unresolved_ad30a41b(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ad30a41b(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_118cdaa7());
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        uint256 var_a = arg0;
        require(!(bytes1(storage_map_c[var_a] >> 0xa0) < 0x02), CustomError_688c176f());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(bytes1(storage_map_c[var_a] >> 0xa0), CustomError_688c176f());
        var_a = arg0;
        require(storage_map_b[var_a] < (storage_map_f[var_a]), CustomError_81b5ad68());
        var_a = arg0;
        require(storage_map_b[var_a] - (storage_map_g[var_a]) > storage_map_b[var_a]);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_b[var_a] = storage_map_b[var_a] - (storage_map_g[var_a]);
        var_a = arg0;
        storage_map_h[var_a] = (address(storage_map_i[var_a])) | (uint96(storage_map_h[var_a]));
        var_e = 0xa7323483f3b37efb821a32d4ea34fd913b09fd4b;
        require(((var_h + 0x80) > 0xffffffffffffffff) | ((var_h + 0x80) < var_h));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        (bool success, bytes memory ret0) = address(storage_map_i[var_a]).{ value: 0 ether }Unresolved_a9059cbb(var_e); // call
        require(ret0.length, CustomError_5274afe7());
        require(!(address(storage_map_i[var_a]).code.length), CustomError_5274afe7());
        var_a = 0x5274afe700000000000000000000000000000000000000000000000000000000;
        require(storage_map_j[var_a] > (storage_map_j[var_a] + (storage_map_g[var_a])), CustomError_5274afe7());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_j[var_a] = (storage_map_j[var_a]) + (storage_map_g[var_a]);
        emit Event_df4ce663(arg0, address(storage_map_i[var_a]), (storage_map_j[var_a]) + (storage_map_g[var_a]));
        require(!(0x01 == var_a), CustomError_5274afe7());
        var_a = 0x5274afe700000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0xf6252ff2
    /// @custom:signature   getRemainingAmount(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getRemainingAmount(uint256 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_d36d8965());
        require(!arg0, CustomError_d36d8965());
        uint256 var_a = arg0;
        require(!(address(storage_map_c[var_a])), CustomError_d36d8965());
        require(!(bytes1(storage_map_c[var_a] >> 0xa0) < 0x02), CustomError_d36d8965());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(0x01 - (bytes1(storage_map_c[var_a] >> 0xa0)), CustomError_d36d8965());
        require(storage_map_j[var_a] > (storage_map_g[var_a]), CustomError_d36d8965());
        return 0;
        require(storage_map_g[var_a] - (storage_map_j[var_a]) > (storage_map_g[var_a]), CustomError_d36d8965());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        return (storage_map_g[var_a]) - (storage_map_j[var_a]);
        var_a = arg0;
        return storage_map_b[var_a];
    }
    
    /// @custom:selector    0x514fcac7
    /// @custom:signature   cancelOrder(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function cancelOrder(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_118cdaa7());
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(store_d == 0x02, CustomError_3ee5aeb5());
        store_d = 0x02;
        uint256 var_a = arg0;
        require(!(address(storage_map_h[var_a])), CustomError_1d4ecc5b());
        require(!(0x03 > (bytes1(storage_map_h[var_a] >> 0xa8))), CustomError_1d4ecc5b());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(bytes1(storage_map_h[var_a] >> 0xa8), CustomError_1d4ecc5b());
        var_a = arg0;
        require(((var_d + 0x40) > 0xffffffffffffffff) | ((var_d + 0x40) < var_d));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_d = var_d + 0x40;
        require(!address(storage_map_h[var_a]));
        storage_map_h[var_a] = (uint248(storage_map_h[var_a])) | 0x01000000000000000000000000000000000000000000;
        var_a = arg0;
        storage_map_b[var_a] = 0;
        storage_map_c[var_a] = 0;
        emit OrderCancelled(arg0, address(storage_map_h[var_a]), address(var_h), var_d.length);
        require(var_d.length);
        uint256 var_j = address(storage_map_h[var_a]);
        require(((var_d + 0x80) > 0xffffffffffffffff) | ((var_d + 0x80) < var_d));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        (bool success, bytes memory ret0) = address(var_h).{ value: storage_map_b[var_a] ether }Unresolved_a9059cbb(var_j); // call
        require(ret0.length, CustomError_5274afe7());
        require(!(address(var_h).code.length), CustomError_5274afe7());
        var_a = 0x5274afe700000000000000000000000000000000000000000000000000000000;
        store_d = 0x01;
        require(!(0x01 == var_a), CustomError_5274afe7());
        store_d = 0x01;
        store_d = 0x01;
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   Unresolved_79ba5097() public payable
    function Unresolved_79ba5097() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(address(pendingOwner) - msg.sender, CustomError_118cdaa7());
        address var_b = msg.sender;
        pendingOwner = uint96(pendingOwner);
        unresolved_8da5cb5b = var_b | (uint96(unresolved_8da5cb5b));
        emit OwnershipTransferred(address(unresolved_8da5cb5b), msg.sender);
    }
    
    /// @custom:selector    0x856652e9
    /// @custom:signature   userOrders(address arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function userOrders(address arg0, uint256 arg1) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        require(!arg1 < storage_map_b[var_a]);
        require(!arg1 < storage_map_b[var_a]);
        var_a = keccak256(var_a);
        return (storage_map_l[var_a]) >> 0;
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public payable
    function renounceOwnership() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        pendingOwner = uint96(pendingOwner);
        unresolved_8da5cb5b = uint96(unresolved_8da5cb5b);
        emit OwnershipTransferred(address(unresolved_8da5cb5b), 0);
    }
    
    /// @custom:selector    0xa083798f
    /// @custom:signature   Unresolved_a083798f(address arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a083798f(address arg0, uint256 arg1) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        var_a = arg1;
        return abi.encodePacked(storage_map_b[var_a], address(storage_map_c[var_a]));
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        pendingOwner = (uint96(pendingOwner)) | (address(arg0));
        emit OwnershipTransferStarted(address(unresolved_8da5cb5b), address(arg0));
    }
    
    /// @custom:selector    0xc562c76a
    /// @custom:signature   Unresolved_c562c76a(address arg0, uint256 arg1, address arg2, address arg3, address arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, address arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["uint256", "bytes32", "int256"]
    function Unresolved_c562c76a(address arg0, uint256 arg1, address arg2, address arg3, address arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, address arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x01c0);
        require(arg0 - (address(arg0)));
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length) < 0xe0);
        require(((var_a + 0xe0) > 0xffffffffffffffff) | ((var_a + 0xe0) < var_a));
        uint256 var_a = var_a + 0xe0;
        require(arg2 - (address(arg2)));
        require(arg3 - (address(arg3)));
        require(arg4 - (address(arg4)));
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffefc + msg.data.length) < 0x20);
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a));
        var_a = var_a + 0x20;
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffedc + msg.data.length) < 0x80);
        require(((var_a + 0x60) > 0xffffffffffffffff) | ((var_a + 0x60) < var_a));
        var_a = var_a + 0x60;
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffedc + msg.data.length) < 0x40);
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require(arg9 - (address(arg9)));
        require(arg13 > 0xffffffffffffffff);
        require(arg13 > 0xffffffffffffffff, CustomError_118cdaa7());
        require(((var_a + (uint248((0x20 + (arg13 + 0x1f)) + 0x1f))) > 0xffffffffffffffff) | ((var_a + (uint248((0x20 + (arg13 + 0x1f)) + 0x1f))) < var_a), CustomError_118cdaa7());
        var_a = var_a + (uint248((0x20 + (arg13 + 0x1f)) + 0x1f));
        var_r = msg.data[36:36];
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(store_d == 0x02, CustomError_3ee5aeb5());
        store_d = 0x02;
        require(!(address(arg0)), CustomError_1eb00b06());
        require(!(address(var_r)), CustomError_1eb00b06());
        require(!(address(var_t)), CustomError_1eb00b06());
        require(!(address(var_t).code.length), CustomError_1eb00b06());
        require(!(address(var_u)), CustomError_1eb00b06());
        require(!(address(var_u).code.length), CustomError_1eb00b06());
        require(address(var_t) == (address(var_u)), CustomError_06250401());
        require(var_v < 0x03e8, CustomError_06250401());
        require(var_v > 0x0c9f2c9cd04674edea40000000, CustomError_06250401());
        require(!(var_w), CustomError_52338c80());
        require(!var_a.length, CustomError_52338c80());
        require(var_x < 0, CustomError_52338c80());
        require(var_x == 0x8000000000000000000000000000000000000000000000000000000000000000, CustomError_52338c80());
        require(!((!0 - (var_x)) | (0x2710 == (((0 - (var_x)) * 0x2710) / (0 - (var_x))))), CustomError_52338c80());
        require(!(var_v), CustomError_52338c80());
        require(((0 - (var_x)) * 0x2710) / (var_v) > 0x07d0, CustomError_52338c80());
        require(!var_a.length, CustomError_966753c5());
        uint256 var_b = var_a.length;
        require(address(storage_map_e[var_b]), CustomError_966753c5());
        require(((var_a + 0x01c0) > 0xffffffffffffffff) | ((var_a + 0x01c0) < var_a), CustomError_ba38d3f1());
        var_a = var_a + 0x01c0;
        var_b = var_a.length;
        storage_map_m[var_b] = var_a.length;
        storage_map_n[var_b] = (uint96(storage_map_n[var_b])) | (address(var_r));
        require(!(var_t < 0x02), CustomError_ba38d3f1());
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_n[var_b] = (uint248(storage_map_n[var_b])) | (bytes1(var_t << 0xa0));
        require(!(0x03 > (var_u)), CustomError_ba38d3f1());
        require(!(0x03 > (var_u)), CustomError_ba38d3f1());
    }
    
    /// @custom:selector    0x2ce81ce9
    /// @custom:signature   Unresolved_2ce81ce9(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2ce81ce9(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_118cdaa7());
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        uint256 var_a = arg0;
        require(!(bytes1(storage_map_c[var_a] >> 0xa0) < 0x02), CustomError_81b5ad68());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(0x01 - (bytes1(storage_map_c[var_a] >> 0xa0)), CustomError_81b5ad68());
        var_a = arg0;
        require(storage_map_f[var_a] > storage_map_b[var_a], CustomError_81b5ad68());
        var_a = 0x81b5ad6800000000000000000000000000000000000000000000000000000000;
        require(!(0x03 > (bytes1(storage_map_o[var_a]))), CustomError_5fabb610());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(bytes1(storage_map_o[var_a]), CustomError_5fabb610());
        require(!(0x03 > (bytes1(storage_map_o[var_a]))), CustomError_5fabb610());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(bytes1(storage_map_o[var_a]) - 0x01, CustomError_5fabb610());
        require(storage_map_p[var_a] > (storage_map_p[var_a] + 0x093a80), CustomError_5fabb610());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(block.timestamp < (storage_map_p[var_a] + 0x093a80), CustomError_5fabb610());
        var_a = arg0;
        require(storage_map_b[var_a] - (storage_map_f[var_a]) > storage_map_b[var_a]);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_b[var_a] = storage_map_b[var_a] - (storage_map_f[var_a]);
        var_a = arg0;
        storage_map_h[var_a] = (address(storage_map_i[var_a])) | (uint96(storage_map_h[var_a]));
        var_e = 0xa7323483f3b37efb821a32d4ea34fd913b09fd4b;
        require(((var_h + 0x80) > 0xffffffffffffffff) | ((var_h + 0x80) < var_h));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        (bool success, bytes memory ret0) = address(storage_map_i[var_a]).{ value: 0 ether }Unresolved_a9059cbb(var_e); // call
        require(ret0.length, CustomError_5274afe7());
        require(!(address(storage_map_i[var_a]).code.length), CustomError_5274afe7());
        var_a = 0x5274afe700000000000000000000000000000000000000000000000000000000;
        require(storage_map_j[var_a] > (storage_map_j[var_a] + (storage_map_f[var_a])), CustomError_5274afe7());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_j[var_a] = (storage_map_j[var_a]) + (storage_map_f[var_a]);
        storage_map_p[var_a] = block.timestamp;
        emit Event_28c6d4ba(arg0, address(storage_map_i[var_a]), storage_map_f[var_a]);
        require(!(0x01 == var_a), CustomError_5274afe7());
        var_a = 0x5274afe700000000000000000000000000000000000000000000000000000000;
        require(!(0x03 > (bytes1(storage_map_o[var_a]))), CustomError_5fabb610());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(bytes1(storage_map_o[var_a]) - 0x02, CustomError_5fabb610());
    }
}