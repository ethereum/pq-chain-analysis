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
    uint256 public constant MAX_WINDOW_SECS = 60;
    uint256 public constant publisher = 306977195529210964163961986496295238849513952604;
    uint256 public constant unresolved_3644e515 = 79833689294291857358112775731813930865120620287314910501206615968207243816103;
    uint256 public constant unresolved_488d9415 = 345600;
    uint256 public constant unresolved_525d20bd = 120;
    uint256 public constant unresolved_c55b44d9 = 600;
    uint256 public constant unresolved_e4a57d4b = 120;
    uint256 public constant unresolved_ef1a5a3d = 47687031039937283000366547390772290715247958153890378063009651513539272526112;
    uint256 public constant unresolved_f2f4eb26 = 76746330197938380251373013415013926319013079244;
    uint256 public constant verifier = 987175075788520374886829717629370415426877387905;
    
    mapping(uint256 => bytes32) storage_map_a; // storage slot: 0x00
    
    error CustomError_00000000();
    event Event_11ef3608();
    
    /// @custom:selector    0x3da85ff2
    /// @custom:signature   Unresolved_3da85ff2(uint256 arg0, uint64 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_3da85ff2(uint256 arg0, uint64 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x0140);
        require(!(arg1 - arg1));
        require(!(arg2 - 11));
        require(0x83 < msg.data.length);
        if (!(var_a + 0xc0 > 0xffffffffffffffff | var_a + 0xc0 < var_a)) {
            require(0x0124 <= msg.data.length);
            if (0x64 < 0x0124) {
                require(arg3 - 11);
            }
        }
    }
    
    /// @custom:selector    0x543230fc
    /// @custom:signature   Unresolved_543230fc(uint256 arg0) public view returns (uint32)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_543230fc(uint256 arg0) public view returns (uint32) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_a[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x58f09a3f
    /// @custom:signature   Unresolved_58f09a3f(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_58f09a3f(uint256 arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        (bool success, bytes memory ret0) = address(0xacea761c27a909d4d3895128ebe6370fde2df481).verification_fee(); // staticcall
        require(success);
        if (success) {
            if (!(var_b + 0x20 < var_b | var_b + 0x20 > 0xffffffffffffffff)) {
                uint256 var_b = var_b + 0x20;
                require(var_b + 0x20 - var_b >= 0x20);
                return var_f;
            }
        } else {
            return 0;
        }
    }
    
    /// @custom:selector    0xac22bd8c
    /// @custom:signature   Unresolved_ac22bd8c(uint256 arg0, uint64 arg1, uint64 arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    /// @param              arg2 ["uint64", "bytes8", "int64"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_ac22bd8c(uint256 arg0, uint64 arg1, uint64 arg2, uint256 arg3, uint256 arg4) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        if (!(var_a + 0xc0 > 0xffffffffffffffff | var_a + 0xc0 < var_a)) {
            uint256 var_a = var_a + 0xc0;
            uint256 var_d = msg.data[msg.data.length:msg.data.length + 0xc0];
            require(!(msg.sender - 0x0d716ca9fc2bfd8c66d2af2fb38b56d08809a8cc), CustomError_7bfa4b9f());
            require(storage_map_a[arg0].field_0, CustomError_4f07776f());
            require(0x04 + arg3 + 0x20 + msg.data[0x04 + arg3] - (0x04 + arg3 + 0x20) >= 0x0120);
            require(msg.data[0x04 + arg3 + 0x20] <= 0xffffffffffffffff);
            require(0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + 0x1f < 0x04 + arg3 + 0x20 + msg.data[0x04 + arg3]);
            if (msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]]) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]]) + 0x1f) > 0xffffffffffffffff)) {
                uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + 0x4f07776f00000000000000000000000000000000000000000000000000000000) + 0x1f);
                uint256 var_e = msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]];
                require(0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]] + 0x20 <= 0x04 + arg3 + 0x20 + msg.data[0x04 + arg3]);
                require(!(msg.data[0x04 + arg3 + 0x20 + 0x20] - 11));
                require(0x04 + arg3 + 0x20 + 0x5f < 0x04 + arg3 + 0x20 + msg.data[0x04 + arg3]);
                if (!(var_a + 0xc0 > 0xffffffffffffffff | var_a + 0xc0 < var_a)) {
                    uint256 var_a = var_a + 0xc0;
                    require(0x04 + arg3 + 0x20 + 0x0100 <= 0x04 + arg3 + 0x20 + msg.data[0x04 + arg3]);
                    if (0x04 + arg3 + 0x20 + 0x40 < 0x04 + arg3 + 0x20 + 0x0100) {
                        require(msg.data[0x04 + arg3 + 0x20 + 0x40] - 11);
                    } else {
                        require(msg.data[0x04 + arg3 + 0x20 + 0x0100] <= 0xffffffffffffffff);
                        require(0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20 + 0x0100] + 0x1f < 0x04 + arg3 + 0x20 + msg.data[0x04 + arg3]);
                        if (msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20 + 0x0100]] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20 + 0x0100]]) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20 + 0x0100]]) + 0x1f) > 0xffffffffffffffff)) {
                            uint256 var_i = msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20 + 0x0100]];
                            require(0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20 + 0x0100] + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20 + 0x0100]] + 0x20 <= 0x04 + arg3 + 0x20 + msg.data[0x04 + arg3]);
                            (bool success, bytes memory ret0) = address(0xacea761c27a909d4d3895128ebe6370fde2df481).verification_fee(); // staticcall
                            require(success);
                            if (!success) {
                                require(msg.value >= 0, CustomError_88107340());
                                (bool success, bytes memory ret0) = address(0xacea761c27a909d4d3895128ebe6370fde2df481).Unresolved_197e1a5a(0x20); // call
                                require(success);
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xcad0f251
    /// @custom:signature   Unresolved_cad0f251(uint256 arg0, uint64 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_cad0f251(uint256 arg0, uint64 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x0140);
        require(!(arg1 - arg1));
        require(!(arg2 - 11));
        require(0x83 < msg.data.length);
        if (!(var_a + 0xc0 > 0xffffffffffffffff | var_a + 0xc0 < var_a)) {
            require(0x0124 <= msg.data.length);
            if (0x64 < 0x0124) {
                require(arg3 - 11);
            }
        }
    }
    
    /// @custom:selector    0xdad5272b
    /// @custom:signature   Unresolved_dad5272b(uint256 arg0, uint32 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    function Unresolved_dad5272b(uint256 arg0, uint32 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        (bool success, bytes memory ret0) = address(0x0d716ca9fc2bfd8c66d2af2fb38b56d08809a8cc).Unresolved_8ddc0f57(0x05); // staticcall
        require(success);
        if (success) {
            if (!(var_c + 0x20 < var_c | var_c + 0x20 > 0xffffffffffffffff)) {
                uint256 var_c = var_c + 0x20;
                require(var_c + 0x20 - var_c >= 0x20);
                require(var_f - address(var_f));
            }
        } else {
            require(!msg.sender, CustomError_b4f8abe3());
            require(arg0, CustomError_e916bb94());
            storage_map_a[arg0] = storage_map_a[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000 | arg1;
            emit Event_11ef3608(arg0, arg1);
        }
    }
}