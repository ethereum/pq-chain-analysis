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
    uint256 public constant unresolved_7b103999 = 1403874690428002576629372578164891902763194366895;
    
    address store_a; // storage slot: var_a
    address store_c; // storage slot: var_d
    bytes32 store_d; // storage slot: var_d
    uint64 store_b; // storage slot: var_a
    uint64 store_e; // storage slot: var_d
    
    error CustomError_00000000();
    
    /// @custom:selector    0xc3f909d4
    /// @custom:signature   getConfig() public view returns (bool)
    function getConfig() public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (store_a) {
            if (!store_a) {
                return abi.encodePacked(store_a, store_b, store_b);
            } else {
                return abi.encodePacked(store_a, store_b, store_a);
            }
        } else {
            if (!store_a) {
                return abi.encodePacked(0x22d473030f116ddee9f6b43ac78ba3, store_b, store_b);
            } else {
                return abi.encodePacked(0x22d473030f116ddee9f6b43ac78ba3, store_b, store_a);
            }
        }
    }
    
    /// @custom:selector    0xfac9445d
    /// @custom:signature   getOpNonce() public view returns (uint64)
    function getOpNonce() public view returns (uint64) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_b;
    }
    
    /// @custom:selector    0x1bbf2e23
    /// @custom:signature   getPermit2() public view returns (address)
    function getPermit2() public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (store_a) {
            return store_a;
        } else {
            return 0x22d473030f116ddee9f6b43ac78ba3;
        }
    }
    
    /// @custom:selector    0x101ec30a
    /// @custom:signature   setPermit2(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setPermit2(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(address(this) != 0xb7d0a95b9d049c2b796b303b15570fca168eaa01, CustomError_9ccd6d76());
        (bool success, bytes memory ret0) = address(0xf5e7eb17a6b9185d872e3e5dbc4f50864bb3bbaf).Unresolved_541d5548(msg.sender); // staticcall
        require(success);
        if (success) {
            if (!(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c)) {
                uint256 var_c = var_c + 0x20;
                require(var_c + 0x20 - var_c >= 0x20);
                require(var_f - var_f, CustomError_82b42900());
            }
        } else {
            require(0, CustomError_82b42900());
            require(arg0, CustomError_d92e233d());
            if (store_c != arg0) {
                store_d = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_d | arg0;
            }
        }
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_d = msg.data[0x04 + arg1];
            uint256 var_e = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + var_d];
            if (var_g > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                if (0x03 < 0x04) {
                    if (!0x03) {
                        if (address(this) == 0) {
                            return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                        } else {
                            return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                        }
                    } else {
                        if (!0x03) {
                            return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                        } else {
                            return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                        }
                    }
                }
            } else {
                require(memory[0x20]);
            }
        }
    }
    
    /// @custom:selector    0xcdd385f1
    /// @custom:signature   Unresolved_cdd385f1(uint256 arg0, address arg1, uint256 arg2, address arg3, uint256 arg4, address arg5, uint64 arg6) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["uint64", "bytes8", "int64"]
    function Unresolved_cdd385f1(uint256 arg0, address arg1, uint256 arg2, address arg3, uint256 arg4, address arg5, uint64 arg6) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0100);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length >= 0xc0);
        require(!(arg7 - arg7));
        require(0xb7d0a95b9d049c2b796b303b15570fca168eaa01 != address(this), CustomError_9ccd6d76());
        (bool success, bytes memory ret0) = address(0xf5e7eb17a6b9185d872e3e5dbc4f50864bb3bbaf).Unresolved_541d5548(msg.sender); // staticcall
        require(success);
        if (success) {
            if (!(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c)) {
                uint256 var_c = var_c + 0x20;
                require(var_c + 0x20 - var_c >= 0x20);
                require(var_f - var_f, CustomError_82b42900());
            }
        } else {
            require(0, CustomError_82b42900());
            require(!(store_e - arg7), CustomError_a4c98472());
            require(arg5, CustomError_ff99ff97());
            if (0 < msg.data[0x04 + arg0]) {
                if (0 <= 0x01 && 0 <= 0x15) {
                    require(0x01 <= 0x15);
                    require(0x15 <= msg.data[0x04 + arg0]);
                    if (0x14 < 0x14 && 0 <= 0x35) {
                        require(0x15 <= 0x35);
                        require(0x35 <= msg.data[0x04 + arg0]);
                        if (0x20 < 0x20 && 0 <= 0x55) {
                            require(0x35 <= 0x55);
                            require(0x55 <= msg.data[0x04 + arg0]);
                        }
                    }
                }
            } else {
                store_d = 0xffffffffffffffff0000000000000000000000000000000000000000 & 0x01 + store_e << 0xa0 | store_d & 0xffffffff0000000000000000ffffffffffffffffffffffffffffffffffffffff;
                if (gasleft() - gasleft() <= gasleft()) {
                    require(!(arg6 - arg6));
                    if (!store_c) {
                        require(!(arg4 - arg4));
                        require(!(arg2 - address(arg2)));
                        require(0x22d473030f116ddee9f6b43ac78ba3, CustomError_d92e233d());
                    } else {
                        require(!(arg4 - arg4));
                        require(!(arg2 - address(arg2)));
                        require(store_c, CustomError_d92e233d());
                    }
                    require(address(arg2), CustomError_d92e233d());
                    require(msg.sender, CustomError_d92e233d());
                }
            }
        }
    }
}