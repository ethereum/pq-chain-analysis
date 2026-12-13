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
    uint256 public constant approvalRequired = 0;
    uint256 public constant decimalConversionRate = 1000000000000;
    uint256 public constant endpoint = 149950853274462145569822531066857990848566424204;
    address public constant oApp = 0xAddress(0x0000000000000000000000000000000000000000);
    bytes public constant oAppVersion = 00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002;
    bytes public constant oftVersion = 02e49c2c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001;
    uint256 public constant SEND = 1;
    uint256 public constant SEND_AND_CALL = 2;
    uint256 public constant sharedDecimals = 6;
    uint256 public constant SUPPLY_CAP = 1000000000000000000000000000;
    uint256 public constant unresolved_313ce567 = 18;
    bytes public constant unresolved_715018a6 = 08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002a5a4b50546f6b656e3a2072656e6f756e63696e67206f776e6572736869702069732064697361626c656400000000000000000000000000000000000000000000;
    address public constant unresolved_fc0c546a = 0xAddress(0x0000000000000000000000000000000000000000);
    
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_aa; // storage slot: 0x00
    address public preCrime; // storage slot: 0x02
    bytes32 store_h; // storage slot: 0x02
    address public msgInspector; // storage slot: 0x04
    bytes32 store_g; // storage slot: 0x04
    uint256 public unresolved_18160ddd; // storage slot: 0x07
    string public unresolved_06fdde03; // storage slot: 0x08
    string public unresolved_95d89b41; // storage slot: 0x09
    bytes32 store_u; // storage slot: 0x0a
    bytes32 store_v; // storage slot: 0x0b
    bytes32[] store_m; // storage slot: 0x0f
    address store_o; // storage slot: 0x81955a0a11e65eac625c29e8882660bae4e165a75d72780094acae8ece9a29ee
    uint208 store_n; // storage slot: keccak256(0x0f) + store_m + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
    uint208 store_q; // storage slot: keccak256(keccak256(store_o, 0x0e)) + storage_map_p[store_o] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
    uint208 store_s; // storage slot: keccak256(keccak256(storage_map_r[address(arg1)].field_0.field_0, 0x0e)) + storage_map_p[storage_map_r[address(arg1)].field_0.field_0] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
    uint208 store_t; // storage slot: keccak256(keccak256(unresolved_70a08231[address(msg.sender)].field_0.field_0, 0x0e)) + storage_map_p[unresolved_70a08231[address(msg.sender)].field_0.field_0] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
    uint208 store_x; // storage slot: keccak256(keccak256(address(arg0), 0x0e)) + storage_map_p[address(arg0)] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
    uint208 store_y; // storage slot: keccak256(keccak256(storage_map_r[address(arg0)].field_0.field_0, 0x0e)) + storage_map_p[storage_map_r[address(arg0)].field_0.field_0] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
    uint208 store_z; // storage slot: keccak256(keccak256(unresolved_70a08231[0].field_0.field_0, 0x0e)) + storage_map_p[unresolved_70a08231[0].field_0.field_0] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
    
    mapping(uint32 => uint256) public peers; // storage slot: 0x01
    mapping(uint32 => mapping(uint16 => bytes)) storage_map_a; // storage slot: 0x03
    mapping(address => uint256) public unresolved_70a08231; // storage slot: 0x05
    mapping(address => mapping(address => uint256)) public unresolved_dd62ed3e; // storage slot: 0x06
    mapping(address => uint256) public unresolved_7ecebe00; // storage slot: 0x0c
    mapping(uint256 => bytes32) storage_map_r; // storage slot: 0x0d
    mapping(bytes32 => bytes32[]) storage_map_p; // storage slot: 0x0e
    
    error CustomError_00000000();
    event DelegateChanged(address, address, address);
    event DelegateVotesChanged(address, uint256, uint256);
    event EnforcedOptionSet((uint32,uint16,bytes)[]);
    event Event_8be0079c();
    event Event_8c5be1e5();
    event MsgInspectorSet(address);
    event PeerSet(uint32, bytes32);
    event PreCrimeSet(address);
    event Transfer(address, address, uint256);
    
    /// @custom:selector    0xf1127ed8
    /// @custom:signature   checkpoints(address arg0, uint32 arg1) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    function checkpoints(address arg0, uint32 arg1) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
    }
    
    /// @custom:selector    0x91ddadf4
    /// @custom:signature   clock() public view returns (uint48)
    function clock() public view returns (uint48) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(block.number <= 0xffffffffffff, CustomError_6dfcc650());
        return uint48(block.number);
    }
    
    /// @custom:selector    0x5535d461
    /// @custom:signature   enforcedOptions(uint32 arg0, uint16 arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    /// @param              arg1 ["uint16", "bytes2", "int16"]
    function enforcedOptions(uint32 arg0, uint16 arg1) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        var_b = keccak256(arg0, 0x03);
        if (storage_map_a[arg0][arg1] >> 0x01 < 0x20 != (storage_map_a[arg0][arg1] & 0x01)) {
            if (0x01 == (storage_map_a[arg0][arg1] & 0x01)) {
                if (!(var_e + (var_e + 0x20 - var_e + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_e + (var_e + 0x20 - var_e + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_e)) {
                    uint256 var_e = var_e + (var_e + 0x20 - var_e + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    return abi.encodePacked(0x20, var_h);
                }
            } else {
                if (!(var_e + (0 - var_e + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_e + (0 - var_e + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_e)) {
                    return abi.encodePacked(0x20, var_h);
                }
            }
        }
    }
    
    /// @custom:selector    0x1ab8e8e9
    /// @custom:signature   invalidatePermit() public payable
    function invalidatePermit() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        unresolved_7ecebe00[msg.sender] += 0x01;
    }
    
    /// @custom:selector    0x5a0dfe4d
    /// @custom:signature   isPeer(uint32 arg0, bytes32 arg1) public view returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function isPeer(uint32 arg0, bytes32 arg1) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        uint256 var_c = peers[arg0] == arg1;
        return var_c;
    }
    
    /// @custom:selector    0xca5eb5e1
    /// @custom:signature   setDelegate(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setDelegate(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(address(0x1a44076050125825900e736c501f859c50fe728c).code.length);
        (bool success, bytes memory ret0) = address(0x1a44076050125825900e736c501f859c50fe728c).Unresolved_ca5eb5e1(arg0); // call
        require(success);
        if (!success) {
            return ;
        }
    }
    
    /// @custom:selector    0x6fc1b31e
    /// @custom:signature   setMsgInspector(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setMsgInspector(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        store_g = var_c | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g;
        emit MsgInspectorSet(arg0);
    }
    
    /// @custom:selector    0x3400288b
    /// @custom:signature   setPeer(uint32 arg0, bytes32 arg1) public payable
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function setPeer(uint32 arg0, bytes32 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        peers[var_d] = arg1;
        emit PeerSet(arg0, arg1);
    }
    
    /// @custom:selector    0xd4243885
    /// @custom:signature   setPreCrime(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setPreCrime(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        store_h = var_c | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
        emit PreCrimeSet(arg0);
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(msg.sender, CustomError_e602df05());
        require(arg0, CustomError_94280d62());
        unresolved_dd62ed3e[msg.sender][arg0] = arg1;
        emit Event_8c5be1e5(msg.sender, arg0, arg1);
        return 0x01;
    }
    
    /// @custom:selector    0x0d35b415
    /// @custom:signature   Unresolved_0d35b415(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_0d35b415(uint256 arg0) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x13137d65
    /// @custom:signature   Unresolved_13137d65(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_13137d65(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0xe0);
        require(0x60 <= msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc);
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require(!(arg5 - arg5));
        require(arg6 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg6] <= 0xffffffffffffffff);
        require(!(0x1a44076050125825900e736c501f859c50fe728c - msg.sender), CustomError_91ac5e4f());
        require(!(uint32(arg0) - arg0));
        require(peers[uint32(arg0)], CustomError_f6ff4fb7());
        if (peers[uint32(arg0)] - arg1) {
            require(uint32(arg0) - arg0, CustomError_c26bebcc());
        } else {
            require(0x20 <= msg.data[0x04 + arg4]);
            require(0x28 <= msg.data[0x04 + arg4]);
            if (uint64(msg.data[0x20 + (0x04 + arg4 + 0x20)] >> 0xc0) * 0xe8d4a51000 / uint64(msg.data[0x20 + (0x04 + arg4 + 0x20)] >> 0xc0) == 0xe8d4a51000 | !uint64(msg.data[0x20 + (0x04 + arg4 + 0x20)] >> 0xc0)) {
                require(!(uint32(arg0) - arg0));
                require(address(msg.data[0x04 + arg4 + 0x20]), "ZKPToken: cannot bridge to zero address");
                if (unresolved_18160ddd <= unresolved_18160ddd + uint64(msg.data[0x20 + (0x04 + arg4 + 0x20)] >> 0xc0) * 0xe8d4a51000) {
                    unresolved_18160ddd += uint64(msg.data[0x20 + (0x04 + arg4 + 0x20)] >> 0xc0) * 0xe8d4a51000;
                    address var_a = address(msg.data[0x04 + arg4 + 0x20]);
                    unresolved_70a08231[var_a] += uint64(msg.data[0x20 + (0x04 + arg4 + 0x20)] >> 0xc0) * 0xe8d4a51000;
                    uint256 var_e = uint64(msg.data[0x20 + (0x04 + arg4 + 0x20)] >> 0xc0) * 0xe8d4a51000;
                    emit Transfer(0, var_a, var_e);
                    require(unresolved_18160ddd <= 0x033b2e3c9fd0803ce8000000, CustomError_1cb15d26());
                    require(uint64(msg.data[0x20 + (0x04 + arg4 + 0x20)] >> 0xc0) * 0xe8d4a51000 <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_6dfcc650());
                    require(block.number <= 0xffffffffffff, CustomError_6dfcc650());
                    if (store_m + type(uint256).max <= store_m && (store_n + uint208(uint64(msg.data[0x20 + (0x04 + arg4 + 0x20)] >> 0xc0) * 0xe8d4a51000) <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffff && store_m + type(uint256).max <= store_m)) {
                        require(store_m[store_m + type(uint256).max].field_0 <= uint48(block.number), CustomError_2520601d());
                        store_m[store_m + type(uint256).max] = store_m[store_m + type(uint256).max].field_0 | store_n + uint208(var_e) << 0x30 & 0xffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000;
                        require(uint64(msg.data[0x20 + (0x04 + arg4 + 0x20)] >> 0xc0) * 0xe8d4a51000 <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_6dfcc650());
                        require(block.number <= 0xffffffffffff, CustomError_6dfcc650());
                        if (storage_map_p[store_o] + type(uint256).max <= storage_map_p[store_o] && (store_q - uint208(uint64(msg.data[0x20 + (0x04 + arg4 + 0x20)] >> 0xc0) * 0xe8d4a51000) <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffff && storage_map_p[store_o] + type(uint256).max <= storage_map_p[store_o])) {
                            require(storage_map_p[store_o][storage_map_p[store_o] + type(uint256).max].field_0 <= uint48(block.number), CustomError_2520601d());
                            if (storage_map_p[store_o][storage_map_p[store_o] + type(uint256).max].field_0 - uint48(block.number)) {
                                if (!(var_j + 0x40 > 0xffffffffffffffff | var_j + 0x40 < var_j)) {
                                    uint256 var_j = var_j + 0x40;
                                    uint48 var_e = uint48(block.number);
                                    if (storage_map_p[store_o] < 0x010000000000000000) {
                                        storage_map_p[store_o] += 0x01;
                                    }
                                }
                            } else {
                                storage_map_p[store_o][storage_map_p[store_o] + type(uint256).max] = storage_map_p[store_o][storage_map_p[store_o] + type(uint256).max].field_0 | store_q - uint208(var_e) << 0x30 & 0xffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000;
                                var_e = storage_map_p[store_o][storage_map_p[store_o] + type(uint256).max].field_48;
                                uint208 var_k = uint208(store_q - uint208(uint64(msg.data[0x20 + (0x04 + arg4 + 0x20)] >> 0xc0) * 0xe8d4a51000));
                                emit DelegateVotesChanged(store_o, var_e, var_k);
                                require(!(uint64(arg2) - arg2));
                                require(!(uint32(arg0) - arg0));
                                require(0x28 <= msg.data[0x04 + arg4]);
                                if (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd8 + msg.data[0x04 + arg4] <= 0xffffffffffffffff && !(var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd8 + msg.data[0x04 + arg4])) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd8 + msg.data[0x04 + arg4])) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_j)) {
                                    require(0x28 + (0x04 + arg4 + 0x20) + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd8 + msg.data[0x04 + arg4]) > msg.data.length);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0, address arg1, uint208 arg2) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint208", "bytes26", "int208"]
    function Unresolved_23b872dd(address arg0, address arg1, uint208 arg2) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        if (unresolved_dd62ed3e[arg0][msg.sender] < type(uint256).max) {
            require(unresolved_dd62ed3e[arg0][msg.sender] >= arg2, CustomError_fb8f41b2());
            if (!arg0) {
                revert CustomError_e602df05();
            } else {
                revert CustomError_94280d62();
            }
        } else {
            require(arg0, CustomError_96c6fd1e());
            require(arg1, CustomError_ec442f05());
            require(unresolved_70a08231[arg0] >= arg2, CustomError_e450d38c());
            unresolved_70a08231[arg0] -= arg2;
            unresolved_70a08231[arg1] += arg2;
            emit Transfer(arg0, arg1, arg2);
            if (arg2) {
                require(arg2 <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_6dfcc650());
                require(block.number <= 0xffffffffffff, CustomError_6dfcc650());
                if (storage_map_p[storage_map_r[arg1].field_0.field_0] + type(uint256).max <= storage_map_p[storage_map_r[arg1].field_0.field_0] && (store_s - arg2 <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffff && storage_map_p[storage_map_r[arg1].field_0.field_0] + type(uint256).max <= storage_map_p[storage_map_r[arg1].field_0.field_0])) {
                    require(storage_map_p[storage_map_r[arg1].field_0.field_0][storage_map_p[storage_map_r[arg1].field_0.field_0] + type(uint256).max].field_0 <= uint48(block.number), CustomError_2520601d());
                    if (storage_map_p[storage_map_r[arg1].field_0.field_0][storage_map_p[storage_map_r[arg1].field_0.field_0] + type(uint256).max].field_0 - uint48(block.number)) {
                        if (!(var_g + 0x40 > 0xffffffffffffffff | var_g + 0x40 < var_g) && storage_map_p[storage_map_r[arg1].field_0.field_0] < 0x010000000000000000) {
                            storage_map_p[storage_map_r[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0.field_0] += 0x01;
                        }
                    } else {
                        storage_map_p[storage_map_r[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0.field_0][storage_map_p[storage_map_r[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0.field_0] + type(uint256).max] = storage_map_p[storage_map_r[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0.field_0][storage_map_p[storage_map_r[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0.field_0] + type(uint256).max].field_0 | store_s - arg2 << 0x30 & 0xffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000;
                        var_f = storage_map_p[storage_map_r[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0.field_0][storage_map_p[storage_map_r[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0.field_0] + type(uint256).max].field_48;
                        emit DelegateVotesChanged(storage_map_p[storage_map_r[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0.field_0].field_0.field_0, var_f, uint208(store_s - arg2));
                        return 0x01;
                    }
                }
            } else {
                return 0x01;
            }
        }
    }
    
    /// @custom:selector    0x3644e515
    /// @custom:signature   Unresolved_3644e515() public view returns (uint256)
    function Unresolved_3644e515() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (0x2606ae575f58256539d5dfa6437cbc2757453723 == address(this)) {
            if (block.chainid != 0x01) {
                if (!(var_g + 0xc0 > 0xffffffffffffffff | var_g + 0xc0 < var_g)) {
                    uint256 var_g = var_g + 0xc0;
                    return keccak256(memory[var_g + 0x20:var_g + 0x20 + var_k]);
                }
            } else {
                return 0xbe158ac15712582b93b954d85c42a6ef5bd9af2fa19b7633534b1520dcfc6626;
            }
        } else {
            return 0xbe158ac15712582b93b954d85c42a6ef5bd9af2fa19b7633534b1520dcfc6626;
        }
    }
    
    /// @custom:selector    0x3a46b1a8
    /// @custom:signature   Unresolved_3a46b1a8(address arg0, uint256 arg1) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_3a46b1a8(address arg0, uint256 arg1) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        if (block.number > 0xffffffffffff) {
            revert CustomError_6dfcc650();
        } else {
            revert CustomError_ecd3f81e();
        }
    }
    
    /// @custom:selector    0x3b6f743b
    /// @custom:signature   Unresolved_3b6f743b(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_3b6f743b(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        require(!(arg1 - arg1));
        if (!(var_a + 0x40 > 0xffffffffffffffff | var_a + 0x40 < var_a)) {
            uint256 var_a = var_a + 0x40;
            require(!(uint32(msg.data[0x04 + arg0]) - msg.data[0x04 + arg0]));
            if (0xe8d4a51000 && msg.data[0x04 + arg0 + 0x40] / 0xe8d4a51000 * 0xe8d4a51000 / (msg.data[0x04 + arg0 + 0x40] / 0xe8d4a51000) == 0xe8d4a51000 | !(msg.data[0x04 + arg0 + 0x40] / 0xe8d4a51000)) {
                require(msg.data[0x04 + arg0 + 0x40] / 0xe8d4a51000 * 0xe8d4a51000 >= msg.data[0x04 + arg0 + 0x60], CustomError_71c4efed());
                if (0xe8d4a51000) {
                    require(msg.data[0x04 + arg0 + 0x40] / 0xe8d4a51000 * 0xe8d4a51000 / 0xe8d4a51000 <= 0xffffffffffffffff, CustomError_e2ce9413());
                    require(msg.data[0x04 + arg0 + 0xa0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                    require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]] <= 0xffffffffffffffff);
                    require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]]);
                    if (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]] <= 0xffffffffffffffff && !(var_a + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
                        uint256 var_g = msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]];
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x4bf5d7e9
    /// @custom:signature   Unresolved_4bf5d7e9() public view returns (bytes memory)
    function Unresolved_4bf5d7e9() public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(block.number <= 0xffffffffffff, CustomError_6dfcc650());
        require(block.number <= 0xffffffffffff, CustomError_6dfcc650());
        require(!(uint48(block.number) - uint48(block.number)), CustomError_6ff07140());
        if (!(var_d + 0x40 > 0xffffffffffffffff | var_d + 0x40 < var_d)) {
            return abi.encodePacked(0x20, var_i);
        }
    }
    
    /// @custom:selector    0x587cde1e
    /// @custom:signature   Unresolved_587cde1e(address arg0) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_587cde1e(address arg0) public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_r[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x5c19a95c
    /// @custom:signature   Unresolved_5c19a95c(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_5c19a95c(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        storage_map_r[msg.sender] = arg0 | storage_map_r[msg.sender] & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit DelegateChanged(msg.sender, storage_map_r[msg.sender].field_0, arg0);
        if (unresolved_70a08231[msg.sender]) {
            require(storage_map_p[unresolved_70a08231[msg.sender].field_0.field_0] <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_6dfcc650());
            require(block.number <= 0xffffffffffff, CustomError_6dfcc650());
            if (storage_map_p[unresolved_70a08231[msg.sender].field_0.field_0] + type(uint256).max <= storage_map_p[unresolved_70a08231[msg.sender].field_0.field_0] && (store_t - storage_map_p[unresolved_70a08231[msg.sender].field_0.field_0].field_0.field_0 <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffff && storage_map_p[unresolved_70a08231[msg.sender].field_0.field_0] + type(uint256).max <= storage_map_p[unresolved_70a08231[msg.sender].field_0.field_0])) {
                require(storage_map_p[unresolved_70a08231[msg.sender].field_0.field_0][storage_map_p[unresolved_70a08231[msg.sender].field_0.field_0] + type(uint256).max].field_0 <= uint48(block.number), CustomError_2520601d());
                if (storage_map_p[unresolved_70a08231[msg.sender].field_0.field_0][storage_map_p[unresolved_70a08231[msg.sender].field_0.field_0] + type(uint256).max].field_0 - uint48(block.number)) {
                    if (!(var_e + 0x40 > 0xffffffffffffffff | var_e + 0x40 < var_e) && storage_map_p[unresolved_70a08231[msg.sender].field_0.field_0] < 0x010000000000000000) {
                        storage_map_p[unresolved_70a08231[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0.field_0] += 0x01;
                    }
                } else {
                    storage_map_p[unresolved_70a08231[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0.field_0][storage_map_p[unresolved_70a08231[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0.field_0] + type(uint256).max] = storage_map_p[unresolved_70a08231[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0.field_0][storage_map_p[unresolved_70a08231[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0.field_0] + type(uint256).max].field_0 | store_t - storage_map_p[unresolved_70a08231[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0.field_0].field_0.field_0 << 0x30 & 0xffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000;
                    var_f = storage_map_p[unresolved_70a08231[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0.field_0][storage_map_p[unresolved_70a08231[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0.field_0] + type(uint256).max].field_48;
                    uint208 var_g = uint208(store_t - storage_map_p[unresolved_70a08231[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0.field_0].field_0.field_0);
                    emit DelegateVotesChanged(storage_map_p[unresolved_70a08231[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0.field_0].field_0.field_0, var_f, var_g);
                }
            }
        }
    }
    
    /// @custom:selector    0x6fcfff45
    /// @custom:signature   Unresolved_6fcfff45(address arg0) public view returns (uint32)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6fcfff45(address arg0) public view returns (uint32) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(storage_map_p[arg0] <= 0xffffffff, CustomError_6dfcc650());
        var_e = storage_map_p[0x6dfcc65000000000000000000000000000000000000000000000000000000000].field_0;
        return var_e;
    }
    
    /// @custom:selector    0x7d25a05e
    /// @custom:signature   Unresolved_7d25a05e(uint32 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_7d25a05e(uint32 arg0) public pure returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        return 0;
    }
    
    /// @custom:selector    0x82413eac
    /// @custom:signature   Unresolved_82413eac(uint256 arg0, uint256 arg1, address arg2) public pure returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_82413eac(uint256 arg0, uint256 arg1, address arg2) public pure returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require(!(arg4 - arg4));
        return address(this) == arg4;
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(0x4d4f434b00000000000000000000000000000000000000000000000000000004 == 0xff, CustomError_b3512b0c());
        if (store_u >> 0x01 < 0x20 != (store_u & 0x01) && !(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
            uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            if (0x3100000000000000000000000000000000000000000000000000000000000001 == 0xff) {
                if (store_v >> 0x01 < 0x20 != (store_v & 0x01) && !(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                    uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                        uint256 var_d = var_d + 0x20;
                        return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + (var_d + 0xe0) + 0x20 - var_d, block.chainid, address(this), 0, (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + (var_d + 0xe0) + 0x20) + 0x20 - var_d, var_k, var_k, var_k);
                    }
                }
            } else {
                require(0x01 <= 0x1f, CustomError_b3512b0c());
            }
        }
    }
    
    /// @custom:selector    0x8e539e8c
    /// @custom:signature   Unresolved_8e539e8c(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8e539e8c(uint256 arg0) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        if (block.number > 0xffffffffffff) {
            revert CustomError_6dfcc650();
        } else {
            revert CustomError_ecd3f81e();
        }
    }
    
    /// @custom:selector    0x9ab24eb0
    /// @custom:signature   Unresolved_9ab24eb0(address arg0) public view returns (uint208)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9ab24eb0(address arg0) public view returns (uint208) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        if (storage_map_p[arg0]) {
            if (storage_map_p[arg0] + type(uint256).max <= storage_map_p[arg0]) {
                return store_x;
            }
        } else {
            return 0;
        }
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   Unresolved_a9059cbb(address arg0, uint208 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint208", "bytes26", "int208"]
    function Unresolved_a9059cbb(address arg0, uint208 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(msg.sender, CustomError_96c6fd1e());
        require(arg0, CustomError_ec442f05());
        require(unresolved_70a08231[msg.sender] >= arg1, CustomError_e450d38c());
        unresolved_70a08231[msg.sender] -= arg1;
        unresolved_70a08231[arg0] += arg1;
        emit Transfer(msg.sender, arg0, arg1);
        if (arg1) {
            require(arg1 <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_6dfcc650());
            require(block.number <= 0xffffffffffff, CustomError_6dfcc650());
            if (storage_map_p[storage_map_r[arg0].field_0.field_0] + type(uint256).max <= storage_map_p[storage_map_r[arg0].field_0.field_0] && (store_y - arg1 <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffff && storage_map_p[storage_map_r[arg0].field_0.field_0] + type(uint256).max <= storage_map_p[storage_map_r[arg0].field_0.field_0])) {
                require(storage_map_p[storage_map_r[arg0].field_0.field_0][storage_map_p[storage_map_r[arg0].field_0.field_0] + type(uint256).max].field_0 <= uint48(block.number), CustomError_2520601d());
                if (storage_map_p[storage_map_r[arg0].field_0.field_0][storage_map_p[storage_map_r[arg0].field_0.field_0] + type(uint256).max].field_0 - uint48(block.number)) {
                    if (!(var_g + 0x40 > 0xffffffffffffffff | var_g + 0x40 < var_g) && storage_map_p[storage_map_r[arg0].field_0.field_0] < 0x010000000000000000) {
                        storage_map_p[storage_map_r[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0.field_0] += 0x01;
                    }
                } else {
                    storage_map_p[storage_map_r[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0.field_0][storage_map_p[storage_map_r[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0.field_0] + type(uint256).max] = storage_map_p[storage_map_r[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0.field_0][storage_map_p[storage_map_r[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0.field_0] + type(uint256).max].field_0 | store_y - arg1 << 0x30 & 0xffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000;
                    var_f = storage_map_p[storage_map_r[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0.field_0][storage_map_p[storage_map_r[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0.field_0] + type(uint256).max].field_48;
                    emit DelegateVotesChanged(storage_map_p[storage_map_r[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0.field_0].field_0.field_0, var_f, uint208(store_y - arg1));
                    return 0x01;
                }
            }
        } else {
            return 0x01;
        }
    }
    
    /// @custom:selector    0xb98bd070
    /// @custom:signature   Unresolved_b98bd070(uint256 arg0, uint256 arg1, uint16 arg2, uint256 arg3) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint16", "bytes2", "int16"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_b98bd070(uint256 arg0, uint256 arg1, uint16 arg2, uint256 arg3) public view {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg0] << 0x05) + (0x04 + arg0) + 0x20 <= msg.data.length);
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (var_d << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            if (0x04 + arg0 + 0x20 < 0x04 + arg0 + 0x20 + (msg.data[0x04 + arg0] << 0x05)) {
                require(msg.data[0x04 + arg0 + 0x20] <= 0xffffffffffffffff);
                if (!(var_c + 0x60 > 0xffffffffffffffff | var_c + 0x60 < var_c)) {
                    uint256 var_c = var_c + 0x60;
                    require(!(uint32(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]) - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]));
                    require(!(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20] - uint16(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20])));
                    require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x40] <= 0xffffffffffffffff);
                    if (msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x40]] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x40]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x40]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                        require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x40] + 0x20 + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x40]] > msg.data.length);
                    }
                }
            } else {
                if (0 >= var_h) {
                    emit EnforcedOptionSet(0x20, var_h);
                } else {
                    if (0 < var_h) {
                        require(!(uint16(var_k) - 0x03));
                        if (0 < var_h && (0 < var_h && 0 < var_h)) {
                            var_q = keccak256(uint32(var_p), 0x03);
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xbc70b354
    /// @custom:signature   Unresolved_bc70b354(uint32 arg0, uint16 arg1, uint256 arg2) public view returns (bytes memory)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    /// @param              arg1 ["uint16", "bytes2", "int16"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_bc70b354(uint32 arg0, uint16 arg1, uint256 arg2) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        var_b = keccak256(arg0, 0x03);
        if (storage_map_a[arg0][arg1] >> 0x01 < 0x20 != (storage_map_a[arg0][arg1] & 0x01) && !(var_e + (var_e + 0x20 - var_e + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_e + (var_e + 0x20 - var_e + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_e)) {
            uint256 var_e = var_e + (var_e + 0x20 - var_e + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            if (!msg.data[0x04 + arg2]) {
                return abi.encodePacked(0x20, var_h);
            } else {
                if (msg.data[0x04 + arg2] >= 0x02) {
                    if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_e + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_e + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_e)) {
                        require(!(uint16(var_k) - 0x03), CustomError_9a6d49cd());
                        require(0x02 <= msg.data[0x04 + arg2]);
                        require(msg.data[0x04 + arg2] > msg.data[0x04 + arg2]);
                    }
                } else {
                    uint256 var_l = msg.data[0x04 + arg2];
                    revert CustomError_9a6d49cd();
                }
            }
        }
    }
    
    /// @custom:selector    0xbd815db0
    /// @custom:signature   Unresolved_bd815db0(uint256 arg0, uint256 arg1, uint256 arg2, uint64 arg3, uint256 arg4, uint256 arg5, address arg6, uint256 arg7, uint256 arg8) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint64", "bytes8", "int64"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    function Unresolved_bd815db0(uint256 arg0, uint256 arg1, uint256 arg2, uint64 arg3, uint256 arg4, uint256 arg5, address arg6, uint256 arg7, uint256 arg8) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg0] << 0x05) + (0x04 + arg0) + 0x20 <= msg.data.length);
        if (0 < msg.data[0x04 + arg0]) {
            if (0 < msg.data[0x04 + arg0]) {
                require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffec1);
                require(!(uint32(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]) - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]));
                if (peers[uint32(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]])] == msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]) {
                    require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x0100] < msg.data.length - (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                    require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x0100]] <= 0xffffffffffffffff);
                    require(0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x0100]) <= msg.data.length - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x0100]]);
                    require(!(address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0xe0]) - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0xe0]));
                    require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x0120] < msg.data.length - (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                    require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x0120]] <= 0xffffffffffffffff);
                    require(0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x0120]) <= msg.data.length - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x0120]]);
                    require(address(this).code.length);
                    require(!(uint32(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]) - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]));
                    require(uint64(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x40]) - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x40]);
                }
            }
        } else {
            (bool success, bytes memory ret0) = address(msg.sender).buildSimulationResult(); // staticcall
            require(success);
            require(success, CustomError_8351eea7());
            if (!(var_g + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
                uint256 var_g = var_g + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_g + ret0.length - var_g >= 0x20);
                require(var_h <= 0xffffffffffffffff);
                require(var_g + var_h + 0x1f < var_g + ret0.length);
                if (var_i <= 0xffffffffffffffff && !(var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_i) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_i) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
                    uint256 var_g = var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_i) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    require(var_g + var_h + var_i + 0x20 > var_g + ret0.length, CustomError_8351eea7());
                }
            }
        }
    }
    
    /// @custom:selector    0xc3cda520
    /// @custom:signature   Unresolved_c3cda520(address arg0, uint256 arg1, uint256 arg2, bool arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_c3cda520(address arg0, uint256 arg1, uint256 arg2, bool arg3, uint256 arg4, uint256 arg5) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xc0);
        require(!(arg0 - arg0));
        require(!(arg3 - uint8(arg3)));
        require(block.timestamp <= arg2, CustomError_4683af0e());
        if (!(var_h + 0xa0 > 0xffffffffffffffff | var_h + 0xa0 < var_h)) {
            uint256 var_h = var_h + 0xa0;
            if (0x2606ae575f58256539d5dfa6437cbc2757453723 == address(this) && (block.chainid != 0x01 && !(var_h + 0xc0 > 0xffffffffffffffff | var_h + 0xc0 < var_h))) {
                uint256 var_h = var_h + 0xc0;
                if (arg5 > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                    if (0x04 > 0x03) {
                        if (0x04 > 0x03) {
                            if (0x04 > 0x03) {
                                require(0x04 <= 0x03, CustomError_d78bce0c());
                                revert CustomError_fce698f7();
                            }
                            revert CustomError_f645eedf();
                        }
                        unresolved_7ecebe00[0] += 0x01;
                        require(!(arg1 - unresolved_7ecebe00[0]), CustomError_752d88c0());
                        storage_map_r[0] = arg0 | storage_map_r[0] & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
                        emit DelegateChanged(0, storage_map_r[0].field_0, arg0);
                        if (unresolved_70a08231[0]) {
                            require(storage_map_p[unresolved_70a08231[0].field_0.field_0] <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_6dfcc650());
                            require(block.number <= 0xffffffffffff, CustomError_6dfcc650());
                            if (storage_map_p[unresolved_70a08231[0].field_0.field_0] + type(uint256).max <= storage_map_p[unresolved_70a08231[0].field_0.field_0] && (store_z - storage_map_p[unresolved_70a08231[0].field_0.field_0].field_0.field_0 <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffff && storage_map_p[unresolved_70a08231[0].field_0.field_0] + type(uint256).max <= storage_map_p[unresolved_70a08231[0].field_0.field_0])) {
                                require(storage_map_p[unresolved_70a08231[0].field_0.field_0][storage_map_p[unresolved_70a08231[0].field_0.field_0] + type(uint256).max].field_0 <= uint48(block.number), CustomError_2520601d());
                                if (storage_map_p[unresolved_70a08231[0].field_0.field_0][storage_map_p[unresolved_70a08231[0].field_0.field_0] + type(uint256).max].field_0 - uint48(block.number)) {
                                    if (!(var_h + 0x40 > 0xffffffffffffffff | var_h + 0x40 < var_h)) {
                                        uint256 var_h = var_h + 0x40;
                                        if (storage_map_p[unresolved_70a08231[0].field_0.field_0] < 0x010000000000000000) {
                                            storage_map_p[unresolved_70a08231[0].field_0.field_0] += 0x01;
                                        }
                                    }
                                } else {
                                    storage_map_p[unresolved_70a08231[0].field_0.field_0][storage_map_p[unresolved_70a08231[0].field_0.field_0] + type(uint256).max] = storage_map_p[unresolved_70a08231[0].field_0.field_0][storage_map_p[unresolved_70a08231[0].field_0.field_0] + type(uint256).max].field_0 | store_z - storage_map_p[unresolved_70a08231[0].field_0.field_0].field_0.field_0 << 0x30 & 0xffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000;
                                    var_o = storage_map_p[unresolved_70a08231[0].field_0.field_0][storage_map_p[unresolved_70a08231[0].field_0.field_0] + type(uint256).max].field_48;
                                    uint208 var_u = uint208(store_z - storage_map_p[unresolved_70a08231[0].field_0.field_0].field_0.field_0);
                                    emit DelegateVotesChanged(storage_map_p[unresolved_70a08231[0].field_0.field_0].field_0.field_0, var_o, var_u);
                                }
                            }
                        }
                    }
                } else {
                    var_o = keccak256(memory[var_h:var_h + 0x42]);
                    require(memory[0x20]);
                }
            }
        }
    }
    
    /// @custom:selector    0xc7c7f5b3
    /// @custom:signature   Unresolved_c7c7f5b3(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c7c7f5b3(uint256 arg0, address arg1) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(arg0 <= 0xffffffffffffffff);
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length >= 0x40);
        require(!(arg3 - arg3));
    }
    
    /// @custom:selector    0xd045a0dc
    /// @custom:signature   Unresolved_d045a0dc(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_d045a0dc(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0xe0);
        require(0x60 <= msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc);
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require(!(arg5 - arg5));
        require(arg6 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg6] <= 0xffffffffffffffff);
        require(!(msg.sender - address(this)), CustomError_14d4a4e8());
        require(0x20 <= msg.data[0x04 + arg4]);
        require(0x28 <= msg.data[0x04 + arg4]);
        if (uint64(msg.data[0x20 + (0x04 + arg4 + 0x20)] >> 0xc0) * 0xe8d4a51000 / uint64(msg.data[0x20 + (0x04 + arg4 + 0x20)] >> 0xc0) == 0xe8d4a51000 | !uint64(msg.data[0x20 + (0x04 + arg4 + 0x20)] >> 0xc0)) {
            require(!(uint32(arg0) - arg0));
            require(address(msg.data[0x04 + arg4 + 0x20]), "ZKPToken: cannot bridge to zero address");
            if (unresolved_18160ddd <= unresolved_18160ddd + uint64(msg.data[0x20 + (0x04 + arg4 + 0x20)] >> 0xc0) * 0xe8d4a51000) {
                unresolved_18160ddd += uint64(msg.data[0x20 + (0x04 + arg4 + 0x20)] >> 0xc0) * 0xe8d4a51000;
                address var_a = address(msg.data[0x04 + arg4 + 0x20]);
                unresolved_70a08231[var_a] += uint64(msg.data[0x20 + (0x04 + arg4 + 0x20)] >> 0xc0) * 0xe8d4a51000;
                uint256 var_c = uint64(msg.data[0x20 + (0x04 + arg4 + 0x20)] >> 0xc0) * 0xe8d4a51000;
                emit Transfer(0, var_a, var_c);
                require(unresolved_18160ddd <= 0x033b2e3c9fd0803ce8000000, CustomError_1cb15d26());
                require(uint64(msg.data[0x20 + (0x04 + arg4 + 0x20)] >> 0xc0) * 0xe8d4a51000 <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_6dfcc650());
                require(block.number <= 0xffffffffffff, CustomError_6dfcc650());
                if (store_m + type(uint256).max <= store_m && (store_n + uint208(uint64(msg.data[0x20 + (0x04 + arg4 + 0x20)] >> 0xc0) * 0xe8d4a51000) <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffff && store_m + type(uint256).max <= store_m)) {
                    require(store_m[store_m + type(uint256).max].field_0 <= uint48(block.number), CustomError_2520601d());
                    store_m[store_m + type(uint256).max] = store_m[store_m + type(uint256).max].field_0 | store_n + uint208(var_c) << 0x30 & 0xffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000;
                    require(uint64(msg.data[0x20 + (0x04 + arg4 + 0x20)] >> 0xc0) * 0xe8d4a51000 <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_6dfcc650());
                    require(block.number <= 0xffffffffffff, CustomError_6dfcc650());
                    if (storage_map_p[store_o] + type(uint256).max <= storage_map_p[store_o] && (store_q - uint208(uint64(msg.data[0x20 + (0x04 + arg4 + 0x20)] >> 0xc0) * 0xe8d4a51000) <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffff && storage_map_p[store_o] + type(uint256).max <= storage_map_p[store_o])) {
                        require(storage_map_p[store_o][storage_map_p[store_o] + type(uint256).max].field_0 <= uint48(block.number), CustomError_2520601d());
                        if (storage_map_p[store_o][storage_map_p[store_o] + type(uint256).max].field_0 - uint48(block.number)) {
                            if (!(var_j + 0x40 > 0xffffffffffffffff | var_j + 0x40 < var_j)) {
                                uint256 var_j = var_j + 0x40;
                                uint48 var_c = uint48(block.number);
                                if (storage_map_p[store_o] < 0x010000000000000000) {
                                    storage_map_p[store_o] += 0x01;
                                }
                            }
                        } else {
                            storage_map_p[store_o][storage_map_p[store_o] + type(uint256).max] = storage_map_p[store_o][storage_map_p[store_o] + type(uint256).max].field_0 | store_q - uint208(var_c) << 0x30 & 0xffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000;
                            var_c = storage_map_p[store_o][storage_map_p[store_o] + type(uint256).max].field_48;
                            uint208 var_k = uint208(store_q - uint208(uint64(msg.data[0x20 + (0x04 + arg4 + 0x20)] >> 0xc0) * 0xe8d4a51000));
                            emit DelegateVotesChanged(store_o, var_c, var_k);
                            require(!(uint64(arg2) - arg2));
                            require(!(uint32(arg0) - arg0));
                            require(0x28 <= msg.data[0x04 + arg4]);
                            if (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd8 + msg.data[0x04 + arg4] <= 0xffffffffffffffff && !(var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd8 + msg.data[0x04 + arg4])) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd8 + msg.data[0x04 + arg4])) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_j)) {
                                require(0x28 + (0x04 + arg4 + 0x20) + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd8 + msg.data[0x04 + arg4]) > msg.data.length);
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xd505accf
    /// @custom:signature   Unresolved_d505accf(address arg0, address arg1, uint256 arg2, uint256 arg3, bool arg4, uint256 arg5, uint256 arg6) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_d505accf(address arg0, address arg1, uint256 arg2, uint256 arg3, bool arg4, uint256 arg5, uint256 arg6) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xe0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg4 - uint8(arg4)));
        require(block.timestamp <= arg3, CustomError_62791302());
        unresolved_7ecebe00[var_e] += 0x01;
        if (!(var_k + 0xe0 > 0xffffffffffffffff | var_k + 0xe0 < var_k)) {
            uint256 var_k = var_k + 0xe0;
            if (0x2606ae575f58256539d5dfa6437cbc2757453723 == address(this) && (block.chainid != 0x01 && !(var_k + 0xc0 > 0xffffffffffffffff | var_k + 0xc0 < var_k))) {
                uint256 var_k = var_k + 0xc0;
                if (arg6 > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                    if (0x04 > 0x03) {
                        if (0x04 > 0x03) {
                            if (0x04 > 0x03) {
                                require(0x04 <= 0x03, CustomError_d78bce0c());
                                revert CustomError_fce698f7();
                            }
                            revert CustomError_f645eedf();
                        }
                        require(!(0 - arg0), CustomError_4b800e46());
                        require(arg0, CustomError_e602df05());
                        require(arg1, CustomError_94280d62());
                        unresolved_dd62ed3e[arg0][arg1] = arg2;
                        emit Event_8c5be1e5(arg0, arg1, arg2);
                    }
                } else {
                    var_r = keccak256(memory[var_k:var_k + 0x42]);
                    require(memory[0x20]);
                }
            }
        }
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(arg0, CustomError_1e4fbdf7());
        store_aa = arg0 | store_aa & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
    }
    
    /// @custom:selector    0xff7bd03d
    /// @custom:signature   Unresolved_ff7bd03d(uint32 arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ff7bd03d(uint32 arg0, uint256 arg1) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        uint256 var_c = peers[arg0] == arg1;
        return var_c;
    }
}