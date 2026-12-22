// Decompiled with heimdall 0.9.2.
// One address that runs this code: 0xb8fc469f66bcb2735881342e27d53bad05835127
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
    uint256 public constant SOLANA_AUCTION_PROGRAM = 27985985083307407423114296770616302975850696297620858624449433928202401712276;
    uint256 public constant NATIVE_TOKEN = 1364068194842176056990105843868530818345537040110;
    uint256 public constant WORMHOLE = 873203266385920236502535739307761665026134648971;
    uint256 public constant CHAIN_ID = 2;
    
    mapping(bytes32 => bytes32) storage_map_u;
    mapping(bytes32 => bytes32) storage_map_ah;
    mapping(bytes32 => bytes32) storage_map_p;
    mapping(bytes32 => bytes32) storage_map_aj;
    mapping(bytes32 => bytes32) storage_map_z;
    mapping(bytes32 => bytes32) storage_map_s;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_w;
    mapping(bytes32 => bytes32) storage_map_ac;
    mapping(bytes32 => bytes32) storage_map_m;
    mapping(bytes32 => bytes32) storage_map_e;
    uint256 public maxOrderSize;
    mapping(bytes32 => bytes32) storage_map_t;
    mapping(bytes32 => bytes32) storage_map_q;
    mapping(bytes32 => bytes32) storage_map_y;
    mapping(bytes32 => bytes32) storage_map_x;
    mapping(bytes32 => bytes32) storage_map_ae;
    mapping(bytes32 => bytes32) storage_map_ak;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_v;
    bytes32 protocolFeeBpsl;
    mapping(bytes32 => bytes32) storage_map_k;
    mapping(bytes32 => bytes32) storage_map_l;
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_r;
    mapping(bytes32 => bytes32) storage_map_ab;
    mapping(bytes32 => bytes32) storage_map_af;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    address public admin;
    mapping(bytes32 => bytes32) storage_map_aa;
    mapping(bytes32 => bytes32) storage_map_ag;
    mapping(bytes32 => bytes32) storage_map_g;
    uint16 public protocolFeeBps;
    uint256 public minOrderSize;
    mapping(bytes32 => bytes32) storage_map_ai;
    mapping(bytes32 => bytes32) storage_map_ad;
    
    event ProtocolFeeUpdated(uint16);
    event AdminChanged(address, address);
    event OrderRefunded(bytes32, address, address, uint256);
    event TokensRecovered(address, uint256, address);
    event OrderCreated(bytes32, address, address, uint256, uint16);
    error Unauthorized();
    event EthRecovered(uint256, address);
    
    /// @custom:selector    0x79a3a178
    /// @custom:signature   createOrder(uint16 arg0, bytes32 arg1, bytes32 arg2, uint256 arg3, uint256 arg4, uint64 arg5) public payable returns (uint256)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint64", "bytes8", "int64"]
    function createOrder(uint16 arg0, bytes32 arg1, bytes32 arg2, uint256 arg3, uint256 arg4, uint64 arg5) public payable returns (uint256) {
        require(arg0 == (uint16(arg0)));
        require(arg5 == (uint64(arg5)));
        require(!(bytes1(protocolFeeBps / 0x0100000000000000000000000000000000000000000000)), CustomError_9e87fac8());
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).messageFee(); // staticcall
        uint256 var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!(((var_b + ret0.length) - var_b) < 0x20), CustomError_2c5211c6());
        require(msg.value > var_b.length, CustomError_2c5211c6());
        require(!((msg.value - var_b.length) > msg.value), CustomError_2c5211c6());
        require((msg.value - var_b.length) < minOrderSize, CustomError_2c5211c6());
        require(!((msg.value - var_b.length) < minOrderSize), CustomError_2c5211c6());
        require(uint64(arg5) > block.timestamp, CustomError_afe7f4e0());
        require(!(uint16(arg0)), CustomError_afe7f4e0());
        require(!(uint16(arg0) == 0x02), CustomError_afe7f4e0());
        var_l = keccak256(var_m);
        require(!(address(storage_map_c[var_l])), CustomError_e5914630());
        var_b = 0x0180 + var_b;
        require(!0x01 > 0x04);
        var_l = keccak256(var_m);
        storage_map_d[var_l] = var_b.length;
        storage_map_e[var_l] = (address(var_ab)) | (uint96(storage_map_e[var_l]));
        storage_map_f[var_l] = (address(var_ac)) | (uint96(storage_map_f[var_l]));
        storage_map_g[var_l] = var_ad;
        storage_map_h[var_l] = (uint16(var_ae)) | (uint240(storage_map_h[var_l]));
        storage_map_i[var_l] = var_af;
        storage_map_j[var_l] = var_ag;
        storage_map_k[var_l] = var_ah;
        storage_map_l[var_l] = var_ai;
        storage_map_m[var_l] = (uint64(var_aj)) | (uint192(storage_map_m[var_l]));
        require(!(var_ak) > 0x04);
        var_l = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_m[var_l] = (var_ak * 0x010000000000000000) | (uint184(storage_map_m[var_l]) | (uint64(var_aj)));
        storage_map_m[var_l] = (address(var_al) * 0x01000000000000000000) | (uint96(storage_map_m[var_l]));
        var_l = 0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee;
        require(!storage_map_d[var_l] > ((msg.value - var_b.length) + storage_map_d[var_l]));
        var_l = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_d[var_l] = (msg.value - var_b.length) + storage_map_d[var_l];
        var_b = 0x0160 + var_b;
        var_b = (0x20 + var_b) + 0x0160;
        uint256 var_bm = 0;
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).{ value: var_b.length }Unresolved_b19a437e(var_bm); // call
        var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!((var_b + ret0.length) - var_b) < 0x20);
        require(var_b.length == (uint64(var_b.length)));
        emit OrderCreated(keccak256(var_m), msg.sender, 0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee, msg.value - var_b.length, uint16(arg0));
        return keccak256(var_m);
        require(!(!uint16(arg0)), CustomError_afe7f4e0());
        require(!((msg.value - var_b.length) > maxOrderSize), CustomError_2c5211c6());
    }
    
    /// @custom:selector    0x16c38b3c
    /// @custom:signature   Unresolved_16c38b3c(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_16c38b3c(uint256 arg0) public {
        require(arg0 == arg0);
        require(msg.sender == (address(admin)), CustomError_82b42900());
        protocolFeeBps = (uint248(protocolFeeBps)) | (0x0100000000000000000000000000000000000000000000 * arg0);
    }
    
    /// @custom:selector    0x020624d2
    /// @custom:signature   updateProtocolFee(uint16 arg0) public
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function updateProtocolFee(uint16 arg0) public {
        require(arg0 == (uint16(arg0)));
        require(msg.sender == (address(admin)), CustomError_82b42900());
        require(!(uint16(arg0) > 0x03e8), "Fee too high");
        protocolFeeBps = (uint16(arg0) * 0x010000000000000000000000000000000000000000) | (uint240(protocolFeeBps));
        emit ProtocolFeeUpdated(uint16(arg0));
    }
    
    /// @custom:selector    0x4316dcd3
    /// @custom:signature   getMessageFee() public returns (uint256)
    function getMessageFee() public returns (uint256) {
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).messageFee(); // staticcall
        uint256 var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!((var_b + ret0.length) - var_b) < 0x20);
        return var_b.length;
    }
    
    /// @custom:selector    0x069c9fae
    /// @custom:signature   recoverTokens(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function recoverTokens(address arg0, uint256 arg1) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(admin)), CustomError_82b42900());
        require(address(arg0));
        var_a = 0x70a0823100000000000000000000000000000000000000000000000000000000;
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), CustomError_94290ab9());
        address var_d = address(arg0);
        require(!(storage_map_p[var_d] > (arg1 + storage_map_p[var_d])), CustomError_94290ab9());
        var_d = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(var_c.length < (arg1 + storage_map_p[var_d])), CustomError_94290ab9());
        (bool success, bytes memory ret0) = address(arg0).transfer(0);
        require(ret0.length == 0, CustomError_5274afe7());
        emit TokensRecovered(address(arg0), address(admin), arg1);
        require(!var_o);
        require(!((0x80 + var_o) - 0x80) < 0x20);
        require(var_a == var_a);
        var_c = var_c + (uint248(ret0.length + 0x3f));
        emit TokensRecovered(address(arg0), address(admin), arg1);
        require(!var_c.length, CustomError_5274afe7());
        require(!var_c.length, CustomError_5274afe7());
        emit TokensRecovered(address(arg0), address(admin), arg1);
    }
    
    /// @custom:selector    0x7249fbb6
    /// @custom:signature   refund(bytes32 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function refund(bytes32 arg0) public {
        require(!(bytes1(protocolFeeBps / 0x0100000000000000000000000000000000000000000000)), CustomError_9e87fac8());
        uint256 var_b = arg0;
        require(address(storage_map_q[var_b]), CustomError_769d11e4());
        require(!(bytes1(storage_map_r[var_b] / 0x010000000000000000) > 0x04), CustomError_769d11e4());
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(bytes1(storage_map_r[var_b] / 0x010000000000000000) == 0x01, CustomError_769d11e4());
        require(!(block.timestamp < (uint64(storage_map_r[var_b]))), CustomError_769d11e4());
        storage_map_r[var_b] = 0x040000000000000000 | (uint248(storage_map_r[var_b]));
        var_b = address(storage_map_s[var_b]);
        require(!(storage_map_t[var_b] - (storage_map_u[var_b]) > storage_map_t[var_b]), CustomError_90b8ec18());
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_t[var_b] = storage_map_t[var_b] - (storage_map_u[var_b]);
        require(address(storage_map_s[var_b]) + 0xffffffffffffffffffffffff1111111111111111111111111111111111111112, CustomError_90b8ec18());
        (bool success, bytes memory ret0) = address(storage_map_q[var_b]).transfer(storage_map_u[var_b]);
        require(ret0.length == 0, CustomError_90b8ec18());
        emit OrderRefunded(arg0, address(storage_map_q[var_b]), address(storage_map_s[var_b]), storage_map_u[var_b]);
        var_a = ((0x64 + var_g) - var_g) - 0x20;
        (bool success, bytes memory ret0) = address(storage_map_s[var_b]).transfer(0);
        require(ret0.length == 0, CustomError_5274afe7());
        emit OrderRefunded(arg0, address(storage_map_q[var_b]), address(storage_map_s[var_b]), storage_map_u[var_b]);
        require(!var_m);
        require(!((0x80 + var_m) - 0x80) < 0x20);
        require(var_a == var_a);
        var_g = var_g + (uint248(ret0.length + 0x3f));
        emit OrderRefunded(arg0, address(storage_map_q[var_b]), address(storage_map_s[var_b]), storage_map_u[var_b]);
        require(!var_g.length, CustomError_5274afe7());
        require(!var_g.length, CustomError_5274afe7());
        emit OrderRefunded(arg0, address(storage_map_q[var_b]), address(storage_map_s[var_b]), storage_map_u[var_b]);
    }
    
    /// @custom:selector    0xdc9a9a1f
    /// @custom:signature   processedVaas(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function processedVaas(bytes32 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_t[var_b]));
    }
    
    /// @custom:selector    0xe74b981b
    /// @custom:signature   setFeeRecipient(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setFeeRecipient(address arg0) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(admin)), CustomError_82b42900());
        require(address(arg0), "Invalid recipient");
        protocolFeeBps = (address(arg0)) | (uint96(protocolFeeBps));
    }
    
    /// @custom:selector    0xa9381d21
    /// @custom:signature   setOrderLimits(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function setOrderLimits(uint256 arg0, uint256 arg1) public {
        require(msg.sender == (address(admin)), CustomError_82b42900());
        require(!(arg0 > 0), "Invalid limits");
        require(arg1 > arg0, "Invalid limits");
        minOrderSize = arg0;
        maxOrderSize = arg1;
    }
    
    /// @custom:selector    0xf81b667e
    /// @custom:signature   createOrderERC20(address arg0, uint256 arg1, uint16 arg2, bytes32 arg3, bytes32 arg4, uint256 arg5, uint256 arg6, uint64 arg7) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint16", "bytes2", "int16"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint64", "bytes8", "int64"]
    function createOrderERC20(address arg0, uint256 arg1, uint16 arg2, bytes32 arg3, bytes32 arg4, uint256 arg5, uint256 arg6, uint64 arg7) public payable returns (uint256) {
        require(arg0 == (address(arg0)));
        require(arg2 == (uint16(arg2)));
        require(arg7 == (uint64(arg7)));
        require(!(bytes1(protocolFeeBps / 0x0100000000000000000000000000000000000000000000)), CustomError_9e87fac8());
        require(0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee == (address(arg0)), CustomError_c1ab6dc1());
        require(!(0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee == (address(arg0))), CustomError_c1ab6dc1());
        var_a = 0x1a90a21900000000000000000000000000000000000000000000000000000000;
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).messageFee(); // staticcall
        uint256 var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!(((var_b + ret0.length) - var_b) < 0x20), CustomError_5274afe7());
        require(msg.value == var_b.length, CustomError_5274afe7());
        uint256 var_e = arg1;
        var_b = 0x84 + var_b;
        (bool success, bytes memory ret0) = address(arg0).transfer(0);
        require(ret0.length == 0, CustomError_5274afe7());
        require(arg1 < minOrderSize, CustomError_2c5211c6());
        require(!(arg1 < minOrderSize), CustomError_2c5211c6());
        require(uint64(arg7) > block.timestamp, CustomError_afe7f4e0());
        require(!(uint16(arg2)), CustomError_afe7f4e0());
        require(!(uint16(arg2) == 0x02), CustomError_afe7f4e0());
        var_t = keccak256(var_u);
        require(!(address(storage_map_v[var_t])), CustomError_e5914630());
        var_b = 0x0180 + var_b;
        require(!0x01 > 0x04);
        var_t = keccak256(var_u);
        storage_map_w[var_t] = var_b.length;
        storage_map_x[var_t] = (address(var_h)) | (uint96(storage_map_x[var_t]));
        storage_map_y[var_t] = (address(var_aj)) | (uint96(storage_map_y[var_t]));
        storage_map_z[var_t] = var_ak;
        storage_map_aa[var_t] = (uint16(var_al)) | (uint240(storage_map_aa[var_t]));
        storage_map_ab[var_t] = var_am;
        storage_map_ac[var_t] = var_an;
        storage_map_ad[var_t] = var_ao;
        storage_map_ae[var_t] = var_ap;
        storage_map_af[var_t] = (uint64(var_aq)) | (uint192(storage_map_af[var_t]));
        require(!(var_ar) > 0x04);
        var_t = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_af[var_t] = (var_ar * 0x010000000000000000) | (uint184(storage_map_af[var_t]) | (uint64(var_aq)));
        storage_map_af[var_t] = (address(var_as) * 0x01000000000000000000) | (uint96(storage_map_af[var_t]));
        address var_t = address(arg0);
        require(!storage_map_w[var_t] > (arg1 + storage_map_w[var_t]));
        var_t = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_w[var_t] = var_e + storage_map_w[var_t];
        var_b = 0x0160 + var_b;
        var_b = (0x20 + var_b) + 0x0160;
        uint256 var_bt = 0;
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).{ value: var_b.length }Unresolved_b19a437e(var_bt); // call
        var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!((var_b + ret0.length) - var_b) < 0x20);
        require(var_b.length == (uint64(var_b.length)));
        emit OrderCreated(keccak256(var_u), msg.sender, address(arg0), arg1, uint16(arg2));
        return keccak256(var_u);
        require(!(!uint16(arg2)), CustomError_afe7f4e0());
        require(!var_ca);
        require(!((0x80 + var_ca) - 0x80) < 0x20);
        require(var_a == var_a);
        var_b = var_b + (uint248(ret0.length + 0x3f));
        require(!var_b.length, CustomError_5274afe7());
        require(!var_b.length, CustomError_5274afe7());
        require(!(!address(arg0)), CustomError_c1ab6dc1());
    }
    
    /// @custom:selector    0x75829def
    /// @custom:signature   transferAdmin(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferAdmin(address arg0) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(admin)), CustomError_82b42900());
        require(address(arg0), "Invalid admin");
        admin = (address(arg0)) | (uint96(admin));
        emit AdminChanged(address(admin), address(arg0));
    }
    
    /// @custom:selector    0x9c3f1e90
    /// @custom:signature   orders(bytes32 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function orders(bytes32 arg0) public view returns (bytes memory) {
        uint256 var_b = arg0;
        require(bytes1(storage_map_r[var_b] / 0x010000000000000000) < 0x05);
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        return abi.encodePacked(storage_map_t[var_b], address(storage_map_q[var_b]), address(storage_map_s[var_b]), storage_map_u[var_b], uint16(storage_map_ag[var_b]), storage_map_ah[var_b], storage_map_ai[var_b], storage_map_aj[var_b], storage_map_ak[var_b], uint64(storage_map_r[var_b]), bytes1(storage_map_r[var_b] / 0x010000000000000000), address(storage_map_r[var_b] / 0x01000000000000000000));
    }
    
    /// @custom:selector    0x4e25b08b
    /// @custom:signature   recoverEth(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function recoverEth(uint256 arg0) public {
        require(msg.sender == (address(admin)), CustomError_82b42900());
        require(!(protocolFeeBpsl > (arg0 + protocolFeeBpsl)), CustomError_94290ab9());
        require(!(address(this).balance < (arg0 + protocolFeeBpsl)), CustomError_94290ab9());
        (bool success, bytes memory ret0) = address(admin).transfer(arg0);
        require(ret0.length == 0, "Transfer failed");
        emit EthRecovered(address(admin), arg0);
    }
    
    /// @custom:selector    0xd8fb9337
    /// @custom:signature   totalLocked(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function totalLocked(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return storage_map_t[var_b];
    }
    
    /// @custom:selector    0x06ee39e6
    /// @custom:signature   Unresolved_06ee39e6(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_06ee39e6(uint256 arg0) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!(bytes1(protocolFeeBps / 0x0100000000000000000000000000000000000000000000)), CustomError_9e87fac8());
        var_b = 0x20;
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).Unresolved_c0fd8bde(var_b); // staticcall
        uint256 var_f = var_f + (uint248(ret0.length + 0x1f));
        require(!((var_f + ret0.length) - var_f) < 0x60);
        require(!var_f.length > 0xffffffffffffffff);
        require(!((var_f + ret0.length) - (var_f + var_f.length)) < 0x0160);
        require(!((var_f + 0x0160) < var_f) | ((var_f + 0x0160) > 0xffffffffffffffff));
        require(var_i == (bytes1(var_i)));
        require(var_k == (uint32(var_k)));
    }
}