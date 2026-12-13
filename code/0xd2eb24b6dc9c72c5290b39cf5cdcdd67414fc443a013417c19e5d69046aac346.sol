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
    uint256 public constant unresolved_12261ee7 = 180847076211518657644945212059388835;
    uint256 public constant unresolved_31f7d964 = 1364068194842176056990105843868530818345537040110;
    
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_m; // storage slot: 0x00
    address store_n; // storage slot: 0x01
    bytes32 store_l; // storage slot: 0x01
    uint256 store_f; // storage slot: 0x02
    bytes32[] store_o; // storage slot: 0x03
    address public unresolved_eb6d3a11; // storage slot: 0x05
    bytes32 store_j; // storage slot: 0x05
    address public unresolved_61d027b3; // storage slot: 0x06
    bytes32 store_p; // storage slot: 0x06
    address store_g; // storage slot: 0x07
    bytes32 store_a; // storage slot: 0x07
    
    mapping(address => uint8) storage_map_b; // storage slot: 0x08
    mapping(uint256 => uint8) storage_map_k; // storage slot: 0x09
    mapping(uint256 => uint8) storage_map_d; // storage slot: 0x0a
    mapping(uint256 => bytes32) storage_map_c; // storage slot: 0x0b
    
    error CustomError_00000000();
    event Event_087892bc();
    event Event_212a3ef3();
    event Event_5aa37dbc();
    event Event_8be0079c();
    event Event_ccf5500e();
    event Event_ed2837b8();
    event OwnershipTransferStarted(address, address);
    event TreasurySet(address, address);
    
    /// @custom:selector    0x9f567987
    /// @custom:signature   approvalTtl() public view returns (uint48)
    function approvalTtl() public view returns (uint48) {
        return uint48(store_a / 0x010000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x7bbf4a3f
    /// @custom:signature   callers(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function callers(address arg0) public view returns (bool) {
        require(true);
        return storage_map_b[arg0].field_0;
    }
    
    /// @custom:selector    0x1f36edcd
    /// @custom:signature   deposited(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function deposited(bytes32 arg0) public view returns (bool) {
        return storage_map_c[arg0].field_0;
    }
    
    /// @custom:selector    0xadd89bb2
    /// @custom:signature   paid(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function paid(bytes32 arg0) public view returns (bool) {
        return storage_map_d[arg0].field_0;
    }
    
    /// @custom:selector    0xfc82f084
    /// @custom:signature   rescueNative() public
    function rescueNative() public {
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(store_f - 0x02, CustomError_3ee5aeb5());
        store_f = 0x02;
        require(0 - address(this).balance, CustomError_e77398af());
        payable(address(unresolved_8da5cb5b)).transfer(address(this).balance);
        require(success, CustomError_f4b3b1bc());
        emit Event_ed2837b8(0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee, unresolved_8da5cb5b, address(this).balance);
        store_f = 0x01;
    }
    
    /// @custom:selector    0xb6646ac7
    /// @custom:signature   setProtocolSigner(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setProtocolSigner(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(arg0, CustomError_e5c48ac5());
        if (address(this) != arg0) {
            require(arg0 == 0x22d473030f116ddee9f6b43ac78ba3, CustomError_2dc9349b());
            require(arg0 != 0x22d473030f116ddee9f6b43ac78ba3, CustomError_2dc9349b());
            if (storage_map_b[arg0].field_0) {
                require(!storage_map_b[arg0].field_0, CustomError_bcc58d7f());
            } else {
                require(unresolved_61d027b3 != arg0, CustomError_bcc58d7f());
            }
            emit Event_087892bc(store_g, arg0);
            store_a = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_a;
        }
    }
    
    /// @custom:selector    0x52cb60ca
    /// @custom:signature   setWrappedNative(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setWrappedNative(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(!unresolved_eb6d3a11, CustomError_e32aa608());
        require(arg0, CustomError_7f2c07b5());
        require(0 - arg0.code.length, CustomError_35eadd1a());
        if (address(this) != arg0) {
            require(arg0 == 0x22d473030f116ddee9f6b43ac78ba3, CustomError_2dc9349b());
            require(arg0 != 0x22d473030f116ddee9f6b43ac78ba3, CustomError_2dc9349b());
            if (storage_map_b[arg0].field_0) {
                if (storage_map_b[arg0].field_0) {
                    require(!storage_map_b[arg0].field_0, CustomError_bcc58d7f());
                } else {
                    require(store_g != arg0, CustomError_bcc58d7f());
                }
                emit Event_ccf5500e(unresolved_eb6d3a11, arg0);
                store_j = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_j;
            }
        }
    }
    
    /// @custom:selector    0x02cb49e7
    /// @custom:signature   Unresolved_02cb49e7(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_02cb49e7(uint256 arg0, address arg1) public pure {
        require(true);
    }
    
    /// @custom:selector    0x079fc3b8
    /// @custom:signature   Unresolved_079fc3b8(uint256 arg0, uint256 arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_079fc3b8(uint256 arg0, uint256 arg1, uint256 arg2) public payable returns (uint256) {
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(store_f - 0x02, CustomError_3ee5aeb5());
        store_f = 0x02;
        require(0 - msg.value, CustomError_1f2a2005());
        require(block.timestamp <= arg1, CustomError_a4c91367());
        uint256 var_k = 0x0140 + var_k;
        if (0x5f522c617bbab774027e11d417360b768e06f494 == address(this)) {
            uint256 var_k = 0xc0 + var_k;
            if (var_x <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                uint256 var_k = var_k + 0x20;
                require(memory[0x20]);
            } else {
                if (0x03 <= 0x03) {
                    if (0x03 <= 0x03) {
                        if (0x03 <= 0x03) {
                            require(0x03 > 0x03, CustomError_d78bce0c());
                            revert CustomError_fce698f7();
                        }
                        revert CustomError_f645eedf();
                    }
                    require(storage_map_b[0].field_0, CustomError_60907fd1());
                    require(unresolved_61d027b3, CustomError_9c707f95());
                    require(!storage_map_d[arg0].field_0, CustomError_3778c465());
                    require(!storage_map_c[arg0].field_0, CustomError_c025cf84());
                    storage_map_c[arg0] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_c[arg0];
                    require(unresolved_eb6d3a11, CustomError_7f2c07b5());
                    require(unresolved_eb6d3a11.code.length);
                    (bool success, bytes memory ret0) = address(unresolved_eb6d3a11).Unresolved_d0e30db0{ value: msg.value }(var_x); // call
                    require(success);
                    (bool success, bytes memory ret0) = address(unresolved_eb6d3a11).Unresolved_a9059cbb(unresolved_61d027b3, msg.value, var_al); // call
                    require(success);
                    if (!ret0.length) {
                        require(unresolved_eb6d3a11.code.length, CustomError_5274afe7());
                    } else {
                        require(0x01 == arg0, CustomError_5274afe7());
                    }
                    emit Event_5aa37dbc(arg0, msg.sender, 0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee, msg.value, unresolved_eb6d3a11, msg.value);
                    store_f = 0x01;
                    return msg.value;
                }
            }
        }
    }
    
    /// @custom:selector    0x17de940a
    /// @custom:signature   Unresolved_17de940a(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_17de940a(uint256 arg0) public view returns (bool) {
        return storage_map_k[arg0].field_0;
    }
    
    /// @custom:selector    0x1e6ec3ef
    /// @custom:signature   Unresolved_1e6ec3ef(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1e6ec3ef(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x29e8e0cc
    /// @custom:signature   Unresolved_29e8e0cc(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_29e8e0cc(uint256 arg0, address arg1) public pure {
        require(true);
    }
    
    /// @custom:selector    0x2b124b28
    /// @custom:signature   Unresolved_2b124b28(uint48 arg0) public
    /// @param              arg0 ["uint48", "bytes6", "int48"]
    function Unresolved_2b124b28(uint48 arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        emit Event_212a3ef3(uint48(store_a / 0x010000000000000000000000000000000000000000), arg0);
        store_a = store_a & 0xffffffffffff000000000000ffffffffffffffffffffffffffffffffffffffff | 0x010000000000000000000000000000000000000000 * arg0;
    }
    
    /// @custom:selector    0x5c74363a
    /// @custom:signature   Unresolved_5c74363a(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_5c74363a(uint256 arg0, address arg1) public pure {
        require(true);
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        store_l = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_l;
        store_m = store_m & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   Unresolved_79ba5097() public
    function Unresolved_79ba5097() public {
        require(msg.sender == store_n, CustomError_118cdaa7());
        store_l = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_l;
        store_m = msg.sender | store_m & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, msg.sender);
    }
    
    /// @custom:selector    0x83acc40e
    /// @custom:signature   Unresolved_83acc40e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_83acc40e(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        if ((store_o & 0x01) - (store_o >> 0x01 < 0x20) && (store_o & 0x01) - (store_o >> 0x01 < 0x20)) {
            require(0x01 <= 0x1f, CustomError_b3512b0c());
            uint256 var_a = var_a + 0x20;
            return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, var_a + 0xe0 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, block.chainid, address(this), 0, var_a + 0xe0 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, var_k, var_k, var_k);
        }
    }
    
    /// @custom:selector    0x84cae974
    /// @custom:signature   Unresolved_84cae974(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_84cae974(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure {
        require(true);
        require(arg6 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg6] <= 0xffffffffffffffff);
        require(arg8 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xb82add38
    /// @custom:signature   Unresolved_b82add38(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    function Unresolved_b82add38(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public pure {
        require(true);
        require(arg6 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg6] <= 0xffffffffffffffff);
        require(true);
        require(arg9 <= 0xffffffffffffffff);
        require(arg11 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xcbc4ca53
    /// @custom:signature   Unresolved_cbc4ca53(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_cbc4ca53(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xd3498fda
    /// @custom:signature   Unresolved_d3498fda(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d3498fda(uint256 arg0, address arg1) public pure {
        require(true);
    }
    
    /// @custom:selector    0xdf7a724b
    /// @custom:signature   Unresolved_df7a724b(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_df7a724b(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xdfd383c9
    /// @custom:signature   Unresolved_dfd383c9() public view returns (address)
    function Unresolved_dfd383c9() public view returns (address) {
        return store_g;
    }
    
    /// @custom:selector    0xe131647a
    /// @custom:signature   Unresolved_e131647a(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e131647a(uint256 arg0, address arg1) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(store_f - 0x02, CustomError_3ee5aeb5());
        store_f = 0x02;
        if (0 >= msg.data[0x04 + arg0]) {
            store_f = 0x01;
        } else {
            if (0 < msg.data[0x04 + arg0]) {
                require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
                require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg0 + 0x20])).Unresolved_70a08231(address(this)); // staticcall
                require(success);
                uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_c + ret0.length - var_c >= 0x20);
                if (0 < msg.data[0x04 + arg0]) {
                    require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
                    require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                    (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg0 + 0x20])).Unresolved_a9059cbb(unresolved_8da5cb5b); // call
                    require(success);
                    require(!ret0.length, CustomError_5274afe7());
                    require(address(msg.data[0x04 + arg0 + 0x20]).code.length, CustomError_5274afe7());
                }
            }
        }
    }
    
    /// @custom:selector    0xe30c3978
    /// @custom:signature   Unresolved_e30c3978() public view returns (address)
    function Unresolved_e30c3978() public view returns (address) {
        return store_n;
    }
    
    /// @custom:selector    0xf0f44260
    /// @custom:signature   Unresolved_f0f44260(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f0f44260(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(arg0, CustomError_9c707f95());
        if (address(this) != arg0) {
            require(arg0 == 0x22d473030f116ddee9f6b43ac78ba3, CustomError_2dc9349b());
            require(arg0 != 0x22d473030f116ddee9f6b43ac78ba3, CustomError_2dc9349b());
            if (storage_map_b[arg0].field_0) {
                require(!storage_map_b[arg0].field_0, CustomError_bcc58d7f());
            } else {
                require(store_g != arg0, CustomError_bcc58d7f());
            }
            emit TreasurySet(unresolved_61d027b3, arg0);
            store_p = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_p;
        }
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        store_l = arg0 | store_l & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit OwnershipTransferStarted(unresolved_8da5cb5b, arg0);
    }
    
    /// @custom:selector    0xfed093e4
    /// @custom:signature   Unresolved_fed093e4(address arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_fed093e4(address arg0, uint256 arg1, uint256 arg2) public {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        require(storage_map_b[msg.sender].field_0, CustomError_5c427cd9());
        require(store_f - 0x02, CustomError_3ee5aeb5());
        store_f = 0x02;
        require(0 - arg1, CustomError_509bf820());
        require(0 - msg.data[0x20 + (0x04 + arg2)], CustomError_1f2a2005());
        require(unresolved_61d027b3, CustomError_9c707f95());
        require(unresolved_eb6d3a11, CustomError_7f2c07b5());
        require(0x04 + arg2 + 0x20 - (0x04 + arg2) >= 0x20);
        require(msg.data[0x04 + arg2] != address(msg.data[0x04 + arg2]), CustomError_cea8a22e());
    }
}