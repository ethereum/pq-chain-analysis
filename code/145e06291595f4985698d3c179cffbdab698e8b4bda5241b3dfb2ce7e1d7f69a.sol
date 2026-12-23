// heimdall 0.9.2 (decompile), runtime code of 0xe7a630078a3aba2318041a4dd385cb5700168386, read at block 26,680,000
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
    uint256 public constant SETTLE_GRACE = 86400;
    
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_d;
    bytes32 store_c;
    bytes32 store_b;
    
    event Deposited(address, address, uint256, uint256);
    error InvalidShortString();
    
    /// @custom:selector    0x9ed55403
    /// @custom:signature   Unresolved_9ed55403(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9ed55403(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x69328dec
    /// @custom:signature   Unresolved_69328dec(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_69328dec(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x09cae2c8
    /// @custom:signature   Unresolved_09cae2c8(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_09cae2c8(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x7a8f9a50
    /// @custom:signature   Unresolved_7a8f9a50(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7a8f9a50(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x4938fd1d
    /// @custom:signature   Unresolved_4938fd1d(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_4938fd1d(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xf340fa01
    /// @custom:signature   deposit(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function deposit(address arg0) public {
        require(arg0 == (address(arg0)));
        require(!(address(arg0)), CustomError_2c5211c6());
        require(!(address(arg0) == (address(msg.sender))), CustomError_2c5211c6());
        require(!(msg.value > 0xffffffffffffffffffffffffffffffff), CustomError_2c5211c6());
        var_b = address(arg0);
        require(!(address(msg.value) + (address(storage_map_a[var_b])) > 0xffffffffffffffffffffffffffffffff), CustomError_2c5211c6());
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_a[var_b] = (address(msg.value + (storage_map_a[var_b])) * 0x01) | (address(storage_map_a[var_b]));
        emit Deposited(address(msg.sender), address(arg0), msg.value, address(storage_map_a[var_b]));
        require(msg.value, CustomError_2c5211c6());
    }
    
    /// @custom:selector    0x01335792
    /// @custom:signature   Unresolved_01335792(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_01335792(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xf698da25
    /// @custom:signature   domainSeparator() public view returns (uint256)
    function domainSeparator() public view returns (uint256) {
        if (!0xe7a630078a3aba2318041a4dd385cb5700168386 == address(this)) {
            if (!block.chainid == 0x01) {
                uint256 var_g = 0xc0 + var_g;
                return keccak256(var_i);
                return 0x4e713938c9d3355b44f5dc6a0cf8fc5acd61b3a91565d1e122cfe6ca8b5973be;
                if (!0xe7a630078a3aba2318041a4dd385cb5700168386 == address(this)) {
                    return 0x4e713938c9d3355b44f5dc6a0cf8fc5acd61b3a91565d1e122cfe6ca8b5973be;
                    return keccak256(var_i);
                }
            }
        }
    }
    
    /// @custom:selector    0x19caf738
    /// @custom:signature   Unresolved_19caf738(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_19caf738(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xd40f71ef
    /// @custom:signature   Unresolved_d40f71ef(address arg0, address arg1, uint256 arg2, uint256 arg3, uint64 arg4, uint64 arg5) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint64", "bytes8", "int64"]
    /// @param              arg5 ["uint64", "bytes8", "int64"]
    function Unresolved_d40f71ef(address arg0, address arg1, uint256 arg2, uint256 arg3, uint64 arg4, uint64 arg5) public view returns (uint256) {
        require(!0x20 < 0x20);
        require(arg0 == (address(arg0)));
        require(!0x20 < 0x20);
        require(arg1 == (address(arg1)));
        require(!0x20 < 0x20);
        require(arg4 == (uint64(arg4)));
        require(!0x20 < 0x20);
        require(arg5 == (uint64(arg5)));
        uint256 var_i = 0x0100 + var_i;
        require(!0xe7a630078a3aba2318041a4dd385cb5700168386 == address(this));
        require(!block.chainid == 0x01);
        var_i = 0xc0 + var_i;
        return keccak256(var_t);
        return keccak256(var_t);
        require(!0xe7a630078a3aba2318041a4dd385cb5700168386 == address(this));
        return keccak256(var_t);
        return keccak256(var_t);
    }
    
    /// @custom:selector    0x6665a075
    /// @custom:signature   Unresolved_6665a075(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_6665a075(uint256 arg0, uint256 arg1) public {
        require(!arg6 > 0xffffffffffffffff);
        require(!(arg6) > 0xffffffffffffffff);
        require(store_b - 0x02, CustomError_3ee5aeb5());
        store_b = 0x02;
        require(!0x20 < 0x20);
        require(arg0 == (address(arg0)));
        require(!0x20 < 0x20);
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   eip712Domain() public view returns (uint256)
    function eip712Domain() public view returns (uint256) {
        require(0x50616964537061636546616e457363726f770000000000000000000000000012 == 0xff, CustomError_b3512b0c());
        require(bytes1(store_c), CustomError_b3512b0c());
        require(bytes1(store_c) - ((store_c >> 0x01) < 0x20), CustomError_b3512b0c());
        uint256 var_c = var_c + (0x20 + (((0x1f + (store_c >> 0x01)) / 0x20) * 0x20));
        require(bytes1(store_c), CustomError_b3512b0c());
        require(bytes1(store_c) - ((store_c >> 0x01) < 0x20), CustomError_b3512b0c());
        require(!(store_c >> 0x01), CustomError_b3512b0c());
        require(0x1f < (store_c >> 0x01), CustomError_b3512b0c());
        uint256 var_a = 0;
        require((0x20 + var_c) + (store_c >> 0x01) > (0x20 + (0x20 + var_c)), CustomError_b3512b0c());
        require(0x3200000000000000000000000000000000000000000000000000000000000001 == 0xff, CustomError_b3512b0c());
        require(!(0x01 > 0x1f), CustomError_b3512b0c());
        var_c = var_c + 0x20;
        return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, ((var_c + 0xe0) + (uint248(var_c.length + 0x1f)) + 0x20) - var_c, block.chainid, address(this), 0, (((var_c + 0xe0) + (uint248(var_c.length + 0x1f)) + 0x20) + (uint248(var_c.length + 0x1f)) + 0x20) - var_c, var_c.length, var_c.length, var_c.length);
    }
    
    /// @custom:selector    0x5f87d25a
    /// @custom:signature   Unresolved_5f87d25a(uint256 arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_5f87d25a(uint256 arg0, uint256 arg1, uint256 arg2) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(arg2 == arg2);
        require(store_b - 0x02, CustomError_3ee5aeb5());
        store_b = 0x02;
        require(arg0 == (arg1), CustomError_ff633a38());
        require(!0 < (arg0));
        require(0 < (arg0));
        require(!arg2);
        require(!(((0 + (0x20 + (0x04 + arg0))) + 0x40) - ((0 + (0x20 + (0x04 + arg0))) + 0x20)) < 0x20);
        require(((0 + (0x20 + (arg0))) + 0x20) == (address((0 + (0x20 + (arg0))) + 0x20)));
        require(!(!(address(msg.sender)) == (address((0 + (0x20 + (arg0))) + 0x20))), CustomError_ea8e4eb5());
        require(0 < (arg1));
        require(!((arg1 + 0x20) + ((arg1 + 0x20) + 0)) > 0xffffffffffffffff);
        require(!(((0 + (0x20 + (0x04 + arg0))) + 0x20) - (0 + (0x20 + (0x04 + arg0)))) < 0x20);
        require((0 + (0x20 + (arg0))) == (address(0 + (0x20 + (arg0)))));
        store_b = 0x01;
    }
}