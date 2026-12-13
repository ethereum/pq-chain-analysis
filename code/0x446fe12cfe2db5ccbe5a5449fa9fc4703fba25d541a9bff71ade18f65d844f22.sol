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
    uint256 public constant unresolved_8da5cb5b = 453036828365047554573556395443114092260424947368;
    
    mapping(address => bytes32) storage_map_a; // storage slot: 0x00
    mapping(address => mapping(uint256 => bytes32)) storage_map_b; // storage slot: 0x01
    
    error TargetHasNoCode(address);
    event Event_958c662f();
    event NonceUsed(address, uint256);
    
    /// @custom:selector    0xaaf10f42
    /// @custom:signature   getImplementation() public view returns (address)
    function getImplementation() public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (address(this).code.length <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + address(this).code.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + address(this).code.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            if (var_f - 0x17) {
                return address(this);
            } else {
                if (var_f && 0x01 < var_f) {
                    if (0x0100000000000000000000000000000000000000000000000000000000000000 == (0xff00000000000000000000000000000000000000000000000000000000000000 & var_h)) {
                        if (0x02 < var_f) {
                            require(!(0xff00000000000000000000000000000000000000000000000000000000000000 & var_i), CustomError_a4d9bd68());
                            return address(var_j >> 0x60);
                        }
                    } else {
                        require(0x0100000000000000000000000000000000000000000000000000000000000000 == (0xff00000000000000000000000000000000000000000000000000000000000000 & var_h), CustomError_a4d9bd68());
                        return address(var_j >> 0x60);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x3d4a6d15
    /// @custom:signature   logics(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function logics(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_a[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x5d2e5bdf
    /// @custom:signature   Unresolved_5d2e5bdf(address arg0, bool arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_5d2e5bdf(address arg0, bool arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(msg.sender - arg0), CustomError_9b3a19e9());
        if (address(this).code.length <= 0xffffffffffffffff && (!(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + address(this).code.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + address(this).code.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c) && (var_f && 0x01 < var_f))) {
            require(0x0100000000000000000000000000000000000000000000000000000000000000 == (0xff00000000000000000000000000000000000000000000000000000000000000 & var_g), CustomError_a4d9bd68());
            if (0x02 < var_f) {
                require(!(0xff00000000000000000000000000000000000000000000000000000000000000 & var_h), CustomError_a4d9bd68());
                if (address(var_i >> 0x60) - address(this)) {
                    require(address(var_i >> 0x60).code.length);
                    (bool success, bytes memory ret0) = address(address(var_i >> 0x60)).Unresolved_5d2e5bdf(arg0); // call
                    require(success);
                } else {
                    require(!(storage_map_b[arg0][arg1 >> 0x08] & 0x01 << uint8(arg1)), CustomError_1fb09b80());
                    bytes32 var_a = arg1 >> 0x08;
                    storage_map_b[arg0][var_a] = storage_map_b[arg0][var_a] | 0x01 << uint8(arg1);
                    emit NonceUsed(arg0, arg1);
                }
            }
        }
    }
    
    /// @custom:selector    0x5f43b6b3
    /// @custom:signature   Unresolved_5f43b6b3(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_5f43b6b3(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(msg.sender - 0x4f5adfbd24d69339fb797af2f07e0f810d2c16a8), CustomError_5fc483c5());
        require(arg0, CustomError_bcea24c9());
        require(arg0.code.length, CustomError_fff23361());
        storage_map_a[arg0] = uint8(arg1) | storage_map_a[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        emit Event_958c662f(arg0, arg1);
    }
    
    /// @custom:selector    0xcab7e8eb
    /// @custom:signature   Unresolved_cab7e8eb(address arg0, bool arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_cab7e8eb(address arg0, bool arg1) public payable returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        if (address(this).code.length <= 0xffffffffffffffff && (!(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + address(this).code.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + address(this).code.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c) && (var_f && 0x01 < var_f))) {
            require(0x0100000000000000000000000000000000000000000000000000000000000000 == (0xff00000000000000000000000000000000000000000000000000000000000000 & var_g), CustomError_a4d9bd68());
            if (0x02 < var_f) {
                require(!(0xff00000000000000000000000000000000000000000000000000000000000000 & var_h), CustomError_a4d9bd68());
                if (address(var_i >> 0x60) - address(this)) {
                    (bool success, bytes memory ret0) = address(address(var_i >> 0x60)).Unresolved_cab7e8eb(arg0); // staticcall
                    require(success);
                    if (!success) {
                        return false;
                    }
                } else {
                    bytes32 var_j = 0x01 << uint8(arg1) & storage_map_b[arg0][arg1 >> 0x08];
                    return var_j;
                }
            }
        }
    }
    
    /// @custom:selector    0xd1074ad6
    /// @custom:signature   Unresolved_d1074ad6(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, address arg4, uint256 arg5, bool arg6, address arg7, uint256 arg8) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg7 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_d1074ad6(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, address arg4, uint256 arg5, bool arg6, address arg7, uint256 arg8) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0120);
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0120);
        if (!(var_a + 0x0120 > 0xffffffffffffffff | var_a + 0x0120 < var_a)) {
            uint256 var_a = var_a + 0x0120;
            require(!(arg3 - arg3));
            require(!(arg4 - arg4));
            require(!(arg6 - uint8(arg6)));
            require(!(arg7 - arg7));
            if (address(this).code.length <= 0xffffffffffffffff && !(var_a + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + address(this).code.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + address(this).code.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
                address var_n = address(this).code[0:address(this).code.length];
                if (var_o && 0x01 < var_o) {
                    require(0x0100000000000000000000000000000000000000000000000000000000000000 == (0xff00000000000000000000000000000000000000000000000000000000000000 & var_p), CustomError_a4d9bd68());
                    if (0x02 < var_o) {
                        require(!(0xff00000000000000000000000000000000000000000000000000000000000000 & var_q), CustomError_a4d9bd68());
                        (bool success, bytes memory ret0) = address(address(var_ai >> 0x60)).Unresolved_d1074ad6(var_o); // staticcall
                        require(success);
                        if (!success) {
                            return 0;
                        }
                    }
                }
            }
        }
    }
}