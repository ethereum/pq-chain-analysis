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
    uint256 public constant CAMPAIGN_ID = 29973286200540774665580417656300960274337136857884022669605636803090389663744;
    uint256 public constant INTERVAL_DURATION = 1296000;
    uint256 public constant MAX_PERMIT_LIFETIME = 900;
    uint256 public constant UNLOCK_COUNT = 10;
    uint256 public constant unresolved_1aad0f55 = 1782864000;
    uint256 public constant unresolved_29f3bec2 = 1000000000000000000000000;
    uint256 public constant unresolved_52770b29 = 3000000000000000000000000;
    uint256 public constant unresolved_58a608f7 = 12000000000000000000000000;
    bytes public constant unresolved_615155dd = ;
    uint256 public constant unresolved_6662a5b6 = 1000000000000000000;
    bytes public constant unresolved_715018a6 = 71519546;
    uint256 public constant unresolved_8a060fdd = 6000000000000000000000000;
    uint256 public constant unresolved_d2eb3f15 = 3000000000000000000000000;
    uint256 public constant unresolved_e36e6e93 = 8137506749966233119479851071832091582983154251823019893211326370764078639343;
    uint256 public constant unresolved_ebfb0c74 = 2000000000000000000000000;
    
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_o; // storage slot: 0x00
    address store_n; // storage slot: 0x01
    bytes32 store_m; // storage slot: 0x01
    uint8 store_l; // storage slot: 0x01
    bytes32 store_p; // storage slot: 0x02
    bytes32 store_q; // storage slot: 0x03
    uint256 public nextVestingId; // storage slot: 0x04
    address public eligibilitySigner; // storage slot: 0x05
    bytes32 store_j; // storage slot: 0x05
    uint8 store_k; // storage slot: 0x05
    uint256 store_h; // storage slot: var_a
    
    mapping(address => bytes32) storage_map_e; // storage slot: 0x06
    mapping(bytes32 => bytes32) storage_map_a; // storage slot: 0x07
    mapping(address => bytes) storage_map_d; // storage slot: 0x08
    mapping(address => uint256) public totalReservedByToken; // storage slot: 0x09
    mapping(uint256 => uint256) public claimNonce; // storage slot: 0x0a
    
    error VestingNotFound();
    event EligibilitySignerUpdated(address, address);
    event Event_58b4588a();
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_70eaeb95();
    event Event_8be0079c();
    event Event_e6c88f3a();
    event Event_f6e3dbd3();
    event OperatorUpdated(address, bool);
    event OwnershipTransferStarted(address, address);
    event TokenDeposited(address, address, uint256);
    
    /// @custom:selector    0x6cfe0ad1
    /// @custom:signature   claimableAmount(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function claimableAmount(uint256 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        if (!(var_c + 0xc0 > 0xffffffffffffffff | var_c + 0xc0 < var_c)) {
            require(var_k, CustomError_e146a52b());
            if (block.timestamp < 0x6a445880 && 0 >= 0x0a) {
                if (var_l <= var_m) {
                    return 0;
                } else {
                    if (var_l - var_m <= var_l) {
                        return var_l - var_m;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x7090eba8
    /// @custom:signature   getUserVestings(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getUserVestings(address arg0) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        if (!(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
            return abi.encodePacked(0x20, var_h);
        }
    }
    
    /// @custom:selector    0x220b0301
    /// @custom:signature   isFullyClaimed(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function isFullyClaimed(uint256 arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        if (!(var_c + 0xc0 > 0xffffffffffffffff | var_c + 0xc0 < var_c)) {
            require(var_k, CustomError_e146a52b());
            return var_m <= var_n;
        }
    }
    
    /// @custom:selector    0x6d70f7ae
    /// @custom:signature   isOperator(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isOperator(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_e[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0xcc775460
    /// @custom:signature   rankRequirements(uint8 arg0) public pure returns (bytes memory)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function rankRequirements(uint8 arg0) public pure returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - uint8(arg0)));
        if (uint8(arg0) == 0x01) {
            return abi.encodePacked(0x027b46536c66c8e3000000, 0xd3c21bcecceda1000000);
        } else {
            if (uint8(arg0) == 0x02) {
                return abi.encodePacked(0x04f68ca6d8cd91c6000000, 0x01a784379d99db42000000);
            } else {
                require(0x03 == uint8(arg0), CustomError_ae958a40());
                return abi.encodePacked(0x09ed194db19b238c000000, 0x027b46536c66c8e3000000);
            }
        }
    }
    
    /// @custom:selector    0x9b10bdaf
    /// @custom:signature   recoverUnreservedToken(address arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function recoverUnreservedToken(address arg0, address arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(store_h != 0x02, CustomError_3ee5aeb5());
        store_h = 0x02;
        require(arg1, CustomError_d92e233d());
        require(arg2, CustomError_1f2a2005());
        require(arg0, CustomError_d92e233d());
        require(arg0.code.length, CustomError_29bdfb34());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        if (success) {
            if (!(var_e + 0x20 > 0xffffffffffffffff | var_e + 0x20 < var_e)) {
                uint256 var_e = var_e + 0x20;
                require(var_e + 0x20 - var_e < 0x20);
            }
        } else {
            require(0 >= totalReservedByToken[arg0], CustomError_5e265f68());
            if (0 - totalReservedByToken[arg0] <= 0) {
                require(arg2 <= 0 - totalReservedByToken[arg0], CustomError_33766a62());
                (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(arg1, arg2, var_h); // call
                if (!(success & 0xa9059cbb00000000000000000000000000000000000000000000000000000000 == 0x01)) {
                    require(!(!success & 0x01));
                    require(!ret0.length & arg0.code.length & success, CustomError_5274afe7());
                } else {
                    require(success, CustomError_5274afe7());
                }
                emit Event_e6c88f3a(arg0, arg0, arg2);
                store_h = 0x01;
            }
        }
    }
    
    /// @custom:selector    0x87bda8f2
    /// @custom:signature   remainingAmount(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function remainingAmount(uint256 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        if (!(var_c + 0xc0 > 0xffffffffffffffff | var_c + 0xc0 < var_c)) {
            require(var_k, CustomError_e146a52b());
            if (var_l - var_m <= var_l) {
                return var_l - var_m;
            }
        }
    }
    
    /// @custom:selector    0x018f090a
    /// @custom:signature   setEligibilitySigner(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setEligibilitySigner(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(arg0, CustomError_d92e233d());
        store_j = arg0 | store_j & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit EligibilitySignerUpdated(eligibilitySigner, arg0);
    }
    
    /// @custom:selector    0x6fbbdd33
    /// @custom:signature   unlockedIntervals(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function unlockedIntervals(uint256 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        if (!(var_c + 0xc0 > 0xffffffffffffffff | var_c + 0xc0 < var_c)) {
            require(var_k, CustomError_e146a52b());
            if (block.timestamp < 0x6a445880) {
                return 0;
            } else {
                if (block.timestamp + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff95bba780 <= block.timestamp && 0x01 <= 0x01 + (block.timestamp + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff95bba780) / 0x13c680) {
                    if (0x01 + (block.timestamp + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff95bba780) / 0x13c680 > 0x0a) {
                        return 0x0a;
                    } else {
                        return 0x01 + (block.timestamp + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff95bba780) / 0x13c680;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xf9cc2dbb
    /// @custom:signature   unreservedBalance(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function unreservedBalance(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(arg0, CustomError_d92e233d());
        require(arg0.code.length, CustomError_29bdfb34());
        (bool success, bytes memory ret0) = address(0x29bdfb3400000000000000000000000000000000000000000000000000000000).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        if (success) {
            if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                uint256 var_d = var_d + 0x20;
                require(var_d + 0x20 - var_d < 0x20);
            }
        } else {
            require(0 >= totalReservedByToken[arg0], CustomError_5e265f68());
            if (0 - totalReservedByToken[arg0] <= 0) {
                uint256 var_b = 0 - totalReservedByToken[0x4e487b7100000000000000000000000000000000000000000000000000000000];
                return var_b;
            }
        }
    }
    
    /// @custom:selector    0x1041d416
    /// @custom:signature   Unresolved_1041d416(uint256 arg0, address arg1, address arg2, uint256 arg3, bool arg4) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_1041d416(uint256 arg0, address arg1, address arg2, uint256 arg3, bool arg4) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(arg0 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg0 + (msg.data[0x04 + arg0] << 0x07) + 0x24 <= msg.data.length);
        require(msg.sender != unresolved_8da5cb5b, CustomError_4d739bfe());
        require(storage_map_e[msg.sender].field_0, CustomError_4d739bfe());
        require(msg.data[0x04 + arg0], CustomError_c2e5347d());
        if (0 < msg.data[0x04 + arg0]) {
            require(!store_k, CustomError_0adde8a4());
            require(block.timestamp < 0x6a445880, CustomError_d910cbdf());
            require(!(msg.data[arg0 + 0x24] - address(msg.data[arg0 + 0x24])));
            require(address(msg.data[arg0 + 0x24]), CustomError_d92e233d());
            require(address(msg.data[arg0 + 0x24]).code.length, CustomError_29bdfb34());
            require(!(msg.data[arg0 + 0x24 + 0x20] - address(msg.data[arg0 + 0x24 + 0x20])));
            require(address(msg.data[arg0 + 0x24 + 0x20]), CustomError_d92e233d());
            require(msg.data[arg0 + 0x24 + 0x40], CustomError_1f2a2005());
            require(!(msg.data[arg0 + 0x24 + 0x60] - uint8(msg.data[arg0 + 0x24 + 0x60])));
            require(uint8(msg.data[arg0 + 0x24 + 0x60]) == 0x01, CustomError_ae958a40());
            require(!(msg.data[arg0 + 0x24] - address(msg.data[arg0 + 0x24])));
            require(address(msg.data[arg0 + 0x24]), CustomError_d92e233d());
            require(address(msg.data[arg0 + 0x24]).code.length, CustomError_29bdfb34());
            (bool success, bytes memory ret0) = address(address(msg.data[arg0 + 0x24])).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            if (success) {
                if (!(var_e + 0x20 > 0xffffffffffffffff | var_e + 0x20 < var_e)) {
                    uint256 var_e = var_e + 0x20;
                    require(var_e + 0x20 - var_e < 0x20);
                }
            } else {
                require(0 >= totalReservedByToken[address(msg.data[arg0 + 0x24])], CustomError_5e265f68());
                if (0 - totalReservedByToken[address(msg.data[arg0 + 0x24])] <= 0) {
                    require(msg.data[arg0 + 0x24 + 0x40] <= 0 - totalReservedByToken[address(msg.data[arg0 + 0x24])], CustomError_33766a62());
                    if (nextVestingId != type(uint256).max) {
                        nextVestingId += 0x01;
                        require(!(msg.data[arg0 + 0x24] - address(msg.data[arg0 + 0x24])));
                        require(!(msg.data[arg0 + 0x24 + 0x20] - address(msg.data[arg0 + 0x24 + 0x20])));
                        require(!(msg.data[arg0 + 0x24 + 0x60] - uint8(msg.data[arg0 + 0x24 + 0x60])));
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x1db9e108
    /// @custom:signature   Unresolved_1db9e108() public view returns (bool)
    function Unresolved_1db9e108() public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_k;
    }
    
    /// @custom:selector    0x338b5dea
    /// @custom:signature   Unresolved_338b5dea(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_338b5dea(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(msg.sender != unresolved_8da5cb5b, CustomError_4d739bfe());
        require(storage_map_e[msg.sender].field_0, CustomError_4d739bfe());
        require(store_h != 0x02, CustomError_3ee5aeb5());
        store_h = 0x02;
        require(arg0, CustomError_d92e233d());
        require(arg0.code.length, CustomError_29bdfb34());
        require(arg1, CustomError_1f2a2005());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        if (!success) {
            (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd(msg.sender, address(this)); // call
            if (!(success & 0x23b872dd00000000000000000000000000000000000000000000000000000000 == 0x01)) {
                require(!success & 0x01, CustomError_5274afe7());
            } else {
                var_h = var_h;
                require(success, CustomError_5274afe7());
                (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
                require(success);
                if (success) {
                    if (!(var_h + 0x20 > 0xffffffffffffffff | var_h + 0x20 < var_h)) {
                        uint256 var_h = var_h + 0x20;
                        require(var_h + 0x20 - var_h < 0x20);
                    }
                } else {
                    if (0 <= 0) {
                        require(!(0 - arg1), CustomError_2066e6c2());
                        emit TokenDeposited(arg0, msg.sender, arg1);
                        store_h = 0x01;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x3b2ca93e
    /// @custom:signature   Unresolved_3b2ca93e(uint256 arg0, address arg1, bool arg2, uint256 arg3, uint256 arg4, uint64 arg5, uint256 arg6, uint256 arg7, uint64 arg8) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint64", "bytes8", "int64"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint64", "bytes8", "int64"]
    function Unresolved_3b2ca93e(uint256 arg0, address arg1, bool arg2, uint256 arg3, uint256 arg4, uint64 arg5, uint256 arg6, uint256 arg7, uint64 arg8) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0120);
        require(!(arg1 - arg1));
        require(!(arg2 - uint8(arg2)));
        require(!(arg5 - arg5));
        require(!(arg8 - arg8));
        if (!(var_l + 0x0160 > 0xffffffffffffffff | var_l + 0x0160 < var_l)) {
            uint256 var_l = var_l + 0x0160;
            if (0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757 == address(this)) {
                if (block.chainid != 0x01) {
                    if (!(var_l + 0xc0 > 0xffffffffffffffff | var_l + 0xc0 < var_l)) {
                        uint256 var_l = var_l + 0xc0;
                        return 0xa0;
                    }
                } else {
                    var_t = keccak256(memory[var_l:var_l + 0x42]);
                    return var_t;
                }
            } else {
                var_t = keccak256(memory[var_l:var_l + 0x42]);
                return var_t;
            }
        }
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public payable
    function Unresolved_3f4ba83a() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(store_k, CustomError_17f8052e());
        require(store_l, CustomError_8dfc202b());
        store_m = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_m;
        emit Event_5db9ee0a(msg.sender);
    }
    
    /// @custom:selector    0x46ef6014
    /// @custom:signature   Unresolved_46ef6014(address arg0, address arg1, uint256 arg2, bool arg3) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_46ef6014(address arg0, address arg1, uint256 arg2, bool arg3) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(msg.sender != unresolved_8da5cb5b, CustomError_4d739bfe());
        require(storage_map_e[msg.sender].field_0, CustomError_4d739bfe());
        require(!store_k, CustomError_0adde8a4());
        require(block.timestamp < 0x6a445880, CustomError_d910cbdf());
        require(!(arg0 - arg0));
        require(arg0, CustomError_d92e233d());
        require(arg0.code.length, CustomError_29bdfb34());
        require(!(arg1 - arg1));
        require(arg1, CustomError_d92e233d());
        require(arg2, CustomError_1f2a2005());
        require(!(arg3 - uint8(arg3)));
        if (uint8(arg3) == 0x01) {
            require(arg0, CustomError_d92e233d());
            require(arg0.code.length, CustomError_29bdfb34());
            (bool success, bytes memory ret0) = address(0x70a0823100000000000000000000000000000000000000000000000000000000).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            if (success) {
                if (!(var_e + 0x20 > 0xffffffffffffffff | var_e + 0x20 < var_e)) {
                    uint256 var_e = var_e + 0x20;
                    require(var_e + 0x20 - var_e < 0x20);
                }
            } else {
                require(0 >= totalReservedByToken[arg0], CustomError_5e265f68());
                if (0 - totalReservedByToken[arg0] <= 0) {
                    require(arg2 <= 0 - totalReservedByToken[arg0], CustomError_33766a62());
                    if (nextVestingId != type(uint256).max) {
                        nextVestingId += 0x01;
                        if (!(var_e + 0xc0 > 0xffffffffffffffff | var_e + 0xc0 < var_e)) {
                            storage_map_a[nextVestingId] = storage_map_a[nextVestingId] & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | address(var_l);
                            storage_map_a[nextVestingId].field_1 = storage_map_a[nextVestingId].field_1 & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | address(var_m);
                            storage_map_a[nextVestingId].field_2 = var_n;
                            storage_map_a[nextVestingId].field_3 = var_o;
                            storage_map_a[nextVestingId].field_4 = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000 & storage_map_a[nextVestingId].field_4 | uint8(var_p) | var_q << 0x08 & 0xff00;
                            if (storage_map_d[arg1] < 0x010000000000000000) {
                                storage_map_d[arg1] += 0x01;
                                if (storage_map_d[arg1] < storage_map_d[arg1] + 0x01) {
                                    storage_map_d[arg1][storage_map_d[arg1]] = nextVestingId;
                                    if (totalReservedByToken[arg0] <= totalReservedByToken[arg0] + arg2) {
                                        totalReservedByToken[arg0] += arg2;
                                        emit Event_f6e3dbd3(nextVestingId, 0x4244475f50484153455f32000000000000000000000000000000000000000000, arg1, arg0, arg2, uint8(arg3), 0x027b46536c66c8e3000000, 0xd3c21bcecceda1000000);
                                        return nextVestingId;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        } else {
            if (uint8(arg3) != 0x02) {
                require(0x03 == uint8(arg3), CustomError_ae958a40());
            }
            require(arg0, CustomError_d92e233d());
            require(arg0.code.length, CustomError_29bdfb34());
            (bool success, bytes memory ret0) = address(0x70a0823100000000000000000000000000000000000000000000000000000000).Unresolved_70a08231(address(this), var_w); // staticcall
            require(success);
        }
    }
    
    /// @custom:selector    0x558a7297
    /// @custom:signature   Unresolved_558a7297(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_558a7297(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(arg0, CustomError_d92e233d());
        storage_map_e[arg0] = uint8(arg1) | storage_map_e[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        emit OperatorUpdated(arg0, arg1);
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_l;
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   Unresolved_79ba5097() public payable
    function Unresolved_79ba5097() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(!(store_n - msg.sender), CustomError_118cdaa7());
        store_m = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_m;
        store_o = msg.sender | store_o & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, msg.sender);
    }
    
    /// @custom:selector    0x81864870
    /// @custom:signature   Unresolved_81864870(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_81864870(uint256 arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(storage_map_a[arg0].field_4.field_8, CustomError_e146a52b());
        require(!(msg.sender - storage_map_a[arg0].field_1.field_0), CustomError_644d871f());
        if (claimNonce[arg0] != type(uint256).max) {
            claimNonce[arg0] += 0x01;
            uint256 var_d = claimNonce[arg0];
            emit Event_58b4588a(arg0, msg.sender, 0x01 + var_d);
        }
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public payable
    function Unresolved_8456cb59() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(!store_l, CustomError_d93c0665());
        store_m = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_m;
        emit Event_62e78cea(msg.sender);
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(0x42444750686173653256657374696e6700000000000000000000000000000010 == 0xff, CustomError_b3512b0c());
        if ((store_p & 0x01) != (store_p >> 0x01 < 0x20) && !(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
            uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            if (0x3100000000000000000000000000000000000000000000000000000000000001 == 0xff) {
                if ((store_q & 0x01) != (store_q >> 0x01 < 0x20) && !(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                    uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                        uint256 var_d = var_d + 0x20;
                        return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_j) + (var_d + 0xe0) + 0x20 - var_d, block.chainid, address(this), 0, (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_j) + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_j) + (var_d + 0xe0) + 0x20) + 0x20 - var_d, var_j, var_j, var_j);
                    }
                }
            } else {
                require(0x01 <= 0x1f, CustomError_b3512b0c());
            }
        }
    }
    
    /// @custom:selector    0x8a68c860
    /// @custom:signature   Unresolved_8a68c860() public payable
    function Unresolved_8a68c860() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(!store_k, CustomError_0adde8a4());
        store_j = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_j;
        emit Event_70eaeb95(nextVestingId);
    }
    
    /// @custom:selector    0x9aa2081e
    /// @custom:signature   Unresolved_9aa2081e(uint256 arg0, uint256 arg1, uint256 arg2, bool arg3, uint64 arg4) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg9 ["uint64", "bytes8", "int64"]
    function Unresolved_9aa2081e(uint256 arg0, uint256 arg1, uint256 arg2, bool arg3, uint64 arg4) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg0] << 0x05) + (0x04 + arg0) + 0x20 <= msg.data.length);
        require(arg1 <= 0xffffffffffffffff);
        require(arg1 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(arg1 + msg.data[0x04 + arg1] * 0x0120 + 0x24 <= msg.data.length);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(!store_l, CustomError_d93c0665());
        require(store_h != 0x02, CustomError_3ee5aeb5());
        store_h = 0x02;
        require(msg.data[0x04 + arg0], CustomError_c2e5347d());
        require(msg.data[0x04 + arg1] == msg.data[0x04 + arg0], CustomError_a24a13a6());
        if (0 >= msg.data[0x04 + arg0]) {
            store_h = 0x01;
            return 0;
        } else {
            require(storage_map_a[msg.data[0x04 + arg0 + 0x20]].field_4.field_8, CustomError_e146a52b());
            require(!(msg.sender - storage_map_a[msg.data[0x04 + arg0 + 0x20]].field_1.field_0), CustomError_644d871f());
            if (!(var_d + 0xc0 > 0xffffffffffffffff | var_d + 0xc0 < var_d) && (block.timestamp < 0x6a445880 && (0 >= 0x0a && var_k - var_l <= var_k))) {
                require(var_k - var_l, CustomError_969bf728());
                if (0 < msg.data[0x04 + arg1] && 0 < msg.data[0x04 + arg2]) {
                    require(msg.data[0x04 + arg2 + 0x20] < msg.data.length - (0x04 + arg2 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                    require(msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]] <= 0xffffffffffffffff);
                    require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20] + 0x20 <= msg.data.length - msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]]);
                    if (msg.data[arg1 + 0x24] == msg.data[0x04 + arg0 + 0x20]) {
                        require(msg.data[arg1 + 0x44] - address(msg.data[arg1 + 0x44]));
                    } else {
                        if (msg.data[arg1 + 0x24] == msg.data[0x04 + arg0 + 0x20]) {
                            require(msg.data[arg1 + 0x64] - uint8(msg.data[arg1 + 0x64]));
                        } else {
                            require(msg.data[arg1 + 0x24] == msg.data[0x04 + arg0 + 0x20], CustomError_d57b995a());
                            require(msg.data[arg1 + 0x0124] - uint64(msg.data[arg1 + 0x0124]), CustomError_1a15a3cc());
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xccaec863
    /// @custom:signature   Unresolved_ccaec863(uint256 arg0, uint256 arg1, address arg2, bool arg3, uint256 arg4, uint256 arg5, uint64 arg6, uint256 arg7, uint256 arg8, uint64 arg9, uint256 arg10) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint64", "bytes8", "int64"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint64", "bytes8", "int64"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    function Unresolved_ccaec863(uint256 arg0, uint256 arg1, address arg2, bool arg3, uint256 arg4, uint256 arg5, uint64 arg6, uint256 arg7, uint256 arg8, uint64 arg9, uint256 arg10) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0160);
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length >= 0x0120);
        require(arg10 <= 0xffffffffffffffff);
        require(arg10 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg10] <= 0xffffffffffffffff);
        require(arg10 + msg.data[0x04 + arg10] + 0x24 <= msg.data.length);
        require(!store_l, CustomError_d93c0665());
        require(store_h != 0x02, CustomError_3ee5aeb5());
        store_h = 0x02;
        require(storage_map_a[arg0].field_4.field_8, CustomError_e146a52b());
        require(!(msg.sender - storage_map_a[arg0].field_1.field_0), CustomError_644d871f());
        if (!(var_c + 0xc0 > 0xffffffffffffffff | var_c + 0xc0 < var_c)) {
            uint256 var_c = var_c + 0xc0;
            if (block.timestamp < 0x6a445880 && (0 >= 0x0a && var_k - var_l <= var_k)) {
                require(var_k - var_l, CustomError_969bf728());
                if (arg1 == arg0) {
                    require(arg2 - arg2);
                } else {
                    if (arg1 == arg0) {
                        require(arg3 - uint8(arg3));
                    } else {
                        require(arg1 == arg0, CustomError_d57b995a());
                        require(!(arg9 - arg9));
                        require(block.timestamp <= arg9, CustomError_1a15a3cc());
                        if (block.timestamp <= block.timestamp + 0x0384) {
                            require(arg9 <= block.timestamp + 0x0384, CustomError_89b67fec());
                            require(!(arg8 - claimNonce[arg0]), CustomError_c3c3f878());
                            if (claimNonce[arg0].field_4.field_0.field_0 == 0x01) {
                                require(arg4 >= 0x027b46536c66c8e3000000, CustomError_cee78a80());
                                require(arg5 >= 0xd3c21bcecceda1000000, CustomError_81706b47());
                                require(!(arg6 - arg6));
                                require(arg6 >= arg9, CustomError_df382191());
                                require(!(arg2 - arg2));
                                require(!(arg3 - uint8(arg3)));
                                require(!(arg6 - arg6));
                                require(!(arg9 - arg9));
                                if (!(var_c + 0x0160 > 0xffffffffffffffff | var_c + 0x0160 < var_c)) {
                                    uint256 var_c = var_c + 0x0160;
                                    if (0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757 == address(this) && (block.chainid != 0x01 && !(var_c + 0xc0 > 0xffffffffffffffff | var_c + 0xc0 < var_c))) {
                                        uint256 var_c = var_c + 0xc0;
                                    }
                                }
                            } else {
                                require(claimNonce[arg0].field_4.field_0.field_0 != 0x02, CustomError_cee78a80());
                                if (0x03 == claimNonce[arg0].field_4.field_0.field_0) {
                                    revert CustomError_cee78a80();
                                } else {
                                    revert CustomError_ae958a40();
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xe30c3978
    /// @custom:signature   Unresolved_e30c3978() public view returns (address)
    function Unresolved_e30c3978() public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_n;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        store_m = store_m & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
        emit OwnershipTransferStarted(unresolved_8da5cb5b, arg0);
    }
    
    /// @custom:selector    0xfe9fbb80
    /// @custom:signature   Unresolved_fe9fbb80(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_fe9fbb80(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        if (arg0 != unresolved_8da5cb5b) {
            return storage_map_e[arg0].field_0;
        } else {
            return arg0 == unresolved_8da5cb5b;
        }
    }
    
    /// @custom:selector    0x1bfce853
    /// @custom:signature   vestedAmount(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function vestedAmount(uint256 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        if (!(var_c + 0xc0 > 0xffffffffffffffff | var_c + 0xc0 < var_c)) {
            require(var_k, CustomError_e146a52b());
            if (block.timestamp < 0x6a445880) {
                if (!0) {
                    return 0;
                } else {
                    if (0 >= 0x0a) {
                        return var_m;
                    } else {
                        if (!var_n | var_n * 0 / var_n == 0) {
                            return var_n * 0 / 0x0a;
                        }
                    }
                }
            } else {
                if (block.timestamp + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff95bba780 <= block.timestamp && 0x01 <= 0x01 + (block.timestamp + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff95bba780) / 0x13c680) {
                    if (!0x0a) {
                        return 0;
                    } else {
                        return var_m;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x821bee73
    /// @custom:signature   vestings(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function vestings(uint256 arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_a[arg0].field_0;
        var_d = storage_map_a[arg0].field_1.field_0;
        var_e = storage_map_a[arg0].field_2;
        var_f = storage_map_a[arg0].field_3;
        var_g = storage_map_a[arg0].field_4.field_0;
        var_h = storage_map_a[arg0].field_4.field_8;
        return abi.encodePacked(var_c, var_d, var_e, var_f, var_g, var_h);
    }
}