// heimdall 0.9.2 (decompile), runtime code of 0x16f19a4530aa1a2b41df42f5f5c35c58ff5fa998, read at block 26,680,000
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
    uint256 public constant CLOSE_DELAY = 3600;
    uint256 public constant AGENT = 476486781886693570008068853778542260848915750455;
    uint256 public constant unresolved_480411e1 = 70000;
    uint256 public constant unresolved_e1a8752a = 90000;
    uint256 public constant SETTLE_GRACE = 21600;
    uint256 public constant GAS_REFUND = 60000;
    uint256 public constant unresolved_75879cba = 20000;
    uint256 public constant MAX_PRIORITY_FEE = 1000000000;
    
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_e;
    bytes32 store_a;
    mapping(bytes32 => bytes32) storage_map_b;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_d;
    bytes32 store_f;
    
    error CustomError_00000000();
    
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
    
    /// @custom:selector    0x61fa0ea6
    /// @custom:signature   Unresolved_61fa0ea6(uint256 arg0, address arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_61fa0ea6(uint256 arg0, address arg1, uint256 arg2) public {
        require(!arg6 > 0xffffffffffffffff);
        require(!(arg6) > 0xffffffffffffffff);
        require(store_a - 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(!0x20 < 0x20);
        require(arg1 == (address(arg1)));
        require(address(msg.sender) == (address(arg1)));
        require(0x53766800df8d45d038b9707aa6931e3280419e37 == msg.sender);
        require(!0x20 < 0x20);
        require(arg0 == (address(arg0)));
        require(!0x20 < 0x20);
        require(!(!(address(msg.sender)) == (address(arg1))), CustomError_ea8e4eb5());
    }
    
    /// @custom:selector    0x7a8f9a50
    /// @custom:signature   Unresolved_7a8f9a50(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7a8f9a50(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x28ce156b
    /// @custom:signature   Unresolved_28ce156b(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_28ce156b(uint256 arg0) public view returns (uint256) {
        require(!block.basefee > (0x3b9aca00 + block.basefee));
        require((0x3b9aca00 + block.basefee) == (((0x3b9aca00 + block.basefee) * arg0) / arg0) | !arg0);
        return (0x3b9aca00 + block.basefee) * arg0;
    }
    
    /// @custom:selector    0xf698da25
    /// @custom:signature   domainSeparator() public view returns (uint256)
    function domainSeparator() public view returns (uint256) {
        if (!0x16f19a4530aa1a2b41df42f5f5c35c58ff5fa998 == address(this)) {
            if (!block.chainid == 0x01) {
                uint256 var_g = 0xc0 + var_g;
                return keccak256(var_i);
                return 0x048c0788f41d760da0f4b16a945ed135f8c9bc2d8a0632b07e4fb03ce9ff953f;
                if (!0x16f19a4530aa1a2b41df42f5f5c35c58ff5fa998 == address(this)) {
                    return 0x048c0788f41d760da0f4b16a945ed135f8c9bc2d8a0632b07e4fb03ce9ff953f;
                    return keccak256(var_i);
                }
            }
        }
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
        require(!0x16f19a4530aa1a2b41df42f5f5c35c58ff5fa998 == address(this));
        require(!block.chainid == 0x01);
        var_i = 0xc0 + var_i;
        return keccak256(var_t);
        return keccak256(var_t);
        require(!0x16f19a4530aa1a2b41df42f5f5c35c58ff5fa998 == address(this));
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
        require(store_a - 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(!0x20 < 0x20);
        require(arg0 == (address(arg0)));
        require(!0x20 < 0x20);
    }
    
    /// @custom:selector    0xb8dc491b
    /// @custom:signature   Unresolved_b8dc491b(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b8dc491b(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x5e30b8a6
    /// @custom:signature   Unresolved_5e30b8a6(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_5e30b8a6(address arg0) public pure {
        require(arg0 == (address(arg0)));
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
        require(store_a - 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(arg0 == (arg1), CustomError_ff633a38());
        require(0x53766800df8d45d038b9707aa6931e3280419e37 == msg.sender);
        require(!block.basefee > (0x3b9aca00 + block.basefee));
        require(tx.gasprice < (0x3b9aca00 + block.basefee));
        require(!0 < (arg0));
        require(0 < (arg0));
        require(!arg2);
        require(!(((0 + (0x20 + (0x04 + arg0))) + 0x40) - ((0 + (0x20 + (0x04 + arg0))) + 0x20)) < 0x20);
        require(((0 + (0x20 + (arg0))) + 0x20) == (address((0 + (0x20 + (arg0))) + 0x20)));
        require(address(msg.sender) == (address((0 + (0x20 + (arg0))) + 0x20)));
        require(0x53766800df8d45d038b9707aa6931e3280419e37 == msg.sender);
        require(0 < (arg1));
        require(!((arg1 + 0x20) + ((arg1 + 0x20) + 0)) > 0xffffffffffffffff);
        require(!(((0 + (0x20 + (0x04 + arg0))) + 0x20) - (0 + (0x20 + (0x04 + arg0)))) < 0x20);
        require((0 + (0x20 + (arg0))) == (address(0 + (0x20 + (arg0)))));
        require(!(!(address(msg.sender)) == (address((0 + (0x20 + (arg0))) + 0x20))), CustomError_ea8e4eb5());
        store_a = 0x01;
        if (!0 < (arg0)) {
            require(!0 < (arg0));
            require(0 < (arg0));
        }
        store_a = 0x01;
    }
    
    /// @custom:selector    0x09cae2c8
    /// @custom:signature   Unresolved_09cae2c8(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_09cae2c8(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x47e7ef24
    /// @custom:signature   deposit(address arg0, uint256 arg1) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function deposit(address arg0, uint256 arg1) public view {
        require(arg0 == (address(arg0)));
        require(!(address(arg0)), CustomError_2c5211c6());
        require(!(address(arg0) == (address(msg.sender))), CustomError_2c5211c6());
        require(arg1 > msg.value, CustomError_2c5211c6());
        require(!(arg1 > msg.value), CustomError_2c5211c6());
        require(!((msg.value - arg1) > msg.value), CustomError_2c5211c6());
        var_b = address(arg0);
        require(!(address(msg.value - arg1) + (address(storage_map_b[var_b])) > 0xffffffffffffffffffffffffffffffff), CustomError_2c5211c6());
        require(msg.value, CustomError_2c5211c6());
    }
    
    /// @custom:selector    0x9fead1b4
    /// @custom:signature   Unresolved_9fead1b4(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9fead1b4(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x01335792
    /// @custom:signature   Unresolved_01335792(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_01335792(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x47e96e1a
    /// @custom:signature   Unresolved_47e96e1a(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_47e96e1a(uint256 arg0, uint256 arg1) public {
        require(!arg6 > 0xffffffffffffffff);
        require(!(arg6) > 0xffffffffffffffff);
        require(store_a - 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(!0x20 < 0x20);
        require(arg0 == (address(arg0)));
        require(address(msg.sender) == (address(arg0)), CustomError_ea8e4eb5());
        require(!0x20 < 0x20);
        require(arg0 == (address(arg0)));
        require(!0x20 < 0x20);
    }
    
    /// @custom:selector    0x1d6508b1
    /// @custom:signature   requestClose(address arg0) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function requestClose(address arg0) public view {
        require(arg0 == (address(arg0)));
        require(!(address(arg0)), CustomError_1834e265());
        require(!(address(arg0) == (address(msg.sender))), CustomError_1834e265());
        var_a = address(arg0);
        require(0 - (uint64(storage_map_c[var_a] / 0x010000000000000000000000000000000000000000)), CustomError_1834e265());
        require(!((0x5460 + (uint64(storage_map_c[var_a] / 0x010000000000000000000000000000000000000000))) > 0xffffffffffffffff), CustomError_1834e265());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(uint64(storage_map_d[var_a] / 0x010000000000000000)), CustomError_1834e265());
        require(uint64(storage_map_d[var_a] / 0x010000000000000000) < (uint64(0x5460 + (storage_map_c[var_a] / 0x010000000000000000000000000000000000000000))), CustomError_1834e265());
        require(!(uint64(0x5460 + (storage_map_c[var_a] / 0x010000000000000000000000000000000000000000))), CustomError_1834e265());
        require(!(!uint64(0x5460 + (storage_map_c[var_a] / 0x010000000000000000000000000000000000000000))), CustomError_1834e265());
        require(!(uint64(storage_map_d[var_a] / 0x010000000000000000)), CustomError_b0d31132());
        require(!(block.timestamp > (uint64(0x5460 + (storage_map_c[var_a] / 0x010000000000000000000000000000000000000000)))), CustomError_1834e265());
        if (!uint64(storage_map_e[var_a] / 0x010000000000000000)) {
        }
        if (uint64(storage_map_d[var_a] / 0x010000000000000000)) {
        }
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   eip712Domain() public view returns (uint256)
    function eip712Domain() public view returns (uint256) {
        require(0x50616964537061636546616e457363726f770000000000000000000000000012 == 0xff, CustomError_b3512b0c());
        require(bytes1(store_f), CustomError_b3512b0c());
        require(bytes1(store_f) - ((store_f >> 0x01) < 0x20), CustomError_b3512b0c());
        uint256 var_c = var_c + (0x20 + (((0x1f + (store_f >> 0x01)) / 0x20) * 0x20));
        require(bytes1(store_f), CustomError_b3512b0c());
        require(bytes1(store_f) - ((store_f >> 0x01) < 0x20), CustomError_b3512b0c());
        require(!(store_f >> 0x01), CustomError_b3512b0c());
        require(0x1f < (store_f >> 0x01), CustomError_b3512b0c());
        uint256 var_a = 0;
        require((0x20 + var_c) + (store_f >> 0x01) > (0x20 + (0x20 + var_c)), CustomError_b3512b0c());
        require(0x3300000000000000000000000000000000000000000000000000000000000001 == 0xff, CustomError_b3512b0c());
        require(!(0x01 > 0x1f), CustomError_b3512b0c());
        var_c = var_c + 0x20;
        return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, ((var_c + 0xe0) + (uint248(var_c.length + 0x1f)) + 0x20) - var_c, block.chainid, address(this), 0, (((var_c + 0xe0) + (uint248(var_c.length + 0x1f)) + 0x20) + (uint248(var_c.length + 0x1f)) + 0x20) - var_c, var_c.length, var_c.length, var_c.length);
    }
    
    /// @custom:selector    0x19caf738
    /// @custom:signature   Unresolved_19caf738(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_19caf738(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
}