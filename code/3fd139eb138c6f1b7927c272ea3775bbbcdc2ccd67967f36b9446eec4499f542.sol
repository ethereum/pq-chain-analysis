// heimdall 0.9.2 (decompile), runtime code of 0x14cf439e75da45c4eb49e11b7bca33e5b40ed811, read at block 26,660,000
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
    bytes public constant unresolved_fe636040 = 0xBytes([118, 97, 108, 115, 101, 116]);
    uint256 public constant MAX_CLOCK_DRIFT = 300;
    uint256 public constant chainIdHash = 40741077538790478356325918984192539578195144676282677839426606438160493356892;
    uint256 public constant CHECKPOINT_TYPEHASH = 60718829397350425657764369049132956425332669749987997331066176218823689826180;
    uint256 public constant DOMAIN_TYPEHASH = 89418089626987600632185197168179211922455925866195830060851023913361225434911;
    uint256 public constant TREE_DEPTH = 32;
    
    mapping(bytes32 => bytes32) storage_map_d;
    uint64 public validatorSetNonce;
    uint256 public validatorSetHash;
    mapping(bytes32 => bytes32) storage_map_b;
    
    error CustomError_00000000();
    
    /// @custom:selector    0x46f7a554
    /// @custom:signature   Unresolved_46f7a554(uint64 arg0, uint64 arg1, uint256 arg2, uint256 arg3, uint64 arg4, uint256 arg5) public view
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint64", "bytes8", "int64"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_46f7a554(uint64 arg0, uint64 arg1, uint256 arg2, uint256 arg3, uint64 arg4, uint256 arg5) public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xc0);
        require(arg0 - (uint64(arg0)));
        require(arg1 - (uint64(arg1)));
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg4 - (uint64(arg4)));
        require(arg5 > 0xffffffffffffffff);
        require(arg5 > 0xffffffffffffffff);
        require(!(uint64(arg1)) > (uint64(validatorSetNonce)));
        require((uint64(validatorSetNonce) + 0x01) > 0xffffffffffffffff);
        require(uint64(arg1) - (uint64(validatorSetNonce + 0x01)));
        require(arg2 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg2 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg2 << 0x05)) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248((0x20 + (arg2 << 0x05)) + 0x1f));
        require(((0x04 + arg2) + 0x20) < (((0x04 + arg2) + 0x20) + (arg2 << 0x05)));
        require((arg2 + 0x20) - (address(arg2 + 0x20)));
        require(arg3 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg3 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg3 << 0x05)) + 0x1f))) < var_c));
        var_c = var_c + (uint248((0x20 + (arg3 << 0x05)) + 0x1f));
        require(((0x04 + arg3) + 0x20) < (((0x04 + arg3) + 0x20) + (arg3 << 0x05)));
        require((arg3 + 0x20) - (uint64(arg3 + 0x20)));
        require(var_c.length, CustomError_54a9b94f());
        require(!(var_c.length == var_c.length), CustomError_54a9b94f());
        require(0 < (address(var_f)), CustomError_54a9b94f());
        require(!(0 < (address(var_f))), CustomError_54a9b94f());
        require(!0 < (arg3));
        require(((arg3 + 0x20) + 0) - (uint64((arg3 + 0x20) + 0)));
        require(0 > (0 + (uint64((arg3 + 0x20) + 0))));
        require(0);
        require(0 > (0 + (uint64(arg4))));
        require((0 + (uint64(arg4))) - (uint256(0 + (uint64(arg4)))));
        require(!((0 + (uint64(arg4))) << 0x01) < 0);
        uint64 var_a = uint64(arg0);
        require(!storage_map_b[var_a]);
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c));
        var_c = var_c + 0x40;
        require(0 < (arg2));
        require((arg2 + 0x20) - (address(arg2 + 0x20)));
        require(0 < (arg3));
        require((arg3 + 0x20) - (uint64(arg3 + 0x20)));
        require(!var_c.length, CustomError_54a9b94f());
    }
    
    /// @custom:selector    0x44694d7f
    /// @custom:signature   Unresolved_44694d7f(uint64 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_44694d7f(uint64 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x80);
        require(arg0 - (uint64(arg0)));
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        uint64 var_a = uint64(arg0);
        require(!storage_map_b[var_a]);
        require(arg1 > 0xffffffffffffffff);
        require(((var_d + (uint248((0x20 + (arg1 + 0x1f)) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + (arg1 + 0x1f)) + 0x1f))) < var_d));
    }
    
    /// @custom:selector    0xf698da25
    /// @custom:signature   domainSeparator() public view returns (uint256)
    function domainSeparator() public view returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        if (((var_e + 0x80) > 0xffffffffffffffff) | ((var_e + 0x80) < var_e)) {
            return keccak256(var_i);
        }
    }
    
    /// @custom:selector    0x23123ddc
    /// @custom:signature   Unresolved_23123ddc(uint64 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view returns (bool)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_23123ddc(uint64 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view returns (bool) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x80);
        require(arg0 - (uint64(arg0)));
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg1);
        require(!(arg1) == (arg2));
        return 0;
        uint64 var_b = uint64(arg0);
        require(!storage_map_d[var_b]);
        require(((0x04 + arg3) + 0x20) + (arg3) - ((0x04 + arg3) + 0x20) < 0x20);
        require((arg3 + 0x20) > 0xffffffffffffffff);
        require(!(((0x04 + arg3) + 0x20) + (arg3 + 0x20) + 0x1f) < (((0x04 + arg3) + 0x20) + (arg3)));
        require((arg3 + 0x20) + (arg3 + 0x20) > 0xffffffffffffffff);
        require(((var_e + (uint248((0x20 + ((arg3 + 0x20) + (arg3 + 0x20) << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_e + (uint248((0x20 + ((arg3 + 0x20) + (arg3 + 0x20) << 0x05)) + 0x1f))) < var_e));
        uint256 var_e = var_e + (uint248((0x20 + ((arg3 + 0x20) + (arg3 + 0x20) << 0x05)) + 0x1f));
        require((((0x04 + arg3) + 0x20) + (arg3 + 0x20) + ((arg3 + 0x20) + (arg3 + 0x20) << 0x05) + 0x20) > (((0x04 + arg3) + 0x20) + (arg3)));
        require((((0x04 + arg3) + 0x20) + (arg3 + 0x20) + 0x20) < (((0x04 + arg3) + 0x20) + (arg3 + 0x20) + ((arg3 + 0x20) + (arg3 + 0x20) << 0x05) + 0x20));
        require(((arg3 + 0x20) + (arg3 + 0x20) + 0x20) > 0xffffffffffffffff);
        require(!(((0x04 + arg3) + 0x20) + (arg3 + 0x20) + ((arg3 + 0x20) + (arg3 + 0x20) + 0x20) + 0x3f) < (((0x04 + arg3) + 0x20) + (arg3)));
        require(((arg3 + 0x20) + (arg3 + 0x20) + ((arg3 + 0x20) + (arg3 + 0x20) + 0x20) + 0x20) > 0xffffffffffffffff);
        require(var_e.length - (arg1));
        return 0;
        require(0 < (arg1));
        require(!0 < (arg1));
        require((arg1 + 0x20) + ((arg1 + 0x20) + 0) > 0xffffffffffffffff);
        return 0x01;
        require(!arg1);
        return 0;
    }
    
    /// @custom:selector    0x7b1893e8
    /// @custom:signature   Unresolved_7b1893e8(uint64 arg0, uint64 arg1, uint256 arg2) public view
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_7b1893e8(uint64 arg0, uint64 arg1, uint256 arg2) public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(arg0 - (uint64(arg0)));
        require(arg1 - (uint64(arg1)));
        require(((var_g + 0xc0) > 0xffffffffffffffff) | ((var_g + 0xc0) < var_g));
        uint256 var_g = var_g + 0xc0;
        require(((var_g + 0x80) > 0xffffffffffffffff) | ((var_g + 0x80) < var_g));
    }
    
    /// @custom:selector    0x7abc822d
    /// @custom:signature   Unresolved_7abc822d(uint64 arg0, uint64 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint64 arg5, uint256 arg6) public pure
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint64", "bytes8", "int64"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_7abc822d(uint64 arg0, uint64 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint64 arg5, uint256 arg6) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xe0);
        require(arg0 - (uint64(arg0)));
        require(arg1 - (uint64(arg1)));
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(arg5 - (uint64(arg5)));
        require(arg6 > 0xffffffffffffffff);
        require(!(arg6 + 0x23) < msg.data.length);
        require(arg6 > 0xffffffffffffffff);
        require(((arg6 + (arg6 * 0x60)) + 0x24) > msg.data.length);
        require(arg3 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg3 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg3 << 0x05)) + 0x1f))) < var_c));
        require(((0x04 + arg3) + 0x20) < (((0x04 + arg3) + 0x20) + (arg3 << 0x05)));
        require((arg3 + 0x20) - (address(arg3 + 0x20)));
    }
    
    /// @custom:selector    0x1e3f0320
    /// @custom:signature   roots(uint64 arg0) public view returns (uint256)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function roots(uint64 arg0) public view returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 - (uint64(arg0)));
        uint64 var_a = uint64(arg0);
        return storage_map_b[var_a];
    }
}