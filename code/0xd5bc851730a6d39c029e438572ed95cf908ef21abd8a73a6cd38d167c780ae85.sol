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
    uint256 public constant proxiableUUID = e07c8dba;
    bytes public constant unresolved_ad3cb1cc = 0xBytes([53, 46, 48, 46, 48]);
    
    address store_j; // storage slot: 0x00
    bytes32 store_i; // storage slot: 0x00
    address public unresolved_61d027b3; // storage slot: 0x01
    bytes32 store_ae; // storage slot: 0x01
    bytes32 store_ad; // storage slot: 0x02
    bytes32 store_f; // storage slot: 0x03
    address public stakingContract; // storage slot: 0x31
    bytes32 store_ab; // storage slot: 0x31
    address public metadataOperator; // storage slot: 0x32
    bytes32 store_r; // storage slot: 0x32
    string public unresolved_95d89b41; // storage slot: 0x80bb2b638cc20bc4d0a60d66940f3ab4a00c1d7b313497ca82fb0b4ab0079301
    address public unresolved_8da5cb5b; // storage slot: 0x9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300
    bytes32 store_y; // storage slot: 0x9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300
    bytes32[] store_z; // storage slot: 0xa16a46d94261c7517cc8ff89f61c0ce93598e3c849801011dee649a6a557d102
    bytes32 store_c; // storage slot: 0xdaedc9ab023613a7caf35e703657e986ccfad7e3eb0af93a2853f8d65dd86b00
    bytes32 store_u; // storage slot: var_e
    bytes32[] store_h; // storage slot: var_a
    bytes32[] store_v; // storage slot: 0x02 + var_a
    uint256 tstore_a; // storage slot: unknown
    uint8 store_g; // storage slot: var_a
    
    mapping(uint256 => uint8) storage_map_a; // storage slot: 0x04
    mapping(uint256 => bytes32) storage_map_m; // storage slot: 0x05
    mapping(uint256 => bytes32) storage_map_k; // storage slot: 0x06
    mapping(uint256 => bytes) storage_map_w; // storage slot: 0x07
    mapping(uint256 => bytes32) storage_map_d; // storage slot: 0x33
    mapping(uint256 => address) public unresolved_6352211e; // storage slot: 0x80bb2b638cc20bc4d0a60d66940f3ab4a00c1d7b313497ca82fb0b4ab0079302
    mapping(uint256 => address) public unresolved_081812fc; // storage slot: 0x80bb2b638cc20bc4d0a60d66940f3ab4a00c1d7b313497ca82fb0b4ab0079304
    mapping(bytes32 => mapping(address => uint8)) storage_map_q; // storage slot: 0x80bb2b638cc20bc4d0a60d66940f3ab4a00c1d7b313497ca82fb0b4ab0079305
    mapping(uint256 => bytes) storage_map_s; // storage slot: 0xdaedc9ab023613a7caf35e703657e986ccfad7e3eb0af93a2853f8d65dd86b01
    mapping(address => bytes32) storage_map_t; // storage slot: var_a + 0x03
    mapping(address => mapping(address => bytes32)) storage_map_ac; // storage slot: var_a + 0x05
    mapping(uint256 => bytes32) storage_map_p; // storage slot: 0x04 + var_a
    
    error CustomError_00000000();
    event DefaultRoyaltyCleared();
    event DefaultRoyaltyUpdated(address, uint96);
    event Event_17307eab();
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_8be0079c();
    event Event_8c5be1e5();
    event Event_bc7cd75a();
    event Event_c1dcea49();
    event MigrationSignerUpdated(address, address);
    event StakingContractUpdated(address, address);
    event TokenLocked(uint256, bool);
    event TokenURIUpdated(uint256, string);
    event TreasuryUpdated(address, address);
    
    /// @custom:selector    0xcc3c0f06
    /// @custom:signature   claimed(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function claimed(bytes32 arg0) public view returns (bool) {
        return storage_map_a[arg0].field_0;
    }
    
    /// @custom:selector    0xaa1b103f
    /// @custom:signature   deleteDefaultRoyalty() public
    function deleteDefaultRoyalty() public {
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        store_c = 0;
        emit DefaultRoyaltyCleared();
    }
    
    /// @custom:selector    0xf6aacfb1
    /// @custom:signature   isLocked(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function isLocked(uint256 arg0) public view returns (bool) {
        return storage_map_d[arg0].field_0;
    }
    
    /// @custom:selector    0x75794a3c
    /// @custom:signature   nextTokenId() public view returns (uint256)
    function nextTokenId() public view returns (uint256) {
        return store_f;
    }
    
    /// @custom:selector    0xac700e63
    /// @custom:signature   pauseMigration() public
    function pauseMigration() public {
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        require(!store_g, CustomError_d93c0665());
        store_h = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_h;
        emit Event_62e78cea(msg.sender);
    }
    
    /// @custom:selector    0xbfc58e1b
    /// @custom:signature   setMigrationSigner(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setMigrationSigner(address arg0) public {
        require(true);
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        require(arg0, CustomError_d92e233d());
        store_i = arg0 | store_i & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit MigrationSignerUpdated(store_j, arg0);
    }
    
    /// @custom:selector    0x69515b65
    /// @custom:signature   solanaMintByTokenId(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function solanaMintByTokenId(uint256 arg0) public view returns (uint256) {
        return storage_map_k[arg0];
    }
    
    /// @custom:selector    0x4c531156
    /// @custom:signature   tokenIdBySolanaMint(bytes32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function tokenIdBySolanaMint(bytes32 arg0) public view returns (uint256) {
        return storage_map_m[arg0];
    }
    
    /// @custom:selector    0xf7c7eb92
    /// @custom:signature   unpauseMigration() public
    function unpauseMigration() public {
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        require(store_g, CustomError_8dfc202b());
        store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_h;
        emit Event_5db9ee0a(msg.sender);
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if (0x2a55205a00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
            return 0x2a55205a00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        } else {
            if (0x780e9d6300000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
                return 0x780e9d6300000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
            } else {
                if (0x80ac58cd00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
                    return 0x80ac58cd00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
                } else {
                    return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
                }
            }
        }
    }
    
    /// @custom:selector    0x04634d8d
    /// @custom:signature   Unresolved_04634d8d(address arg0, uint96 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint96", "bytes12", "int96"]
    function Unresolved_04634d8d(address arg0, uint96 arg1) public {
        require(true);
        require(true);
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        require(arg0, CustomError_d92e233d());
        require(0x2710 >= arg1, CustomError_6f483d09());
        require(arg0, CustomError_b6d9900a());
        store_c = arg1 * 0x010000000000000000000000000000000000000000 | arg0;
        emit DefaultRoyaltyUpdated(arg0, arg1);
    }
    
    /// @custom:selector    0x06fdde03
    /// @custom:signature   Unresolved_06fdde03() public view returns (string memory)
    function Unresolved_06fdde03() public view returns (string memory) {
        if ((store_h & 0x01) - (store_h >> 0x01 < 0x20) && (store_h & 0x01) - (store_h >> 0x01 < 0x20)) {
            return abi.encodePacked(0x20, var_f);
        }
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public {
        require(true);
        storage_map_p[arg1] = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_p[arg1];
        if (msg.sender) {
            require(unresolved_6352211e[arg1].field_0.field_0, CustomError_7e273289());
            require(unresolved_6352211e[arg1].field_0.field_0 != msg.sender, CustomError_a9fbf51f());
            require(storage_map_q[unresolved_6352211e[arg1].field_0.field_0][msg.sender].field_0, CustomError_a9fbf51f());
            if (0x01) {
                emit Event_8c5be1e5(storage_map_q[unresolved_6352211e[arg1].field_0.field_0][msg.sender].field_0.field_0, arg0, arg1);
            }
        }
        storage_map_p[arg1] = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_p[arg1];
    }
    
    /// @custom:selector    0x0a3cc989
    /// @custom:signature   Unresolved_0a3cc989(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_0a3cc989(uint256 arg0, uint256 arg1) public {
        require(msg.sender == stakingContract, CustomError_135420fb());
        require(unresolved_6352211e[arg0].field_0.field_0, CustomError_7e273289());
        storage_map_d[arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_d[arg0];
        emit TokenLocked(arg0, arg1);
    }
    
    /// @custom:selector    0x18160ddd
    /// @custom:signature   Unresolved_18160ddd() public view returns (uint256)
    function Unresolved_18160ddd() public view returns (uint256) {
        return store_h;
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x29655c7e
    /// @custom:signature   Unresolved_29655c7e(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_29655c7e(address arg0) public {
        require(true);
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        store_r = arg0 | store_r & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_c1dcea49(metadataOperator, arg0);
    }
    
    /// @custom:selector    0x2a55205a
    /// @custom:signature   Unresolved_2a55205a(uint256 arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_2a55205a(uint256 arg0, uint256 arg1) public view returns (bytes memory) {
        if (uint96(storage_map_s[arg0] / 0x010000000000000000000000000000000000000000) == uint96(storage_map_s[arg0] / 0x010000000000000000000000000000000000000000) * arg1 / arg1 | !arg1) {
            return abi.encodePacked(storage_map_s[arg0].field_0.field_0, uint96(storage_map_s[arg0] / 0x010000000000000000000000000000000000000000) * arg1 / 0x2710);
        }
    }
    
    /// @custom:selector    0x2f745c59
    /// @custom:signature   Unresolved_2f745c59(address arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_2f745c59(address arg0, uint256 arg1) public view returns (uint256) {
        require(true);
        require(arg0, CustomError_89c62b64());
        require(arg1 < storage_map_t[arg0], CustomError_a57d13dc());
        return store_h[arg0][arg1];
    }
    
    /// @custom:selector    0x42842e0e
    /// @custom:signature   Unresolved_42842e0e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_42842e0e(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x4832d3db
    /// @custom:signature   Unresolved_4832d3db(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4832d3db(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            require(msg.data.length >= msg.data[0x04 + arg0] + (0x04 + arg0 + 0x20));
            require(arg1 <= 0xffffffffffffffff);
        }
    }
    
    /// @custom:selector    0x4f1ef286
    /// @custom:signature   Unresolved_4f1ef286(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f1ef286(address arg0, uint256 arg1) public {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            uint256 var_a = var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(msg.data.length >= msg.data[0x04 + arg1] + (0x04 + arg1 + 0x20));
            require(0x3bdfe8e35e6c879ada528c707e02d28d2728a67a == address(this), CustomError_e07c8dba());
            require(0x3bdfe8e35e6c879ada528c707e02d28d2728a67a != address(this), CustomError_e07c8dba());
            require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
            (bool success, bytes memory ret0) = address(arg0).proxiableUUID(); // staticcall
            if (!success) {
                require(success, CustomError_4c9c8ce3());
                uint256 var_e = var_e;
                require(var_a == var_e, CustomError_aa1d49a4());
                require(0 - address(0x09e7).code.length, CustomError_4c9c8ce3());
                store_u = 0x09e7 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_u;
                emit Event_bc7cd75a(0x09e7);
                if (var_f) {
                    (bool success, bytes memory ret0) = address(0x09e7).Unresolved_(memory[arg0 + 0x20:arg0 + 0x20 + var_f]); // delegatecall
                    if (!success) {
                        if (!success) {
                            require(!success, CustomError_9996b315());
                            require(ret0.length, CustomError_d6bda275());
                        } else {
                            uint256 var_a = var_a + (0x20 + ret0.length);
                        }
                    }
                }
            } else {
                uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                require(var_a + ret0.length - var_a >= 0x20);
                uint256 var_e = var_e;
                require(var_h == var_e, CustomError_aa1d49a4());
                require(0 - arg0.code.length, CustomError_4c9c8ce3());
                store_u = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_u;
                emit Event_bc7cd75a(arg0);
                if (var_h) {
                    (bool success, bytes memory ret0) = address(arg0).Unresolved_(memory[var_a + 0x20:var_a + 0x20 + var_h]); // delegatecall
                    if (!success) {
                        if (!success) {
                            require(!success, CustomError_9996b315());
                            require(ret0.length, CustomError_d6bda275());
                        } else {
                            uint256 var_a = var_a + (0x20 + ret0.length);
                        }
                    }
                }
                revert CustomError_4c9c8ce3();
            }
        }
    }
    
    /// @custom:selector    0x4f6ccce7
    /// @custom:signature   Unresolved_4f6ccce7(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4f6ccce7(uint256 arg0) public view returns (uint256) {
        require(arg0 < store_h, CustomError_a57d13dc());
        if (arg0 < store_v) {
            return store_v[arg0];
        }
    }
    
    /// @custom:selector    0x53c8388e
    /// @custom:signature   Unresolved_53c8388e(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_53c8388e(uint256 arg0, uint256 arg1) public {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(msg.sender == unresolved_8da5cb5b, CustomError_90fe65d0());
        uint256 var_c = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
        require(unresolved_6352211e[arg0].field_0.field_0, CustomError_7e273289());
        if (var_g <= 0xffffffffffffffff && (storage_map_w[arg0] & 0x01) - (storage_map_w[arg0] >> 0x01 < 0x20)) {
            if (var_g > 0x1f == 0x01) {
                if ((var_g & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g) {
                    storage_map_w[arg0][0] = ~(type(uint256).max >> (0xf8 & var_g << 0x03)) & var_c;
                }
                storage_map_w[arg0] = (var_g << 0x01) + 0x01;
            } else {
                if (!var_g) {
                    storage_map_w[arg0] = var_g << 0x01 | ~(type(uint256).max >> (var_g << 0x03)) & 0;
                } else {
                    storage_map_w[arg0] = var_g << 0x01 | ~(type(uint256).max >> (var_g << 0x03)) & var_c;
                }
            }
            emit TokenURIUpdated(arg0, 0x20, msg.data[0x04 + arg1]);
        }
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        return store_g;
    }
    
    /// @custom:selector    0x70428ce1
    /// @custom:signature   Unresolved_70428ce1() public view returns (address)
    function Unresolved_70428ce1() public view returns (address) {
        return store_j;
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   Unresolved_70a08231(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_70a08231(address arg0) public view returns (uint256) {
        require(true);
        require(arg0, CustomError_89c62b64());
        return storage_map_t[arg0];
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        store_y = store_y & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view
    function Unresolved_84b0196e() public view {
    }
    
    /// @custom:selector    0x9dd373b9
    /// @custom:signature   Unresolved_9dd373b9(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9dd373b9(address arg0) public {
        require(true);
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        store_ab = arg0 | store_ab & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit StakingContractUpdated(stakingContract, arg0);
    }
    
    /// @custom:selector    0xa22cb465
    /// @custom:signature   Unresolved_a22cb465(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a22cb465(address arg0, uint256 arg1) public {
        require(true);
        require(msg.sender, CustomError_a9fbf51f());
        require(arg0, CustomError_5b08ba18());
        storage_map_ac[msg.sender][arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_ac[msg.sender][arg0];
        emit Event_17307eab(msg.sender, arg0, arg1);
    }
    
    /// @custom:selector    0xaca828ec
    /// @custom:signature   Unresolved_aca828ec(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_aca828ec(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view {
        require(arg0 <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(!store_g, CustomError_d93c0665());
        require(!tstore_a, CustomError_3ee5aeb5());
        tstore_a = 0x01;
        require(block.timestamp <= msg.data[0xa0 + (0x04 + arg0)], CustomError_82a49d9e());
        require(0x04 + arg0 + 0x40 - (0x04 + arg0 + 0x20) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
        require(address(msg.data[0x04 + arg0 + 0x20]) == msg.sender, CustomError_9c8d2cd2());
        require(!storage_map_a[msg.data[0x04 + arg0]].field_0, CustomError_646cf558());
        if (store_h < store_ad) {
            revert CustomError_cd3cb2bb();
        } else {
            revert CustomError_8a164f63();
        }
    }
    
    /// @custom:selector    0xb88d4fde
    /// @custom:signature   Unresolved_b88d4fde(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b88d4fde(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xbfa48bfe
    /// @custom:signature   Unresolved_bfa48bfe(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_bfa48bfe(uint256 arg0, uint256 arg1) public {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        uint256 var_c = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
        require(unresolved_6352211e[arg0].field_0.field_0, CustomError_7e273289());
        if (var_g <= 0xffffffffffffffff && (storage_map_w[arg0] & 0x01) - (storage_map_w[arg0] >> 0x01 < 0x20)) {
            if (var_g > 0x1f == 0x01) {
                if ((var_g & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g) {
                    storage_map_w[arg0][0] = ~(type(uint256).max >> (0xf8 & var_g << 0x03)) & var_c;
                }
                storage_map_w[arg0] = (var_g << 0x01) + 0x01;
            } else {
                if (!var_g) {
                    storage_map_w[arg0] = var_g << 0x01 | ~(type(uint256).max >> (var_g << 0x03)) & 0;
                } else {
                    storage_map_w[arg0] = var_g << 0x01 | ~(type(uint256).max >> (var_g << 0x03)) & var_c;
                }
            }
            emit TokenURIUpdated(arg0, 0x20, msg.data[0x04 + arg1]);
        }
    }
    
    /// @custom:selector    0xc87b56dd
    /// @custom:signature   Unresolved_c87b56dd(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c87b56dd(uint256 arg0) public view returns (bytes memory) {
        require(unresolved_6352211e[arg0].field_0.field_0, CustomError_7e273289());
        if ((storage_map_w[arg0] & 0x01) - (storage_map_w[arg0] >> 0x01 < 0x20) && (storage_map_w[arg0] & 0x01) - (storage_map_w[arg0] >> 0x01 < 0x20)) {
            return abi.encodePacked(0x20, var_g);
        }
    }
    
    /// @custom:selector    0xd5abeb01
    /// @custom:signature   Unresolved_d5abeb01() public view returns (uint256)
    function Unresolved_d5abeb01() public view returns (uint256) {
        return store_ad;
    }
    
    /// @custom:selector    0xe985e9c5
    /// @custom:signature   Unresolved_e985e9c5(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e985e9c5(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xf0f44260
    /// @custom:signature   Unresolved_f0f44260(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f0f44260(address arg0) public {
        require(true);
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        require(arg0, CustomError_d92e233d());
        store_ae = arg0 | store_ae & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit TreasuryUpdated(unresolved_61d027b3, arg0);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(true);
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        require(arg0, CustomError_1e4fbdf7());
        store_y = arg0 | store_y & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
    }
}