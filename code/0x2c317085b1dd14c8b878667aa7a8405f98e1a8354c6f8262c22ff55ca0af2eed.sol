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
    uint256 public constant TBV_PROTOCOL_ADMIN = 13947820515943210894534957987097739525834991097892969092245957524695885087336;
    uint256 public constant unresolved_a217fddf = 0;
    bytes public constant unresolved_ad3cb1cc = 0xBytes([53, 46, 48, 46, 48]);
    
    bytes32 store_v; // storage slot: 0x00
    uint8 store_t; // storage slot: 0x00
    uint8 store_u; // storage slot: 0x00
    bytes32 store_j; // storage slot: 0x97
    uint8 store_i; // storage slot: 0x97
    bytes32 store_s; // storage slot: 0x01 + (keccak256(keccak256(uint16(storage_map_p[address(arg0)].field_1.field_160.field_0 + 0x01), keccak256(address(arg0), 0xfd))) + (storage_map_p[address(arg0)][uint16(storage_map_p[address(arg0)].field_1.field_160.field_0 + 0x01)] << 0x01))
    uint256 store_r; // storage slot: 0x01 + (keccak256(keccak256(0x01, keccak256(address(arg1), 0xfd))) + (storage_map_p[address(arg1)][0x01] << 0x01))
    
    mapping(uint256 => mapping(address => bytes32)) storage_map_q; // storage slot: 0x65
    mapping(address => bytes32) storage_map_b; // storage slot: 0xfc
    mapping(address => mapping(uint16 => bytes)) storage_map_p; // storage slot: 0xfd
    mapping(address => mapping(bytes32 => mapping(address => bytes))) storage_map_e; // storage slot: 0xfe
    mapping(address => mapping(uint256 => bytes32)) storage_map_d; // storage slot: 0xff
    mapping(address => mapping(address => bytes32)) storage_map_h; // storage slot: 0x0100
    mapping(address => bytes32) storage_map_c; // storage slot: 0x0101
    mapping(address => mapping(address => mapping(uint16 => bytes32))) storage_map_f; // storage slot: 0x0102
    mapping(address => mapping(address => uint64)) storage_map_g; // storage slot: 0x0103
    mapping(address => mapping(address => uint16)) storage_map_m; // storage slot: 0x0104
    mapping(address => mapping(address => uint16)) public latestOperationEthKeyVersion; // storage slot: 0x0105
    mapping(address => mapping(address => mapping(uint16 => uint64))) storage_map_o; // storage slot: 0x0106
    mapping(address => mapping(address => uint64)) storage_map_n; // storage slot: 0x0107
    mapping(address => mapping(address => bytes)) storage_map_k; // storage slot: 0x0108
    mapping(uint256 => uint8) storage_map_a; // storage slot: var_a
    
    error ApplicationAlreadyRegistered();
    event AppVaultKeepersUpdated(address, uint16, (address,bytes32)[]);
    event ApplicationRegistered(address, string);
    event Event_2f878811();
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_bc7cd75a();
    event Event_f6391f5c();
    event Frozen(address);
    event OperationBtcKeyVersionAdded(address, address, uint16, bytes32, uint64);
    event PayoutScriptVersionAdded(address, address, uint16, bytes, uint64);
    event Unfrozen(address);
    event VaultKeeperBlocklistUpdated(address, address, bool);
    
    /// @custom:selector    0xb97316eb
    /// @custom:signature   activateApplication(address arg0) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function activateApplication(address arg0) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        uint256 var_a = var_a;
        require(storage_map_a[var_a].field_0, CustomError_f901270b());
        require(storage_map_b[arg0].field_1.field_0, CustomError_0405f772());
        require(0x03 <= storage_map_b[arg0].field_1.field_176, CustomError_291a94ee());
    }
    
    /// @custom:selector    0x7b1efb8e
    /// @custom:signature   appKeeperKeyEpochCurrent(address arg0) public view returns (uint64)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function appKeeperKeyEpochCurrent(address arg0) public view returns (uint64) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_c[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x07c94839
    /// @custom:signature   assertVaultKeeperCanRedeem(address arg0, bytes32 arg1, uint16 arg2, uint64 arg3) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint16", "bytes2", "int16"]
    /// @param              arg3 ["uint64", "bytes8", "int64"]
    function assertVaultKeeperCanRedeem(address arg0, bytes32 arg1, uint16 arg2, uint64 arg3) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(!(arg0 - arg0));
        require(!(arg2 - arg2));
        require(!(arg3 - arg3));
        require(storage_map_b[arg0].field_1.field_0, CustomError_0405f772());
        require(storage_map_d[arg0][arg1].field_0, CustomError_c2732b47());
        require(storage_map_e[arg0][arg2][storage_map_e[arg0][arg2].field_0.field_0], CustomError_c2732b47());
        if (0x01 <= 0x01 + storage_map_g[arg0][storage_map_g[arg0].field_0.field_0].field_0.field_0 && (0 == (arg3 >= storage_map_g[arg0][storage_map_g[arg0].field_0.field_0][uint16(0x01 + storage_map_g[arg0][storage_map_g[arg0].field_0.field_0].field_0.field_0 >> 0x01)].field_1.field_0) && (0x01 + storage_map_g[arg0][storage_map_g[arg0].field_0.field_0][uint16(0x01 + storage_map_g[arg0][storage_map_g[arg0].field_0.field_0].field_0.field_0 >> 0x01)].field_0.field_0 >> 0x01) + type(uint256).max <= 0x01 + storage_map_g[arg0][storage_map_g[arg0].field_0.field_0][uint16(0x01 + storage_map_g[arg0][storage_map_g[arg0].field_0.field_0].field_0.field_0 >> 0x01)].field_0.field_0 >> 0x01 && 0x01 > (0x01 + storage_map_g[arg0][storage_map_g[arg0].field_0.field_0][uint16(0x01 + storage_map_g[arg0][storage_map_g[arg0].field_0.field_0].field_0.field_0 >> 0x01)].field_0.field_0 >> 0x01) + type(uint256).max)) {
            require(!(storage_map_f[arg0][storage_map_f[arg0].field_0.field_0][0] - arg1), CustomError_c2732b47());
            require(!storage_map_h[arg0][storage_map_h[arg0].field_0.field_0].field_0, CustomError_84995d81());
        }
    }
    
    /// @custom:selector    0x62a5af3b
    /// @custom:signature   freeze() public payable
    function freeze() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        uint256 var_a = var_a;
        require(storage_map_a[var_a].field_0, CustomError_f901270b());
        if (0x03 > store_i) {
            require(store_i != 0x01, CustomError_f4f78ec8());
            if (0x03 > store_i) {
                require(store_i != 0x02, CustomError_cb29fe3f());
                store_j = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_j;
                emit Frozen(msg.sender);
            }
        }
    }
    
    /// @custom:selector    0xcc374178
    /// @custom:signature   getApplicationInfo(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getApplicationInfo(address arg0) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
    }
    
    /// @custom:selector    0x2519eba1
    /// @custom:signature   getApplicationStatus(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getApplicationStatus(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        if (0x03 > storage_map_b[arg0].field_1.field_176) {
            var_d = storage_map_b[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_1.field_176;
            return var_d;
        }
    }
    
    /// @custom:selector    0x9246053d
    /// @custom:signature   getCurrentOperationBtcKey(address arg0, address arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function getCurrentOperationBtcKey(address arg0, address arg1) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        if (!storage_map_g[arg0][arg1].field_0) {
            if (storage_map_k[arg0][arg1]) {
                return storage_map_k[arg0][arg1];
            } else {
                if (0x01 <= storage_map_b[arg0].field_1.field_160) {
                    if (storage_map_e[arg0][0x01][arg1]) {
                        return storage_map_e[arg0][0x01][arg1];
                    }
                } else {
                    return 0;
                }
            }
        } else {
            var_a = storage_map_f[arg0][arg1].field_0.field_0;
            var_c = storage_map_f[arg0][arg1][var_a];
            return var_c;
        }
    }
    
    /// @custom:selector    0x954fafec
    /// @custom:signature   getCurrentOperationEthKey(address arg0, address arg1) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function getCurrentOperationEthKey(address arg0, address arg1) public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        if (!latestOperationEthKeyVersion[arg0][arg1].field_0) {
            return arg1;
        } else {
            var_a = storage_map_m[arg0][arg1].field_0.field_0;
            var_c = storage_map_m[arg0][arg1][var_a].field_0.field_0;
            return var_c;
        }
    }
    
    /// @custom:selector    0x1f62430d
    /// @custom:signature   getCurrentPayoutScript(address arg0, address arg1) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function getCurrentPayoutScript(address arg0, address arg1) public payable returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        if (!storage_map_n[arg0][arg1].field_0) {
            if (storage_map_k[arg0][arg1] && !(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c)) {
                uint256 var_c = var_c + 0x20;
                if (!((storage_map_k[arg0][arg1] * (storage_map_k[arg0][arg1] * storage_map_k[arg0][arg1] % 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f) % 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f + (storage_map_k[arg0][arg1] * 0 % 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f + 0x07) % 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f) % 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f) && 0 <= 0x02 && (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f && (storage_map_k[arg0][arg1] && storage_map_k[arg0][arg1] >= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f))) {
                    require(0, CustomError_81fe4e06());
                    if (!(var_c + 0x40 > 0xffffffffffffffff | var_c + 0x40 < var_c)) {
                        uint256 var_c = var_c + 0x40;
                        if (!(var_c + (var_c + var_k - var_c + 0x40 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (var_c + var_k - var_c + 0x40 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                            uint256 var_c = var_c + (var_c + var_k - var_c + 0x40 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                            revert();
                        }
                    }
                }
            }
        } else {
            var_b = keccak256(arg1, keccak256(arg0, 0x0106));
            if (storage_map_o[arg0][arg1][storage_map_o[arg0][arg1].field_0.field_0] >> 0x01 < 0x20 != (storage_map_o[arg0][arg1][storage_map_o[arg0][arg1].field_0.field_0] & 0x01)) {
                if (0x01 == (storage_map_o[arg0][arg1][storage_map_o[arg0][arg1].field_0.field_0] & 0x01)) {
                    if (!(var_c + (var_c + 0x20 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (var_c + 0x20 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                        uint256 var_c = var_c + (var_c + 0x20 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        return abi.encodePacked(0x20, var_k);
                    }
                } else {
                    if (!(var_c + (0 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                        return abi.encodePacked(0x20, var_k);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x3daf66a1
    /// @custom:signature   getCurrentVaultKeepers(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getCurrentVaultKeepers(address arg0) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(storage_map_b[arg0].field_1.field_0, CustomError_0405f772());
        var_b = keccak256(arg0, 0xfd);
        if (storage_map_p[arg0][storage_map_p[arg0].field_1.field_160.field_0] <= 0xffffffffffffffff && (!(var_d + (0x20 + (storage_map_p[arg0][storage_map_p[arg0].field_1.field_160.field_0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0x20 + (storage_map_p[arg0][storage_map_p[arg0].field_1.field_160.field_0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d) && 0 >= storage_map_p[arg0][storage_map_p[arg0].field_1.field_160.field_0])) {
            return abi.encodePacked(0x20, var_h);
        }
    }
    
    /// @custom:selector    0xd9c849dc
    /// @custom:signature   getCurrentVaultKeepersVersion(address arg0) public view returns (uint16)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getCurrentVaultKeepersVersion(address arg0) public view returns (uint16) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(storage_map_b[arg0].field_1.field_0, CustomError_0405f772());
        var_c = storage_map_b[arg0].field_1.field_160;
        return var_c;
    }
    
    /// @custom:selector    0x10a6c81c
    /// @custom:signature   getOperationBtcKeyAtEpoch(address arg0, address arg1, uint64 arg2) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint64", "bytes8", "int64"]
    function getOperationBtcKeyAtEpoch(address arg0, address arg1, uint64 arg2) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        if (storage_map_k[arg0][arg1] && 0x01 <= 0x01 + storage_map_g[arg0][arg1].field_0.field_0) {
            uint16 var_a = uint16(0x01 + storage_map_g[arg0][arg1].field_0.field_0 >> 0x01);
            if (0 == (arg2 >= storage_map_g[arg0][arg1][uint16(0x01 + storage_map_g[arg0][arg1].field_0.field_0 >> 0x01)].field_1.field_0) && (0x01 + storage_map_g[arg0][arg1][uint16(0x01 + storage_map_g[arg0][arg1].field_0.field_0 >> 0x01)].field_0.field_0 >> 0x01) + type(uint256).max <= 0x01 + storage_map_g[arg0][arg1][uint16(0x01 + storage_map_g[arg0][arg1].field_0.field_0 >> 0x01)].field_0.field_0 >> 0x01 && 0x01 > (0x01 + storage_map_g[arg0][arg1][uint16(0x01 + storage_map_g[arg0][arg1].field_0.field_0 >> 0x01)].field_0.field_0 >> 0x01) + type(uint256).max) {
                if (!0) {
                    return storage_map_g[arg0][0x4e487b7100000000000000000000000000000000000000000000000000000000][uint16(0x01 + storage_map_g[arg0][0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0.field_0 >> 0x01)];
                } else {
                    return storage_map_f[arg0][0][0];
                }
            }
        }
    }
    
    /// @custom:selector    0x8e9c82dd
    /// @custom:signature   getOperationBtcKeyAtEpochOrGenesis(address arg0, address arg1, uint64 arg2, bytes32 arg3) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint64", "bytes8", "int64"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function getOperationBtcKeyAtEpochOrGenesis(address arg0, address arg1, uint64 arg2, bytes32 arg3) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        if (0x01 <= 0x01 + storage_map_g[arg0][arg1].field_0.field_0 && (0 == (arg2 >= storage_map_g[arg0][arg1][uint16(0x01 + storage_map_g[arg0][arg1].field_0.field_0 >> 0x01)].field_1.field_0) && (0x01 + storage_map_g[arg0][arg1][uint16(0x01 + storage_map_g[arg0][arg1].field_0.field_0 >> 0x01)].field_0.field_0 >> 0x01) + type(uint256).max <= 0x01 + storage_map_g[arg0][arg1][uint16(0x01 + storage_map_g[arg0][arg1].field_0.field_0 >> 0x01)].field_0.field_0 >> 0x01 && 0x01 > (0x01 + storage_map_g[arg0][arg1][uint16(0x01 + storage_map_g[arg0][arg1].field_0.field_0 >> 0x01)].field_0.field_0 >> 0x01) + type(uint256).max)) {
            if (!0) {
                return arg3;
            } else {
                return storage_map_f[arg0][arg1][0];
            }
        }
    }
    
    /// @custom:selector    0x4caae480
    /// @custom:signature   getOperationBtcKeyByVersion(address arg0, address arg1, uint16 arg2) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint16", "bytes2", "int16"]
    function getOperationBtcKeyByVersion(address arg0, address arg1, uint16 arg2) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        if (!arg2) {
            if (storage_map_k[arg0][arg1]) {
                return storage_map_k[arg0][arg1];
            } else {
                if (0x01 <= storage_map_b[arg0].field_1.field_160) {
                    if (storage_map_e[arg0][0x01][arg1]) {
                        return storage_map_e[arg0][0x01][arg1];
                    }
                } else {
                    return 0;
                }
            }
        } else {
            var_c = storage_map_f[arg0][arg1][arg2];
            return var_c;
        }
    }
    
    /// @custom:selector    0x438f5bcf
    /// @custom:signature   getOperationEthKeyAtEpoch(address arg0, address arg1, uint64 arg2) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint64", "bytes8", "int64"]
    function getOperationEthKeyAtEpoch(address arg0, address arg1, uint64 arg2) public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        if (0x01 <= 0x01 + latestOperationEthKeyVersion[arg0][arg1].field_0 && (0 == (latestOperationEthKeyVersion[arg0][arg1][uint16(0x01 + latestOperationEthKeyVersion[arg0][arg1].field_0 >> 0x01)].field_160 <= arg2) && (0x01 + latestOperationEthKeyVersion[arg0][arg1][uint16(0x01 + latestOperationEthKeyVersion[arg0][arg1].field_0 >> 0x01)].field_0 >> 0x01) + type(uint256).max <= 0x01 + latestOperationEthKeyVersion[arg0][arg1][uint16(0x01 + latestOperationEthKeyVersion[arg0][arg1].field_0 >> 0x01)].field_0 >> 0x01 && 0x01 > (0x01 + latestOperationEthKeyVersion[arg0][arg1][uint16(0x01 + latestOperationEthKeyVersion[arg0][arg1].field_0 >> 0x01)].field_0 >> 0x01) + type(uint256).max)) {
            if (!0) {
                return arg1;
            } else {
                return storage_map_m[arg0][arg1][0].field_0.field_0;
            }
        }
    }
    
    /// @custom:selector    0x8948647b
    /// @custom:signature   getOperationEthKeyByVersion(address arg0, address arg1, uint16 arg2) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint16", "bytes2", "int16"]
    function getOperationEthKeyByVersion(address arg0, address arg1, uint16 arg2) public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        if (!arg2) {
            return arg1;
        } else {
            var_a = storage_map_m[arg0][arg1][arg2].field_0.field_0;
            return var_a;
        }
    }
    
    /// @custom:selector    0xd471b285
    /// @custom:signature   getPayoutScriptAtEpoch(address arg0, address arg1, uint64 arg2) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint64", "bytes8", "int64"]
    function getPayoutScriptAtEpoch(address arg0, address arg1, uint64 arg2) public payable returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        if (0x01 <= 0x01 + storage_map_n[arg0][arg1].field_0.field_0 && (0x01 + storage_map_n[arg0][arg1][uint16(0x01 + storage_map_n[arg0][arg1].field_0.field_0 >> 0x01)].field_0.field_0 >> 0x01) + type(uint256).max <= 0x01 + storage_map_n[arg0][arg1][uint16(0x01 + storage_map_n[arg0][arg1].field_0.field_0 >> 0x01)].field_0.field_0 >> 0x01) {
            if (storage_map_k[arg0][arg1] && 0x01 <= 0x01 + storage_map_g[arg0][arg1].field_0.field_0) {
                uint16 var_a = uint16(0x01 + storage_map_g[arg0][arg1].field_0.field_0 >> 0x01);
                if (0 == (arg2 >= storage_map_g[arg0][arg1][uint16(0x01 + storage_map_g[arg0][arg1].field_0.field_0 >> 0x01)].field_1.field_0) && (0x01 + storage_map_g[arg0][arg1][uint16(0x01 + storage_map_g[arg0][arg1].field_0.field_0 >> 0x01)].field_0.field_0 >> 0x01) + type(uint256).max <= 0x01 + storage_map_g[arg0][arg1][uint16(0x01 + storage_map_g[arg0][arg1].field_0.field_0 >> 0x01)].field_0.field_0 >> 0x01 && (0x01 > (0x01 + storage_map_g[arg0][arg1][uint16(0x01 + storage_map_g[arg0][arg1].field_0.field_0 >> 0x01)].field_0.field_0 >> 0x01) + type(uint256).max && !(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d))) {
                    uint256 var_d = var_d + 0x20;
                    if (!((storage_map_f[arg0][arg1][0] * (storage_map_f[arg0][arg1][0] * storage_map_f[arg0][arg1][0] % 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f) % 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f + (storage_map_f[arg0][arg1][0] * 0 % 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f + 0x07) % 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f) % 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f) && 0 <= 0x02 && (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f && (storage_map_f[arg0][arg1][0] && storage_map_f[arg0][arg1][0] >= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f))) {
                        require(0, CustomError_81fe4e06());
                        if (!(var_d + 0x40 > 0xffffffffffffffff | var_d + 0x40 < var_d)) {
                            uint256 var_d = var_d + 0x40;
                            if (!(var_d + (var_d + var_k - var_d + 0x40 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + var_k - var_d + 0x40 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                                uint256 var_d = var_d + (var_d + var_k - var_d + 0x40 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                revert();
                            }
                        }
                    }
                }
            }
            var_b = keccak256(arg1, keccak256(arg0, 0x0106));
            if (storage_map_o[arg0][arg1][0] >> 0x01 < 0x20 != (storage_map_o[arg0][arg1][0] & 0x01)) {
                if (0x01 == (storage_map_o[arg0][arg1][0] & 0x01)) {
                    if (!(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                        uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        return abi.encodePacked(0x20, var_k);
                    }
                } else {
                    if (!(var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                        return abi.encodePacked(0x20, var_k);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x52ca97eb
    /// @custom:signature   getPayoutScriptByVersion(address arg0, address arg1, uint16 arg2) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint16", "bytes2", "int16"]
    function getPayoutScriptByVersion(address arg0, address arg1, uint16 arg2) public payable returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        if (!arg2) {
            if (storage_map_k[arg0][arg1] && !(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c)) {
                uint256 var_c = var_c + 0x20;
                if (!((storage_map_k[arg0][arg1] * (storage_map_k[arg0][arg1] * storage_map_k[arg0][arg1] % 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f) % 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f + (storage_map_k[arg0][arg1] * 0 % 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f + 0x07) % 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f) % 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f) && 0 <= 0x02 && (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f && (storage_map_k[arg0][arg1] && storage_map_k[arg0][arg1] >= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f))) {
                    require(0, CustomError_81fe4e06());
                    if (!(var_c + 0x40 > 0xffffffffffffffff | var_c + 0x40 < var_c)) {
                        uint256 var_c = var_c + 0x40;
                        if (!(var_c + (var_c + var_k - var_c + 0x40 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (var_c + var_k - var_c + 0x40 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                            uint256 var_c = var_c + (var_c + var_k - var_c + 0x40 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                            revert();
                        }
                    }
                }
            }
        } else {
            var_b = keccak256(arg1, keccak256(arg0, 0x0106));
            if (storage_map_o[arg0][arg1][arg2] >> 0x01 < 0x20 != (storage_map_o[arg0][arg1][arg2] & 0x01)) {
                if (0x01 == (storage_map_o[arg0][arg1][arg2] & 0x01)) {
                    if (!(var_c + (var_c + 0x20 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (var_c + 0x20 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                        uint256 var_c = var_c + (var_c + 0x20 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        return abi.encodePacked(0x20, var_k);
                    }
                } else {
                    if (!(var_c + (0 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                        return abi.encodePacked(0x20, var_k);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xfe543a00
    /// @custom:signature   getVaultKeeperBTCKey(address arg0, address arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function getVaultKeeperBTCKey(address arg0, address arg1) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(storage_map_b[arg0].field_1.field_0, CustomError_0405f772());
        require(storage_map_e[arg0][storage_map_e[arg0].field_1.field_160.field_0][arg1], CustomError_c2732b47());
        var_c = storage_map_e[arg0][storage_map_e[arg0].field_1.field_160.field_0][0xc2732b4700000000000000000000000000000000000000000000000000000000];
        return var_c;
    }
    
    /// @custom:selector    0x695d6343
    /// @custom:signature   getVaultKeeperBTCKeyInVersion(address arg0, address arg1, uint16 arg2) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint16", "bytes2", "int16"]
    function getVaultKeeperBTCKeyInVersion(address arg0, address arg1, uint16 arg2) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        require(storage_map_b[arg0].field_1.field_0, CustomError_0405f772());
        require(storage_map_e[arg0][arg2][arg1], CustomError_c2732b47());
        var_c = storage_map_e[arg0][arg2][0xc2732b4700000000000000000000000000000000000000000000000000000000];
        return var_c;
    }
    
    /// @custom:selector    0x440f6544
    /// @custom:signature   getVaultKeeperEthAddressByBtcKey(address arg0, bytes32 arg1) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function getVaultKeeperEthAddressByBtcKey(address arg0, bytes32 arg1) public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(storage_map_b[arg0].field_1.field_0, CustomError_0405f772());
        var_c = storage_map_d[arg0][arg1].field_0;
        return var_c;
    }
    
    /// @custom:selector    0xe04a3c59
    /// @custom:signature   getVaultKeepersByVersion(address arg0, uint16 arg1) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint16", "bytes2", "int16"]
    function getVaultKeepersByVersion(address arg0, uint16 arg1) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(storage_map_b[arg0].field_1.field_0, CustomError_0405f772());
        var_b = keccak256(arg0, 0xfd);
        if (storage_map_p[arg0][arg1] <= 0xffffffffffffffff && (!(var_d + (0x20 + (storage_map_p[arg0][arg1] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0x20 + (storage_map_p[arg0][arg1] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d) && 0 >= storage_map_p[arg0][arg1])) {
            return abi.encodePacked(0x20, var_h);
        }
    }
    
    /// @custom:selector    0x168aee47
    /// @custom:signature   isBlocklistedVaultKeeper(address arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function isBlocklistedVaultKeeper(address arg0, address arg1) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(storage_map_b[arg0].field_1.field_0, CustomError_0405f772());
        var_c = storage_map_h[arg0][arg1].field_0;
        return var_c;
    }
    
    /// @custom:selector    0xa820f7b6
    /// @custom:signature   isVaultKeeper(address arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function isVaultKeeper(address arg0, address arg1) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(storage_map_b[arg0].field_1.field_0, CustomError_0405f772());
        var_c = storage_map_e[arg0][storage_map_e[arg0].field_1.field_160.field_0][arg1];
        return var_c;
    }
    
    /// @custom:selector    0x17513a76
    /// @custom:signature   isVaultKeeperByBtcKeyInVersion(address arg0, bytes32 arg1, uint16 arg2) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint16", "bytes2", "int16"]
    function isVaultKeeperByBtcKeyInVersion(address arg0, bytes32 arg1, uint16 arg2) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg2 - arg2));
        require(storage_map_b[arg0].field_1.field_0, CustomError_0405f772());
        var_b = keccak256(arg0, 0xfd);
        if (storage_map_p[arg0][arg2] <= 0xffffffffffffffff && (!(var_d + (0x20 + (storage_map_p[arg0][arg2] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0x20 + (storage_map_p[arg0][arg2] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d) && 0 >= storage_map_p[arg0][arg2])) {
            if (0 < var_f) {
                if (0 < var_f) {
                    return true;
                }
            } else {
                return false;
            }
        }
    }
    
    /// @custom:selector    0xf2b1e1dd
    /// @custom:signature   isVaultKeeperInVersion(address arg0, address arg1, uint16 arg2) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint16", "bytes2", "int16"]
    function isVaultKeeperInVersion(address arg0, address arg1, uint16 arg2) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        require(storage_map_b[arg0].field_1.field_0, CustomError_0405f772());
        var_c = storage_map_e[arg0][arg2][arg1];
        return var_c;
    }
    
    /// @custom:selector    0x1c303ec1
    /// @custom:signature   latestOperationBtcKeyVersion(address arg0, address arg1) public view returns (uint16)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function latestOperationBtcKeyVersion(address arg0, address arg1) public view returns (uint16) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        var_c = storage_map_g[arg0][arg1].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x365e4827
    /// @custom:signature   latestPayoutScriptVersion(address arg0, address arg1) public view returns (uint16)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function latestPayoutScriptVersion(address arg0, address arg1) public view returns (uint16) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        var_c = storage_map_n[arg0][arg1].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x2c686ca0
    /// @custom:signature   pauseApplication(address arg0) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function pauseApplication(address arg0) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        uint256 var_a = var_a;
        require(storage_map_a[var_a].field_0, CustomError_f901270b());
        require(storage_map_b[arg0].field_1.field_0, CustomError_0405f772());
        require(0x03 <= storage_map_b[arg0].field_1.field_176, CustomError_291a94ee());
    }
    
    /// @custom:selector    0xd7118351
    /// @custom:signature   pauseState() public view returns (bool)
    function pauseState() public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (0x03 > store_i) {
            return store_i;
        }
    }
    
    /// @custom:selector    0x6a28f000
    /// @custom:signature   unfreeze() public payable
    function unfreeze() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        uint256 var_a = var_a;
        require(storage_map_a[var_a].field_0, CustomError_f901270b());
        if (0x03 > store_i) {
            require(store_i != 0x02, CustomError_1429cb83());
            if (0x03 > store_i) {
                require(!(store_i - 0x01), CustomError_7773dfe4());
                store_j = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_j;
                emit Unfrozen(msg.sender);
            }
        }
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)));
        if ((arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) != 0x7965db0b00000000000000000000000000000000000000000000000000000000) {
            return 0x01ffc9a700000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        } else {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x7965db0b00000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x248a9ca3
    /// @custom:signature   Unresolved_248a9ca3(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_248a9ca3(uint256 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_q[arg0].field_1;
        return var_c;
    }
    
    /// @custom:selector    0x2f2ff15d
    /// @custom:signature   Unresolved_2f2ff15d(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f2ff15d(uint256 arg0, address arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        if (!storage_map_q[storage_map_q[arg0].field_1][msg.sender].field_0) {
            if (0x2a <= 0xffffffffffffffff && (!(var_d + 0x60 > 0xffffffffffffffff | var_d + 0x60 < var_d) && (0x2a <= 0xffffffffffffffff && (var_g && 0x01 < var_g)))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        } else {
            if (!storage_map_q[arg0][arg1].field_0) {
                storage_map_q[arg0][arg1] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_q[arg0][arg1];
                emit Event_2f878811(arg0, arg1, msg.sender);
            }
        }
    }
    
    /// @custom:selector    0x36568abe
    /// @custom:signature   Unresolved_36568abe(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_36568abe(uint256 arg0, address arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        require(!(arg1 - msg.sender), "AccessControl: can only renounce roles for self");
        if (storage_map_q[arg0][arg1].field_0) {
            storage_map_q[arg0][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_q[arg0][arg1];
            emit Event_f6391f5c(arg0, arg1, msg.sender);
        }
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public payable
    function Unresolved_3f4ba83a() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        uint256 var_a = var_a;
        require(storage_map_a[var_a].field_0, CustomError_f901270b());
        if (0x03 > store_i) {
            require(store_i != 0x01, CustomError_30ffa250());
            if (0x03 > store_i) {
                require(!(store_i - 0x02), CustomError_80d67dea());
                store_j = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_j;
                emit Event_5db9ee0a(msg.sender);
            }
        }
    }
    
    /// @custom:selector    0x4489cdd2
    /// @custom:signature   Unresolved_4489cdd2(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4489cdd2(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(storage_map_e[arg0][storage_map_e[arg0].field_1.field_160.field_0][msg.sender], CustomError_c2732b47());
        require(!storage_map_h[arg0][msg.sender].field_0, CustomError_84995d81());
        require(msg.data[0x04 + arg1], CustomError_318862fd());
        require(msg.data[0x04 + arg1] <= 0x80, CustomError_06a3210f());
        require(storage_map_n[arg0][msg.sender].field_0 != 0xffff, CustomError_4e8ebdb8());
        if (storage_map_n[arg0][msg.sender].field_0.field_0 + 0x01 <= 0xffff && storage_map_c[arg0].field_0.field_0 != 0xffffffffffffffff) {
            storage_map_c[0x4e487b7100000000000000000000000000000000000000000000000000000000] = uint64(0x01 + storage_map_c[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0.field_0) | 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 & storage_map_c[0x4e487b7100000000000000000000000000000000000000000000000000000000];
            storage_map_n[arg0][msg.sender] = uint16(storage_map_n[arg0][msg.sender].field_0.field_0 + 0x01) | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000 & storage_map_n[arg0][msg.sender];
            if (!(var_d + 0x40 > 0xffffffffffffffff | var_d + 0x40 < var_d)) {
                uint256 var_d = var_d + 0x40;
                if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_d + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                    uint256 var_d = var_d + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_e) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    uint256 var_f = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + var_m];
                    var_b = keccak256(msg.sender, keccak256(arg0, 0x0106));
                    if (var_k <= 0xffffffffffffffff && storage_map_o[arg0][msg.sender][uint16(storage_map_o[arg0][msg.sender].field_0.field_0 + 0x01)] >> 0x01 < 0x20 != (storage_map_o[arg0][msg.sender][uint16(storage_map_o[arg0][msg.sender].field_0.field_0 + 0x01)] & 0x01)) {
                        if (0x01 == (var_k > 0x1f)) {
                            if ((var_k & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_k) {
                                storage_map_o[arg0][msg.sender][uint16(storage_map_o[arg0][msg.sender].field_0.field_0 + 0x01)][0] = ~(type(uint256).max >> (var_k << 0x03 & 0xf8)) & var_l;
                            }
                            storage_map_o[arg0][msg.sender][uint16(storage_map_o[arg0][msg.sender].field_0.field_0 + 0x01)] = (var_k << 0x01) + 0x01;
                            storage_map_o[arg0][msg.sender][uint16(storage_map_o[arg0][msg.sender].field_0.field_0 + 0x01)].field_1 = storage_map_o[arg0][msg.sender][uint16(storage_map_o[arg0][msg.sender].field_0.field_0 + 0x01)].field_1 & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 | uint64(var_f);
                            uint256 var_m = msg.data[0x04 + arg1];
                            emit PayoutScriptVersionAdded(arg0, msg.sender, uint16(storage_map_o[arg0][msg.sender][uint16(storage_map_o[arg0][msg.sender].field_0.field_0 + 0x01)].field_0.field_0 + 0x01), 0x40, uint64(0x01 + storage_map_o[arg0][msg.sender][uint16(storage_map_o[arg0][msg.sender].field_0.field_0 + 0x01)].field_0.field_0), var_m);
                        } else {
                            if (var_k) {
                                storage_map_o[arg0][msg.sender][uint16(storage_map_o[arg0][msg.sender].field_0.field_0 + 0x01)] = ~(type(uint256).max >> (var_k << 0x03)) & var_l | var_k << 0x01;
                                storage_map_o[arg0][msg.sender][uint16(storage_map_o[arg0][msg.sender].field_0.field_0 + 0x01)].field_1 = storage_map_o[arg0][msg.sender][uint16(storage_map_o[arg0][msg.sender].field_0.field_0 + 0x01)].field_1 & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 | uint64(var_f);
                                uint256 var_m = msg.data[0x04 + arg1];
                                emit PayoutScriptVersionAdded(arg0, msg.sender, uint16(storage_map_o[arg0][msg.sender][uint16(storage_map_o[arg0][msg.sender].field_0.field_0 + 0x01)].field_0.field_0 + 0x01), 0x40, uint64(0x01 + storage_map_o[arg0][msg.sender][uint16(storage_map_o[arg0][msg.sender].field_0.field_0 + 0x01)].field_0.field_0), var_m);
                            } else {
                                storage_map_o[arg0][msg.sender][uint16(storage_map_o[arg0][msg.sender].field_0.field_0 + 0x01)] = ~(type(uint256).max >> (var_k << 0x03)) & 0 | var_k << 0x01;
                                storage_map_o[arg0][msg.sender][uint16(storage_map_o[arg0][msg.sender].field_0.field_0 + 0x01)].field_1 = storage_map_o[arg0][msg.sender][uint16(storage_map_o[arg0][msg.sender].field_0.field_0 + 0x01)].field_1 & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 | uint64(var_f);
                                uint256 var_m = msg.data[0x04 + arg1];
                                uint64 var_p = uint64(0x01 + storage_map_o[arg0][msg.sender][uint16(storage_map_o[arg0][msg.sender].field_0.field_0 + 0x01)].field_0.field_0);
                                emit PayoutScriptVersionAdded(arg0, msg.sender, uint16(storage_map_o[arg0][msg.sender][uint16(storage_map_o[arg0][msg.sender].field_0.field_0 + 0x01)].field_0.field_0 + 0x01), 0x40, var_p, var_m);
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x4f1ef286
    /// @custom:signature   Unresolved_4f1ef286(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f1ef286(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_d) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_d = msg.data[0x04 + arg1];
            require(0xf2a0f54c722a22bdeff005d83d2ef27b77d9db77 == address(this), CustomError_e07c8dba());
            require(0xf2a0f54c722a22bdeff005d83d2ef27b77d9db77 != address(this), CustomError_e07c8dba());
            uint256 var_a = var_a;
            require(storage_map_a[var_a].field_0, CustomError_f901270b());
            (bool success, bytes memory ret0) = address(0x41).proxiableUUID(); // staticcall
            if (success) {
                if (!(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c)) {
                    uint256 var_c = var_c + 0x20;
                    require(var_c + 0x20 - var_c < 0x20, CustomError_4c9c8ce3());
                }
            } else {
                require(success, CustomError_4c9c8ce3());
                uint256 var_a = var_a;
                require(!(0 - var_a), CustomError_aa1d49a4());
                require(arg0.code.length, CustomError_4c9c8ce3());
                storage_map_a = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_a;
                emit Event_bc7cd75a(arg0);
                if (var_h) {
                    (bool success, bytes memory ret0) = address(arg0).Unresolved_(memory[var_c + 0x20:var_c + 0x20 + var_h]); // delegatecall
                    if (!success && !success) {
                        require(!success, CustomError_9996b315());
                        require(ret0.length, CustomError_d6bda275());
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public payable
    function Unresolved_8456cb59() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        uint256 var_a = var_a;
        require(storage_map_a[var_a].field_0, CustomError_f901270b());
        if (0x03 > store_i) {
            require(store_i != 0x02, CustomError_cb29fe3f());
            store_j = 0x02 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_j;
            emit Event_62e78cea(msg.sender);
        }
    }
    
    /// @custom:selector    0x91d14854
    /// @custom:signature   Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        var_c = storage_map_q[arg0][arg1].field_0;
        return var_c;
    }
    
    /// @custom:selector    0xa1943055
    /// @custom:signature   Unresolved_a1943055(uint256 arg0, address arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_a1943055(uint256 arg0, address arg1, uint256 arg2, uint256 arg3) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        require(arg0 + 0x23 < msg.data.length);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_d) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_d = msg.data[0x04 + arg0];
            require(arg0 + 0x24 + msg.data[0x04 + arg0] <= msg.data.length);
            uint256 var_e = msg.data[arg0 + 0x24:arg0 + 0x24 + var_d];
            require(!(arg1 - arg1));
            require(arg2 <= 0xffffffffffffffff);
            if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_c + (0x20 + (msg.data[0x04 + arg2] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (msg.data[0x04 + arg2] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                uint256 var_c = var_c + (0x20 + (msg.data[0x04 + arg2] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                if (0x04 + arg2 + 0x20 < 0x04 + arg2 + (msg.data[0x04 + arg2] << 0x05) + 0x20) {
                    require(msg.data[0x04 + arg2 + 0x20] <= 0xffffffffffffffff);
                    require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 + (msg.data.length - (0x04 + arg2 + msg.data[0x04 + arg2 + 0x20])) >= 0xa0);
                    if (!(var_c + 0xa0 > 0xffffffffffffffff | var_c + 0xa0 < var_c)) {
                        uint256 var_c = var_c + 0xa0;
                        require(!(msg.data[0x04 + arg2 + msg.data[0x04 + arg2 + 0x20] + 0x20] - address(msg.data[0x04 + arg2 + msg.data[0x04 + arg2 + 0x20] + 0x20])));
                        uint256 var_h = msg.data[0x04 + arg2 + msg.data[0x04 + arg2 + 0x20] + 0x40];
                        require(msg.data[0x04 + arg2 + msg.data[0x04 + arg2 + 0x20] + 0x60] <= 0xffffffffffffffff);
                    }
                } else {
                    uint256 var_a = var_a;
                    require(storage_map_a[var_a].field_0, CustomError_f901270b());
                    require(arg1, CustomError_d92e233d());
                    require(!storage_map_b[arg1].field_1.field_0, CustomError_ff849305());
                    if (!(var_c + 0x80 > 0xffffffffffffffff | var_c + 0x80 < var_c)) {
                        uint256 var_c = var_c + 0x80;
                        if (var_m <= 0xffffffffffffffff && (storage_map_b[arg1] >> 0x01 < 0x20 != (storage_map_b[arg1] & 0x01) && 0x01 == (var_m > 0x1f))) {
                            storage_map_b[arg1][0] = ~(type(uint256).max >> (var_m << 0x03 & 0xf8)) & var_n;
                            storage_map_b[arg1] = (var_m << 0x01) + 0x01;
                            storage_map_b[arg1].field_1 = 0xffff0000000000000000000000000000000000000000 & uint16(var_o) << 0xa0 | (address(var_e) | storage_map_b[arg1].field_1 & 0xffffffffffffffffffff00000000000000000000000000000000000000000000);
                            if (0x03 > var_p && 0x03 > var_p) {
                                storage_map_b[arg1].field_1 = 0xff00000000000000000000000000000000000000000000 & var_p << 0xb0 | 0xffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffffffff & storage_map_b[arg1].field_1;
                                require(!storage_map_p[arg1][0x01], CustomError_13db702b());
                                require(var_l, CustomError_ed42a4f4());
                                if (0 < var_l) {
                                    if (0 < var_l && (0 < var_l && 0 < var_l)) {
                                        require(address(var_q), CustomError_d92e233d());
                                        if (var_r) {
                                            if (var_r >= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f) {
                                                require(0, CustomError_6c3f2bf6());
                                                require(var_t, CustomError_318862fd());
                                                require(var_t <= 0x80, CustomError_06a3210f());
                                                require(!storage_map_e[arg1][0x01][address(var_q)], CustomError_fbae8805());
                                                if (0 < 0) {
                                                    require(0 >= var_l, CustomError_fbae8805());
                                                } else {
                                                    require(storage_map_d[arg1][var_r].field_0 == address(var_q), CustomError_80ff0489());
                                                    if (!(var_c + 0x40 > 0xffffffffffffffff | var_c + 0x40 < var_c) && storage_map_p[arg1][0x01] < 0x010000000000000000) {
                                                        storage_map_p[arg1][0x01] += 0x01;
                                                        if (storage_map_p[arg1][0x01] < storage_map_p[arg1][0x01] + 0x01) {
                                                            storage_map_p[arg1][0x01][storage_map_p[arg1][0x01] << 0x01] = address(var_l) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_p[arg1][0x01][storage_map_p[arg1][0x01] << 0x01];
                                                            store_r = var_e;
                                                            storage_map_e[arg1][0x01][address(var_q)] = var_r;
                                                            require(!storage_map_k[arg1][address(var_q)], CustomError_6c3f2bf6());
                                                            storage_map_k[arg1][address(var_q)] = var_r;
                                                            storage_map_d[arg1][var_r] = address(var_q) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_d[arg1][var_r];
                                                        }
                                                    }
                                                }
                                            } else {
                                                if ((var_r * (var_r * var_r % 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f) % 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f + 0x07) % 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f >= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f) {
                                                    revert CustomError_d383fafa();
                                                } else {
                                                    revert CustomError_6c3f2bf6();
                                                }
                                            }
                                        }
                                    }
                                } else {
                                    emit ApplicationRegistered(arg1, 0x20, var_l);
                                    var_i = keccak256(arg1, 0xfd);
                                    var_x = storage_map_p[arg1][0x01];
                                    emit AppVaultKeepersUpdated(arg1, 0x01, 0x40, var_x);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xb3600332
    /// @custom:signature   Unresolved_b3600332(address arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_b3600332(address arg0, address arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        uint256 var_a = var_a;
        require(storage_map_a[var_a].field_0, CustomError_f901270b());
        require(storage_map_b[arg0].field_1.field_0, CustomError_0405f772());
        require(arg1, CustomError_d92e233d());
        if (storage_map_e[arg0][0x01][arg1]) {
            require(storage_map_e[arg0][0x01][arg1], CustomError_c2732b47());
            storage_map_h[arg0][arg1] = uint8(arg2) | storage_map_h[arg0][arg1] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
            emit VaultKeeperBlocklistUpdated(arg0, arg1, arg2);
        }
    }
    
    /// @custom:selector    0xb6b39179
    /// @custom:signature   Unresolved_b6b39179(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_b6b39179(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_c + (0x20 + (msg.data[0x04 + arg1] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (msg.data[0x04 + arg1] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (var_d << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            if (0x04 + arg1 + 0x20 < 0x04 + arg1 + (msg.data[0x04 + arg1] << 0x05) + 0x20) {
                require(msg.data[0x04 + arg1 + 0x20] <= 0xffffffffffffffff);
                require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 + (msg.data.length - (0x04 + arg1 + msg.data[0x04 + arg1 + 0x20])) >= 0xa0);
                if (!(var_c + 0xa0 > 0xffffffffffffffff | var_c + 0xa0 < var_c)) {
                    uint256 var_c = var_c + 0xa0;
                    require(!(msg.data[0x04 + arg1 + msg.data[0x04 + arg1 + 0x20] + 0x20] - address(msg.data[0x04 + arg1 + msg.data[0x04 + arg1 + 0x20] + 0x20])));
                    require(msg.data[0x04 + arg1 + msg.data[0x04 + arg1 + 0x20] + 0x60] <= 0xffffffffffffffff);
                }
            } else {
                uint256 var_a = var_a;
                require(storage_map_a[var_a].field_0, CustomError_f901270b());
                require(storage_map_b[arg0].field_1.field_0, CustomError_0405f772());
                if (storage_map_b[arg0].field_1.field_160.field_0 + 0x01 <= 0xffff) {
                    require(!storage_map_p[arg0][uint16(storage_map_p[arg0].field_1.field_160.field_0 + 0x01)], CustomError_13db702b());
                    require(var_h, CustomError_ed42a4f4());
                    if (0 < var_h) {
                        if (0 < var_h && (0 < var_h && 0 < var_h)) {
                            require(address(var_j), CustomError_d92e233d());
                            if (!var_k) {
                                require(0, CustomError_6c3f2bf6());
                                require(var_m, CustomError_318862fd());
                                require(var_m <= 0x80, CustomError_06a3210f());
                                require(!storage_map_e[arg0][uint16(storage_map_e[arg0].field_1.field_160.field_0 + 0x01)][address(var_j)], CustomError_fbae8805());
                                if (0 < 0) {
                                    require(0 >= var_h, CustomError_fbae8805());
                                } else {
                                    require(storage_map_d[arg0][var_k].field_0, CustomError_80ff0489());
                                    require(storage_map_d[arg0][var_k].field_0 == address(var_j), CustomError_80ff0489());
                                    var_g = keccak256(arg0, 0xfd);
                                    if (!(var_c + 0x40 > 0xffffffffffffffff | var_c + 0x40 < var_c) && storage_map_p[arg0][uint16(storage_map_p[arg0].field_1.field_160.field_0 + 0x01)] < 0x010000000000000000) {
                                        storage_map_p[arg0][0x4e487b7100000000000000000000000000000000000000000000000000000000] += 0x01;
                                        if (storage_map_p[arg0][uint16(storage_map_p[arg0].field_1.field_160.field_0 + 0x01)] < storage_map_p[arg0][uint16(storage_map_p[arg0].field_1.field_160.field_0 + 0x01)] + 0x01) {
                                            var_a = keccak256(uint16(storage_map_p[arg0].field_1.field_160.field_0 + 0x01), var_g);
                                            storage_map_p[arg0][var_a][storage_map_p[arg0][var_a] << 0x01] = address(var_h) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_p[arg0][var_a][storage_map_p[arg0][var_a] << 0x01];
                                            store_s = var_i;
                                            storage_map_e[arg0][uint16(storage_map_e[arg0].field_1.field_160.field_0 + 0x01)][address(var_j)] = var_k;
                                            require(!storage_map_k[arg0][address(var_j)], CustomError_6c3f2bf6());
                                            storage_map_k[arg0][address(var_j)] = var_k;
                                            storage_map_d[arg0][var_k] = address(var_j) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_d[arg0][var_k];
                                        }
                                    }
                                }
                            } else {
                                if ((var_k * (var_k * var_k % 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f) % 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f + 0x07) % 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f >= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f) {
                                    revert CustomError_d383fafa();
                                } else {
                                    revert CustomError_6c3f2bf6();
                                }
                            }
                        }
                    } else {
                        storage_map_b[arg0].field_1 = 0xffff0000000000000000000000000000000000000000 & storage_map_b[arg0].field_1.field_160.field_0 + 0x01 << 0xa0 | 0xffffffffffffffffffff0000ffffffffffffffffffffffffffffffffffffffff & storage_map_b[arg0].field_1;
                        uint16 var_a = uint16(storage_map_p[arg0].field_1.field_160.field_0 + 0x01);
                        var_g = keccak256(arg0, 0xfd);
                        emit AppVaultKeepersUpdated(arg0, uint16(storage_map_p[arg0][uint16(storage_map_p[arg0].field_1.field_160.field_0 + 0x01)].field_1.field_160.field_0 + 0x01), 0x40, storage_map_p[arg0][uint16(storage_map_p[arg0].field_1.field_160.field_0 + 0x01)]);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xc4d66de8
    /// @custom:signature   Unresolved_c4d66de8(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c4d66de8(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(store_t, "Initializable: contract is already initialized");
        require(store_u == 0x01, "Initializable: contract is already initialized");
        store_v = 0x01 | store_v & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        if (!arg0) {
            revert CustomError_d92e233d();
        } else {
            revert("Initializable: contract is not initializing");
        }
    }
    
    /// @custom:selector    0xd547741f
    /// @custom:signature   Unresolved_d547741f(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d547741f(uint256 arg0, address arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        if (!storage_map_q[storage_map_q[arg0].field_1][msg.sender].field_0) {
            if (0x2a <= 0xffffffffffffffff && (!(var_d + 0x60 > 0xffffffffffffffff | var_d + 0x60 < var_d) && (0x2a <= 0xffffffffffffffff && (var_g && 0x01 < var_g)))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        } else {
            if (storage_map_q[arg0][arg1].field_0) {
                storage_map_q[arg0][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_q[arg0][arg1];
                emit Event_f6391f5c(arg0, arg1, msg.sender);
            }
        }
    }
    
    /// @custom:selector    0xdfb8fc84
    /// @custom:signature   Unresolved_dfb8fc84(address arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_dfb8fc84(address arg0, uint256 arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(storage_map_e[arg0][storage_map_e[arg0].field_1.field_160.field_0][msg.sender], CustomError_c2732b47());
        require(!storage_map_h[arg0][msg.sender].field_0, CustomError_84995d81());
        if (arg1) {
            if (arg1 >= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f) {
                require(0, CustomError_6c3f2bf6());
                require(msg.sender == storage_map_d[arg0][arg1].field_0, CustomError_80ff0489());
                if (!(var_f + 0x60 > 0xffffffffffffffff | var_f + 0x60 < var_f)) {
                    uint256 var_f = var_f + 0x60;
                    (bool success, bytes memory ret0) = address(0x21b836a3a2f180acef42310105ac0e2a1f4d82f6).Unresolved_5006f007(0xa0); // delegatecall
                    require(success);
                    if (!success) {
                        require(0, CustomError_6cc363a5());
                        require(storage_map_g[arg0][msg.sender].field_0 != 0xffff, CustomError_4e8ebdb8());
                        if (storage_map_g[arg0][msg.sender].field_0.field_0 + 0x01 <= 0xffff && storage_map_c[arg0].field_0.field_0 != 0xffffffffffffffff) {
                            storage_map_c[arg0] = uint64(0x01 + storage_map_c[arg0].field_0.field_0) | 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 & storage_map_c[arg0];
                            storage_map_g[arg0][msg.sender] = uint16(storage_map_g[arg0][msg.sender].field_0.field_0 + 0x01) | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000 & storage_map_g[arg0][msg.sender];
                            if (!(var_f + 0x40 > 0xffffffffffffffff | var_f + 0x40 < var_f)) {
                                uint16 var_a = uint16(storage_map_f[arg0][msg.sender].field_0.field_0 + 0x01);
                                storage_map_f[arg0][var_a][uint16(storage_map_f[arg0][var_a].field_0.field_0 + 0x01)] = var_q;
                                storage_map_f[arg0][var_a][uint16(storage_map_f[arg0][var_a].field_0.field_0 + 0x01)].field_1 = storage_map_f[arg0][var_a][uint16(storage_map_f[arg0][var_a].field_0.field_0 + 0x01)].field_1 & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 | uint64(var_t);
                                storage_map_d[arg0][arg1] = storage_map_d[arg0][arg1] & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg1;
                                emit OperationBtcKeyVersionAdded(arg0, msg.sender, uint16(storage_map_d[arg0][arg1].field_0.field_0 + 0x01), arg1, uint64(0x01 + storage_map_d[arg0][arg1].field_0.field_0));
                            }
                        }
                    }
                }
            } else {
                if ((arg1 * (arg1 * arg1 % 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f) % 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f + 0x07) % 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f >= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f) {
                    revert CustomError_d383fafa();
                } else {
                    revert CustomError_6c3f2bf6();
                }
            }
        }
    }
    
    /// @custom:selector    0xf30a764c
    /// @custom:signature   Unresolved_f30a764c(address arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_f30a764c(address arg0, address arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(storage_map_e[arg0][storage_map_e[arg0].field_1.field_160.field_0][msg.sender], CustomError_c2732b47());
        require(!storage_map_h[arg0][msg.sender].field_0, CustomError_84995d81());
        require(arg1, CustomError_d92e233d());
        if (storage_map_c[arg0].field_0.field_0 != 0xffffffffffffffff) {
            storage_map_c[0x4e487b7100000000000000000000000000000000000000000000000000000000] = uint64(0x01 + storage_map_c[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0.field_0) | 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 & storage_map_c[0x4e487b7100000000000000000000000000000000000000000000000000000000];
            if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_d + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                uint256 var_e = msg.data[0x04 + arg2];
            }
        }
    }
}