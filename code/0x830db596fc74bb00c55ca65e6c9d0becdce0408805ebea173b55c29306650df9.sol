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
    uint256 public constant AUTHENTICATOR = 712712634765663435313872807950437586923838696430;
    uint256 public constant unresolved_336e3093 = 24450262196898681835794725549698827674100675922;
    uint256 public constant unresolved_3a14a3b6 = 1053212474048857491812607747402822969635312131221;
    
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_e; // storage slot: 0x00
    uint256 store_f; // storage slot: 0x01
    address public unresolved_238ac933; // storage slot: 0x02
    bytes32 store_d; // storage slot: 0x02
    
    mapping(address => bytes32) storage_map_a; // storage slot: 0x03
    
    error CustomError_00000000();
    event Event_8be0079c();
    event SignerUpdated(address);
    
    /// @custom:selector    0x07311283
    /// @custom:signature   accruedFees(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function accruedFees(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_a[arg0];
    }
    
    /// @custom:selector    0x3644e515
    /// @custom:signature   Unresolved_3644e515() public view returns (uint256)
    function Unresolved_3644e515() public view returns (uint256) {
        if (block.chainid == 0x01) {
            return 0xe683ebb4dabeb33b0bc71357d2ac2ba2111fde8a7c36ea5ae786c70fc136eeae;
        } else {
            uint256 var_g = 0xc0 + var_g;
            return keccak256(memory[0x20 + var_g:0x20 + var_g + var_i]);
        }
    }
    
    /// @custom:selector    0x5431c94e
    /// @custom:signature   Unresolved_5431c94e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_5431c94e(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x6c19e783
    /// @custom:signature   Unresolved_6c19e783(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6c19e783(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(arg0, CustomError_d92e233d());
        store_d = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_d;
        emit SignerUpdated(arg0);
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        store_e = store_e & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x9ba372c2
    /// @custom:signature   Unresolved_9ba372c2(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9ba372c2(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xd1d60176
    /// @custom:signature   Unresolved_d1d60176(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6, uint32 arg7, uint256 arg8, uint256 arg9) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint32", "bytes4", "int32"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_d1d60176(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6, uint32 arg7, uint256 arg8, uint256 arg9) public {
        if (!msg.value && arg1 <= 0xffffffffffffffff) {
            require(store_f - 0x02, CustomError_3ee5aeb5());
            store_f = 0x02;
            (bool success, bytes memory ret0) = address(0x7cd723cdd11773aa80b21748a0c6f411e93aebee).Unresolved_02cc250d(msg.sender); // staticcall
            if (success) {
                uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                if (var_c + ret0.length - var_c >= 0x20) {
                    require(var_d, CustomError_c139eabd());
                    require(block.timestamp <= msg.data[0x0120 + (0x04 + arg1)], CustomError_12305d44());
                    require(0x04 + arg1 + 0x20 - (0x04 + arg1) >= 0x20);
                    require(msg.data[0x04 + arg1] == address(msg.data[0x04 + arg1]));
                    require(0x04 + arg1 + 0x40 - (0x04 + arg1 + 0x20) >= 0x20);
                    require(msg.data[0x04 + arg1 + 0x20] == address(msg.data[0x04 + arg1 + 0x20]));
                    require(0x04 + arg1 + 0x60 - (0x04 + arg1 + 0x40) >= 0x20);
                    require(msg.data[0x04 + arg1 + 0x40] == address(msg.data[0x04 + arg1 + 0x40]));
                    require(0x04 + arg1 + 0xc0 - (0x04 + arg1 + 0xa0) >= 0x20);
                    require(msg.data[0x04 + arg1 + 0xa0] == address(msg.data[0x04 + arg1 + 0xa0]));
                    require(0x04 + arg1 + 0x0100 - (0x04 + arg1 + 0xe0) >= 0x20);
                    require(msg.data[0x04 + arg1 + 0xe0] == uint32(msg.data[0x04 + arg1 + 0xe0]));
                    require(msg.data[0x04 + arg1 + 0x0100] < msg.data.length - (0x04 + arg1) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                    require(msg.data[0x04 + arg1 + msg.data[0x04 + arg1 + 0x0100]] <= 0xffffffffffffffff);
                    require(0x20 + (0x04 + arg1 + msg.data[0x04 + arg1 + 0x0100]) <= msg.data.length - msg.data[0x04 + arg1 + msg.data[0x04 + arg1 + 0x0100]]);
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(arg0, CustomError_1e4fbdf7());
        store_e = arg0 | store_e & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
    }
}