// Decompiled with heimdall 0.9.2.
// One address that runs this code: 0x1c0c8cda49eaf0304791a7258d95089b4543e6fc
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
    uint256 public constant rescueVault = 1118677760356316204302792385149220410186153586282;
    uint256 public constant wormhole = 873203266385920236502535739307761665026134648971;
    
    mapping(bytes32 => bytes32) storage_map_h;
    address public refundVerifier;
    bytes32 store_c;
    address public guardian;
    address public feeManager;
    mapping(bytes32 => bytes32) storage_map_i;
    uint256 public refundEmitterAddr;
    mapping(bytes32 => bytes32) storage_map_f;
    address public nextGuardian;
    
    error Unauthorized();
    
    /// @custom:selector    0xca5662b0
    /// @custom:signature   Unresolved_ca5662b0(bool arg0, uint256 arg1, uint256 arg2, uint16 arg3, uint256 arg4, uint256 arg5, uint64 arg6) public pure
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint16", "bytes2", "int16"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint64", "bytes8", "int64"]
    function Unresolved_ca5662b0(bool arg0, uint256 arg1, uint256 arg2, uint16 arg3, uint256 arg4, uint256 arg5, uint64 arg6) public pure {
        require(!((var_a + 0x01c0) < var_a) | ((var_a + 0x01c0) > 0xffffffffffffffff));
        require(arg0 == (bytes1(arg0)));
        require(arg3 == (uint16(arg3)));
        require(arg6 == (uint64(arg6)));
    }
    
    /// @custom:selector    0x6147435b
    /// @custom:signature   Unresolved_6147435b(address arg0, uint256 arg1, bool arg2, uint256 arg3, uint256 arg4, uint16 arg5, uint256 arg6, uint256 arg7, uint64 arg8) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint16", "bytes2", "int16"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint64", "bytes8", "int64"]
    function Unresolved_6147435b(address arg0, uint256 arg1, bool arg2, uint256 arg3, uint256 arg4, uint16 arg5, uint256 arg6, uint256 arg7, uint64 arg8) public pure {
        require(arg0 == (address(arg0)));
        require(!(msg.data.length - 0x44) < 0x01c0);
        require(!((var_a + 0x01c0) < var_a) | ((var_a + 0x01c0) > 0xffffffffffffffff));
        require(arg2 == (bytes1(arg2)));
        require(arg5 == (uint16(arg5)));
        require(arg8 == (uint64(arg8)));
    }
    
    /// @custom:selector    0xac432e63
    /// @custom:signature   Unresolved_ac432e63(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ac432e63(uint256 arg0, uint256 arg1) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff));
        require(arg1 == arg1);
        require(store_c - 0x02, "ReentrancyGuard: reentrant call");
        store_c = 0x02;
        var_c = var_c + 0x0160;
        require(!arg1);
        require(!address(refundVerifier));
        var_u = 0x20;
        (bool success, bytes memory ret0) = address(refundVerifier).Unresolved_c0fd8bde(var_u); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x60);
        require(!var_c.length > 0xffffffffffffffff);
        require(!((var_c + ret0.length) - (var_c + var_c.length)) < 0x0160);
        require(!((var_c + 0x0160) < var_c) | ((var_c + 0x0160) > 0xffffffffffffffff));
        var_c = var_c + 0x0160;
        require(var_x == (bytes1(var_x)));
        require(var_z == (uint32(var_z)));
        var_u = 0x20;
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).parseAndVerifyVM(var_u); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x60);
        require(!var_c.length > 0xffffffffffffffff);
        require(!((var_c + ret0.length) - (var_c + var_c.length)) < 0x0160);
        require(!((var_c + 0x0160) < var_c) | ((var_c + 0x0160) > 0xffffffffffffffff));
        require(var_x == (bytes1(var_x)));
    }
    
    /// @custom:selector    0x472d35b9
    /// @custom:signature   setFeeManager(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setFeeManager(address arg0) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(guardian)), CustomError_82b42900());
        feeManager = (address(arg0)) | (uint96(feeManager));
    }
    
    /// @custom:selector    0x9c3f1e90
    /// @custom:signature   orders(bytes32 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function orders(bytes32 arg0) public view returns (bytes memory) {
        uint256 var_b = arg0;
        require(bytes1(storage_map_f[var_b]) < 0x06);
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        return abi.encodePacked(bytes1(storage_map_f[var_b]), uint64(storage_map_f[var_b] / 0x0100), uint16(storage_map_f[var_b] / 0x01000000000000000000));
    }
    
    /// @custom:selector    0x2d67b5ea
    /// @custom:signature   Unresolved_2d67b5ea(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_2d67b5ea(uint256 arg0, uint256 arg1) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff));
        require(!arg1 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x119abf67
    /// @custom:signature   Unresolved_119abf67(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_119abf67(uint256 arg0) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0 > 0xffffffffffffffff), "ReentrancyGuard: reentrant call");
        require(!(((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff)), "ReentrancyGuard: reentrant call");
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f));
        require(store_c - 0x02, "ReentrancyGuard: reentrant call");
        store_c = 0x02;
        var_g = 0x20;
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).Unresolved_c0fd8bde(var_g); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x60);
        require(!var_c.length > 0xffffffffffffffff);
        require(!((var_c + ret0.length) - (var_c + var_c.length)) < 0x0160);
        require(!((var_c + 0x0160) < var_c) | ((var_c + 0x0160) > 0xffffffffffffffff));
        require(var_j == (bytes1(var_j)));
        require(var_l == (uint32(var_l)));
    }
    
    /// @custom:selector    0xa3a30834
    /// @custom:signature   Unresolved_a3a30834(address arg0, uint256 arg1, bool arg2, uint256 arg3, uint256 arg4, uint16 arg5, uint256 arg6, uint256 arg7, uint64 arg8) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint16", "bytes2", "int16"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint64", "bytes8", "int64"]
    function Unresolved_a3a30834(address arg0, uint256 arg1, bool arg2, uint256 arg3, uint256 arg4, uint16 arg5, uint256 arg6, uint256 arg7, uint64 arg8) public pure {
        require(arg0 == (address(arg0)));
        require(!(msg.data.length - 0x44) < 0x01c0);
        require(!((var_a + 0x01c0) < var_a) | ((var_a + 0x01c0) > 0xffffffffffffffff));
        require(arg2 == (bytes1(arg2)));
        require(arg5 == (uint16(arg5)));
        require(arg8 == (uint64(arg8)));
    }
    
    /// @custom:selector    0xf6203990
    /// @custom:signature   Unresolved_f6203990(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f6203990(uint256 arg0) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0 > 0xffffffffffffffff), "toUint8_outOfBounds");
        require(!(((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff)), "toUint8_outOfBounds");
        var_c = var_c + 0xc0;
        require(!(0x01 > 0x01), "toUint8_outOfBounds");
        require(!(var_c.length < 0x01), "toUint8_outOfBounds");
    }
    
    /// @custom:selector    0x459656ee
    /// @custom:signature   claimGuardian() public
    function claimGuardian() public {
        require(msg.sender == (address(nextGuardian)), CustomError_82b42900());
        guardian = (address(nextGuardian)) | (uint96(guardian));
    }
    
    /// @custom:selector    0x39f3fbd9
    /// @custom:signature   Unresolved_39f3fbd9(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_39f3fbd9(uint256 arg0) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0 > 0xffffffffffffffff), "toUint8_outOfBounds");
        require(!(((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff)), "toUint8_outOfBounds");
        var_c = var_c + 0x0100;
        require(!(0x01 > 0x01), "toUint8_outOfBounds");
        require(!(var_c.length < 0x01), "toUint8_outOfBounds");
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
        var_c = var_c + 0x0140;
        require(!(0x01 > 0x01), "toUint8_outOfBounds");
        require(!(var_c.length < 0x01), "toUint8_outOfBounds");
    }
    
    /// @custom:selector    0xb365b191
    /// @custom:signature   setEmitters(uint16[] arg0, bytes32[] arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint16", "bytes2", "int16"]
    function setEmitters(uint16[] arg0, bytes32[] arg1) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        require(!((0x04 + arg0) + 0x20) < ((0x04 + arg0) + (arg0 << 0x05) + 0x20));
        require((arg0 + 0x20) == (uint16(arg0 + 0x20)));
        require(!arg1 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x46963505
    /// @custom:signature   Unresolved_46963505(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_46963505(uint256 arg0) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0 > 0xffffffffffffffff), CustomError_82b42900());
        require(!(((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff)), CustomError_82b42900());
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f));
        require(msg.sender == (address(guardian)), CustomError_82b42900());
        var_g = 0x20;
        (bool success, bytes memory ret0) = address(refundVerifier).Unresolved_c0fd8bde(var_g); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x60);
        require(!var_c.length > 0xffffffffffffffff);
        require(!((var_c + ret0.length) - (var_c + var_c.length)) < 0x0160);
        require(!((var_c + 0x0160) < var_c) | ((var_c + 0x0160) > 0xffffffffffffffff));
        require(var_j == (bytes1(var_j)));
        require(var_l == (uint32(var_l)));
    }
    
    /// @custom:selector    0x9e70a740
    /// @custom:signature   emitters(uint16 arg0) public view returns (uint256)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function emitters(uint16 arg0) public view returns (uint256) {
        require(arg0 == (uint16(arg0)));
        uint16 var_b = arg0;
        return storage_map_f[var_b];
    }
    
    /// @custom:selector    0x919a1704
    /// @custom:signature   usedSequences(uint64 arg0) public view returns (bool)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function usedSequences(uint64 arg0) public view returns (bool) {
        require(arg0 == (uint64(arg0)));
        uint64 var_b = arg0;
        return !(!bytes1(storage_map_f[var_b]));
    }
    
    /// @custom:selector    0x3d474866
    /// @custom:signature   getOrders(bytes32[] arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getOrders(bytes32[] arg0) public view returns (bytes memory) {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_c = var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f));
        require(!((0x04 + arg0) + 0x20) < ((0x04 + arg0) + (arg0 << 0x05) + 0x20));
        require(!var_c.length > 0xffffffffffffffff);
        var_c = var_c + (0x20 + (0x20 * var_c.length));
        require(!var_c.length);
        var_c = var_c + 0x60;
        require(var_c.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        var_a = var_i;
        var_c = 0x60 + var_c;
        require(!(bytes1(storage_map_h[var_a] / 0x01)) > 0x05);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(bytes1(storage_map_h[var_a] / 0x01)) > 0x05);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(var_n < 0x06);
        return abi.encodePacked(0x20, var_c.length);
    }
    
    /// @custom:selector    0xd383e3e7
    /// @custom:signature   Unresolved_d383e3e7(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d383e3e7(uint256 arg0) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0 > 0xffffffffffffffff), "toUint8_outOfBounds");
        require(!(((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff)), "toUint8_outOfBounds");
        var_c = var_c + 0x80;
        require(!(0x01 > 0x01), "toUint8_outOfBounds");
        require(!(var_c.length < 0x01), "toUint8_outOfBounds");
    }
    
    /// @custom:selector    0xf1d3ac4f
    /// @custom:signature   Unresolved_f1d3ac4f(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f1d3ac4f(uint256 arg0) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0 > 0xffffffffffffffff), "toUint8_outOfBounds");
        require(!(((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff)), "toUint8_outOfBounds");
        var_c = var_c + 0xa0;
        require(!(0x01 > 0x01), "toUint8_outOfBounds");
        require(!(var_c.length < 0x01), "toUint8_outOfBounds");
    }
    
    /// @custom:selector    0xdae2fc12
    /// @custom:signature   Unresolved_dae2fc12(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_dae2fc12(uint256 arg0) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0 > 0xffffffffffffffff), CustomError_82b42900());
        require(!(((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff)), CustomError_82b42900());
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f));
        require(msg.sender == (address(guardian)), CustomError_82b42900());
        var_g = 0x20;
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).Unresolved_c0fd8bde(var_g); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x60);
        require(!var_c.length > 0xffffffffffffffff);
        require(!((var_c + ret0.length) - (var_c + var_c.length)) < 0x0160);
        require(!((var_c + 0x0160) < var_c) | ((var_c + 0x0160) > 0xffffffffffffffff));
        require(var_j == (bytes1(var_j)));
        require(var_l == (uint32(var_l)));
    }
    
    /// @custom:selector    0x2fcb4f04
    /// @custom:signature   changeGuardian(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function changeGuardian(address arg0) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(guardian)), CustomError_82b42900());
        nextGuardian = (address(arg0)) | (uint96(nextGuardian));
    }
}