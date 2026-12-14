// heimdall 0.9.2 (decompile), runtime code of 0x14f63914aac39eefc8184ecc62a2431cdc676b8a, read at block 26,590,000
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
    uint256 public constant GENESIS = 1796637600;
    
    mapping(bytes32 => bytes32) storage_map_g;
    bool public locked;
    bytes32 store_e;
    uint256 public partsCount;
    address store_h;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_d;
    bytes32 store_f;
    
    event Event_4f0536e4();
    event PartAdded(address);
    
    /// @custom:selector    0xb47e9c79
    /// @custom:signature   parts() public view returns (bytes memory)
    function parts() public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (0 < partsCount) {
            if (((var_c + (uint248(((var_c + 0x20) - var_c) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248(((var_c + 0x20) - var_c) + 0x1f))) < var_c)) {
                uint248 var_c = var_c + (uint248(((var_c + 0x20) - var_c) + 0x1f));
                return abi.encodePacked(0x20, var_c.length);
            }
        }
    }
    
    /// @custom:selector    0xdcd77c5f
    /// @custom:signature   isPart(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isPart(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(address(arg0) - arg0);
        address var_a = address(arg0);
        return !(!bytes1(storage_map_c[var_a]));
    }
    
    /// @custom:selector    0xf83d08ba
    /// @custom:signature   lock() public payable
    function lock() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(!(msg.sender == (address(locked))), "DineSetup: not owner");
        require(!(block.timestamp < 0x6b1683a0), "DineSetup: part genesis differs");
        require(!partsCount, "DineSetup: part genesis differs");
        locked = 0x010000000000000000000000000000000000000000 | (uint248(locked));
        require(0 < partsCount, "DineSetup: part genesis differs");
        require(!(0 < partsCount), "DineSetup: part genesis differs");
        var_a = 0x04;
        require(((var_g + 0x40) > 0xffffffffffffffff) | ((var_g + 0x40) < var_g), "DineSetup: part genesis differs");
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_g = var_g + 0x40;
        (bool success, bytes memory ret0) = address(storage_map_d[var_e] >> 0).GENESIS(); // staticcall
        require(!ret0.length, "DineSetup: part genesis differs");
        require((((0x60 + var_i) + 0x20) - 0x80) < 0x20, "DineSetup: part genesis differs");
        require(!(var_a == 0x6b1683a0), "DineSetup: part genesis differs");
        if (var_i == 0x20) {
        }
        require(ret0.length > 0xffffffffffffffff, "DineSetup: no parts");
        require(((var_g + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_g + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_g), "DineSetup: no parts");
    }
    
    /// @custom:selector    0x61c1b69a
    /// @custom:signature   Unresolved_61c1b69a() public view returns (bytes memory)
    function Unresolved_61c1b69a() public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (store_e > 0xffffffffffffffff) {
            if (((var_c + (uint248((0x20 + (store_e << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (store_e << 0x05)) + 0x1f))) < var_c)) {
                uint248 var_c = var_c + (uint248((0x20 + (store_e << 0x05)) + 0x1f));
                if (0 < store_e) {
                    if (!store_f) {
                        if (((store_f >> 0x01) < 0x20) == (store_f)) {
                            if (!store_f) {
                                if (0x01 == (store_f)) {
                                    if (0 < (store_f >> 0x01)) {
                                        if (((var_c + (uint248(((0x20 + (var_c + 0)) - var_c) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248(((0x20 + (var_c + 0)) - var_c) + 0x1f))) < var_c)) {
                                            if (((var_c + (uint248((0 - var_c) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0 - var_c) + 0x1f))) < var_c)) {
                                                return abi.encodePacked(0x20, var_c.length);
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x44b3d8c8
    /// @custom:signature   Unresolved_44b3d8c8(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_44b3d8c8(address arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(address(arg0) - arg0);
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1 > 0xffffffffffffffff);
        require(((arg1 + (arg1)) + 0x24) > msg.data.length, "DineSetup: not owner");
        require(!(msg.sender == (address(locked))), "DineSetup: not owner");
        address var_e = address(arg0);
        require(!(bytes1(storage_map_g[var_e])), "DineSetup: only lock() ends setup");
        require(!(arg1 < 0x04), "DineSetup: only lock() ends setup");
        require(0x04 > (arg1), "DineSetup: only lock() ends setup");
        require(0x04 < 0x04, "DineSetup: only lock() ends setup");
        require(!(!(uint32(msg.data[arg1 + 0x24])) == 0x6e98b0ff00000000000000000000000000000000000000000000000000000000), "DineSetup: only lock() ends setup");
        emit Event_4f0536e4(address(arg0), 0x20, (arg1));
        (bool success, bytes memory ret0) = address(arg0).transfer(0);
        require(!ret0.length);
        require(ret0.length > 0xffffffffffffffff);
        require(((var_m + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_m + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_m));
    }
    
    /// @custom:selector    0xe0c35dcf
    /// @custom:signature   addPart(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function addPart(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(address(arg0) - arg0);
        require(!(msg.sender == (address(locked))), "DineSetup: not owner");
        address var_e = address(arg0);
        require(!(!bytes1(storage_map_g[var_e])), "DineSetup: part already added");
        (bool success, bytes memory ret0) = address(arg0).setup(); // staticcall
        require(!(address(this) == 0), "DineSetup: part has another setup");
        var_e = address(arg0);
        storage_map_g[var_e] = 0x01 | (uint248(storage_map_g[var_e]));
        require(!partsCount < 0x010000000000000000);
        partsCount = partsCount + 0x01;
        require(!partsCount < partsCount);
        store_h = (address(arg0)) | (uint96(store_h));
        emit PartAdded(address(arg0));
        require(0x20 > ret0.length);
        require(((var_i + 0x20) > 0xffffffffffffffff) | ((var_i + 0x20) < var_i));
        uint256 var_i = var_i + 0x20;
        require(((var_i + 0x20) - var_i) < 0x20);
        require(address(var_i.length) - var_i.length);
    }
}