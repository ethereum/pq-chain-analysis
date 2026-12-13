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
    uint256 public constant BPS = 10000;
    uint256 public constant MAX_CANCEL_WINDOW = 2592000;
    uint256 public constant MAX_FEE_BPS = 2500;
    uint256 public constant MAX_POSTPONE = 31536000;
    uint256 public constant MAX_STAGES = 8;
    uint256 public constant MAX_TOKEN_AMOUNT = 281474976710655;
    bytes public constant splits = 0xBytes([]);
    bytes public constant termsBounds = 0xBytes([]);
    uint256 public constant TICKET_TYPEHASH = 99403236065556799784846078738590900888672632408341537344474466116499372862745;
    uint256 public constant unresolved_0677f886 = 79593068902585809285853242781267682211076947655343838422266497317574721795543;
    uint256 public constant unresolved_0b763c4e = 7233259558218131272642612321748586034137876855;
    uint256 public constant unresolved_c7062485 = 7614875467682348455449995422462801448753397069287592552153833204390373643383;
    uint256 public constant unresolved_cabf4f7f = 5;
    
    address store_n; // storage slot: 0x00
    bytes32 genesisg; // storage slot: 0x00
    address genesisi; // storage slot: 0x01
    bytes32 genesisf; // storage slot: 0x01
    bytes32 genesisj; // storage slot: 0x02
    bytes32 genesisk; // storage slot: 0x03
    address public unresolved_61d027b3; // storage slot: 0x09
    address store_k; // storage slot: 0x09
    address public dao; // storage slot: 0x0a
    bytes store_l; // storage slot: 0x0a
    address public genesis; // storage slot: 0x0b
    bytes store_m; // storage slot: 0x0b
    address store_r; // storage slot: 0x0c
    bytes32 store_p; // storage slot: 0x0c
    bytes32 store_e; // storage slot: 0x0d
    bytes32 store_y; // storage slot: 0x0e
    uint128 store_z; // storage slot: 0x0e
    bytes32 genesisa; // storage slot: 0x0f
    uint128 genesisb; // storage slot: 0x0f
    bytes32 genesisc; // storage slot: 0x10
    uint128 genesisd; // storage slot: 0x10
    bytes32 genesise; // storage slot: 0x11
    uint16 genesism; // storage slot: 0x11
    bytes store_b; // storage slot: 0x24
    address store_t; // storage slot: 0x25
    bytes32 store_q; // storage slot: 0x25
    bytes store_u; // storage slot: 0x27
    bytes store_v; // storage slot: 0x28
    address public gasKeeper; // storage slot: 0x29
    bytes32 genesisn; // storage slot: 0x29
    address store_x; // storage slot: 0x2a
    bytes32 store_w; // storage slot: 0x2a
    bytes genesisl; // storage slot: 0x19 + arg0
    uint256 tgenesis; // storage slot: unknown
    
    mapping(uint256 => mapping(uint16 => bytes32)) storage_map_o; // storage slot: 0x04
    mapping(uint256 => bytes32) storage_map_i; // storage slot: 0x05
    mapping(uint256 => address) storage_map_c; // storage slot: 0x06
    mapping(address => uint8) storage_map_ah; // storage slot: 0x07
    mapping(address => uint8) storage_map_h; // storage slot: 0x08
    mapping(address => bytes32) storage_map_s; // storage slot: 0x18
    mapping(address => address) public launcherOf; // storage slot: 0x26
    
    error CustomError_00000000();
    event Event_02ae9dd2();
    event Event_1e66b9a9();
    event Event_26883160();
    event Event_32961e9f();
    event Event_3ed5c93c();
    event Event_42fb374b();
    event Event_8be0079c();
    event Event_a28f5483();
    event Event_e187bcd1();
    event Event_e68f9fed();
    event Event_ff016cfb();
    event FeesFlushed(address, uint256);
    event OwnershipTransferStarted(address, address);
    event RecipientsSet(address, address, address);
    event TokenLauncherSet(address);
    
    /// @custom:selector    0xd294f093
    /// @custom:signature   claimFees() public payable
    function claimFees() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(!tgenesis, CustomError_3ee5aeb5());
        tgenesis = 0x01;
        if (msg.sender != genesis) {
            require(0, CustomError_4d63c252());
            store_b = (store_b >> 0x55 & 0x1fffffffffffffffffffff) << 0x55 | store_b & 0x1fffffffffffffffffffff | store_b >> 0xaa << 0xaa;
            payable(address(msg.sender)).transfer(0);
            if (!ret0.length) {
                require(success, CustomError_90b8ec18());
                emit FeesFlushed(msg.sender, 0);
                tgenesis = 0;
            }
        }
    }
    
    /// @custom:selector    0xe1ba5cc8
    /// @custom:signature   collectionOf(bytes32 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function collectionOf(bytes32 arg0) public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_c[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x66c14e0a
    /// @custom:signature   dropCount() public view returns (uint256)
    function dropCount() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_e;
    }
    
    /// @custom:selector    0x313d8cb9
    /// @custom:signature   flushFees() public payable
    function flushFees() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(!tgenesis, CustomError_3ee5aeb5());
        tgenesis = 0x01;
        require(store_b, CustomError_4d63c252());
        store_b = 0;
        payable(address(unresolved_61d027b3)).transfer(store_b & 0x1fffffffffffffffffffff);
    }
    
    /// @custom:selector    0x5fa15ebb
    /// @custom:signature   isCollection(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isCollection(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_h[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0xe9e10752
    /// @custom:signature   latestVersion(bytes32 arg0) public view returns (uint16)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function latestVersion(bytes32 arg0) public view returns (uint16) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_i[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x224438d1
    /// @custom:signature   pendingFees() public view returns (bytes memory)
    function pendingFees() public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return abi.encodePacked(store_b & 0x1fffffffffffffffffffff, store_b >> 0x55 & 0x1fffffffffffffffffffff, store_b >> 0xaa);
    }
    
    /// @custom:selector    0x0e57d4ce
    /// @custom:signature   recipients() public view returns (bytes memory)
    function recipients() public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return abi.encodePacked(store_k, store_l, store_m);
    }
    
    /// @custom:selector    0xc9827440
    /// @custom:signature   registerTemplate(bytes32 arg0, address arg1) public payable returns (uint16)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function registerTemplate(bytes32 arg0, address arg1) public payable returns (uint16) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        require(!(msg.sender - store_n), CustomError_118cdaa7());
        require(arg1.code.length, CustomError_35be3ac8());
        if (arg0 != 0xaff8149f416e5ab8dac41c040449c810158a2e8c0bcb42e127050e9b8d81f5d7) {
            (bool success, bytes memory ret0) = address(0x04baa00b00000000000000000000000000000000000000000000000000000000).kind(); // staticcall
            require(success);
            require(success, CustomError_35be3ac8());
            if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                uint256 var_d = var_d + 0x20;
                require(var_d + 0x20 - var_d < 0x20);
            }
        } else {
            require(arg0 == 0xaff8149f416e5ab8dac41c040449c810158a2e8c0bcb42e127050e9b8d81f5d7, CustomError_35be3ac8());
            if (storage_map_i[arg0].field_0 + 0x01 <= 0xffff && !(var_d + 0x40 > 0xffffffffffffffff | var_d + 0x40 < var_d)) {
                uint16 var_a = uint16(storage_map_o[arg0].field_0 + 0x01);
                storage_map_o[arg0][var_a] = storage_map_o[arg0][var_a] & 0xffffffffffffffffffffff000000000000000000000000000000000000000000 | address(var_g) | var_h << 0xa0 & 0xff0000000000000000000000000000000000000000;
                storage_map_i[arg0] = storage_map_i[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000 | uint16(storage_map_i[arg0].field_0 + 0x01);
                emit Event_02ae9dd2(arg0, uint16(storage_map_i[arg0].field_0 + 0x01), arg1);
                uint16 var_i = uint16(storage_map_i[arg0].field_0 + 0x01);
                return var_i;
            }
        }
    }
    
    /// @custom:selector    0xfcd0251b
    /// @custom:signature   setRecipients(address arg0, address arg1, address arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function setRecipients(address arg0, address arg1, address arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        require(!(msg.sender - store_n), CustomError_118cdaa7());
        require(arg2, CustomError_35be3ac8());
        store_k = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_k | var_c;
        store_l = var_d | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_l;
        store_m = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_m | var_e;
        emit RecipientsSet(arg0, arg1, arg2);
    }
    
    /// @custom:selector    0xa35ff3bf
    /// @custom:signature   setTicketSigner(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setTicketSigner(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_n), CustomError_118cdaa7());
        store_p = var_c | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_p;
        emit Event_32961e9f(arg0);
    }
    
    /// @custom:selector    0x1b004fac
    /// @custom:signature   setTokenLauncher(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setTokenLauncher(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_n), CustomError_118cdaa7());
        store_q = var_c | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_q;
        emit TokenLauncherSet(arg0);
    }
    
    /// @custom:selector    0xb1b709cc
    /// @custom:signature   ticketSigner() public view returns (address)
    function ticketSigner() public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_r;
    }
    
    /// @custom:selector    0x4beb0013
    /// @custom:signature   tokenBounds(address arg0) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function tokenBounds(address arg0) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        if (!(var_a + 0x60 > 0xffffffffffffffff | var_a + 0x60 < var_a)) {
            uint256 var_a = var_a + 0x60;
            if (!(var_a + 0x80 > 0xffffffffffffffff | var_a + 0x80 < var_a)) {
                uint256 var_a = var_a + 0x80;
                if (!(var_a + 0x80 > 0xffffffffffffffff | var_a + 0x80 < var_a)) {
                    uint256 var_a = var_a + 0x80;
                }
            }
        }
    }
    
    /// @custom:selector    0x58dc10f2
    /// @custom:signature   tokenLauncher() public view returns (address)
    function tokenLauncher() public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_t;
    }
    
    /// @custom:selector    0x0d02cde7
    /// @custom:signature   transferRule() public view returns (bytes memory)
    function transferRule() public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return abi.encodePacked(store_u, store_u, store_v);
    }
    
    /// @custom:selector    0x08cd77fb
    /// @custom:signature   Unresolved_08cd77fb(uint256 arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_08cd77fb(uint256 arg0, uint256 arg1, uint256 arg2) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg0] << 0x05) + (0x04 + arg0) + 0x20 <= msg.data.length);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(!(msg.sender - store_n), CustomError_118cdaa7());
        require(msg.data[0x04 + arg0], CustomError_35be3ac8());
        require(msg.data[0x04 + arg1] == msg.data[0x04 + arg0], CustomError_35be3ac8());
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(msg.data[0x04 + arg0 + 0x20] - address(msg.data[0x04 + arg0 + 0x20]), CustomError_9a3b22b3());
        }
    }
    
    /// @custom:selector    0x1374eb1e
    /// @custom:signature   Unresolved_1374eb1e(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1374eb1e(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_n), CustomError_118cdaa7());
        require(arg0.code.length, CustomError_35be3ac8());
        store_w = var_c | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_w;
        emit Event_a28f5483(arg0);
    }
    
    /// @custom:selector    0x139dc75c
    /// @custom:signature   Unresolved_139dc75c(address arg0, bool arg1, address arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg2 ["address", "uint120", "bytes15", "int120"]
    function Unresolved_139dc75c(address arg0, bool arg1, address arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - uint8(arg1)));
        require(!(arg2 - uint120(arg2)));
        require(!(msg.sender - store_n), CustomError_118cdaa7());
        require(!arg0.code.length, CustomError_35be3ac8());
        require(arg0.code.length, CustomError_35be3ac8());
        if (!(var_c + 0x60 > 0xffffffffffffffff | var_c + 0x60 < var_c)) {
            store_u = store_u & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
            store_u = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_u | arg1 << 0xa0 & 0xff0000000000000000000000000000000000000000;
            store_v = store_v & 0xffffffffffffffffffffffffffffffffff000000000000000000000000000000 | var_h;
            emit Event_3ed5c93c(arg0, uint8(arg1), uint120(arg2));
        }
    }
    
    /// @custom:selector    0x1656e188
    /// @custom:signature   Unresolved_1656e188(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_1656e188(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data.length - arg3 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x0100);
        require(!(msg.sender - launcherOf[arg0].field_0), CustomError_35be3ac8());
        require(!(msg.data[arg3 + 0x24] - uint16(msg.data[arg3 + 0x24])));
        if (0 < msg.data[0x04 + arg1]) {
            require(!(msg.data[0x04 + arg1 + 0x20] - address(msg.data[0x04 + arg1 + 0x20])));
        }
    }
    
    /// @custom:selector    0x1753f00c
    /// @custom:signature   Unresolved_1753f00c(address arg0, uint64 arg1, uint64 arg2, uint64 arg3, uint64 arg4) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    /// @param              arg2 ["uint64", "bytes8", "int64"]
    /// @param              arg3 ["uint64", "bytes8", "int64"]
    /// @param              arg4 ["uint64", "bytes8", "int64"]
    function Unresolved_1753f00c(address arg0, uint64 arg1, uint64 arg2, uint64 arg3, uint64 arg4) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(!(arg0 - arg0));
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length >= 0x80);
        require(storage_map_s[arg0].field_0, CustomError_94403b70());
        require(!(arg1 - arg1));
        require(arg1 >= storage_map_s[arg0].field_1.field_0, CustomError_28b7ed0f());
        require(!(arg2 - arg2));
        if (arg2 >= storage_map_s[arg0].field_1.field_64) {
            require(arg2 - arg2);
        } else {
            if (arg2 >= storage_map_s[arg0].field_1.field_64) {
                require(!(arg2 - arg2));
                require(arg1 - arg1);
            } else {
                require(arg2 >= storage_map_s[arg0].field_1.field_64, CustomError_28b7ed0f());
                require(!(arg3 - arg3));
                if (arg3 >= storage_map_s[arg0].field_1.field_128) {
                    require(arg4 - arg4);
                } else {
                    if (arg3 >= storage_map_s[arg0].field_1.field_128) {
                        require(!(arg4 - arg4));
                        require(arg3 - arg3);
                    } else {
                        require(arg3 >= storage_map_s[arg0].field_1.field_128, CustomError_28b7ed0f());
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x2edf12fe
    /// @custom:signature   Unresolved_2edf12fe(address arg0, uint256 arg1, uint64 arg2, uint64 arg3, uint64 arg4, uint64 arg5, uint64 arg6, uint64 arg7, uint64 arg8, uint64 arg9) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint64", "bytes8", "int64"]
    /// @param              arg3 ["uint64", "bytes8", "int64"]
    /// @param              arg4 ["uint64", "bytes8", "int64"]
    /// @param              arg5 ["uint64", "bytes8", "int64"]
    /// @param              arg6 ["uint64", "bytes8", "int64"]
    /// @param              arg7 ["uint64", "bytes8", "int64"]
    /// @param              arg8 ["uint64", "bytes8", "int64"]
    /// @param              arg9 ["uint64", "bytes8", "int64"]
    function Unresolved_2edf12fe(address arg0, uint256 arg1, uint64 arg2, uint64 arg3, uint64 arg4, uint64 arg5, uint64 arg6, uint64 arg7, uint64 arg8, uint64 arg9) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0140);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbc + msg.data.length >= 0x80);
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff3c + msg.data.length >= 0x80);
        require(!(msg.sender - store_n), CustomError_118cdaa7());
        require(arg0, CustomError_35be3ac8());
        require(!(arg2 - arg2));
        require(!(arg6 - arg6));
        if (arg2 <= arg6) {
            require(arg2 - arg2, CustomError_35be3ac8());
        } else {
            require(arg2 <= arg6, CustomError_35be3ac8());
            require(!(arg3 - arg3));
            require(!(arg7 - arg7));
            require(arg3 <= arg7, CustomError_35be3ac8());
            require(!(arg4 - arg4));
            require(!(arg8 - arg8));
            if (arg4 <= arg8) {
                require(!(arg5 - arg5));
                require(arg9 - arg9);
            } else {
                if (arg4 <= arg8) {
                    require(arg9 - arg9);
                } else {
                    require(arg4 <= arg8, CustomError_35be3ac8());
                    if (!(var_c + 0x60 > 0xffffffffffffffff | var_c + 0x60 < var_c)) {
                        uint256 var_c = var_c + 0x60;
                        if (!(var_c + 0x80 > 0xffffffffffffffff | var_c + 0x80 < var_c)) {
                            uint256 var_c = var_c + 0x80;
                            require(!(arg2 - arg2));
                            require(!(arg3 - arg3));
                            require(!(arg4 - arg4));
                            require(!(arg5 - arg5));
                            if (!(var_c + 0x80 > 0xffffffffffffffff | var_c + 0x80 < var_c)) {
                                uint256 var_c = var_c + 0x80;
                                require(!(arg6 - arg6));
                                require(!(arg7 - arg7));
                                require(!(arg8 - arg8));
                                require(!(arg9 - arg9));
                                storage_map_s[arg0] = uint8(var_p) | storage_map_s[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
                                storage_map_s[arg0].field_1 = uint192(0xffffffffffffffff000000000000000000000000000000000000000000000000 & storage_map_s[arg0].field_1 | uint64(var_r)) | 0xffffffffffffffff0000000000000000 & var_s << 0x40 | var_t << 0x80 & 0xffffffffffffffff00000000000000000000000000000000 | var_u << 0xc0 & 0xffffffffffffffff000000000000000000000000000000000000000000000000;
                                storage_map_s[arg0].field_2 = uint192(0xffffffffffffffff000000000000000000000000000000000000000000000000 & storage_map_s[arg0].field_2 | uint64(var_w)) | 0xffffffffffffffff0000000000000000 & var_x << 0x40 | var_y << 0x80 & 0xffffffffffffffff00000000000000000000000000000000 | var_z << 0xc0 & 0xffffffffffffffff000000000000000000000000000000000000000000000000;
                                emit Event_42fb374b(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9);
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x32b2e850
    /// @custom:signature   Unresolved_32b2e850(address arg0, uint32 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    function Unresolved_32b2e850(address arg0, uint32 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(msg.sender - store_n), CustomError_118cdaa7());
        require(storage_map_h[arg0].field_0, CustomError_9a3b22b3());
        require(arg1, CustomError_35be3ac8());
        require(arg1 <= 0x01e13380, CustomError_35be3ac8());
        (bool success, bytes memory ret0) = address(0x35be3ac800000000000000000000000000000000000000000000000000000000).stages(); // staticcall
        require(success);
        if (0 >= 0x35be3ac800000000000000000000000000000000000000000000000000000000) {
            require(arg0.code.length);
            (bool success, bytes memory ret0) = address(0x35be3ac800000000000000000000000000000000000000000000000000000000).Unresolved_3fbb5a00(arg1); // call
            require(success);
            if (success) {
                if (!(var_f > 0xffffffffffffffff | var_f < var_f)) {
                    var_f = var_f;
                    emit Event_e68f9fed(0x4e487b7100000000000000000000000000000000000000000000000000000000, arg1);
                }
            } else {
                emit Event_e68f9fed(0x4e487b7100000000000000000000000000000000000000000000000000000000, arg1);
            }
        } else {
            if (0 < 0x4e487b7100000000000000000000000000000000000000000000000000000000) {
                (bool success, bytes memory ret0) = address(address(0x08)).saleStarted(); // staticcall
                require(success);
                require(success, CustomError_704cbacd());
                if (!(var_f + 0x20 > 0xffffffffffffffff | var_f + 0x20 < var_f)) {
                    uint256 var_f = var_f + 0x20;
                    require(var_f + 0x20 - var_f >= 0x20);
                    require(var_g - var_g, CustomError_704cbacd());
                }
            }
        }
    }
    
    /// @custom:selector    0x36a729cb
    /// @custom:signature   Unresolved_36a729cb() public view returns (address)
    function Unresolved_36a729cb() public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_x;
    }
    
    /// @custom:selector    0x3a21f41c
    /// @custom:signature   Unresolved_3a21f41c(address arg0, address arg1, address arg2, address arg3, address arg4, address arg5, address arg6, uint16 arg7, uint16 arg8, uint16 arg9, bool arg10, uint32 arg11, uint32 arg12, uint32 arg13, address arg14, address arg15, address arg16, address arg17, uint16 arg18, uint16 arg19, uint16 arg20, bool arg21, uint32 arg22, uint32 arg23) public payable
    /// @param              arg0 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg1 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg2 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg3 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg4 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg5 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg6 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg7 ["uint16", "bytes2", "int16"]
    /// @param              arg8 ["uint16", "bytes2", "int16"]
    /// @param              arg9 ["uint16", "bytes2", "int16"]
    /// @param              arg10 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg11 ["uint32", "bytes4", "int32"]
    /// @param              arg12 ["uint32", "bytes4", "int32"]
    /// @param              arg13 ["uint32", "bytes4", "int32"]
    /// @param              arg14 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg15 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg17 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg19 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg21 ["uint16", "bytes2", "int16"]
    /// @param              arg22 ["uint16", "bytes2", "int16"]
    /// @param              arg23 ["uint16", "bytes2", "int16"]
    /// @param              arg24 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg26 ["uint32", "bytes4", "int32"]
    /// @param              arg27 ["uint32", "bytes4", "int32"]
    function Unresolved_3a21f41c(address arg0, address arg1, address arg2, address arg3, address arg4, address arg5, address arg6, uint16 arg7, uint16 arg8, uint16 arg9, bool arg10, uint32 arg11, uint32 arg12, uint32 arg13, address arg14, address arg15, address arg16, address arg17, uint16 arg18, uint16 arg19, uint16 arg20, bool arg21, uint32 arg22, uint32 arg23) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0380);
        require(0x01c0 <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length);
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe3c + msg.data.length >= 0x01c0);
        require(!(msg.sender - store_n), CustomError_118cdaa7());
        require(!(arg0 - uint128(arg0)));
        require(!(arg14 - uint128(arg14)));
        if (uint128(arg0) <= uint128(arg14)) {
            require(!(arg1 - uint128(arg1)));
            require(arg15 - uint128(arg15));
        } else {
            if (uint128(arg0) <= uint128(arg14)) {
                require(!(arg3 - uint128(arg3)));
                require(arg17 - uint128(arg17));
            } else {
                if (uint128(arg0) <= uint128(arg14)) {
                    require(!(arg5 - uint128(arg5)));
                    require(arg19 - uint128(arg19));
                } else {
                    if (uint128(arg0) <= uint128(arg14)) {
                        require(!(arg7 - arg7));
                        require(arg21 - arg21);
                    } else {
                        require(uint128(arg0) <= uint128(arg14), CustomError_35be3ac8());
                        require(!(arg21 - arg21));
                        if (arg21 <= 0x09c4) {
                            require(arg22 - arg22);
                        } else {
                            if (arg21 <= 0x09c4) {
                                require(arg23 - arg23);
                            } else {
                                require(arg21 <= 0x09c4, CustomError_35be3ac8());
                                require(!(arg10 - uint8(arg10)));
                                require(uint8(arg10), CustomError_35be3ac8());
                                require(!(arg24 - uint8(arg24)));
                                require(uint8(arg24) <= 0x05, CustomError_35be3ac8());
                                require(!(arg12 - arg12));
                                require(arg12 >= 0x015180, CustomError_35be3ac8());
                                require(!(arg26 - arg26));
                                if (arg26 <= 0x01e13380) {
                                    require(arg27 - arg27);
                                } else {
                                    require(arg26 <= 0x01e13380, CustomError_35be3ac8());
                                    require(!(arg0 - uint128(arg0)));
                                    store_y = store_y & 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000 | uint128(arg0);
                                    require(!(arg1 - uint128(arg1)));
                                    store_y = store_z | arg1 << 0x80 & 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000;
                                    require(!(arg2 - uint128(arg2)));
                                    genesisa = genesisa & 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000 | uint128(arg2);
                                    require(!(arg3 - uint128(arg3)));
                                    genesisa = genesisb | arg3 << 0x80 & 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000;
                                    require(!(arg4 - uint128(arg4)));
                                    genesisc = genesisc & 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000 | uint128(arg4);
                                    require(!(arg5 - uint128(arg5)));
                                    genesisc = genesisd | arg5 << 0x80 & 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000;
                                    require(!(arg6 - uint128(arg6)));
                                    genesise = genesise & 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000 | uint128(arg6);
                                    require(!(arg7 - arg7));
                                    require(!(arg8 - arg8));
                                    require(!(arg9 - arg9));
                                    require(!(arg10 - uint8(arg10)));
                                    require(!(arg11 - arg11));
                                    require(!(arg12 - arg12));
                                    genesise = (((0xffffffffffffffffffff000000000000ffffffffffffffffffffffffffffffff & genesise | arg7 << 0x80 & 0xffff00000000000000000000000000000000) & 0xffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffffffff | arg8 << 0x90 & 0xffff000000000000000000000000000000000000) & 0xffffffffff00000000ffffffffffffffffffffffffffffffffffffffffffffff | arg9 << 0xa0 & 0xffff0000000000000000000000000000000000000000) & 0xff00000000ffffffffffffffffffffffffffffffffffffffffffffffffffffff | arg10 << 0xb0 & 0xff00000000000000000000000000000000000000000000 | arg11 << 0xb8 & 0xffffffff0000000000000000000000000000000000000000000000 | arg12 << 0xd8 & 0xffffffff000000000000000000000000000000000000000000000000000000;
                                    require(arg13 - arg13);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x6a915a03
    /// @custom:signature   Unresolved_6a915a03(uint256 arg0, uint64 arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["address", "uint128", "bytes16", "int128"]
    function Unresolved_6a915a03(uint256 arg0, uint64 arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length - arg0 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x02e0);
        require(!(arg1 - arg1));
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(!(msg.data[0x04 + arg0 + 0x40] - uint16(msg.data[0x04 + arg0 + 0x40])));
        require(msg.data[0x04 + arg0 + 0x60] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[msg.data[0x04 + arg0 + 0x60] + (0x04 + arg0)] <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0 + 0x60] + (0x04 + arg0) + 0x20 <= msg.data.length - msg.data[msg.data[0x04 + arg0 + 0x60] + (0x04 + arg0)]);
        uint256 var_f = msg.data[msg.data[0x04 + arg0 + 0x60] + (0x04 + arg0)];
        require(msg.data[0x04 + arg0 + 0x80] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]] <= 0xffffffffffffffff);
        require(0x04 + arg0 + msg.data[0x04 + arg0 + 0x80] + 0x20 <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]] << 0x05));
        uint256 var_i = msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]];
        if (0 < msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]]) {
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80] + 0x20] < msg.data.length - (0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff61);
            require(!(msg.data[msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80] + 0x20] + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]) + 0x40] - uint16(msg.data[msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80] + 0x20] + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]) + 0x40])));
            require(msg.data[msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80] + 0x20] + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]) + 0x80] < msg.data.length - (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80] + 0x20] + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]) + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[msg.data[msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80] + 0x20] + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]) + 0x80] + (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80] + 0x20] + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]) + 0x20)] <= 0xffffffffffffffff);
            require(msg.data[msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80] + 0x20] + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]) + 0x80] + (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80] + 0x20] + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]) + 0x20) + 0x20 > msg.data.length - msg.data[msg.data[msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80] + 0x20] + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]) + 0x80] + (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80] + 0x20] + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]) + 0x20)]);
        } else {
            require(msg.data[0x04 + arg0 + 0xa0] - uint128(msg.data[0x04 + arg0 + 0xa0]));
        }
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable
    function Unresolved_715018a6() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(!(msg.sender - store_n), CustomError_118cdaa7());
        genesisf = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & genesisf;
        genesisg = genesisg & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(store_n, 0);
    }
    
    /// @custom:selector    0x797ea6f8
    /// @custom:signature   Unresolved_797ea6f8(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_797ea6f8(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_ah[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   Unresolved_79ba5097() public payable
    function Unresolved_79ba5097() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(!(genesisi - msg.sender), CustomError_118cdaa7());
        genesisf = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & genesisf;
        genesisg = msg.sender | genesisg & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(store_n, msg.sender);
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(0x4c61756e6368706164466163746f727900000000000000000000000000000010 == 0xff, CustomError_b3512b0c());
        if ((genesisj & 0x01) != (genesisj >> 0x01 < 0x20) && !(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
            uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            if (0x3100000000000000000000000000000000000000000000000000000000000001 == 0xff) {
                if ((genesisk & 0x01) != (genesisk >> 0x01 < 0x20) && !(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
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
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   Unresolved_8da5cb5b() public view returns (address)
    function Unresolved_8da5cb5b() public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_n;
    }
    
    /// @custom:selector    0x97d3ec19
    /// @custom:signature   Unresolved_97d3ec19(uint256 arg0, uint16 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint16", "bytes2", "int16"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_97d3ec19(uint256 arg0, uint16 arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        require(!(msg.sender - store_n), CustomError_118cdaa7());
        require(storage_map_o[arg0][arg1].field_0, CustomError_c450ea81());
        storage_map_o[arg0][0xc450ea8100000000000000000000000000000000000000000000000000000000] = 0xff0000000000000000000000000000000000000000 & arg2 << 0xa0 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & storage_map_o[arg0][0xc450ea8100000000000000000000000000000000000000000000000000000000];
        emit Event_1e66b9a9(arg0, 0xc450ea8100000000000000000000000000000000000000000000000000000000, arg2);
    }
    
    /// @custom:selector    0x9db24864
    /// @custom:signature   Unresolved_9db24864(bool arg0) public view returns (bytes memory)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_9db24864(bool arg0) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - uint8(arg0)));
        require(uint8(arg0) < 0x0b, CustomError_76f98ff9());
        if (arg0 < 0x0b) {
            return abi.encodePacked(genesisl, genesisl);
        }
    }
    
    /// @custom:selector    0xa32fc9d4
    /// @custom:signature   Unresolved_a32fc9d4(address arg0, uint256 arg1, uint256 arg2, uint64 arg3) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint64", "bytes8", "int64"]
    function Unresolved_a32fc9d4(address arg0, uint256 arg1, uint256 arg2, uint64 arg3) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(!(arg0 - arg0));
        require(!(arg3 - arg3));
        if (!(var_g + (0xa0 + (var_g + 0x20) - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (0xa0 + (var_g + 0x20) - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
            uint256 var_g = var_g + (0xa0 + (var_g + 0x20) - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            if (0x9d8888ba6c653f315606bfb494eb679fd02000cb == address(this)) {
                if (block.chainid != 0x01) {
                    if (!(var_g + 0xc0 > 0xffffffffffffffff | var_g + 0xc0 < var_g)) {
                        uint256 var_g = var_g + 0xc0;
                        return 0xa0;
                    }
                } else {
                    var_o = keccak256(memory[var_g:var_g + 0x42]);
                    return var_o;
                }
            } else {
                var_o = keccak256(memory[var_g:var_g + 0x42]);
                return var_o;
            }
        }
    }
    
    /// @custom:selector    0xb618169c
    /// @custom:signature   Unresolved_b618169c(bool arg0) public view
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_b618169c(bool arg0) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - uint8(arg0)));
        require(uint8(arg0) < 0x0b, CustomError_76f98ff9());
    }
    
    /// @custom:selector    0xc3f98a06
    /// @custom:signature   Unresolved_c3f98a06(address arg0, address arg1, address arg2, address arg3, address arg4, address arg5, address arg6, address arg7, uint16 arg8, uint16 arg9, uint16 arg10, bool arg11, uint32 arg12, uint32 arg13, uint32 arg14, uint64 arg15, uint64 arg16, uint64 arg17, uint64 arg18) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg2 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg3 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg4 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg5 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg6 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg7 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg8 ["uint16", "bytes2", "int16"]
    /// @param              arg9 ["uint16", "bytes2", "int16"]
    /// @param              arg10 ["uint16", "bytes2", "int16"]
    /// @param              arg11 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg12 ["uint32", "bytes4", "int32"]
    /// @param              arg13 ["uint32", "bytes4", "int32"]
    /// @param              arg14 ["uint32", "bytes4", "int32"]
    /// @param              arg15 ["uint64", "bytes8", "int64"]
    /// @param              arg16 ["uint64", "bytes8", "int64"]
    /// @param              arg17 ["uint64", "bytes8", "int64"]
    /// @param              arg18 ["uint64", "bytes8", "int64"]
    function Unresolved_c3f98a06(address arg0, address arg1, address arg2, address arg3, address arg4, address arg5, address arg6, address arg7, uint16 arg8, uint16 arg9, uint16 arg10, bool arg11, uint32 arg12, uint32 arg13, uint32 arg14, uint64 arg15, uint64 arg16, uint64 arg17, uint64 arg18) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0260);
        require(!(arg0 - arg0));
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length >= 0x0240);
        require(!(msg.sender - store_n), CustomError_118cdaa7());
        require(storage_map_ah[arg0].field_0, CustomError_9a3b22b3());
        require(!(arg1 - uint128(arg1)));
        if (uint128(arg1) >= store_z) {
            require(arg2 - uint128(arg2));
        } else {
            if (uint128(arg1) >= store_z) {
                require(arg2 - uint128(arg2));
            } else {
                if (uint128(arg1) >= store_z) {
                    require(arg3 - uint128(arg3));
                } else {
                    if (uint128(arg1) >= store_z) {
                        require(arg3 - uint128(arg3));
                    } else {
                        if (uint128(arg1) >= store_z) {
                            require(arg4 - uint128(arg4));
                        } else {
                            if (uint128(arg1) >= store_z) {
                                require(arg4 - uint128(arg4));
                            } else {
                                if (uint128(arg1) >= store_z) {
                                    require(arg5 - uint128(arg5));
                                } else {
                                    if (uint128(arg1) >= store_z) {
                                        require(arg5 - uint128(arg5));
                                    } else {
                                        if (uint128(arg1) >= store_z) {
                                            require(arg6 - uint128(arg6));
                                        } else {
                                            if (uint128(arg1) >= store_z) {
                                                require(arg6 - uint128(arg6));
                                            } else {
                                                if (uint128(arg1) >= store_z) {
                                                    require(arg7 - uint128(arg7));
                                                } else {
                                                    if (uint128(arg1) >= store_z) {
                                                        require(arg7 - uint128(arg7));
                                                    } else {
                                                        require(uint128(arg1) >= store_z, CustomError_28b7ed0f());
                                                        require(!(arg8 - arg8));
                                                        if (arg8 >= genesism) {
                                                            require(arg9 - arg9);
                                                        } else {
                                                            if (arg8 >= genesism) {
                                                                require(arg9 - arg9);
                                                            } else {
                                                                if (arg8 >= genesism) {
                                                                    require(arg10 - arg10);
                                                                } else {
                                                                    if (arg8 >= genesism) {
                                                                        require(arg10 - arg10);
                                                                    } else {
                                                                        if (arg8 >= genesism) {
                                                                            require(arg11 - uint8(arg11));
                                                                        } else {
                                                                            if (arg8 >= genesism) {
                                                                                require(arg11 - uint8(arg11));
                                                                            } else {
                                                                                if (arg8 >= genesism) {
                                                                                    require(arg12 - arg12);
                                                                                } else {
                                                                                    if (arg8 >= genesism) {
                                                                                        require(arg12 - arg12);
                                                                                    } else {
                                                                                        if (arg8 >= genesism) {
                                                                                            require(arg13 - arg13);
                                                                                        } else {
                                                                                            if (arg8 >= genesism) {
                                                                                                require(arg13 - arg13);
                                                                                            } else {
                                                                                                if (arg8 >= genesism) {
                                                                                                    require(arg14 - arg14);
                                                                                                } else {
                                                                                                    if (arg8 >= genesism) {
                                                                                                        require(arg14 - arg14);
                                                                                                    } else {
                                                                                                        require(arg8 >= genesism, CustomError_28b7ed0f());
                                                                                                        if (0 == storage_map_h[arg0].field_0) {
                                                                                                            (bool success, bytes memory ret0) = address(arg0).collection(); // staticcall
                                                                                                            require(success);
                                                                                                        } else {
                                                                                                            (bool success, bytes memory ret0) = address(arg0).stages(); // staticcall
                                                                                                            require(success);
                                                                                                            if (0 >= arg0) {
                                                                                                                require(arg0.code.length);
                                                                                                                require(!(arg1 - uint128(arg1)));
                                                                                                                require(!(arg2 - uint128(arg2)));
                                                                                                                require(!(arg3 - uint128(arg3)));
                                                                                                                require(!(arg4 - uint128(arg4)));
                                                                                                                require(!(arg5 - uint128(arg5)));
                                                                                                                require(!(arg6 - uint128(arg6)));
                                                                                                                require(!(arg7 - uint128(arg7)));
                                                                                                                require(!(arg8 - arg8));
                                                                                                                require(!(arg9 - arg9));
                                                                                                                require(!(arg10 - arg10));
                                                                                                                require(!(arg11 - uint8(arg11)));
                                                                                                                require(!(arg12 - arg12));
                                                                                                                require(!(arg13 - arg13));
                                                                                                                require(!(arg14 - arg14));
                                                                                                                require(!(arg15 - arg15));
                                                                                                                require(!(arg16 - arg16));
                                                                                                                require(!(arg17 - arg17));
                                                                                                                require(!(arg18 - arg18));
                                                                                                                (bool success, bytes memory ret0) = address(arg0).Unresolved_57febd0b(uint128(arg1)); // call
                                                                                                                require(success);
                                                                                                                require(!(arg1 - uint128(arg1)));
                                                                                                                require(!(arg2 - uint128(arg2)));
                                                                                                                require(!(arg3 - uint128(arg3)));
                                                                                                                require(!(arg4 - uint128(arg4)));
                                                                                                                require(!(arg5 - uint128(arg5)));
                                                                                                                require(!(arg6 - uint128(arg6)));
                                                                                                                require(!(arg7 - uint128(arg7)));
                                                                                                                require(!(arg8 - arg8));
                                                                                                                require(!(arg9 - arg9));
                                                                                                                require(!(arg10 - arg10));
                                                                                                                require(!(arg11 - uint8(arg11)));
                                                                                                                require(!(arg12 - arg12));
                                                                                                                require(!(arg13 - arg13));
                                                                                                                require(!(arg14 - arg14));
                                                                                                                require(!(arg15 - arg15));
                                                                                                                require(!(arg16 - arg16));
                                                                                                                require(!(arg17 - arg17));
                                                                                                                require(!(arg18 - arg18));
                                                                                                                emit Event_e187bcd1(arg0, uint128(arg1), uint128(arg2), uint128(arg3), uint128(arg4), uint128(arg5), uint128(arg6), uint128(arg7), arg8, arg9, arg10, uint8(arg11), arg12, arg13, arg14, arg15, arg16, arg17, arg18);
                                                                                                            } else {
                                                                                                                if (0 < arg0) {
                                                                                                                    (bool success, bytes memory ret0) = address(address(0x08)).saleStarted(); // staticcall
                                                                                                                    require(success);
                                                                                                                    require(success, CustomError_704cbacd());
                                                                                                                    if (!(var_an + 0x20 > 0xffffffffffffffff | var_an + 0x20 < var_an)) {
                                                                                                                        uint256 var_an = var_an + 0x20;
                                                                                                                        require(var_an + 0x20 - var_an >= 0x20);
                                                                                                                        require(var_ao - var_ao, CustomError_704cbacd());
                                                                                                                    }
                                                                                                                }
                                                                                                            }
                                                                                                        }
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xc51ecf6a
    /// @custom:signature   Unresolved_c51ecf6a(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c51ecf6a(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_n), CustomError_118cdaa7());
        genesisn = var_c | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & genesisn;
        emit Event_ff016cfb(arg0);
    }
    
    /// @custom:selector    0xc56b65a7
    /// @custom:signature   Unresolved_c56b65a7(bool arg0, uint16 arg1, uint16 arg2) public payable
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint16", "bytes2", "int16"]
    /// @param              arg2 ["uint16", "bytes2", "int16"]
    function Unresolved_c56b65a7(bool arg0, uint16 arg1, uint16 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - uint8(arg0)));
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        require(!(msg.sender - store_n), CustomError_118cdaa7());
        require(uint8(arg0) < 0x0b, CustomError_76f98ff9());
        require(uint8(arg0) != 0x02, CustomError_7586795c());
        if (arg1 <= arg1 + arg2) {
            require(arg1 + arg2 <= 0x2710, CustomError_35be3ac8());
            if (!(var_c + 0x40 > 0xffffffffffffffff | var_c + 0x40 < var_c) && arg0 < 0x0b) {
                genesisl = 0xffff0000 & var_f << 0x10 | (uint16(var_g) | genesisl & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000);
                emit Event_26883160(uint8(arg0), arg1, arg2);
            }
        }
    }
    
    /// @custom:selector    0xc6c6a28d
    /// @custom:signature   Unresolved_c6c6a28d(uint256 arg0, uint256 arg1, uint16 arg2, uint256 arg3) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint16", "bytes2", "int16"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_c6c6a28d(uint256 arg0, uint256 arg1, uint16 arg2, uint256 arg3) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length - arg0 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x02e0);
        require(!(msg.data[arg0 + 0x44] - uint16(msg.data[arg0 + 0x44])));
        if (!(var_f + 0x60 > 0xffffffffffffffff | var_f + 0x60 < var_f)) {
            uint256 var_f = var_f + 0x60;
            require(msg.data[arg0 + 0x84] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg0 + msg.data[arg0 + 0x84]] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg0 + msg.data[arg0 + 0x84]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[arg0 + 0x84]] << 0x05));
        }
    }
    
    /// @custom:selector    0xe30c3978
    /// @custom:signature   Unresolved_e30c3978() public view returns (address)
    function Unresolved_e30c3978() public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return genesisi;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_n), CustomError_118cdaa7());
        genesisf = genesisf & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
        emit OwnershipTransferStarted(store_n, arg0);
    }
    
    /// @custom:selector    0xf5d3c2b5
    /// @custom:signature   Unresolved_f5d3c2b5(uint256 arg0, uint256 arg1, uint64 arg2, uint256 arg3, uint256 arg4, address arg5) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint64", "bytes8", "int64"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["address", "uint128", "bytes16", "int128"]
    function Unresolved_f5d3c2b5(uint256 arg0, uint256 arg1, uint64 arg2, uint256 arg3, uint256 arg4, address arg5) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length - arg0 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x02e0);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(!(arg2 - arg2));
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require(!tgenesis, CustomError_3ee5aeb5());
        tgenesis = 0x01;
        require(store_t, CustomError_35be3ac8());
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_d) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_d = msg.data[0x04 + arg1];
            require(!(msg.data[0x04 + arg0 + 0x40] - uint16(msg.data[0x04 + arg0 + 0x40])));
            require(msg.data[0x04 + arg0 + 0x60] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[msg.data[0x04 + arg0 + 0x60] + (0x04 + arg0)] <= 0xffffffffffffffff);
            require(msg.data[0x04 + arg0 + 0x60] + (0x04 + arg0) + 0x20 <= msg.data.length - msg.data[msg.data[0x04 + arg0 + 0x60] + (0x04 + arg0)]);
            uint256 var_l = msg.data[msg.data[0x04 + arg0 + 0x60] + (0x04 + arg0)];
            require(msg.data[0x04 + arg0 + 0x80] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]] <= 0xffffffffffffffff);
            require(0x04 + arg0 + msg.data[0x04 + arg0 + 0x80] + 0x20 <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]] << 0x05));
            uint256 var_n = msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]];
            if (0 < msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]]) {
                require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80] + 0x20] < msg.data.length - (0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff61);
                require(!(msg.data[msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80] + 0x20] + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]) + 0x40] - uint16(msg.data[msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80] + 0x20] + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]) + 0x40])));
                require(msg.data[msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80] + 0x20] + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]) + 0x80] < msg.data.length - (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80] + 0x20] + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]) + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[msg.data[msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80] + 0x20] + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]) + 0x80] + (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80] + 0x20] + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]) + 0x20)] <= 0xffffffffffffffff);
                require(msg.data[msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80] + 0x20] + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]) + 0x80] + (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80] + 0x20] + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]) + 0x20) + 0x20 > msg.data.length - msg.data[msg.data[msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80] + 0x20] + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]) + 0x80] + (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x80] + 0x20] + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x80]) + 0x20)]);
            } else {
                require(msg.data[0x04 + arg0 + 0xa0] - uint128(msg.data[0x04 + arg0 + 0xa0]));
            }
        }
    }
}