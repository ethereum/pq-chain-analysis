// Decompiled with heimdall 0.9.2.
// One address that runs this code: 0xfb133585e9e4a0d4437466de6f0d6db45a30e575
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
    address public wormhole;
    address public wormholeRelayer;
    mapping(bytes32 => bytes32) storage_map_e;
    address public getSafe;
    address public circleMessageTransmitter;
    address public unresolved_8a2e90b1;
    bool public unresolved_bf75bd79;
    address public wormholeTokenBridge;
    address public unresolved_18a4053a;
    address public usdcToken;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_l;
    
    event Event_2f2ebf90();
    event Event_6961a922();
    event WormholeEnabledChanged(bool);
    event Event_a561cf8b();
    error InvalidEmitterAddress();
    event Pause(bool);
    event Event_131517b6();
    
    /// @custom:selector    0x15324f4c
    /// @custom:signature   Unresolved_15324f4c(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_15324f4c(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(!(address(unresolved_8a2e90b1)), CustomError_9685abae());
        require(address(unresolved_8a2e90b1) == msg.sender, CustomError_9685abae());
        circleMessageTransmitter = (address(arg0)) | (uint96(circleMessageTransmitter));
        (bool success, bytes memory ret0) = address(getSafe / 0x01).admin(); // staticcall
        uint256 var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!((var_b + ret0.length) - var_b) < 0x20);
        require(var_b.length == (address(var_b.length)));
    }
    
    /// @custom:selector    0x338bb678
    /// @custom:signature   Unresolved_338bb678(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_338bb678(uint256 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_d[var_b]));
    }
    
    /// @custom:selector    0x80eb3239
    /// @custom:signature   isVAAConsumed(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function isVAAConsumed(bytes32 arg0) public view returns (bool) {
        uint256 var_a = arg0;
        return !(!bytes1(storage_map_e[var_a]));
    }
    
    /// @custom:selector    0x069c9fae
    /// @custom:signature   recoverTokens(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function recoverTokens(address arg0, uint256 arg1) public payable {
        require(arg0 == (address(arg0)));
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), CustomError_ea5d71ed());
        require(!arg1, CustomError_ea5d71ed());
        require(!(arg1 > var_c.length), CustomError_ea5d71ed());
        require(!address(unresolved_8a2e90b1));
        address var_e = address(unresolved_8a2e90b1);
        (bool success, bytes memory ret0) = address(arg0).{ value: 0 ether }Unresolved_a9059cbb(var_e); // call
        require(!ret0.length, CustomError_5274afe7());
        require(!(!address(arg0).code.length), CustomError_5274afe7());
        require(!(!0x01 == var_k), CustomError_5274afe7());
        (bool success, bytes memory ret0) = address(getSafe / 0x01).admin(); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(var_c.length == (address(var_c.length)));
        var_f = address(var_c.length);
        (bool success, bytes memory ret0) = address(arg0).{ value: 0 ether }Unresolved_a9059cbb(var_f); // call
        require(!ret0.length, CustomError_5274afe7());
        require(!(!address(arg0).code.length), CustomError_5274afe7());
        require(!(!0x01 == var_k), CustomError_5274afe7());
    }
    
    /// @custom:selector    0xd0436f61
    /// @custom:signature   Unresolved_d0436f61(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d0436f61(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x1a43c5ff
    /// @custom:signature   Unresolved_1a43c5ff(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1a43c5ff(uint256 arg0, uint256 arg1) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!arg1 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x05fc5155
    /// @custom:signature   Unresolved_05fc5155(uint16 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_05fc5155(uint16 arg0, uint256 arg1) public payable {
        require(arg0 == (uint16(arg0)));
        require(!(address(unresolved_8a2e90b1)), CustomError_9685abae());
        require(address(unresolved_8a2e90b1) == msg.sender, CustomError_9685abae());
        require(arg1, CustomError_d08bf9e1());
        uint16 var_b = uint16(arg0);
        storage_map_d[var_b] = arg1;
        emit Event_2f2ebf90(uint16(arg0), arg1);
        (bool success, bytes memory ret0) = address(getSafe / 0x01).admin(); // staticcall
        uint256 var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!((var_d + ret0.length) - var_d) < 0x20);
        require(var_d.length == (address(var_d.length)));
    }
    
    /// @custom:selector    0x14552b26
    /// @custom:signature   Unresolved_14552b26(address arg0) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_14552b26(address arg0) public view returns (address) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return address(storage_map_d[var_b]);
    }
    
    /// @custom:selector    0x1952b73e
    /// @custom:signature   registeredEmitters(uint16 arg0) public view returns (uint256)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function registeredEmitters(uint16 arg0) public view returns (uint256) {
        require(arg0 == (uint16(arg0)));
        uint16 var_b = arg0;
        return storage_map_d[var_b];
    }
    
    /// @custom:selector    0x786375b6
    /// @custom:signature   Unresolved_786375b6(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_786375b6(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(!(address(unresolved_8a2e90b1)), CustomError_9685abae());
        require(address(unresolved_8a2e90b1) == msg.sender, CustomError_9685abae());
        unresolved_8a2e90b1 = (address(arg0)) | (uint96(unresolved_8a2e90b1));
        emit Event_6961a922(address(unresolved_8a2e90b1), address(arg0));
        (bool success, bytes memory ret0) = address(getSafe / 0x01).admin(); // staticcall
        uint256 var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!((var_b + ret0.length) - var_b) < 0x20);
        require(var_b.length == (address(var_b.length)));
    }
    
    /// @custom:selector    0xf235fae7
    /// @custom:signature   Unresolved_f235fae7(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f235fae7(uint256 arg0) public payable {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0 > 0xffffffffffffffff), CustomError_ab35696f());
        require(!(((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff)), CustomError_ab35696f());
        require(!(bytes1(unresolved_bf75bd79 / 0x0100)), CustomError_ab35696f());
        require(bytes1(unresolved_bf75bd79));
        (bool success, bytes memory ret0) = address(getSafe / 0x01).paused(); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(var_c.length == var_c.length);
        require(!var_c.length);
        var_h = 0x20;
        (bool success, bytes memory ret0) = address(wormhole).Unresolved_c0fd8bde(var_h); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x60);
        require(!var_c.length > 0xffffffffffffffff);
        require(!((var_c + ret0.length) - (var_c + var_c.length)) < 0x0160);
        require(!((var_c + 0x0160) < var_c) | ((var_c + 0x0160) > 0xffffffffffffffff));
        require(var_k == (bytes1(var_k)));
        require(var_m == (uint32(var_m)));
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   pause() public payable
    function pause() public payable {
        require(!(address(unresolved_8a2e90b1)), CustomError_9685abae());
        require(address(unresolved_8a2e90b1) == msg.sender, CustomError_9685abae());
        unresolved_bf75bd79 = 0x0100 | (uint248(unresolved_bf75bd79));
        emit Pause(0x01);
        (bool success, bytes memory ret0) = address(getSafe / 0x01).admin(); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(var_c.length == (address(var_c.length)));
    }
    
    /// @custom:selector    0x5d886f22
    /// @custom:signature   setUsdcToken(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setUsdcToken(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(!(address(unresolved_8a2e90b1)), CustomError_9685abae());
        require(address(unresolved_8a2e90b1) == msg.sender, CustomError_9685abae());
        usdcToken = (address(arg0)) | (uint96(usdcToken));
        (bool success, bytes memory ret0) = address(getSafe / 0x01).admin(); // staticcall
        uint256 var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!((var_b + ret0.length) - var_b) < 0x20);
        require(var_b.length == (address(var_b.length)));
    }
    
    /// @custom:selector    0x6bcd78d2
    /// @custom:signature   Unresolved_6bcd78d2(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6bcd78d2(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(!(address(unresolved_8a2e90b1)), CustomError_9685abae());
        require(address(unresolved_8a2e90b1) == msg.sender, CustomError_9685abae());
        address var_b = address(arg0);
        storage_map_d[var_b] = uint96(storage_map_d[var_b]);
        emit Event_a561cf8b(address(arg0));
        (bool success, bytes memory ret0) = address(getSafe / 0x01).admin(); // staticcall
        uint256 var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!((var_d + ret0.length) - var_d) < 0x20);
        require(var_d.length == (address(var_d.length)));
    }
    
    /// @custom:selector    0xcd7a99f3
    /// @custom:signature   Unresolved_cd7a99f3(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_cd7a99f3(uint256 arg0) public payable {
        require(arg0 == arg0);
        require(!(address(unresolved_8a2e90b1)), CustomError_9685abae());
        require(address(unresolved_8a2e90b1) == msg.sender, CustomError_9685abae());
        unresolved_bf75bd79 = arg0 | (uint248(unresolved_bf75bd79));
        emit WormholeEnabledChanged(arg0);
        (bool success, bytes memory ret0) = address(getSafe / 0x01).admin(); // staticcall
        uint256 var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!((var_b + ret0.length) - var_b) < 0x20);
        require(var_b.length == (address(var_b.length)));
    }
    
    /// @custom:selector    0xa31fe409
    /// @custom:signature   consumedVAAs(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function consumedVAAs(bytes32 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_d[var_b]));
    }
    
    /// @custom:selector    0x3509e5bb
    /// @custom:signature   Unresolved_3509e5bb(uint32 arg0, uint256 arg1) public view returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_3509e5bb(uint32 arg0, uint256 arg1) public view returns (bool) {
        require(arg0 == (uint32(arg0)));
        var_e = keccak256(var_f);
        return !(!bytes1(storage_map_l[var_e]));
    }
    
    /// @custom:selector    0x41d65852
    /// @custom:signature   Unresolved_41d65852(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_41d65852(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x24816abb
    /// @custom:signature   getRegisteredEmitter(uint16 arg0) public view returns (uint256)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function getRegisteredEmitter(uint16 arg0) public view returns (uint256) {
        require(arg0 == (uint16(arg0)));
        uint16 var_a = uint16(arg0);
        return storage_map_e[var_a];
    }
    
    /// @custom:selector    0x1459457a
    /// @custom:signature   Unresolved_1459457a(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1459457a(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xe6960b34
    /// @custom:signature   Unresolved_e6960b34(uint16 arg0) public payable
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function Unresolved_e6960b34(uint16 arg0) public payable {
        require(arg0 == (uint16(arg0)));
        require(!(address(unresolved_8a2e90b1)), CustomError_9685abae());
        require(address(unresolved_8a2e90b1) == msg.sender, CustomError_9685abae());
        uint16 var_b = uint16(arg0);
        storage_map_d[var_b] = 0;
        emit Event_131517b6(uint16(arg0));
        (bool success, bytes memory ret0) = address(getSafe / 0x01).admin(); // staticcall
        uint256 var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!((var_d + ret0.length) - var_d) < 0x20);
        require(var_d.length == (address(var_d.length)));
    }
    
    /// @custom:selector    0x8ff3dad5
    /// @custom:signature   Unresolved_8ff3dad5(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_8ff3dad5(uint256 arg0, uint256 arg1) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!arg1 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x986e2194
    /// @custom:signature   Unresolved_986e2194(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_986e2194(uint256 arg0) public payable {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f));
        var_g = 0x20;
        (bool success, bytes memory ret0) = address(wormhole).Unresolved_c0fd8bde(var_g); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x60);
        require(!var_c.length > 0xffffffffffffffff);
        require(!((var_c + ret0.length) - (var_c + var_c.length)) < 0x0160);
        require(!((var_c + 0x0160) < var_c) | ((var_c + 0x0160) > 0xffffffffffffffff));
        require(var_j == (bytes1(var_j)));
        require(var_l == (uint32(var_l)));
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   unpause() public payable
    function unpause() public payable {
        require(!(address(unresolved_8a2e90b1)), CustomError_9685abae());
        require(address(unresolved_8a2e90b1) == msg.sender, CustomError_9685abae());
        unresolved_bf75bd79 = uint248(unresolved_bf75bd79);
        emit Pause(0);
        (bool success, bytes memory ret0) = address(getSafe / 0x01).admin(); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(var_c.length == (address(var_c.length)));
    }
    
    /// @custom:selector    0xb331bed6
    /// @custom:signature   Unresolved_b331bed6(address arg0) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b331bed6(address arg0) public view returns (address) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        return address(storage_map_e[var_a]);
    }
}