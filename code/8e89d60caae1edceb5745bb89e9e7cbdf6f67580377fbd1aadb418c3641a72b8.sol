// Decompiled with heimdall 0.9.2.
// One address that runs this code: 0x52e26495c71d1ba2802c7bc5912ab650630028ac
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
    uint256 public constant wormholeRelayer = 224134843818461826061379561105326910101709736209;
    uint256 public constant wormhole = 873203266385920236502535739307761665026134648971;
    
    mapping(bytes32 => bytes32) storage_map_e;
    bytes32 store_a;
    bytes32 store_c;
    mapping(bytes32 => bytes32) storage_map_b;
    bytes32 store_h;
    bytes32 store_g;
    bytes32 store_f;
    mapping(bytes32 => bytes32) storage_map_d;
    
    event Deposit(uint256);
    
    /// @custom:selector    0x9a2c4566
    /// @custom:signature   Unresolved_9a2c4566(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_9a2c4566(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(address(arg0) - arg0);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(((var_c + (uint248(((0x1f + (arg2)) + 0x20) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248(((0x1f + (arg2)) + 0x20) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248(((0x1f + (arg2)) + 0x20) + 0x1f));
        require(var_c.length - 0x20);
        require(!arg1);
        address var_g = msg.sender;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_dd62ed3e(var_g); // staticcall
        require(!(!0 < arg1), "Check the token allowance");
        var_g = msg.sender;
        (bool success, bytes memory ret0) = address(arg0).{ value: 0 ether }Unresolved_23b872dd(var_g); // call
        emit Deposit(arg1);
        require(((var_c + 0xa0) > 0xffffffffffffffff) | ((var_c + 0xa0) < var_c));
        var_c = var_c + 0xa0;
        require(0 > var_c.length);
        require(ret0.length < 0x20);
        require(((var_c + 0x20) > 0xffffffffffffffff) | ((var_c + 0x20) < var_c));
        var_c = var_c + 0x20;
        require(((var_c + 0x20) - var_c) < 0x20);
        require(var_c.length - var_c.length);
        require(0x20 > ret0.length);
        require(((var_c + 0x20) > 0xffffffffffffffff) | ((var_c + 0x20) < var_c));
        var_c = var_c + 0x20;
        require(((var_c + 0x20) - var_c) < 0x20);
    }
    
    /// @custom:selector    0xc6a4fd1c
    /// @custom:signature   setCCTPDomain(uint16 arg0, uint32 arg1) public payable
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    function setCCTPDomain(uint16 arg0, uint32 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(uint16(arg0) - arg0);
        require(uint32(arg1) - arg1);
        require(msg.sender - (address(store_a)), "Not allowed to set CCTP Domain");
        uint16 var_e = uint16(arg0);
        storage_map_b[var_e] = (uint224(storage_map_b[var_e])) | (uint32(arg1));
    }
    
    /// @custom:selector    0xdd12d68b
    /// @custom:signature   setRegisteredSender(uint16 arg0, bytes32 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function setRegisteredSender(uint16 arg0, bytes32 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(uint16(arg0) - arg0);
        require(msg.sender - (address(store_c)), "Not allowed to set registered sender");
        uint16 var_f = uint16(arg0);
        storage_map_d[var_f] = arg1;
        return ;
    }
    
    /// @custom:selector    0x529dca32
    /// @custom:signature   Unresolved_529dca32(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_529dca32(uint256 arg0, uint256 arg1) public pure {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xa0);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(((var_c + (uint248(((0x1f + (arg0)) + 0x20) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248(((0x1f + (arg0)) + 0x20) + 0x1f))) < var_c));
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x3a57cd63
    /// @custom:signature   chainIdToCCTPDomain(uint16 arg0) public view returns (uint32)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function chainIdToCCTPDomain(uint16 arg0) public view returns (uint32) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(uint16(arg0) - arg0);
        uint16 var_a = uint16(arg0);
        return uint32(storage_map_e[var_a]);
    }
    
    /// @custom:selector    0x8247edd2
    /// @custom:signature   registerTokenManagerContracts(uint16 arg0, address arg1) public payable
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function registerTokenManagerContracts(uint16 arg0, address arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(uint16(arg0) - arg0);
        require(address(arg1) - arg1);
        require(!(msg.sender == (address(store_f))), "Only owner can register new chains!");
        uint16 var_f = uint16(arg0);
        storage_map_d[var_f] = (address(arg1)) | (uint96(storage_map_d[var_f]));
    }
    
    /// @custom:selector    0xff206cf8
    /// @custom:signature   getCurrentMsg() public view returns (bytes memory)
    function getCurrentMsg() public view returns (bytes memory) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        if (!store_g) {
            if (((store_g >> 0x01) < 0x20) == (store_g)) {
                if (!store_g) {
                    if (0x01 == (store_g)) {
                        if (0 < (store_g >> 0x01)) {
                            if (((var_d + (uint248(((0x20 + (var_d + 0)) - var_d) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248(((0x20 + (var_d + 0)) - var_d) + 0x1f))) < var_d)) {
                                uint248 var_d = var_d + (uint248(((0x20 + (var_d + 0)) - var_d) + 0x1f));
                                if (0 > var_d.length) {
                                    return abi.encodePacked(0x20, var_d.length);
                                    return abi.encodePacked(0x20, var_d.length);
                                    if (((var_d + (uint248((0 - var_d) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0 - var_d) + 0x1f))) < var_d)) {
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x496d76ff
    /// @custom:signature   Unresolved_496d76ff(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_496d76ff(uint256 arg0) public payable {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(((var_c + (uint248(((0x1f + (arg0)) + 0x20) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248(((0x1f + (arg0)) + 0x20) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248(((0x1f + (arg0)) + 0x20) + 0x1f));
        uint256 var_d = (arg0);
        var_e = msg.data[36:36];
        var_g = 0x20;
        require(0 > var_c.length);
        (bool success, bytes memory ret0) = address(store_h).Unresolved_c0fd8bde(var_g); // staticcall
        require(!0, "Invalid Emitter Address!");
        uint16 var_a = uint16(var_j);
        require(!(var_d == storage_map_e[var_a]), "Invalid Emitter Address!");
        var_a = var_l;
        require(!(!bytes1(storage_map_e[var_a])), "Message already processed");
        var_a = var_l;
        storage_map_e[var_a] = 0x01 | (uint248(storage_map_e[var_a]));
        require(!(!var_m < 0x08), "toUint64_outOfBounds");
        require((var_c + 0x08) < (var_c + 0x10), "toUint64_outOfBounds");
        var_c = uint248(0x1f + (var_c + 0x08));
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), "toUint64_outOfBounds");
        var_c = var_c + 0x40;
        require(0x01 == (var_c.length == var_c.length), "toUint64_outOfBounds");
        require(!0, "toUint64_outOfBounds");
        require(!(!var_m < 0x30), "toUint64_outOfBounds");
        require((var_c + 0x08) < (var_c + 0x10), "toUint64_outOfBounds");
        var_c = uint248(0x1f + (var_c + 0x08));
        require(var_c.length < 0x08, "toUint64_outOfBounds");
        if (((var_c + 0x08) + 0x20) < (var_c + 0x10)) {
        }
        require(((var_c + 0x20) < ((var_c + var_c.length) + 0x20) + 0x01) == 0x02, "actionType is not withdraw");
        require(!0x01, "actionType is not withdraw");
        if (var_e - (var_e)) {
            if (((0x20 + (var_c + 0x20)) < ((var_c + var_c.length) + 0x20) + 0x01) == 0x02) {
            }
            require(var_e - (var_e), "slice_outOfBounds");
        }
        require(((var_c + (uint248(ret0.length + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248(ret0.length + 0x1f))) < var_c));
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(((var_c + ret0.length) - var_c) < 0x60);
        require(var_c.length > 0xffffffffffffffff);
        require((var_c + ret0.length) - (var_c + var_c.length) < 0x0160);
        require(((var_c + 0x0160) > 0xffffffffffffffff) | ((var_c + 0x0160) < var_c));
        require(var_z - (bytes1(var_z)));
        require(uint32(var_aa) - (var_aa));
    }
    
    /// @custom:selector    0x5f327e1c
    /// @custom:signature   registerApplicationContracts(uint16 arg0, bytes32 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function registerApplicationContracts(uint16 arg0, bytes32 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(uint16(arg0) - arg0);
        require(!(msg.sender == (address(store_f))), "Only owner can register new chains!");
        uint16 var_f = uint16(arg0);
        storage_map_d[var_f] = arg1;
        return ;
    }
    
    /// @custom:selector    0x2b524c97
    /// @custom:signature   quoteCrossChainDeposit(uint16 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function quoteCrossChainDeposit(uint16 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(uint16(arg0) - arg0);
        uint16 var_b = uint16(arg0);
        (bool success, bytes memory ret0) = address(0x27428dd2d3dd32a4d7f7c497eaaa23130d894911).Unresolved_c23ee3c3(var_b); // staticcall
        return 0;
        require(0x40 > ret0.length);
        require(((var_e + 0x40) > 0xffffffffffffffff) | ((var_e + 0x40) < var_e));
        uint256 var_e = var_e + 0x40;
        require(((var_e + 0x40) - var_e) < 0x40);
        return var_e.length;
    }
}