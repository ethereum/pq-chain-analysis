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
    string public constant NAME = 0xBytes([68, 114, 97, 105, 110, 79, 109, 110, 105, 98, 117, 115, 82, 101, 115, 99, 117, 101]);
    uint256 public constant unresolved_57bb624b = 50000000000000000;
    bytes public constant unresolved_ffa1ad74 = 0xBytes([49]);
    
    event NativeSwept(address, uint256);
    
    /// @custom:selector    0x15b077d9
    /// @custom:signature   Unresolved_15b077d9(uint256 arg0, uint256 arg1, uint256 arg2) public returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_15b077d9(uint256 arg0, uint256 arg1, uint256 arg2) public returns (bool) {
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        if (block.timestamp <= arg1) {
            uint256 var_a = 0x40 + var_a;
            uint256 var_a = var_a + 0xc0;
            uint256 var_a = 0xa0 + var_a;
            require(0x41 == var_s, "DrainExecutor: bad signature length");
            if (var_y >= 0x1b) {
                require(0x1b == uint8(var_y), "DrainExecutor: bad v");
                require(var_z <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, "DrainExecutor: high-s");
                uint256 var_a = var_a + 0x20;
                require(memory[0x20]);
                require(address(var_ag), "DrainExecutor: ecrecover failed");
                return address(this) == address(var_ag);
            } else {
                require(0x1b + uint8(var_y) > 0xff, "DrainExecutor: bad v");
            }
        } else {
            return false;
        }
    }
    
    /// @custom:selector    0xabec840c
    /// @custom:signature   Unresolved_abec840c(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_abec840c(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg1 + 0x1f);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require(block.timestamp <= arg3, "DrainExecutor: expired");
        require(arg0, "DrainExecutor: bad destination");
        uint256 var_a = 0x40 + var_a;
        uint256 var_a = var_a + 0xc0;
        uint256 var_a = 0xa0 + var_a;
        require(0x41 == var_s, "DrainExecutor: bad signature length");
        if (var_y >= 0x1b) {
            require(0x1b == uint8(var_y), "DrainExecutor: bad v");
            require(var_z <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, "DrainExecutor: high-s");
            uint256 var_a = var_a + 0x20;
            require(memory[0x20]);
            require(address(var_ag), "DrainExecutor: ecrecover failed");
            require(address(this) == address(var_ag), "DrainExecutor: bad signature");
            if (0 >= msg.data[0x04 + arg1]) {
                require(arg5 <= 0xb1a2bc2ec50000, "DrainExecutor: reserve too large");
                if (address(this).balance > arg5 && address(this).balance - arg5 <= address(this).balance) {
                    payable(address(arg0)).transfer(address(this).balance - arg5);
                    require(success, "DrainExecutor: native sweep failed");
                    if (address(this).balance - arg5 <= address(this).balance) {
                        emit NativeSwept(arg0, address(this).balance - arg5);
                    }
                }
            } else {
                if (0 < msg.data[0x04 + arg1]) {
                    require(0x20 + (0x04 + arg1) + 0x20 - (0x20 + (0x04 + arg1)) >= 0x20);
                    require(msg.data[0x20 + (0x04 + arg1)] == address(msg.data[0x20 + (0x04 + arg1)]));
                    (bool success, bytes memory ret0) = address(address(msg.data[0x20 + (0x04 + arg1)])).Unresolved_70a08231(address(this), 0x20); // staticcall
                    require(success);
                    uint256 var_a = var_a + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    require(var_a + ret0.length - var_a >= 0x20);
                    payable(address(address(msg.data[0x20 + (0x04 + arg1)]))).transfer(0);
                    if (ret0.length == 0 && success && var_ao >= 0x20) {
                        require(0x80 + var_ao - 0x80 >= 0x20);
                    }
                }
            }
        } else {
            require(0x1b + uint8(var_y) > 0xff, "DrainExecutor: bad v");
        }
    }
    
    /// @custom:selector    0xceeb8f26
    /// @custom:signature   Unresolved_ceeb8f26(address arg0, uint256 arg1, uint256 arg2) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_ceeb8f26(address arg0, uint256 arg1, uint256 arg2) public view returns (uint256) {
        require(true);
        uint256 var_a = 0x40 + var_a;
        uint256 var_a = var_a + 0xc0;
        uint256 var_a = 0xa0 + var_a;
        uint256 var_a = 0x42 + (0x20 + var_a);
        return keccak256(memory[0x20 + var_a:0x20 + var_a + var_s]);
    }
    
    /// @custom:selector    0xf698da25
    /// @custom:signature   Unresolved_f698da25() public view returns (uint256)
    function Unresolved_f698da25() public view returns (uint256) {
        uint256 var_a = 0x40 + var_a;
        uint256 var_a = var_a + 0xc0;
        return keccak256(memory[var_a + 0x20:var_a + 0x20 + var_m]);
    }
}