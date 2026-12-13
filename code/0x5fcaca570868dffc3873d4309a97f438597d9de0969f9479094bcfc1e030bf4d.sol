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
    uint256 public constant ATTESTATION_TYPEHASH = 20484534784783240445105525372968848314817994074090614363162934028889050291024;
    uint256 public constant ETH_PAYOUT_GAS = 35000;
    uint256 public constant unresolved_3e413bee = 917551056842671309452305380979543736893630245704;
    
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_m; // storage slot: 0x00
    address store_n; // storage slot: 0x01
    bytes32 store_l; // storage slot: 0x01
    uint256 store_e; // storage slot: 0x02
    bytes32 store_k; // storage slot: 0x03
    uint8 store_i; // storage slot: 0x03
    bytes32[] store_o; // storage slot: 0x04
    uint256 public unresolved_bcdb9144; // storage slot: 0x06
    address public quoteSigner; // storage slot: 0x08
    bytes32 store_h; // storage slot: 0x08
    address public unresolved_570ca735; // storage slot: 0x09
    bytes32 store_g; // storage slot: 0x09
    
    mapping(uint256 => bytes32) storage_map_b; // storage slot: 0x07
    mapping(uint256 => bytes32) storage_map_j; // storage slot: 0x0a
    
    error CustomError_00000000();
    event EthWithdrawn(address, uint256);
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_8be0079c();
    event Event_bf0286f7();
    event OperatorSet(address);
    event OrderRefunded(bytes32, address, uint256);
    event OwnershipTransferStarted(address, address);
    event QuoteSignerSet(address);
    
    /// @custom:selector    0xb6914c52
    /// @custom:signature   markDelivered(bytes32 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function markDelivered(bytes32 arg0) public {
        require(msg.sender == unresolved_570ca735, CustomError_7c214f04());
        if (storage_map_b[arg0].field_0 <= 0x03) {
            require(storage_map_b[arg0].field_0 == 0x01, CustomError_4811daf5());
            storage_map_b[arg0] = 0x02 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_b[arg0];
            if (unresolved_bcdb9144 - storage_map_b[arg0].field_1 <= unresolved_bcdb9144) {
                unresolved_bcdb9144 -= storage_map_b[arg0].field_1;
                emit Event_bf0286f7(arg0, storage_map_b[arg0].field_1);
            }
        }
    }
    
    /// @custom:selector    0x116a1d9a
    /// @custom:signature   refundOrder(bytes32 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function refundOrder(bytes32 arg0) public {
        require(store_e - 0x02, CustomError_3ee5aeb5());
        store_e = 0x02;
        require(msg.sender == unresolved_570ca735, CustomError_7c214f04());
        if (storage_map_b[arg0].field_0 <= 0x03) {
            require(storage_map_b[arg0].field_0 == 0x01, CustomError_4811daf5());
            storage_map_b[arg0] = 0x03 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_b[arg0];
            if (unresolved_bcdb9144 - storage_map_b[arg0].field_1 <= unresolved_bcdb9144) {
                unresolved_bcdb9144 -= storage_map_b[arg0].field_1;
                address var_c = address(storage_map_b[arg0] / 0x0100);
                (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_a9059cbb(var_c); // call
                require(success);
                if (!ret0.length) {
                    require(address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length, CustomError_5274afe7());
                } else {
                    require(0x01 == arg0, CustomError_5274afe7());
                }
                emit OrderRefunded(arg0, address(storage_map_b[arg0] / 0x0100), storage_map_b[arg0].field_1);
                store_e = 0x01;
            }
        }
    }
    
    /// @custom:selector    0xb3ab15fb
    /// @custom:signature   setOperator(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setOperator(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(arg0, CustomError_d92e233d());
        store_g = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g;
        emit OperatorSet(arg0);
    }
    
    /// @custom:selector    0x56ce180a
    /// @custom:signature   setQuoteSigner(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setQuoteSigner(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(arg0, CustomError_d92e233d());
        store_h = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
        emit QuoteSignerSet(arg0);
    }
    
    /// @custom:selector    0x11c26b29
    /// @custom:signature   Unresolved_11c26b29(uint256 arg0, address arg1, address arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6, address arg7, uint256 arg8, address arg9, uint256 arg10, uint256 arg11, uint256 arg12, bool arg13, uint256 arg14, uint256 arg15) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    /// @param              arg15 ["uint256", "bytes32", "int256"]
    function Unresolved_11c26b29(uint256 arg0, address arg1, address arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6, address arg7, uint256 arg8, address arg9, uint256 arg10, uint256 arg11, uint256 arg12, bool arg13, uint256 arg14, uint256 arg15) public {
        require(arg8 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg8] <= 0xffffffffffffffff);
        require(true);
        require(arg13 == uint8(arg13));
        require(store_e - 0x02, CustomError_3ee5aeb5());
        store_e = 0x02;
        require(msg.sender == unresolved_570ca735, CustomError_7c214f04());
        require(!store_i, CustomError_d93c0665());
        require(!storage_map_j[arg0].field_0, CustomError_39c3e398());
        storage_map_j[arg0] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_j[arg0];
        require(block.timestamp <= arg6, CustomError_716dcc39());
        require(0x20 >= 0x20);
        require(true);
        require(0x20 >= 0x20);
        require(true);
        require(0x20 >= 0x20);
        require(true);
        require(0x20 >= 0x20);
        require(true);
        uint256 var_m = 0x0140 + var_m;
        if (0xc6b582fe107f9873894df587b837f7f8b4a93f84 == address(this)) {
            uint256 var_m = 0xc0 + var_m;
            uint256 var_m = var_m + 0x20;
            require(memory[0x20]);
            require(0 > 0x03, CustomError_bd8ba84d());
        }
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public
    function Unresolved_3f4ba83a() public {
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(store_i, CustomError_8dfc202b());
        store_k = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_k;
        emit Event_5db9ee0a(msg.sender);
    }
    
    /// @custom:selector    0x495cb8a2
    /// @custom:signature   Unresolved_495cb8a2(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_495cb8a2(uint256 arg0) public view returns (bytes memory) {
        if (storage_map_b[arg0].field_0 < 0x04) {
            return abi.encodePacked(storage_map_b[arg0].field_0, address(storage_map_b[arg0] / 0x0100), storage_map_b[arg0].field_1);
        }
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        return store_i;
    }
    
    /// @custom:selector    0x62c06767
    /// @custom:signature   Unresolved_62c06767(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_62c06767(address arg0) public pure {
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
    
    /// @custom:selector    0x7481e1e0
    /// @custom:signature   Unresolved_7481e1e0(uint256 arg0, address arg1, address arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6, address arg7, uint256 arg8, address arg9, uint256 arg10, bool arg11, uint256 arg12, uint256 arg13) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["uint256", "bytes32", "int256"]
    function Unresolved_7481e1e0(uint256 arg0, address arg1, address arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6, address arg7, uint256 arg8, address arg9, uint256 arg10, bool arg11, uint256 arg12, uint256 arg13) public {
        require(arg8 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg8] <= 0xffffffffffffffff);
        require(true);
        require(arg11 == uint8(arg11));
        require(store_e - 0x02, CustomError_3ee5aeb5());
        store_e = 0x02;
        require(msg.sender == unresolved_570ca735, CustomError_7c214f04());
        require(!store_i, CustomError_d93c0665());
        require(!storage_map_j[arg0].field_0, CustomError_39c3e398());
        storage_map_j[arg0] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_j[arg0];
        require(block.timestamp <= arg6, CustomError_716dcc39());
        require(0x20 >= 0x20);
        require(true);
        require(0x20 >= 0x20);
        require(true);
        require(0x20 >= 0x20);
        require(true);
        require(0x20 >= 0x20);
        require(true);
        uint256 var_m = 0x0140 + var_m;
        if (0xc6b582fe107f9873894df587b837f7f8b4a93f84 == address(this)) {
            uint256 var_m = 0xc0 + var_m;
            uint256 var_m = var_m + 0x20;
            require(memory[0x20]);
            require(0 > 0x03, CustomError_bd8ba84d());
        }
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   Unresolved_79ba5097() public
    function Unresolved_79ba5097() public {
        require(msg.sender == store_n, CustomError_118cdaa7());
        store_l = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_l;
        store_m = msg.sender | store_m & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, msg.sender);
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public
    function Unresolved_8456cb59() public {
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(!store_i, CustomError_d93c0665());
        store_k = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_k;
        emit Event_62e78cea(msg.sender);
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
    
    /// @custom:selector    0xe30c3978
    /// @custom:signature   Unresolved_e30c3978() public view returns (address)
    function Unresolved_e30c3978() public view returns (address) {
        return store_n;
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
    
    /// @custom:selector    0xf635abb6
    /// @custom:signature   Unresolved_f635abb6(uint256 arg0, address arg1, address arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6, address arg7, uint256 arg8, address arg9, uint256 arg10, uint256 arg11, uint256 arg12, bool arg13, uint256 arg14, uint256 arg15) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    /// @param              arg15 ["uint256", "bytes32", "int256"]
    function Unresolved_f635abb6(uint256 arg0, address arg1, address arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6, address arg7, uint256 arg8, address arg9, uint256 arg10, uint256 arg11, uint256 arg12, bool arg13, uint256 arg14, uint256 arg15) public {
        require(arg8 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg8] <= 0xffffffffffffffff);
        require(true);
        require(arg13 == uint8(arg13));
        require(store_e - 0x02, CustomError_3ee5aeb5());
        store_e = 0x02;
        require(msg.sender == unresolved_570ca735, CustomError_7c214f04());
        require(!store_i, CustomError_d93c0665());
        require(!arg5, CustomError_9f464d89());
        require(0x20 >= 0x20);
        require(true);
        require(arg7, CustomError_d92e233d());
        require(!storage_map_j[arg0].field_0, CustomError_39c3e398());
        storage_map_j[arg0] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_j[arg0];
        require(block.timestamp <= arg6, CustomError_716dcc39());
        require(0x20 >= 0x20);
        require(true);
        require(0x20 >= 0x20);
        require(true);
        require(0x20 >= 0x20);
        require(true);
        require(0x20 >= 0x20);
        require(true);
        uint256 var_m = 0x0140 + var_m;
        if (0xc6b582fe107f9873894df587b837f7f8b4a93f84 == address(this)) {
            uint256 var_m = 0xc0 + var_m;
            uint256 var_m = var_m + 0x20;
            require(memory[0x20]);
            require(0 > 0x03, CustomError_bd8ba84d());
        }
    }
    
    /// @custom:selector    0xf90474d5
    /// @custom:signature   Unresolved_f90474d5(uint256 arg0, address arg1, address arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6, address arg7) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f90474d5(uint256 arg0, address arg1, address arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6, address arg7) public view returns (uint256) {
        require(0x20 >= 0x20);
        require(true);
        require(0x20 >= 0x20);
        require(true);
        require(0x20 >= 0x20);
        require(true);
        require(0x20 >= 0x20);
        require(true);
        uint256 var_k = 0x0140 + var_k;
        if (0xc6b582fe107f9873894df587b837f7f8b4a93f84 != address(this)) {
            if (0xc6b582fe107f9873894df587b837f7f8b4a93f84 != address(this)) {
                uint256 var_k = 0xc0 + var_k;
            }
        } else {
            if (block.chainid != 0x01) {
                uint256 var_k = 0xc0 + var_k;
            }
        }
        return keccak256(memory[var_k:var_k + 0x42]);
    }
    
    /// @custom:selector    0x409fa6b8
    /// @custom:signature   usedQuote(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function usedQuote(bytes32 arg0) public view returns (bool) {
        return storage_map_j[arg0].field_0;
    }
    
    /// @custom:selector    0x1b9a91a4
    /// @custom:signature   withdrawEth(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function withdrawEth(address arg0, uint256 arg1) public {
        require(true);
        require(store_e - 0x02, CustomError_3ee5aeb5());
        store_e = 0x02;
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(store_i, CustomError_8dfc202b());
        require(arg0, CustomError_d92e233d());
        payable(address(arg0)).transfer(arg1);
        require(success, CustomError_750b219c());
        emit EthWithdrawn(arg0, arg1);
        store_e = 0x01;
    }
}