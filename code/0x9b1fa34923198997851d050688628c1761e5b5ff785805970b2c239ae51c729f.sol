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
    uint256 public constant CONFIGURER_ROLE = 110527931953392917463639830387624298863872484639445023187422657135007723556909;
    address public constant GM_IDENTIFIER = 0xAddress(0x428ecb70e90d1527a5f5e177789f51747b883f34);
    uint256 public constant proxiableUUID = e07c8dba;
    uint256 public constant SIGNER_ROLE = 102655434171155357625921223596128619834448582336474538707449181985608080842608;
    uint256 public constant unresolved_33336434 = 18;
    uint256 public constant unresolved_a217fddf = 0;
    bytes public constant unresolved_ad3cb1cc = 0xBytes([53, 46, 48, 46, 48]);
    uint256 public constant unresolved_f5b541a6 = 68480234572564484000009739288816226232004483193032960564416004514937613957417;
    uint256 public constant unresolved_f72c0d8b = 11128870393610018889017711989320518241583568488910388209170242875642230723299;
    
    bytes32 store_p; // storage slot: 0xa16a46d94261c7517cc8ff89f61c0ce93598e3c849801011dee649a6a557d100
    address public unresolved_fbfa77cf; // storage slot: 0xe96e0807fbda2024e95d3f0675132ba815b3f1cf4543926d86b2da7dfa6fd801
    bytes32 store_o; // storage slot: 0xe96e0807fbda2024e95d3f0675132ba815b3f1cf4543926d86b2da7dfa6fd801
    uint256 store_i; // storage slot: 0xe96e0807fbda2024e95d3f0675132ba815b3f1cf4543926d86b2da7dfa6fd802
    bytes32 store_d; // storage slot: 0xe96e0807fbda2024e95d3f0675132ba815b3f1cf4543926d86b2da7dfa6fd803
    address store_e; // storage slot: var_a
    bytes32 store_q; // storage slot: var_e
    uint256 tstore_a; // storage slot: unknown
    uint64 store_j; // storage slot: var_a
    uint8 store_k; // storage slot: var_a
    uint8 store_m; // storage slot: var_a
    
    mapping(address => uint8) storage_map_a; // storage slot: 0x448256db8f8fb95ee3eaaf89c1051414494e85cebb6057fcf996cc3d0ccfb456
    mapping(address => uint8) storage_map_n; // storage slot: 0xab71e3f32666744d246edff3f96e4bdafee2e9867098cdd118a979a7464786a8
    mapping(address => uint8) storage_map_f; // storage slot: 0xb7db2dd08fcb62d0c9e08c51941cae53c267786a0b75803fb7960902fc8ef97d
    mapping(address => bytes32) storage_map_h; // storage slot: 0xe96e0807fbda2024e95d3f0675132ba815b3f1cf4543926d86b2da7dfa6fd804
    mapping(uint256 => uint8) storage_map_c; // storage slot: 0xe96e0807fbda2024e95d3f0675132ba815b3f1cf4543926d86b2da7dfa6fd805
    mapping(uint256 => mapping(address => bytes32)) storage_map_l; // storage slot: var_b
    mapping(uint256 => mapping(address => bytes32)) store_g; // storage slot: var_a
    
    error CustomError_00000000();
    event Event_2f878811();
    event Event_45cbe0e9();
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_861b3fa0();
    event Event_f6391f5c();
    event ManagerUpdated(address, address);
    event RescueERC20(address, address, uint256);
    event RescueETH(address, uint256);
    event VaultUpdated(address, address);
    
    /// @custom:selector    0x6ff1c9bc
    /// @custom:signature   emergencyWithdraw(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function emergencyWithdraw(address arg0) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        uint256 var_a = var_a;
        require(storage_map_a[msg.sender].field_0, CustomError_e2517d3f());
        require(!tstore_a, CustomError_3ee5aeb5());
        tstore_a = 0x01;
        require(unresolved_fbfa77cf, CustomError_d92e233d());
        if (arg0 == 0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee) {
            if (arg0 != 0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee) {
                (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
                require(success);
                if (success) {
                    if (!(var_f + 0x20 > 0xffffffffffffffff | var_f + 0x20 < var_f)) {
                        uint256 var_f = var_f + 0x20;
                        require(var_f + 0x20 - var_f >= 0x20);
                        if (var_h) {
                            (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(unresolved_fbfa77cf, var_h, var_j); // call
                            if (!(success & 0xa9059cbb00000000000000000000000000000000000000000000000000000000 == 0x01)) {
                                require(!(!success & 0x01));
                                require(!ret0.length & arg0.code.length & success, CustomError_5274afe7());
                            } else {
                                require(success, CustomError_5274afe7());
                            }
                            emit RescueERC20(arg0, unresolved_fbfa77cf, var_h);
                        }
                        tstore_a = 0;
                    }
                } else {
                    tstore_a = 0;
                }
            } else {
                if (address(this).balance) {
                    payable(address(unresolved_fbfa77cf)).transfer(address(this).balance);
                    if (!ret0.length) {
                        require(success, CustomError_b12d13eb());
                        emit RescueETH(unresolved_fbfa77cf, address(this).balance);
                        tstore_a = 0;
                    }
                } else {
                    tstore_a = 0;
                }
            }
        }
    }
    
    /// @custom:selector    0x50aaef5a
    /// @custom:signature   executedAttestationIds(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function executedAttestationIds(uint256 arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_c[arg0].field_0;
        var_d = storage_map_c[arg0].field_8;
        return abi.encodePacked(var_c, var_d);
    }
    
    /// @custom:selector    0x76ce2dad
    /// @custom:signature   executionId() public view returns (uint256)
    function executionId() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_d;
    }
    
    /// @custom:selector    0x481c6a75
    /// @custom:signature   manager() public view returns (address)
    function manager() public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_e;
    }
    
    /// @custom:selector    0xd0ebdbe7
    /// @custom:signature   setManager(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setManager(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(storage_map_f[msg.sender].field_0, CustomError_e2517d3f());
        require(arg0, CustomError_d92e233d());
        require(arg0 != store_e, CustomError_a741a045());
        store_g = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g | arg0;
        emit ManagerUpdated(store_e, arg0);
        return ;
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)));
        if ((arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) != 0x5a05180f00000000000000000000000000000000000000000000000000000000) {
            if ((arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) != 0x7965db0b00000000000000000000000000000000000000000000000000000000) {
                return 0x01ffc9a700000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
            } else {
                return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x7965db0b00000000000000000000000000000000000000000000000000000000;
            }
        } else {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x5a05180f00000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x02fdb21a
    /// @custom:signature   Unresolved_02fdb21a(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_02fdb21a(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_h[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x05e4797d
    /// @custom:signature   Unresolved_05e4797d(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_05e4797d(uint256 arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(storage_map_f[msg.sender].field_0, CustomError_e2517d3f());
        require(arg0, CustomError_1bae0e78());
        require(store_i != arg0, CustomError_a741a045());
        store_i = arg0;
        emit Event_45cbe0e9(store_i, arg0);
    }
    
    /// @custom:selector    0x1460e390
    /// @custom:signature   Unresolved_1460e390(address arg0, address arg1, address arg2, address arg3, address arg4, address arg5) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1460e390(address arg0, address arg1, address arg2, address arg3, address arg4, address arg5) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xe0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        require(!(arg3 - arg3));
        require(!(arg4 - arg4));
        require(!(arg5 - arg5));
        require(store_j, CustomError_f92ee8a9());
        require(!address(this).code.length, CustomError_f92ee8a9());
        store_g = store_g & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 | 0x01;
        require(arg0, CustomError_d92e233d());
        require(arg1, CustomError_d92e233d());
        require(arg2, CustomError_d92e233d());
        require(arg3, CustomError_d92e233d());
        require(store_k, CustomError_d7e6bcf8());
        require(store_k, CustomError_d7e6bcf8());
        if (!(var_c + 0x40 > 0xffffffffffffffff | var_c + 0x40 < var_c)) {
            uint256 var_c = var_c + 0x40;
            if (!(var_c + 0x40 > 0xffffffffffffffff | var_c + 0x40 < var_c)) {
                require(store_k, CustomError_d7e6bcf8());
                require(store_k, CustomError_d7e6bcf8());
                if (var_i <= 0xffffffffffffffff && (store_g >> 0x01 < 0x20 != (store_g & 0x01) && 0x01 == (var_i > 0x1f))) {
                    store_g = (var_i << 0x01) + 0x01;
                }
            }
        }
    }
    
    /// @custom:selector    0x248a9ca3
    /// @custom:signature   Unresolved_248a9ca3(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_248a9ca3(uint256 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        uint256 var_a = var_a;
        var_c = store_g[var_a].field_1;
        return var_c;
    }
    
    /// @custom:selector    0x2f2ff15d
    /// @custom:signature   Unresolved_2f2ff15d(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f2ff15d(uint256 arg0, address arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        uint256 var_a = var_a;
        uint256 var_a = var_a;
        require(store_g[msg.sender][msg.sender].field_0, CustomError_e2517d3f());
        uint256 var_a = var_a;
        if (0 != !store_g[arg1][arg1].field_0) {
            store_g[arg0][arg1] = store_g[arg0][arg1] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
            emit Event_2f878811(arg0, arg1, msg.sender);
        }
    }
    
    /// @custom:selector    0x36568abe
    /// @custom:signature   Unresolved_36568abe(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_36568abe(uint256 arg0, address arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        require(!(arg1 - msg.sender), CustomError_6697b232());
        uint256 var_b = var_b;
        if (0 != storage_map_l[arg1][arg1].field_0) {
            storage_map_l[arg0][arg1] = storage_map_l[arg0][arg1] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
            emit Event_f6391f5c(arg0, arg1, msg.sender);
            uint256 var_b = var_b;
        }
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public payable
    function Unresolved_3f4ba83a() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(storage_map_f[msg.sender].field_0, CustomError_e2517d3f());
        require(store_m, CustomError_8dfc202b());
        store_g = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_g;
        emit Event_5db9ee0a(msg.sender);
    }
    
    /// @custom:selector    0x462d7da5
    /// @custom:signature   Unresolved_462d7da5(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_462d7da5(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(storage_map_f[msg.sender].field_0, CustomError_e2517d3f());
        require(arg0, CustomError_d92e233d());
        require(storage_map_h[arg0].field_0, CustomError_a741a045());
        storage_map_h[arg0] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_h[arg0];
        emit Event_861b3fa0(arg0, 0);
    }
    
    /// @custom:selector    0x4f1ef286
    /// @custom:signature   Unresolved_4f1ef286(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f1ef286(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(arg1 + 0x23 < msg.data.length);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_d) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_d = msg.data[0x04 + arg1];
            require(arg1 + 0x24 + msg.data[0x04 + arg1] <= msg.data.length);
            require(0x2aa5eccd58a90fc5454b2395f7a3a8bdc79b9982 == address(this), CustomError_e07c8dba());
            require(0x2aa5eccd58a90fc5454b2395f7a3a8bdc79b9982 != address(this), CustomError_e07c8dba());
            uint256 var_a = var_a;
            require(storage_map_n[msg.sender].field_0, CustomError_e2517d3f());
            (bool success, bytes memory ret0) = address(msg.sender).proxiableUUID(); // staticcall
            if (success) {
                if (!(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c)) {
                    uint256 var_c = var_c + 0x20;
                    require(var_c + 0x20 - var_c < 0x20, CustomError_4c9c8ce3());
                }
            } else {
                if (success) {
                    revert CustomError_aa1d49a4();
                } else {
                    revert CustomError_4c9c8ce3();
                }
            }
        }
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_m;
    }
    
    /// @custom:selector    0x6817031b
    /// @custom:signature   Unresolved_6817031b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6817031b(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(storage_map_f[msg.sender].field_0, CustomError_e2517d3f());
        require(arg0, CustomError_d92e233d());
        require(arg0 != unresolved_fbfa77cf, CustomError_a741a045());
        store_o = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_o | arg0;
        emit VaultUpdated(unresolved_fbfa77cf, arg0);
    }
    
    /// @custom:selector    0x801e6da3
    /// @custom:signature   Unresolved_801e6da3(uint256 arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    function Unresolved_801e6da3(uint256 arg0, uint256 arg1, uint256 arg2) public pure {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x0180);
        require(0x0140 <= msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc);
        require(arg10 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg10] <= 0xffffffffffffffff);
        require(arg11 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public payable returns (uint256)
    function Unresolved_8456cb59() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        uint256 var_a = var_a;
        require(storage_map_a[msg.sender].field_0, CustomError_e2517d3f());
        require(!store_m, CustomError_d93c0665());
        store_g = store_g & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
        emit Event_62e78cea(msg.sender);
        return ;
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view
    function Unresolved_84b0196e() public view {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!store_p, "EIP712: Uninitialized");
        if (store_q >> 0x01 < 0x20 != (store_q & 0x01) && !(var_g + (0x20 + var_g - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (0x20 + var_g - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
            uint256 var_g = var_g + (0x20 + var_g - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            if (store_q >> 0x01 < 0x20 != (store_q & 0x01) && (0x01 == (store_q & 0x01) && !(var_g + (0x20 + var_g - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (0x20 + var_g - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g))) {
                uint256 var_g = var_g + (0x20 + var_g - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            }
        }
    }
    
    /// @custom:selector    0x9010d07c
    /// @custom:signature   Unresolved_9010d07c(uint256 arg0, uint256 arg1) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_9010d07c(uint256 arg0, uint256 arg1) public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        uint256 var_a = var_a;
        if (arg1 < store_g[var_a]) {
            var_a = keccak256(var_a, var_a);
            var_d = store_g[var_a][arg1].field_0;
            return var_d;
        }
    }
    
    /// @custom:selector    0x91d14854
    /// @custom:signature   Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        uint256 var_a = var_a;
        var_c = store_g[arg1][arg1].field_0;
        return var_c;
    }
    
    /// @custom:selector    0xa3246ad3
    /// @custom:signature   Unresolved_a3246ad3(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_a3246ad3(uint256 arg0) public view returns (bytes memory) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        uint256 var_a = var_a;
        if (!(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
            return abi.encodePacked(0x20, var_h);
        }
    }
    
    /// @custom:selector    0xa5bd5847
    /// @custom:signature   Unresolved_a5bd5847(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a5bd5847(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        uint256 var_a = var_a;
        require(storage_map_a[msg.sender].field_0, CustomError_e2517d3f());
        require(arg0, CustomError_d92e233d());
        require(!storage_map_h[arg0].field_0, CustomError_a741a045());
        storage_map_h[arg0] = storage_map_h[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
        emit Event_861b3fa0(arg0, 0x01);
        return ;
    }
    
    /// @custom:selector    0xca15c873
    /// @custom:signature   Unresolved_ca15c873(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ca15c873(uint256 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        uint256 var_a = var_a;
        var_c = store_g[var_a];
        return var_c;
    }
    
    /// @custom:selector    0xd0e6ceb0
    /// @custom:signature   Unresolved_d0e6ceb0(uint256 arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    function Unresolved_d0e6ceb0(uint256 arg0, uint256 arg1, uint256 arg2) public pure {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x0180);
        require(0x0140 <= msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc);
        require(arg10 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg10] <= 0xffffffffffffffff);
        require(arg11 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xd547741f
    /// @custom:signature   Unresolved_d547741f(uint256 arg0, address arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d547741f(uint256 arg0, address arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        uint256 var_a = var_a;
        uint256 var_a = var_a;
        require(store_g[msg.sender][msg.sender].field_0, CustomError_e2517d3f());
        uint256 var_a = var_a;
        if (0 != store_g[arg1][arg1].field_0) {
            store_g[arg0][arg1] = store_g[arg0][arg1] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
            emit Event_f6391f5c(arg0, arg1, msg.sender);
            uint256 var_a = var_a;
            if (0 == store_g[arg1].field_1[arg1]) {
                return ;
            }
        }
        return ;
    }
}