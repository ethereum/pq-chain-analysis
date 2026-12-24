// heimdall 0.9.2 (decompile), runtime code of 0x438fa757def8840924c87322d25059ebe8fd465d, read at block 26,680,000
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
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_a;
    bytes32 store_e;
    mapping(bytes32 => bytes32) storage_map_b;
    bytes32 store_d;
    
    event Event_4d606460();
    error CustomError_00000000();
    event Event_f5681f9d();
    
    /// @custom:selector    0x9ed55403
    /// @custom:signature   Unresolved_9ed55403(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9ed55403(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x34028138
    /// @custom:signature   Unresolved_34028138(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint64 arg5, uint64 arg6) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint64", "bytes8", "int64"]
    /// @param              arg6 ["uint64", "bytes8", "int64"]
    function Unresolved_34028138(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint64 arg5, uint64 arg6) public view returns (uint256) {
        require(!0x20 < 0x20);
        require(arg0 == (address(arg0)));
        require(!0x20 < 0x20);
        require(arg1 == (address(arg1)));
        require(!0x20 < 0x20);
        require(arg5 == (uint64(arg5)));
        require(!0x20 < 0x20);
        require(arg6 == (uint64(arg6)));
        uint256 var_j = 0x0120 + var_j;
        require(!0x438fa757def8840924c87322d25059ebe8fd465d == address(this));
        require(!block.chainid == 0x01);
        var_j = 0xc0 + var_j;
        return keccak256(var_u);
        return keccak256(var_u);
        require(!0x438fa757def8840924c87322d25059ebe8fd465d == address(this));
        return keccak256(var_u);
        return keccak256(var_u);
    }
    
    /// @custom:selector    0x69328dec
    /// @custom:signature   Unresolved_69328dec(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_69328dec(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x08331a8b
    /// @custom:signature   Unresolved_08331a8b(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_08331a8b(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x09cae2c8
    /// @custom:signature   Unresolved_09cae2c8(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_09cae2c8(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x1fa5d6a4
    /// @custom:signature   Unresolved_1fa5d6a4(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1fa5d6a4(address arg0) public {
        require(arg0 == (address(arg0)));
        var_a = address(arg0);
        storage_map_a[var_a] = uint96(storage_map_a[var_a]);
        storage_map_b[var_a] = address(storage_map_b[var_a]);
        storage_map_c[var_a] = uint64(storage_map_c[var_a]);
        emit Event_4d606460(msg.sender, address(arg0), 0, 0, 0, 0);
    }
    
    /// @custom:selector    0xf340fa01
    /// @custom:signature   Unresolved_f340fa01(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f340fa01(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(!(address(arg0)), CustomError_2c5211c6());
        require(!(address(arg0) == (address(msg.sender))), CustomError_2c5211c6());
        require(0 - msg.value, CustomError_2c5211c6());
        var_a = address(arg0);
        require(!(address(msg.value) + (address(storage_map_b[var_a])) > 0xffffffffffffffffffffffffffffffff), CustomError_2c5211c6());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_b[var_a] = (address(msg.value + (storage_map_b[var_a])) * 0x01) | (address(storage_map_b[var_a]));
        emit Event_f5681f9d(address(msg.sender), address(arg0), msg.value, address(storage_map_b[var_a]));
    }
    
    /// @custom:selector    0xe96bc37b
    /// @custom:signature   Unresolved_e96bc37b(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e96bc37b(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xd2766d75
    /// @custom:signature   Unresolved_d2766d75(uint256 arg0, uint64 arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint64", "bytes8", "int64"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_d2766d75(uint256 arg0, uint64 arg1, uint256 arg2) public {
        require(!arg7 > 0xffffffffffffffff);
        require(!(arg7) > 0xffffffffffffffff);
        require(store_d - 0x02, CustomError_3ee5aeb5());
        store_d = 0x02;
        require(!0x20 < 0x20);
        require(arg6 == (uint64(arg6)));
        require(!block.timestamp > (uint64(arg6)));
        require(!0x20 < 0x20);
        require(arg0 == (address(arg0)));
        require(!0x20 < 0x20);
    }
    
    /// @custom:selector    0xf698da25
    /// @custom:signature   Unresolved_f698da25() public view returns (uint256)
    function Unresolved_f698da25() public view returns (uint256) {
        if (!0x438fa757def8840924c87322d25059ebe8fd465d == address(this)) {
            if (!block.chainid == 0x01) {
                uint256 var_g = 0xc0 + var_g;
                return keccak256(var_i);
                return 0x76331f995e759bbf9580ae15ac3277e5a1424053612ddc1d460cca0c94e11277;
                if (!0x438fa757def8840924c87322d25059ebe8fd465d == address(this)) {
                    return 0x76331f995e759bbf9580ae15ac3277e5a1424053612ddc1d460cca0c94e11277;
                    return keccak256(var_i);
                }
            }
        }
    }
    
    /// @custom:selector    0xc09fee17
    /// @custom:signature   Unresolved_c09fee17(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c09fee17(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xc7c0ba05
    /// @custom:signature   Unresolved_c7c0ba05(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c7c0ba05(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x37709124
    /// @custom:signature   Unresolved_37709124(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_37709124(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        require(0x50616964537061636546616e457363726f770000000000000000000000000012 == 0xff, CustomError_b3512b0c());
        require(bytes1(store_e), CustomError_b3512b0c());
        require(bytes1(store_e) - ((store_e >> 0x01) < 0x20), CustomError_b3512b0c());
        uint256 var_c = var_c + (0x20 + (((0x1f + (store_e >> 0x01)) / 0x20) * 0x20));
        require(bytes1(store_e), CustomError_b3512b0c());
        require(bytes1(store_e) - ((store_e >> 0x01) < 0x20), CustomError_b3512b0c());
        require(!(store_e >> 0x01), CustomError_b3512b0c());
        require(0x1f < (store_e >> 0x01), CustomError_b3512b0c());
        uint256 var_a = 0;
        require((0x20 + var_c) + (store_e >> 0x01) > (0x20 + (0x20 + var_c)), CustomError_b3512b0c());
        require(0x3100000000000000000000000000000000000000000000000000000000000001 == 0xff, CustomError_b3512b0c());
        require(!(0x01 > 0x1f), CustomError_b3512b0c());
        var_c = var_c + 0x20;
        return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, ((var_c + 0xe0) + (uint248(var_c.length + 0x1f)) + 0x20) - var_c, block.chainid, address(this), 0, (((var_c + 0xe0) + (uint248(var_c.length + 0x1f)) + 0x20) + (uint248(var_c.length + 0x1f)) + 0x20) - var_c, var_c.length, var_c.length, var_c.length);
    }
}