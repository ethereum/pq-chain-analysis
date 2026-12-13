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
    uint256 public constant unresolved_f20fc312 = 60000;
    uint256 public constant WETH9 = 1097077688018008265106216665536940668749033598146;
    
    bytes32[] store_h; // storage slot: 0x00
    address public unresolved_8da5cb5b; // storage slot: 0x02
    bytes32 store_f; // storage slot: 0x02
    address store_g; // storage slot: 0x03
    bytes32 store_e; // storage slot: 0x03
    address public unresolved_fbfa77cf; // storage slot: 0x04
    uint256 tstore_a; // storage slot: unknown
    
    mapping(address => bytes32) storage_map_b; // storage slot: 0x05
    mapping(address => bytes32) storage_map_d; // storage slot: 0x06
    mapping(address => bytes32) storage_map_a; // storage slot: 0x07
    
    error CustomError_00000000();
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_8be0079c();
    event ExternalSwapSourceUpdated(address, bool);
    event NativePoolUpdated(address, bool);
    event OwnershipTransferStarted(address, address);
    event RefundETH(address, uint256);
    event SignerUpdated(address, bool);
    event UnwrapWETH9(address, uint256);
    
    /// @custom:selector    0x44281c9c
    /// @custom:signature   externalSwapSources(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function externalSwapSources(address arg0) public view returns (bool) {
        require(true);
        return storage_map_a[arg0].field_0;
    }
    
    /// @custom:selector    0x14eaf7f4
    /// @custom:signature   isNativePools(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isNativePools(address arg0) public view returns (bool) {
        require(true);
        return storage_map_b[arg0].field_0;
    }
    
    /// @custom:selector    0x5ae401dc
    /// @custom:signature   multicall(uint256 arg0, bytes[] arg1) public payable returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function multicall(uint256 arg0, bytes[] arg1) public payable returns (bytes memory) {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(block.timestamp <= arg0, "Transaction too old");
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff) {
            uint256 var_b = var_b + (0x20 + 0x20 * msg.data[0x04 + arg1]);
            if (0 >= msg.data[0x04 + arg1]) {
                return abi.encodePacked(0x20, var_e);
            } else {
                if (0 < msg.data[0x04 + arg1]) {
                    require(msg.data[0x04 + arg1 + 0x20] < msg.data.length - (0x04 + arg1 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                    require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] <= 0xffffffffffffffff);
                    require(0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) <= msg.data.length - msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]]);
                    uint256 var_e = msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]):0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]]];
                    (bool success, bytes memory ret0) = address(address(this)).Unresolved_(memory[var_b:var_b + (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] + var_b - var_b)]); // delegatecall
                    if (ret0.length == 0 && !success) {
                        require(var_h >= 0x44);
                        require(0x84 + var_i - 0x84 >= 0x20);
                        require(var_j <= 0xffffffffffffffff);
                        require(0x84 + var_i > 0x84 + var_j + 0x1f);
                        if (var_k <= 0xffffffffffffffff && !(var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + 0x1f) < var_b | var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + 0x1f) > 0xffffffffffffffff)) {
                            require(0x84 + var_j + var_k + 0x20 > 0x84 + var_i, "");
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x4bd22766
    /// @custom:signature   refundETH(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function refundETH(address arg0, uint256 arg1) public payable {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        require(!tstore_a, CustomError_3ee5aeb5());
        tstore_a = 0x01;
        if (address(this).balance < arg1) {
            payable(address(arg0)).transfer(address(this).balance);
            require(success, "STE");
            emit RefundETH(arg0, address(this).balance);
            tstore_a = 0;
        } else {
            payable(address(arg0)).transfer(arg1);
        }
    }
    
    /// @custom:selector    0x31cb6105
    /// @custom:signature   Unresolved_31cb6105(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_31cb6105(address arg0, uint256 arg1) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        require(arg0, CustomError_d92e233d());
        storage_map_d[arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_d[arg0];
        emit SignerUpdated(arg0, arg1);
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public
    function Unresolved_3f4ba83a() public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        require(uint8(store_e / 0x010000000000000000000000000000000000000000), "Pausable: not paused");
        store_e = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_e;
        emit Event_5db9ee0a(msg.sender);
    }
    
    /// @custom:selector    0x48c44712
    /// @custom:signature   Unresolved_48c44712(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_48c44712(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x49927653
    /// @custom:signature   Unresolved_49927653(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_49927653(address arg0, uint256 arg1) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        require(arg0, CustomError_d92e233d());
        storage_map_b[arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_b[arg0];
        emit NativePoolUpdated(arg0, arg1);
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        return uint8(store_e / 0x010000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x7083527c
    /// @custom:signature   Unresolved_7083527c(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_7083527c(uint256 arg0) public pure {
        require(arg0 <= 0xffffffffffffffff);
        if (!(var_a + 0x0340 < var_a | var_a + 0x0340 > 0xffffffffffffffff)) {
            require(msg.data[0x04 + arg0] == address(msg.data[0x04 + arg0]));
        }
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        store_e = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
        store_f = store_f & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x736c0d5b
    /// @custom:signature   Unresolved_736c0d5b(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_736c0d5b(address arg0) public view returns (bool) {
        require(true);
        return storage_map_d[arg0].field_0;
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   Unresolved_79ba5097() public
    function Unresolved_79ba5097() public {
        require(msg.sender == store_g, "Ownable2Step: caller is not the new owner");
        store_e = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
        store_f = msg.sender | store_f & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, msg.sender);
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public
    function Unresolved_8456cb59() public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        require(!uint8(store_e / 0x010000000000000000000000000000000000000000), "Pausable: paused");
        store_e = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_e;
        emit Event_62e78cea(msg.sender);
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        if ((store_h & 0x01) - (store_h >> 0x01 < 0x20) && (store_h & 0x01) - (store_h >> 0x01 < 0x20)) {
            require(0x01 <= 0x1f, CustomError_b3512b0c());
            uint256 var_a = var_a + 0x20;
            return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, var_a + 0xe0 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, block.chainid, address(this), 0, var_a + 0xe0 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, var_k, var_k, var_k);
        }
    }
    
    /// @custom:selector    0x8b96c1ae
    /// @custom:signature   Unresolved_8b96c1ae(address arg0, uint256 arg1) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_8b96c1ae(address arg0, uint256 arg1) public view {
        require(!tstore_a, CustomError_3ee5aeb5());
        tstore_a = 0x01;
        require(!uint8(store_e / 0x010000000000000000000000000000000000000000), "Pausable: paused");
        require(block.timestamp <= arg6, CustomError_8727a7f9());
        require(0x20 >= 0x20);
        require(false, CustomError_17c66763());
    }
    
    /// @custom:selector    0x9f63fad7
    /// @custom:signature   Unresolved_9f63fad7(uint256 arg0, address arg1, address arg2, address arg3, uint256 arg4, address arg5, uint256 arg6, uint256 arg7, address arg8, uint256 arg9) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_9f63fad7(uint256 arg0, address arg1, address arg2, address arg3, uint256 arg4, address arg5, uint256 arg6, uint256 arg7, address arg8, uint256 arg9) public view {
        require(arg0 <= 0xffffffffffffffff);
        require(!tstore_a, CustomError_3ee5aeb5());
        tstore_a = 0x01;
        require(!uint8(store_e / 0x010000000000000000000000000000000000000000), "Pausable: paused");
        require(block.timestamp <= msg.data[0xe0 + (0x04 + arg0)], CustomError_8727a7f9());
        require(0x04 + arg0 + 0x20 - (0x04 + arg0) >= 0x20);
        require(msg.data[0x04 + arg0] == address(msg.data[0x04 + arg0]));
        require(storage_map_a[address(msg.data[0x04 + arg0])].field_0, CustomError_aee78e24());
        require(0x04 + arg0 + 0x20 - (0x04 + arg0) >= 0x20);
        require(msg.data[0x04 + arg0] == address(msg.data[0x04 + arg0]));
        require(0x04 + arg0 + 0x40 - (0x04 + arg0 + 0x20) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
        require(0x04 + arg0 + 0x60 - (0x04 + arg0 + 0x40) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x40] == address(msg.data[0x04 + arg0 + 0x40]));
        require(0x04 + arg0 + 0x80 - (0x04 + arg0 + 0x60) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x60] == address(msg.data[0x04 + arg0 + 0x60]));
        require(0x04 + arg0 + 0xc0 - (0x04 + arg0 + 0xa0) >= 0x20);
        require(msg.data[0x04 + arg0 + 0xa0] == address(msg.data[0x04 + arg0 + 0xa0]));
        require(0x04 + arg0 + 0x0120 - (0x04 + arg0 + 0x0100) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x0100] == (msg.data[0x04 + arg0 + 0x0100] & 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000));
        require(msg.data[0x04 + arg0 + 0x0120] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0120]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0120]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0120]]);
    }
    
    /// @custom:selector    0xac9650d8
    /// @custom:signature   Unresolved_ac9650d8(uint256 arg0, uint256 arg1) public payable returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ac9650d8(uint256 arg0, uint256 arg1) public payable returns (bytes memory) {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff) {
            uint256 var_b = var_b + (0x20 + 0x20 * msg.data[0x04 + arg0]);
            if (0 >= msg.data[0x04 + arg0]) {
                return abi.encodePacked(0x20, var_e);
            } else {
                if (0 < msg.data[0x04 + arg0]) {
                    require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                    require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] <= 0xffffffffffffffff);
                    require(0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) <= msg.data.length - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]);
                    uint256 var_e = msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]):0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]];
                    (bool success, bytes memory ret0) = address(address(this)).Unresolved_(memory[var_b:var_b + (msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] + var_b - var_b)]); // delegatecall
                    if (ret0.length == 0 && !success) {
                        require(var_h >= 0x44);
                        require(0x84 + var_i - 0x84 >= 0x20);
                        require(var_j <= 0xffffffffffffffff);
                        require(0x84 + var_i > 0x84 + var_j + 0x1f);
                        if (var_k <= 0xffffffffffffffff && !(var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + 0x1f) < var_b | var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + 0x1f) > 0xffffffffffffffff)) {
                            require(0x84 + var_j + var_k + 0x20 > 0x84 + var_i, "");
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xe30c3978
    /// @custom:signature   Unresolved_e30c3978() public view returns (address)
    function Unresolved_e30c3978() public view returns (address) {
        return store_g;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        store_e = arg0 | store_e & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit OwnershipTransferStarted(unresolved_8da5cb5b, arg0);
    }
    
    /// @custom:selector    0xffc0a059
    /// @custom:signature   Unresolved_ffc0a059(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ffc0a059(address arg0, uint256 arg1) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        require(arg0, CustomError_d92e233d());
        storage_map_a[arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[arg0];
        emit ExternalSwapSourceUpdated(arg0, arg1);
    }
    
    /// @custom:selector    0xa1b75446
    /// @custom:signature   unwrapWETH9(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function unwrapWETH9(address arg0) public payable {
        require(true);
        require(!tstore_a, CustomError_3ee5aeb5());
        tstore_a = 0x01;
        require(arg0, CustomError_d92e233d());
        (bool success, bytes memory ret0) = address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_c + ret0.length - var_c >= 0x20);
        require(var_d > 0, CustomError_409a171f());
        require(address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).code.length);
        (bool success, bytes memory ret0) = address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).Unresolved_2e1a7d4d(var_d); // call
        require(success);
        if (address(this).balance - address(this).balance <= address(this).balance) {
            payable(address(arg0)).transfer(address(this).balance - address(this).balance);
            require(success, "STE");
            emit UnwrapWETH9(arg0, address(this).balance - address(this).balance);
            tstore_a = 0;
        }
    }
}