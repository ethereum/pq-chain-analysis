// Decompiled with heimdall 0.9.2.
// One address that runs this code: 0x43e5c369163395b9da8ba855f8fbc2edd25cecc2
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
    uint256 public constant auctionAddr = 57550588546783616916512355034474578429820251397761458922526512925527406817788;
    uint256 public constant wormhole = 873203266385920236502535739307761665026134648971;
    uint256 public constant solanaEmitter = 112824408880686941605560367983522411698053732455744093725864583804728012540485;
    uint256 public constant auctionChainId = 1;
    
    mapping(bytes32 => bytes32) storage_map_l;
    mapping(bytes32 => bytes32) storage_map_h;
    bytes32 store_c;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    mapping(bytes32 => bytes32) storage_map_m;
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_e;
    address public guardian;
    mapping(bytes32 => bytes32) storage_map_n;
    bool public consistencyLevel;
    address public nextGuardian;
    mapping(bytes32 => bytes32) storage_map_o;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_k;
    
    error InvalidAction();
    
    /// @custom:selector    0x538ee295
    /// @custom:signature   setConsistencyLevel(uint8 arg0) public
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function setConsistencyLevel(uint8 arg0) public {
        require(arg0 == (bytes1(arg0)));
        require(msg.sender == (address(guardian)), CustomError_82b42900());
        consistencyLevel = (uint248(consistencyLevel)) | (0x010000000000000000000000000000000000000000 * (bytes1(arg0)));
    }
    
    /// @custom:selector    0x15abef05
    /// @custom:signature   Unresolved_15abef05(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint64 arg4) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint64", "bytes8", "int64"]
    function Unresolved_15abef05(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint64 arg4) public pure {
        require(arg0 == (address(arg0)));
        require(!(msg.data.length - 0x44) < 0x01a0);
        require(!((var_a + 0x01a0) < var_a) | ((var_a + 0x01a0) > 0xffffffffffffffff));
        require(arg4 == (uint64(arg4)));
    }
    
    /// @custom:selector    0xfeea83f1
    /// @custom:signature   Unresolved_feea83f1(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_feea83f1(uint256 arg0) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0 > 0xffffffffffffffff), "ReentrancyGuard: reentrant call");
        require(!(((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff)), "ReentrancyGuard: reentrant call");
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f));
        require(!(store_c == 0x02), "ReentrancyGuard: reentrant call");
        store_c = 0x02;
        var_g = 0x20;
        require(!0 > var_c.length);
        require(address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).code.length);
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).Unresolved_c0fd8bde(var_g); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x60);
        require(!var_c.length > 0xffffffffffffffff);
        require(!((var_c + ret0.length) - (var_c + var_c.length)) < 0x0160);
        require(!((var_c + 0x0160) < var_c) | ((var_c + 0x0160) > 0xffffffffffffffff));
        require(var_j == (bytes1(var_j)));
        require(var_l == (uint32(var_l)));
    }
    
    /// @custom:selector    0x488c3591
    /// @custom:signature   Unresolved_488c3591(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_488c3591(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f));
        require(arg3 == arg3);
        require(!(store_c == 0x02), "ReentrancyGuard: reentrant call");
        store_c = 0x02;
        var_g = 0x20;
        require(!0 > var_c.length);
        require(address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).code.length);
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).Unresolved_c0fd8bde(var_g); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x60);
        require(!var_c.length > 0xffffffffffffffff);
        require(!((var_c + ret0.length) - (var_c + var_c.length)) < 0x0160);
        require(!((var_c + 0x0160) < var_c) | ((var_c + 0x0160) > 0xffffffffffffffff));
        require(var_j == (bytes1(var_j)));
        require(var_l == (uint32(var_l)));
    }
    
    /// @custom:selector    0x7226f4e0
    /// @custom:signature   Unresolved_7226f4e0(uint256 arg0, uint256 arg1, uint16 arg2, uint256 arg3, bool arg4, uint256 arg5, uint256 arg6, uint64 arg7) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint16", "bytes2", "int16"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint64", "bytes8", "int64"]
    function Unresolved_7226f4e0(uint256 arg0, uint256 arg1, uint16 arg2, uint256 arg3, bool arg4, uint256 arg5, uint256 arg6, uint64 arg7) public pure {
        require(arg2 == (uint16(arg2)));
        require(arg4 == (bytes1(arg4)));
        require(!(msg.data.length - 0xa4) < 0x01a0);
        require(!((var_a + 0x01a0) < var_a) | ((var_a + 0x01a0) > 0xffffffffffffffff));
        require(arg7 == (uint64(arg7)));
    }
    
    /// @custom:selector    0x81b152c0
    /// @custom:signature   unlockMsgs(bytes32 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function unlockMsgs(bytes32 arg0) public view returns (bytes memory) {
        uint256 var_b = arg0;
        return abi.encodePacked(bytes1(storage_map_d[var_b]), storage_map_e[var_b], uint16(storage_map_f[var_b]), storage_map_g[var_b], storage_map_h[var_b]);
    }
    
    /// @custom:selector    0x9c3f1e90
    /// @custom:signature   orders(bytes32 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function orders(bytes32 arg0) public view returns (bytes memory) {
        uint256 var_b = arg0;
        require(bytes1(storage_map_d[var_b]) < 0x05);
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        return abi.encodePacked(bytes1(storage_map_d[var_b]), uint64(storage_map_d[var_b] / 0x0100), uint16(storage_map_d[var_b] / 0x01000000000000000000));
    }
    
    /// @custom:selector    0x472d35b9
    /// @custom:signature   setFeeManager(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setFeeManager(address arg0) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(guardian)), CustomError_82b42900());
        consistencyLevel = (address(arg0)) | (uint96(consistencyLevel));
    }
    
    /// @custom:selector    0xb866e173
    /// @custom:signature   Unresolved_b866e173(uint256 arg0, uint256 arg1, uint64 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint64", "bytes8", "int64"]
    function Unresolved_b866e173(uint256 arg0, uint256 arg1, uint64 arg2) public pure {
        require(!((var_a + 0x01a0) < var_a) | ((var_a + 0x01a0) > 0xffffffffffffffff));
        require(arg2 == (uint64(arg2)));
    }
    
    /// @custom:selector    0x526bb865
    /// @custom:signature   Unresolved_526bb865(uint256 arg0, uint256 arg1, uint256 arg2, uint64 arg3) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint64", "bytes8", "int64"]
    function Unresolved_526bb865(uint256 arg0, uint256 arg1, uint256 arg2, uint64 arg3) public pure {
        require(!(msg.data.length - 0x24) < 0x01a0);
        require(!((var_a + 0x01a0) < var_a) | ((var_a + 0x01a0) > 0xffffffffffffffff));
        require(arg3 == (uint64(arg3)));
    }
    
    /// @custom:selector    0x97b6e003
    /// @custom:signature   Unresolved_97b6e003(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_97b6e003(uint256 arg0) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0 > 0xffffffffffffffff), "ReentrancyGuard: reentrant call");
        require(!(((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff)), "ReentrancyGuard: reentrant call");
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f));
        require(!(store_c == 0x02), "ReentrancyGuard: reentrant call");
        store_c = 0x02;
        var_g = 0x20;
        require(!0 > var_c.length);
        require(address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).code.length);
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).Unresolved_c0fd8bde(var_g); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x60);
        require(!var_c.length > 0xffffffffffffffff);
        require(!((var_c + ret0.length) - (var_c + var_c.length)) < 0x0160);
        require(!((var_c + 0x0160) < var_c) | ((var_c + 0x0160) > 0xffffffffffffffff));
        require(var_j == (bytes1(var_j)));
        require(var_l == (uint32(var_l)));
    }
    
    /// @custom:selector    0x119abf67
    /// @custom:signature   Unresolved_119abf67(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_119abf67(uint256 arg0) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0 > 0xffffffffffffffff), "ReentrancyGuard: reentrant call");
        require(!(((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff)), "ReentrancyGuard: reentrant call");
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f));
        require(!(store_c == 0x02), "ReentrancyGuard: reentrant call");
        store_c = 0x02;
        var_g = 0x20;
        require(!0 > var_c.length);
        require(address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).code.length);
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).Unresolved_c0fd8bde(var_g); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x60);
        require(!var_c.length > 0xffffffffffffffff);
        require(!((var_c + ret0.length) - (var_c + var_c.length)) < 0x0160);
        require(!((var_c + 0x0160) < var_c) | ((var_c + 0x0160) > 0xffffffffffffffff));
        require(var_j == (bytes1(var_j)));
        require(var_l == (uint32(var_l)));
    }
    
    /// @custom:selector    0x39f3fbd9
    /// @custom:signature   Unresolved_39f3fbd9(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_39f3fbd9(uint256 arg0) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0 > 0xffffffffffffffff), "toUint8_outOfBounds");
        require(!(((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff)), "toUint8_outOfBounds");
        var_c = var_c + 0x0100;
        require(!(0x01 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff), "toUint8_outOfBounds");
        require(!(var_c.length < 0x01), "toUint8_outOfBounds");
    }
    
    /// @custom:selector    0x459656ee
    /// @custom:signature   claimGuardian() public
    function claimGuardian() public {
        require(msg.sender == (address(nextGuardian)), CustomError_82b42900());
        guardian = (address(nextGuardian)) | (uint96(guardian));
    }
    
    /// @custom:selector    0x4a85d788
    /// @custom:signature   postBatch(bytes32[] arg0) public payable returns (uint64)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function postBatch(bytes32[] arg0) public payable returns (uint64) {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0 > 0xffffffffffffffff), CustomError_4a7f394f());
        require(!(((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff)), CustomError_4a7f394f());
        uint256 var_c = var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f));
        require(!(0 < (arg0)), CustomError_4a7f394f());
        var_a = var_h;
        var_c = var_c + 0xa0;
        require(0x02 == (bytes1(storage_map_j[var_a])), CustomError_4a7f394f());
        var_c = 0x62 + (0x20 + var_c);
        require(!(0 > var_c.length), CustomError_4a7f394f());
        require(!(0 > var_c.length), CustomError_4a7f394f());
        var_c = var_c.length + ((0x20 + var_c) + var_c.length);
        require(!(0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff), CustomError_4a7f394f());
        uint256 var_aa = 0;
        var_ab = 0x60;
        require(!0 > var_c.length);
        bytes1 var_ae = bytes1(consistencyLevel / 0x010000000000000000000000000000000000000000);
        require(address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).code.length);
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).{ value: msg.value }publishMessage(var_aa, var_ab, var_ae); // call
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(var_c.length == (uint64(var_c.length)));
        return uint64(var_c.length);
        if (!0x20 > var_c.length) {
        }
    }
    
    /// @custom:selector    0xbedb86fb
    /// @custom:signature   Unresolved_bedb86fb(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_bedb86fb(uint256 arg0) public {
        require(arg0 == arg0);
        require(msg.sender == (address(guardian)), CustomError_82b42900());
        nextGuardian = (uint248(nextGuardian)) | (0x010000000000000000000000000000000000000000 * arg0);
    }
    
    /// @custom:selector    0xa5e1ea7d
    /// @custom:signature   Unresolved_a5e1ea7d(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_a5e1ea7d(uint256 arg0) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0 > 0xffffffffffffffff), "toUint8_outOfBounds");
        require(!(((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff)), "toUint8_outOfBounds");
        var_c = var_c + 0xa0;
        require(!(0x01 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff), "toUint8_outOfBounds");
        require(!(var_c.length < 0x01), "toUint8_outOfBounds");
    }
    
    /// @custom:selector    0x8e8d142b
    /// @custom:signature   Unresolved_8e8d142b(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint64 arg4) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint64", "bytes8", "int64"]
    function Unresolved_8e8d142b(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint64 arg4) public pure {
        require(arg0 == (address(arg0)));
        require(!(msg.data.length - 0x44) < 0x01a0);
        require(!((var_a + 0x01a0) < var_a) | ((var_a + 0x01a0) > 0xffffffffffffffff));
        require(arg4 == (uint64(arg4)));
    }
    
    /// @custom:selector    0x3d474866
    /// @custom:signature   getOrders(bytes32[] arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getOrders(bytes32[] arg0) public view returns (bytes memory) {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_c = var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f));
        require(!0 < (arg0));
        require(!var_c.length > 0xffffffffffffffff);
        var_c = var_c + (0x20 + (0x20 * var_c.length));
        require(!var_c.length);
        var_c = var_c + 0x60;
        require(var_c.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        var_a = var_i;
        var_c = 0x60 + var_c;
        require(!(bytes1(storage_map_o[var_a] / 0x01)) > 0x04);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(bytes1(storage_map_o[var_a] / 0x01)) > 0x04);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        require(var_n < 0x05);
        return abi.encodePacked(0x20, var_c.length);
    }
    
    /// @custom:selector    0x2fcb4f04
    /// @custom:signature   changeGuardian(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function changeGuardian(address arg0) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(guardian)), CustomError_82b42900());
        nextGuardian = (address(arg0)) | (uint96(nextGuardian));
    }
    
    /// @custom:selector    0xf1d3ac4f
    /// @custom:signature   Unresolved_f1d3ac4f(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f1d3ac4f(uint256 arg0) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0 > 0xffffffffffffffff), "toUint8_outOfBounds");
        require(!(((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff)), "toUint8_outOfBounds");
        var_c = var_c + 0x01c0;
        require(!(0x01 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff), "toUint8_outOfBounds");
        require(!(var_c.length < 0x01), "toUint8_outOfBounds");
    }
}