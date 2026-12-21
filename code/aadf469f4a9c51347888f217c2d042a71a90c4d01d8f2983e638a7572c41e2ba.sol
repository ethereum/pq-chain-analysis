// Decompiled with heimdall 0.9.2.
// One address that runs this code: 0xd1dc3517732c98502b5c1ba2389aca9e9016d89a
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
    uint256 public constant proxiableUUID = e07c8dba;
    uint256 public constant GMP_PRECOMPILE = 2070;
    bytes public constant UPGRADE_INTERFACE_VERSION = 0xBytes([53, 46, 48, 46, 48]);
    uint256 public constant HYDRATION_PARA_ID = 2034;
    uint256 public constant MOONBEAM_WORMHOLE_ID = 16;
    
    mapping(bytes32 => bytes32) storage_map_h;
    address public owner;
    address public wormhole;
    uint256 public landingDest;
    address store_e;
    bytes32 store_i;
    uint256 public landing;
    uint32 public emitterNonce;
    mapping(bytes32 => bytes32) storage_map_d;
    
    event BridgeInitiated(address, uint256, uint256, uint16, bytes32, uint64, uint64);
    event Upgraded(address);
    event Initialized(uint64);
    error ERC1967NonPayable();
    
    /// @custom:selector    0x2fb77ea0
    /// @custom:signature   setLandingDest(bytes32 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setLandingDest(bytes32 arg0) public {
        require(arg0 == arg0);
        require(address(msg.sender) == (address(owner / 0x01)), CustomError_30cd7471());
        landingDest = arg0;
    }
    
    /// @custom:selector    0xc6878519
    /// @custom:signature   Unresolved_c6878519(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c6878519(uint256 arg0) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248(((arg0 + 0x1f) + 0x20) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248(((arg0 + 0x1f) + 0x20) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248(((arg0 + 0x1f) + 0x20) + 0x1f));
        uint256 var_g = ((0x04 + var_c) + 0x20) - (0x04 + var_c);
        (bool success, bytes memory ret0) = address(wormhole / 0x01).Unresolved_c0fd8bde(var_g); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x60);
        require(!(var_j) > 0xffffffffffffffff);
        require(!((var_c + ret0.length) - (var_c + (var_k))) < 0x0160);
        require(!((var_c + 0x0160) > 0xffffffffffffffff) | ((var_c + 0x0160) < var_c));
        require(var_l == (bytes1(var_l)));
        require(var_n == (uint32(var_n)));
    }
    
    /// @custom:selector    0xf953cec7
    /// @custom:signature   Unresolved_f953cec7(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f953cec7(uint256 arg0) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248(((arg0 + 0x1f) + 0x20) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248(((arg0 + 0x1f) + 0x20) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248(((arg0 + 0x1f) + 0x20) + 0x1f));
        uint256 var_g = ((0x04 + var_c) + 0x20) - (0x04 + var_c);
        (bool success, bytes memory ret0) = address(wormhole / 0x01).Unresolved_c0fd8bde(var_g); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x60);
        require(!(var_j) > 0xffffffffffffffff);
        require(!((var_c + ret0.length) - (var_c + (var_k))) < 0x0160);
    }
    
    /// @custom:selector    0xd0797323
    /// @custom:signature   quoteFee(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function quoteFee(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        return storage_map_d[var_a];
    }
    
    /// @custom:selector    0x4f1ef286
    /// @custom:signature   Unresolved_4f1ef286(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f1ef286(address arg0, uint256 arg1) public payable {
        require(arg0 == (address(arg0)));
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1 > 0xffffffffffffffff), CustomError_e07c8dba());
        require(!(((var_c + (uint248(((arg1 + 0x1f) + 0x20) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248(((arg1 + 0x1f) + 0x20) + 0x1f))) < var_c)), CustomError_e07c8dba());
        uint256 var_c = var_c + (uint248(((arg1 + 0x1f) + 0x20) + 0x1f));
        require(address(this) == 0xd1dc3517732c98502b5c1ba2389aca9e9016d89a, CustomError_e07c8dba());
        require(!(address(this) == 0xd1dc3517732c98502b5c1ba2389aca9e9016d89a), CustomError_e07c8dba());
        require(address(msg.sender) == (address(owner / 0x01)), CustomError_30cd7471());
        (bool success, bytes memory ret0) = address(arg0).proxiableUUID(); // staticcall
        require(var_c == 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc, CustomError_4c9c8ce3());
        require(address(0x0ba3).code.length - 0, CustomError_4c9c8ce3());
        var_g = 0x0ba3;
        store_e = var_g | (uint96(store_e));
        emit Upgraded(0x0ba3);
        require(!(var_h > 0), CustomError_d6bda275());
        (bool success, bytes memory ret0) = address(0x0ba3).Unresolved_(var_i); // delegatecall
        require(!(ret0.length > 0), CustomError_d6bda275());
        var_c = var_c + (0x20 + ret0.length);
        if (ret0.length > 0) {
        }
        require(!(msg.value > 0), CustomError_b398979f());
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(var_j == (var_j));
        require(0x01, CustomError_4c9c8ce3());
        require(var_j == 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc, CustomError_4c9c8ce3());
        require(address(arg0).code.length - 0, CustomError_4c9c8ce3());
        store_e = (address(arg0) * 0x01) | (uint96(store_e));
        emit Upgraded(address(arg0));
        require(!(var_c.length > 0), CustomError_d6bda275());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_(var_m); // delegatecall
        require(!(ret0.length > 0), CustomError_d6bda275());
        if (ret0.length > 0) {
        }
        require(!(msg.value > 0), CustomError_b398979f());
        require(!(!(address(store_e / 0x01)) == 0xd1dc3517732c98502b5c1ba2389aca9e9016d89a), CustomError_e07c8dba());
    }
    
    /// @custom:selector    0x485cc955
    /// @custom:signature   Unresolved_485cc955(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_485cc955(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xdc9a9a1f
    /// @custom:signature   processedVaas(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function processedVaas(bytes32 arg0) public view returns (bool) {
        require(arg0 == arg0);
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_h[var_b] / 0x01));
    }
    
    /// @custom:selector    0xeffd1c90
    /// @custom:signature   authorizedEmitters(uint16 arg0) public view returns (uint256)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function authorizedEmitters(uint16 arg0) public view returns (uint256) {
        require(arg0 == (uint16(arg0)));
        uint16 var_b = arg0;
        return storage_map_h[var_b];
    }
    
    /// @custom:selector    0xc4d66de8
    /// @custom:signature   initialize(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function initialize(address arg0) public {
        require(arg0 == (address(arg0)));
        require(!(uint64(store_i / 0x01) == 0), CustomError_d7e6bcf8());
        require(!(uint64(store_i / 0x01) == 0x01), CustomError_d7e6bcf8());
        require(!(!(uint64(store_i / 0x01)) == 0), CustomError_d7e6bcf8());
        require(!(!(address(this).code.length) == 0), CustomError_d7e6bcf8());
        store_i = 0x01 | (uint192(store_i));
        require(!(!bytes1(store_i / 0x010000000000000000)), CustomError_d7e6bcf8());
        require(bytes1(store_i / 0x010000000000000000), CustomError_d7e6bcf8());
        wormhole = (address(arg0) * 0x01) | (uint96(wormhole));
        owner = (address(msg.sender) * 0x01) | (uint96(owner));
        require(!(!bytes1(store_i / 0x010000000000000000)), CustomError_d7e6bcf8());
        store_i = (0 * 0x010000000000000000) | (uint248(store_i));
        emit Initialized(0x01);
        store_i = (0x01 * 0x010000000000000000) | (uint248(store_i));
        require(bytes1(store_i / 0x010000000000000000), CustomError_d7e6bcf8());
        require(!(!(uint64(store_i / 0x01)) == 0), CustomError_f92ee8a9());
        require(!(!(uint64(store_i / 0x01)) == 0), CustomError_f92ee8a9());
        require(!(!(uint64(store_i / 0x01)) == 0), CustomError_f92ee8a9());
        store_i = 0x01 | (uint192(store_i));
        require(!(!bytes1(store_i / 0x010000000000000000)), CustomError_d7e6bcf8());
        require(bytes1(store_i / 0x010000000000000000), CustomError_d7e6bcf8());
        wormhole = (address(arg0) * 0x01) | (uint96(wormhole));
        owner = (address(msg.sender) * 0x01) | (uint96(owner));
        require(!(!bytes1(store_i / 0x010000000000000000)), CustomError_d7e6bcf8());
        store_i = (0 * 0x010000000000000000) | (uint248(store_i));
        emit Initialized(0x01);
        store_i = (0x01 * 0x010000000000000000) | (uint248(store_i));
        require(bytes1(store_i / 0x010000000000000000), CustomError_d7e6bcf8());
        if (!(uint64(store_i / 0x01)) == 0x01) {
        }
    }
    
    /// @custom:selector    0x0fa63fe4
    /// @custom:signature   assetFee(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function assetFee(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return storage_map_h[var_b];
    }
    
    /// @custom:selector    0x37322607
    /// @custom:signature   Unresolved_37322607(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_37322607(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (bytes memory) {
        require(arg0 == (address(arg0)));
        require(arg1 == arg1);
        require(arg2 == arg2);
        require(!arg3 > 0xffffffffffffffff);
        require(!(arg3) > 0xffffffffffffffff);
        require(!((var_c + (uint248(((arg3 + 0x1f) + 0x20) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248(((arg3 + 0x1f) + 0x20) + 0x1f))) < var_c));
        var_e = msg.data[36:36];
        require(arg1 - 0);
        require(landingDest - 0);
        address var_g = address(this);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(var_g); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(var_h == (var_h));
        var_a = 0x23b872dd00000000000000000000000000000000000000000000000000000000;
        address var_b = address(msg.sender);
        (bool success, bytes memory ret0) = address(arg0).gasprice_bit_ether(var_b); // call
        require(success & (var_a == 0x01), CustomError_5274afe7());
        var_m = address(this);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(var_m); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(var_h == (var_h));
        require(!(var_h - (var_h)) > (var_h));
        require(var_h - (var_h) > 0);
        require(0x07f2 > 0x3f);
        var_c = (0x20 + var_c) + 0x01;
        var_c = (0x20 + var_c) + 0x01;
        var_a = 0x095ea7b300000000000000000000000000000000000000000000000000000000;
        var_b = address(emitterNonce / 0x01);
        var_i = (var_h) - (var_h);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_095ea7b3(var_b, var_i); // call
        require(success & (var_a == 0x01));
        var_c = var_c;
        address var_aa = address(arg0);
        uint256 var_ab = (var_h) - (var_h);
        (bool success, bytes memory ret0) = address(emitterNonce / 0x01).Unresolved_c5a5ebda(var_aa, var_ab); // call
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(var_h == (uint64(var_h)));
        address var_a = address(arg0);
        require(var_h - (var_h) > storage_map_d[var_a]);
        require(!(var_h - (var_h) - storage_map_d[var_a]) > (var_h - (var_h)));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = 0xa0 + var_c;
        (bool success, bytes memory ret0) = address(wormhole / 0x01).messageFee(); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(var_h == (var_h));
        address var_bb = uint32(emitterNonce / 0x010000000000000000000000000000000000000000);
        (bool success, bytes memory ret0) = address(wormhole / 0x01).{ value: var_h }Unresolved_b19a437e(var_bb); // call
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(var_h == (uint64(var_h)));
        require(uint32(emitterNonce / 0x010000000000000000000000000000000000000000) - 0xffffffff);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        emitterNonce = (uint32((emitterNonce / 0x010000000000000000000000000000000000000000) + 0x01) * 0x010000000000000000000000000000000000000000) | (uint224(emitterNonce));
        emit BridgeInitiated(address(arg0), (var_h) - (var_h), storage_map_d[var_a], 0x10, arg2, uint64(var_h), uint64(var_h));
        return abi.encodePacked(uint64(var_h), uint64(var_h));
        require(!(!success) & (0));
        var_c = var_c;
        if (success & ((!ret0.length) & (address(arg0).code.length > 0))) {
        }
        require(0x07f2 > 0x3fff, "ScaleCodec: compact u32 overflow");
        require(0x07f2 > 0x3fffffff, "ScaleCodec: compact u32 overflow");
        require(!bytes1(!success));
        require(success & ((!ret0.length) & (address(arg0).code.length > 0)), CustomError_5274afe7());
    }
    
    /// @custom:selector    0x703bd959
    /// @custom:signature   setLanding(bytes32 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setLanding(bytes32 arg0) public {
        require(arg0 == arg0);
        require(address(msg.sender) == (address(owner / 0x01)), CustomError_30cd7471());
        landing = arg0;
    }
    
    /// @custom:selector    0xae5d344e
    /// @custom:signature   setAuthorizedEmitter(uint16 arg0, bytes32 arg1) public
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function setAuthorizedEmitter(uint16 arg0, bytes32 arg1) public {
        require(arg0 == (uint16(arg0)));
        require(arg1 == arg1);
        require(address(msg.sender) == (address(owner / 0x01)), CustomError_30cd7471());
        uint16 var_b = uint16(arg0);
        storage_map_h[var_b] = arg1;
    }
    
    /// @custom:selector    0x1e1a2d40
    /// @custom:signature   setAssetFee(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function setAssetFee(address arg0, uint256 arg1) public {
        require(arg0 == (address(arg0)));
        require(arg1 == arg1);
        require(address(msg.sender) == (address(owner / 0x01)), CustomError_30cd7471());
        address var_b = address(arg0);
        storage_map_h[var_b] = arg1;
    }
    
    /// @custom:selector    0x13af4035
    /// @custom:signature   setOwner(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setOwner(address arg0) public {
        require(arg0 == (address(arg0)));
        require(address(msg.sender) == (address(owner / 0x01)), CustomError_30cd7471());
        owner = (address(arg0) * 0x01) | (uint96(owner));
    }
}