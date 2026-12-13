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
    uint256 public constant proxiableUUID = 3963877391197344453575983046348115674221700746820753546331534351508065746944;
    uint256 public constant unresolved_3592d9c1 = 649737729086603761450060032978508779800033230387;
    uint256 public constant unresolved_3db1e574 = 827155374750546423153192943829869184386160854005;
    bytes public constant unresolved_54fd4d50 = 0xBytes([49, 46, 50, 46, 51]);
    uint256 public constant unresolved_82c3ed2a = 44649258104633871034740437096281678650107478157015352218496008166592138356937;
    uint256 public constant unresolved_a217fddf = 0;
    
    bytes32 store_aj; // storage slot: 0x00
    string public unresolved_06fdde03; // storage slot: 0x65
    string public unresolved_95d89b41; // storage slot: 0x66
    bytes32 store_ak; // storage slot: 0x97
    uint8 store_z; // storage slot: 0x97
    address public unresolved_8da5cb5b; // storage slot: 0xfb
    bytes32 store_af; // storage slot: 0xfb
    uint256 store_s; // storage slot: 0x0227
    bytes public unresolved_5b2bd79e; // storage slot: 0x0228
    address public chainalysisContractAddress; // storage slot: 0x0229
    bytes32 store_l; // storage slot: 0x0229
    address public unresolved_6a0bfe59; // storage slot: 0x022a
    bytes32 store_ag; // storage slot: 0x022a
    address public unresolved_6793d383; // storage slot: 0x022b
    bytes32 store_m; // storage slot: 0x022b
    uint256 public mintStartTime; // storage slot: 0x022c
    bytes store_d; // storage slot: 0x022d
    bytes store_e; // storage slot: 0x022e
    bytes store_f; // storage slot: 0x022f
    bytes store_g; // storage slot: 0x0230
    bytes32 store_b; // storage slot: 0x0231
    bytes store_a; // storage slot: 0x0234
    bytes store_h; // storage slot: 0x0235
    bytes store_i; // storage slot: 0x0236
    address store_ah; // storage slot: 0x0237
    bytes32 store_ac; // storage slot: 0x0237
    uint8 store_v; // storage slot: 0x4910fdfa16fed3260ed0e7147f7cc6da11a60208b5b9406d12a635614ffd9143
    address store_u; // storage slot: var_a
    address store_x; // storage slot: var_e
    bytes32 store_w; // storage slot: var_a
    bytes32 store_y; // storage slot: var_e
    
    mapping(uint256 => address) public unresolved_6352211e; // storage slot: 0x67
    mapping(address => bytes32) storage_map_ad; // storage slot: 0x68
    mapping(uint256 => bytes32) storage_map_p; // storage slot: 0x69
    mapping(address => mapping(address => bytes32)) storage_map_q; // storage slot: 0x6a
    mapping(uint256 => mapping(address => bytes32)) storage_map_k; // storage slot: 0x0191
    mapping(uint256 => bytes32) storage_map_t; // storage slot: 0x01c3
    
    error CustomError_00000000();
    event Event_17307eab();
    event Event_8be0079c();
    event Event_8c5be1e5();
    event Event_bc7cd75a();
    event Event_f6391f5c();
    
    /// @custom:selector    0x3fa4e167
    /// @custom:signature   batchGetInventory() public view
    function batchGetInventory() public view {
    }
    
    /// @custom:selector    0x4659c8d1
    /// @custom:signature   batchMerge(uint256[][] arg0, bytes[] arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function batchMerge(uint256[][] arg0, bytes[] arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xfd7112a8
    /// @custom:signature   getMergeConfig() public view returns (bytes memory)
    function getMergeConfig() public view returns (bytes memory) {
        if (0 < var_d && (0x01 < var_d && (0x02 < var_d && (0x03 < var_d && (0x04 < var_d && (0x05 < var_d && 0x06 < var_d)))))) {
            return abi.encodePacked(0x20, var_d);
        }
    }
    
    /// @custom:selector    0x8b6b14ab
    /// @custom:signature   setChainalysisContractAddress(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setChainalysisContractAddress(address arg0) public {
        require(true);
        if (storage_map_k[msg.sender][msg.sender].field_0) {
            store_l = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_l;
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_e && (0x01 < var_e && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0xd5b3621b
    /// @custom:signature   setMintStartTime(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setMintStartTime(uint256 arg0) public {
        if (storage_map_k[msg.sender][msg.sender].field_0) {
            mintStartTime = arg0;
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_e && (0x01 < var_e && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0xd20838f4
    /// @custom:signature   setRegistryContractAddress(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setRegistryContractAddress(address arg0) public {
        require(true);
        if (storage_map_k[msg.sender][msg.sender].field_0) {
            store_m = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_m;
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_e && (0x01 < var_e && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if (0x2a55205a00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
            return 0x2a55205a00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        } else {
            if (0x5a05180f00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
                return 0x5a05180f00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
            } else {
                if (0x7965db0b00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
                    return 0x7965db0b00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
                } else {
                    if (0x80ac58cd00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
                        return 0x80ac58cd00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
                    } else {
                        return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x081812fc
    /// @custom:signature   Unresolved_081812fc(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_081812fc(uint256 arg0) public view returns (address) {
        require(unresolved_6352211e[arg0].field_0, "ERC721: approved query for nonexistent token");
        return storage_map_p[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public {
        require(true);
        require(unresolved_6352211e[arg1].field_0, "ERC721: owner query for nonexistent token");
        require(arg0 - unresolved_6352211e[arg1].field_0.field_0, "ERC721: approval to current owner");
        require(unresolved_6352211e[arg1].field_0.field_0 != msg.sender, "ERC721: approve caller is not owner nor approved for all");
        require(storage_map_q[unresolved_6352211e[arg1].field_0.field_0][msg.sender].field_0, "ERC721: approve caller is not owner nor approved for all");
        storage_map_p[arg1] = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_p[arg1];
        require(unresolved_6352211e[arg1].field_0, "ERC721: owner query for nonexistent token");
        emit Event_8c5be1e5(unresolved_6352211e[arg1].field_0.field_0, arg0, arg1);
    }
    
    /// @custom:selector    0x0e89341c
    /// @custom:signature   Unresolved_0e89341c(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_0e89341c(uint256 arg0) public view {
    }
    
    /// @custom:selector    0x1c993ef9
    /// @custom:signature   Unresolved_1c993ef9(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_1c993ef9(uint256 arg0) public {
        if (storage_map_k[msg.sender][msg.sender].field_0) {
            store_s = arg0;
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_e && (0x01 < var_e && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0x221a44ae
    /// @custom:signature   Unresolved_221a44ae(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_221a44ae(uint256 arg0) public {
        if (storage_map_k[msg.sender][msg.sender].field_0) {
            store_f = arg0;
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_e && (0x01 < var_e && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x248a9ca3
    /// @custom:signature   Unresolved_248a9ca3(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_248a9ca3(uint256 arg0) public view returns (uint256) {
        return storage_map_k[arg0].field_1;
    }
    
    /// @custom:selector    0x2a55205a
    /// @custom:signature   Unresolved_2a55205a(uint256 arg0, uint256 arg1) public pure returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_2a55205a(uint256 arg0, uint256 arg1) public pure returns (bytes memory) {
        return abi.encodePacked(0xa858ddc0445d8131dac4d1de01f834ffcba52ef1, arg1 * 0xfa / 0x2710);
    }
    
    /// @custom:selector    0x2f2ff15d
    /// @custom:signature   Unresolved_2f2ff15d(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f2ff15d(uint256 arg0, address arg1) public {
        require(true);
        if (storage_map_k[storage_map_k[arg0].field_1][msg.sender].field_0) {
            if (!storage_map_t[arg0].field_1[arg1]) {
                storage_map_t[arg0].field_1[arg1] += 0x01;
                storage_map_t[arg0].field_1[arg1][storage_map_t[arg0].field_1[arg1]] = arg1;
                storage_map_t[arg0].field_1[arg1].field_1[arg1] = storage_map_t[arg0].field_1[arg1].field_1[arg1];
            }
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_e && (0x01 < var_e && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0x33d08d70
    /// @custom:signature   Unresolved_33d08d70() public view returns (uint256)
    function Unresolved_33d08d70() public view returns (uint256) {
        return store_d;
    }
    
    /// @custom:selector    0x36568abe
    /// @custom:signature   Unresolved_36568abe(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_36568abe(uint256 arg0, address arg1) public {
        require(true);
        require(msg.sender == arg1, "AccessControl: can only renounce roles for self");
        storage_map_k[arg0][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_k[arg0][arg1];
        emit Event_f6391f5c(arg0, arg1, msg.sender);
        if (storage_map_t[arg0].field_1[arg1] && (storage_map_t[arg0].field_1[arg1] - 0x01 <= storage_map_t[arg0].field_1[arg1] && (storage_map_t[arg0].field_1[arg1] - 0x01 <= storage_map_t[arg0].field_1[arg1] && (storage_map_t[arg0].field_1[arg1] - 0x01 < storage_map_t[arg0].field_1[arg1] && storage_map_t[arg0].field_1[arg1] - 0x01 < storage_map_t[arg0].field_1[arg1])))) {
            storage_map_t[arg0].field_1[arg1][storage_map_t[arg0].field_1[arg1] - 0x01] = storage_map_t[arg0].field_1[arg1][storage_map_t[arg0].field_1[arg1] - 0x01];
            storage_map_t[arg0].field_1[arg1].field_1[storage_map_t[arg0].field_1[arg1][storage_map_t[arg0].field_1[arg1] - 0x01]] = storage_map_t[arg0].field_1[arg1].field_1[storage_map_t[arg0].field_1[arg1][storage_map_t[arg0].field_1[arg1] - 0x01]];
            if (storage_map_t[arg0].field_1[arg1].field_1[storage_map_t[arg0].field_1[arg1][storage_map_t[arg0].field_1[arg1] - 0x01]]) {
                storage_map_t[arg0].field_1[arg1].field_1[storage_map_t[arg0].field_1[arg1][storage_map_t[arg0].field_1[arg1] - 0x01]][storage_map_t[arg0].field_1[arg1].field_1[storage_map_t[arg0].field_1[arg1][storage_map_t[arg0].field_1[arg1] - 0x01]] - 0x01] = 0;
                storage_map_t[arg0].field_1[arg1].field_1[storage_map_t[arg0].field_1[arg1][storage_map_t[arg0].field_1[arg1] - 0x01]] -= 0x01;
                storage_map_t[arg0].field_1[arg1].field_1[storage_map_t[arg0].field_1[arg1][storage_map_t[arg0].field_1[arg1] - 0x01]].field_1[arg1] = 0;
            }
        }
    }
    
    /// @custom:selector    0x3659cfe6
    /// @custom:signature   Unresolved_3659cfe6(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3659cfe6(address arg0) public {
        require(true);
        require(address(this) - 0x3e265130a2b970ababbe9f6a3ae585620befeaf6, "Function must be called through delegatecall");
        require(store_u == 0x3e265130a2b970ababbe9f6a3ae585620befeaf6, "Function must be called through active proxy");
        if (storage_map_k[0][msg.sender].field_0) {
            uint256 var_d = var_d + 0x20;
            if (!store_v) {
                (bool success, bytes memory ret0) = address(arg0).proxiableUUID(); // staticcall
                if (!success) {
                    require(success, "ERC1967Upgrade: new implementation is not UUPS");
                    uint256 var_a = var_a;
                    require(0 == var_a, "ERC1967Upgrade: unsupported proxiableUUID");
                    require(address(0x10d8).code.length, "ERC1967: new implementation is not a contract");
                    store_w = 0x10d8 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_w;
                    emit Event_bc7cd75a(0x10d8);
                    if (var_f > 0 && var_f > 0) {
                        require(address(0x10d8).code.length, "Address: delegate call to non-contract");
                        (bool success, bytes memory ret0) = address(0x10d8).Unresolved_(memory[var_d:var_d + (var_f + var_d - var_d)]); // delegatecall
                        if (ret0.length == 0) {
                            if (!success) {
                                require(var_h, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                            }
                        } else {
                            require(success);
                        }
                    }
                } else {
                    uint256 var_d = var_d + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                    require(var_d + ret0.length - var_d >= 0x20);
                    uint256 var_a = var_a;
                    require(var_l == var_a, "ERC1967Upgrade: unsupported proxiableUUID");
                    require(arg0.code.length, "ERC1967: new implementation is not a contract");
                    store_w = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_w;
                    emit Event_bc7cd75a(arg0);
                    require(var_l <= 0, "Address: delegate call to non-contract");
                    revert("ERC1967Upgrade: new implementation is not UUPS");
                }
            } else {
                require(arg0.code.length, "ERC1967: new implementation is not a contract");
                store_w = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_w;
            }
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_l && (0x01 < var_l && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0x42842e0e
    /// @custom:signature   Unresolved_42842e0e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_42842e0e(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x4f1ef286
    /// @custom:signature   Unresolved_4f1ef286(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f1ef286(address arg0, uint256 arg1) public payable {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) + 0x1f);
            require(address(this) - 0x3e265130a2b970ababbe9f6a3ae585620befeaf6, "Function must be called through delegatecall");
            require(store_x == 0x3e265130a2b970ababbe9f6a3ae585620befeaf6, "Function must be called through active proxy");
            if (storage_map_k[0][msg.sender].field_0) {
                if (!store_v) {
                    (bool success, bytes memory ret0) = address(arg0).proxiableUUID(); // staticcall
                    if (!success) {
                        require(success, "ERC1967Upgrade: new implementation is not UUPS");
                        uint256 var_e = var_e;
                        require(0x01 == var_e, "ERC1967Upgrade: unsupported proxiableUUID");
                        require(address(0x0ff8).code.length, "ERC1967: new implementation is not a contract");
                        store_y = 0x0ff8 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_y;
                        emit Event_bc7cd75a(0x0ff8);
                        if (var_g > 0 && var_g > 0) {
                            require(address(0x0ff8).code.length, "Address: delegate call to non-contract");
                            (bool success, bytes memory ret0) = address(0x0ff8).Unresolved_(memory[var_a:var_a + (var_g + var_a - var_a)]); // delegatecall
                            if (ret0.length == 0) {
                                if (!success) {
                                    require(var_i, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                                }
                            } else {
                                require(success);
                            }
                        }
                    } else {
                        uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                        require(var_a + ret0.length - var_a >= 0x20);
                        uint256 var_e = var_e;
                        require(var_m == var_e, "ERC1967Upgrade: unsupported proxiableUUID");
                        require(arg0.code.length, "ERC1967: new implementation is not a contract");
                        store_y = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_y;
                        emit Event_bc7cd75a(arg0);
                        if (var_m > 0) {
                            require(var_m <= 0, "Address: delegate call to non-contract");
                        }
                        revert("ERC1967Upgrade: new implementation is not UUPS");
                    }
                } else {
                    require(arg0.code.length, "ERC1967: new implementation is not a contract");
                    store_y = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_y;
                }
            } else {
                if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_m && (0x01 < var_m && (true | !0x02 && 0x01 <= 0x29)))))) {
                    require(0x29 > 0x01, "Strings: hex length insufficient");
                }
            }
        }
    }
    
    /// @custom:selector    0x50b51c4b
    /// @custom:signature   Unresolved_50b51c4b(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_50b51c4b(uint256 arg0) public {
        if (storage_map_k[msg.sender][msg.sender].field_0) {
            store_i = arg0;
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_e && (0x01 < var_e && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0x55ccadc4
    /// @custom:signature   Unresolved_55ccadc4(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_55ccadc4(uint256 arg0) public {
        if (storage_map_k[msg.sender][msg.sender].field_0) {
            store_a = arg0;
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_e && (0x01 < var_e && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        return store_z;
    }
    
    /// @custom:selector    0x6c19e783
    /// @custom:signature   Unresolved_6c19e783(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6c19e783(address arg0) public {
        require(true);
        if (storage_map_k[0][msg.sender].field_0) {
            store_ac = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_ac;
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_e && (0x01 < var_e && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0x6d47b761
    /// @custom:signature   Unresolved_6d47b761(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6d47b761(uint256 arg0) public {
        if (storage_map_k[msg.sender][msg.sender].field_0) {
            store_e = arg0;
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_e && (0x01 < var_e && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   Unresolved_70a08231(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_70a08231(address arg0) public view returns (uint256) {
        require(true);
        require(arg0, "ERC721: balance query for the zero address");
        return storage_map_ad[arg0];
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        store_af = store_af & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x73e89cd5
    /// @custom:signature   Unresolved_73e89cd5(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_73e89cd5(address arg0) public {
        require(true);
        if (storage_map_k[msg.sender][msg.sender].field_0) {
            store_ag = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_ag;
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_e && (0x01 < var_e && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0x7ac3c02f
    /// @custom:signature   Unresolved_7ac3c02f() public view returns (address)
    function Unresolved_7ac3c02f() public view returns (address) {
        if (storage_map_k[0][msg.sender].field_0) {
            return store_ah;
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_e && (0x01 < var_e && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0x7e518ec8
    /// @custom:signature   Unresolved_7e518ec8(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_7e518ec8(uint256 arg0) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg0 + 0x1f);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) + 0x1f) > 0xffffffffffffffff)) {
            if (storage_map_k[msg.sender][msg.sender].field_0) {
                if (var_g <= 0xffffffffffffffff && (unresolved_5b2bd79e & 0x01) - (unresolved_5b2bd79e >> 0x01 < 0x20)) {
                    if (var_g > 0x1f == 0x01) {
                        if ((var_g & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g) {
                            unresolved_5b2bd79e[0] = ~(type(uint256).max >> (0xf8 & var_g << 0x03)) & var_h;
                        }
                        unresolved_5b2bd79e = (var_g << 0x01) + 0x01;
                    } else {
                        if (!var_g) {
                            unresolved_5b2bd79e = var_g << 0x01 | ~(type(uint256).max >> (var_g << 0x03)) & 0;
                        } else {
                            unresolved_5b2bd79e = var_g << 0x01 | ~(type(uint256).max >> (var_g << 0x03)) & var_h;
                        }
                    }
                }
            } else {
                if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_g && (0x01 < var_g && (true | !0x02 && 0x01 <= 0x29)))))) {
                    require(0x29 > 0x01, "Strings: hex length insufficient");
                }
            }
        }
    }
    
    /// @custom:selector    0x9010d07c
    /// @custom:signature   Unresolved_9010d07c(uint256 arg0, uint256 arg1) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_9010d07c(uint256 arg0, uint256 arg1) public view returns (address) {
        if (arg1 < storage_map_t[arg0]) {
            return storage_map_t[arg0][arg1].field_0;
        }
    }
    
    /// @custom:selector    0x91d14854
    /// @custom:signature   Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool) {
        require(true);
        return storage_map_k[arg0][arg1].field_0;
    }
    
    /// @custom:selector    0x923dc9f3
    /// @custom:signature   Unresolved_923dc9f3(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_923dc9f3(uint256 arg0) public {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & (msg.data[0x04 + arg0] << 0x05) + 0x20 + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & (msg.data[0x04 + arg0] << 0x05) + 0x20 + 0x1f) > 0xffffffffffffffff)) {
            if (storage_map_k[msg.sender][msg.sender].field_0) {
                require(0x07 == var_e, CustomError_e5239090());
                if (0 < var_e) {
                    store_d = var_f;
                    if (0x01 < var_e) {
                        store_e = var_g;
                        if (0x02 < var_e) {
                            store_f = var_h;
                            if (0x03 < var_e) {
                                store_g = var_i;
                                if (0x04 < var_e) {
                                    store_a = var_j;
                                    if (0x05 < var_e) {
                                        store_h = var_k;
                                        if (0x06 < var_e) {
                                            store_i = var_l;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            } else {
                if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_e && (0x01 < var_e && (true | !0x02 && 0x01 <= 0x29)))))) {
                    require(0x29 > 0x01, "Strings: hex length insufficient");
                }
            }
        }
    }
    
    /// @custom:selector    0xa0712d68
    /// @custom:signature   Unresolved_a0712d68(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_a0712d68(uint256 arg0) public {
        if (!msg.value) {
            require(chainalysisContractAddress, CustomError_88800082());
            (bool success, bytes memory ret0) = address(chainalysisContractAddress).Unresolved_df592f7d(msg.sender); // staticcall
            if (success) {
                uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                if (var_c + ret0.length - var_c >= 0x20) {
                    require(!var_d, CustomError_419f32d2());
                    require(0 - arg0, CustomError_e5239090());
                    require(arg0 <= 0x64, CustomError_e5239090());
                    require(0 - mintStartTime, CustomError_5b75f366());
                    require(block.timestamp >= mintStartTime, CustomError_ddafad98());
                    require(unresolved_6a0bfe59, CustomError_b5356809());
                    (bool success, bytes memory ret0) = address(unresolved_6a0bfe59).Unresolved_00fdd58e(msg.sender); // staticcall
                    require(success);
                    uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    require(var_c + ret0.length - var_c >= 0x20);
                    require(var_d >= arg0, CustomError_1930e49c());
                    require(unresolved_6a0bfe59.code.length);
                    (bool success, bytes memory ret0) = address(unresolved_6a0bfe59).Unresolved_f5298aca{ value: 0 }(msg.sender); // call
                    require(success);
                    if (0 < arg0) {
                        require(store_s < store_e, CustomError_aaba4df5());
                        require(msg.sender, "ERC721: mint to the zero address");
                        require(!unresolved_6352211e[store_s].field_0, "ERC721: token already minted");
                        require(0x90e2ee07adcc4f757c0082cac856a21f5ba303f5 == 0, CustomError_f3f9d45d());
                        require(0x71cf3f5724bd2b72ef6464992acd26216de7fe33 == msg.sender, CustomError_f3f9d45d());
                        (bool success, bytes memory ret0) = address(unresolved_6793d383).Unresolved_e18bc08a(msg.sender); // staticcall
                        if (success) {
                            uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                            if (var_c + ret0.length - var_c >= 0x20) {
                                require(0 - var_d, CustomError_3d693ada());
                                require(!store_z, "ERC721Pausable: token transfer while paused");
                            }
                        }
                        revert();
                    }
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0xa22cb465
    /// @custom:signature   Unresolved_a22cb465(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a22cb465(address arg0, uint256 arg1) public {
        require(true);
        require(msg.sender - arg0, "ERC721: approve to caller");
        storage_map_q[msg.sender][arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_q[msg.sender][arg0];
        emit Event_17307eab(msg.sender, arg0, arg1);
    }
    
    /// @custom:selector    0xa499f82b
    /// @custom:signature   Unresolved_a499f82b(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a499f82b(uint256 arg0, address arg1) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        if (storage_map_k[0][msg.sender].field_0 && 0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            if (0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20 && msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20])) {
                address var_d = address(msg.data[0x04 + arg0 + 0x20]);
                (bool success, bytes memory ret0) = address(unresolved_6a0bfe59).Unresolved_00fdd58e(var_d); // staticcall
                if (success) {
                    uint256 var_f = var_f + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    if (var_f + ret0.length - var_f >= 0x20) {
                        address var_e = address(msg.data[0x04 + arg0 + 0x20]);
                        if (unresolved_6a0bfe59.code.length) {
                            (bool success, bytes memory ret0) = address(unresolved_6a0bfe59).Unresolved_f5298aca{ value: 0 }(var_e); // call
                            if (success) {
                                require(address(msg.data[0x04 + arg0 + 0x20]), "ERC721: mint to the zero address");
                                require(!unresolved_6352211e[store_s].field_0, "ERC721: token already minted");
                                require(0x90e2ee07adcc4f757c0082cac856a21f5ba303f5 == 0, CustomError_f3f9d45d());
                                require(0x71cf3f5724bd2b72ef6464992acd26216de7fe33 == msg.sender, CustomError_f3f9d45d());
                                (bool success, bytes memory ret0) = address(unresolved_6793d383).Unresolved_e18bc08a(msg.sender); // staticcall
                                if (success) {
                                    uint256 var_f = var_f + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                    if (var_f + ret0.length - var_f >= 0x20) {
                                        require(0 - var_j, CustomError_3d693ada());
                                        require(!store_z, "ERC721Pausable: token transfer while paused");
                                    }
                                }
                            }
                        }
                    }
                }
            }
            revert();
        }
    }
    
    /// @custom:selector    0xb88d4fde
    /// @custom:signature   Unresolved_b88d4fde(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b88d4fde(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xbeaaa5e6
    /// @custom:signature   Unresolved_beaaa5e6(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_beaaa5e6(uint256 arg0) public {
        if (storage_map_k[msg.sender][msg.sender].field_0) {
            store_g = arg0;
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_e && (0x01 < var_e && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0xc3b071cf
    /// @custom:signature   Unresolved_c3b071cf(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c3b071cf(uint256 arg0) public {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & (msg.data[0x04 + arg0] << 0x05) + 0x20 + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & (msg.data[0x04 + arg0] << 0x05) + 0x20 + 0x1f) > 0xffffffffffffffff)) {
            if (storage_map_k[msg.sender][msg.sender].field_0) {
                require(0x03 == var_e, CustomError_e5239090());
                if (0 < var_e) {
                    store_a = var_f;
                    if (0x01 < var_e) {
                        store_h = var_g;
                        if (0x02 < var_e) {
                            store_i = var_h;
                        }
                    }
                }
            } else {
                if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_e && (0x01 < var_e && (true | !0x02 && 0x01 <= 0x29)))))) {
                    require(0x29 > 0x01, "Strings: hex length insufficient");
                }
            }
        }
    }
    
    /// @custom:selector    0xc469ae37
    /// @custom:signature   Unresolved_c469ae37(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c469ae37(uint256 arg0) public {
        if (storage_map_k[msg.sender][msg.sender].field_0) {
            store_h = arg0;
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_e && (0x01 < var_e && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0xc4d66de8
    /// @custom:signature   Unresolved_c4d66de8(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c4d66de8(address arg0) public {
        require(true);
        require(uint8(store_aj / 0x0100), "Initializable: contract is already initialized");
        require(!address(this).code.length, "Initializable: contract is already initialized");
        if (uint8(store_aj / 0x0100)) {
            require(uint8(store_aj / 0x0100), "Initializable: contract is not initializing");
            require(uint8(store_aj / 0x0100), "Initializable: contract is not initializing");
            store_af = msg.sender | store_af & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
            emit Event_8be0079c(unresolved_8da5cb5b, msg.sender);
            require(uint8(store_aj / 0x0100), "Initializable: contract is not initializing");
            require(uint8(store_aj / 0x0100), "Initializable: contract is not initializing");
            require(uint8(store_aj / 0x0100), "Initializable: contract is not initializing");
            store_ak = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_ak;
            require(uint8(store_aj / 0x0100), "Initializable: contract is not initializing");
            require(uint8(store_aj / 0x0100), "Initializable: contract is not initializing");
            require(uint8(store_aj / 0x0100), "Initializable: contract is not initializing");
        } else {
            store_aj = 0x0101 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000 & store_aj;
            if (uint8(store_aj / 0x0100) && uint8(store_aj / 0x0100)) {
                store_af = msg.sender | store_af & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
                emit Event_8be0079c(unresolved_8da5cb5b, msg.sender);
                if (uint8(store_aj / 0x0100) && (uint8(store_aj / 0x0100) && uint8(store_aj / 0x0100))) {
                    store_ak = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_ak;
                }
            }
            revert("Initializable: contract is not initializing");
        }
    }
    
    /// @custom:selector    0xc87b56dd
    /// @custom:signature   Unresolved_c87b56dd(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c87b56dd(uint256 arg0) public view {
    }
    
    /// @custom:selector    0xca15c873
    /// @custom:signature   Unresolved_ca15c873(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ca15c873(uint256 arg0) public view returns (uint256) {
        return storage_map_t[arg0];
    }
    
    /// @custom:selector    0xd547741f
    /// @custom:signature   Unresolved_d547741f(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d547741f(uint256 arg0, address arg1) public {
        require(true);
        if (storage_map_k[storage_map_k[arg0].field_1][msg.sender].field_0) {
            storage_map_k[arg0][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_k[arg0][arg1];
            emit Event_f6391f5c(arg0, arg1, msg.sender);
            if (storage_map_t[arg0].field_1[arg1] && (storage_map_t[arg0].field_1[arg1] - 0x01 <= storage_map_t[arg0].field_1[arg1] && (storage_map_t[arg0].field_1[arg1] - 0x01 <= storage_map_t[arg0].field_1[arg1] && (storage_map_t[arg0].field_1[arg1] - 0x01 < storage_map_t[arg0].field_1[arg1] && storage_map_t[arg0].field_1[arg1] - 0x01 < storage_map_t[arg0].field_1[arg1])))) {
                storage_map_t[arg0].field_1[arg1][storage_map_t[arg0].field_1[arg1] - 0x01] = storage_map_t[arg0].field_1[arg1][storage_map_t[arg0].field_1[arg1] - 0x01];
                storage_map_t[arg0].field_1[arg1].field_1[storage_map_t[arg0].field_1[arg1][storage_map_t[arg0].field_1[arg1] - 0x01]] = storage_map_t[arg0].field_1[arg1].field_1[storage_map_t[arg0].field_1[arg1][storage_map_t[arg0].field_1[arg1] - 0x01]];
                if (storage_map_t[arg0].field_1[arg1].field_1[storage_map_t[arg0].field_1[arg1][storage_map_t[arg0].field_1[arg1] - 0x01]]) {
                    storage_map_t[arg0].field_1[arg1].field_1[storage_map_t[arg0].field_1[arg1][storage_map_t[arg0].field_1[arg1] - 0x01]][storage_map_t[arg0].field_1[arg1].field_1[storage_map_t[arg0].field_1[arg1][storage_map_t[arg0].field_1[arg1] - 0x01]] - 0x01] = 0;
                    storage_map_t[arg0].field_1[arg1].field_1[storage_map_t[arg0].field_1[arg1][storage_map_t[arg0].field_1[arg1] - 0x01]] -= 0x01;
                    storage_map_t[arg0].field_1[arg1].field_1[storage_map_t[arg0].field_1[arg1][storage_map_t[arg0].field_1[arg1] - 0x01]].field_1[arg1] = 0;
                }
            }
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_f && (0x01 < var_f && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0xe985e9c5
    /// @custom:signature   Unresolved_e985e9c5(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e985e9c5(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xef4a22a1
    /// @custom:signature   Unresolved_ef4a22a1(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ef4a22a1(uint256 arg0) public {
        if (storage_map_k[msg.sender][msg.sender].field_0) {
            store_d = arg0;
        } else {
            if (true | !0x02 && (0x02 <= 0x2a && (0x2a <= 0xffffffffffffffff && (0 < var_e && (0x01 < var_e && (true | !0x02 && 0x01 <= 0x29)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        require(arg0, "Ownable: new owner is the zero address");
        store_af = arg0 | store_af & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
    }
}