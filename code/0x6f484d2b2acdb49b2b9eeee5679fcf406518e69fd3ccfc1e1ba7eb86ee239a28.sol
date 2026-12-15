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
    
    string public unresolved_06fdde03; // storage slot: 0x65
    string public unresolved_95d89b41; // storage slot: 0x66
    bytes32 store_j; // storage slot: 0x97
    uint8 store_i; // storage slot: 0x97
    address public unresolved_8da5cb5b; // storage slot: 0xc9
    bytes32 store_o; // storage slot: 0xc9
    uint256 store_t; // storage slot: 0x015f
    uint256 store_m; // storage slot: 0x0160
    uint256 store_s; // storage slot: 0x0161
    address store_r; // storage slot: 0x0162
    bytes32 store_b; // storage slot: 0x0162
    uint8 store_g; // storage slot: 0x4910fdfa16fed3260ed0e7147f7cc6da11a60208b5b9406d12a635614ffd9143
    address store_f; // storage slot: var_a
    address store_k; // storage slot: var_e
    bytes32 store_h; // storage slot: var_a
    bytes32 store_l; // storage slot: var_e
    
    mapping(bytes32 => bytes32) storage_map_d; // storage slot: 0x67
    mapping(address => uint256) public unresolved_70a08231; // storage slot: 0x68
    mapping(uint256 => bytes32) storage_map_e; // storage slot: 0x69
    mapping(address => mapping(address => bytes32)) storage_map_q; // storage slot: 0x6a
    
    event Event_17307eab();
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_8be0079c();
    event Event_8c5be1e5();
    event Event_bc7cd75a();
    event Mint(address, uint256, uint256);
    event Transfer(address, address, uint256);
    
    /// @custom:selector    0xaad2b723
    /// @custom:signature   changeSigner(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function changeSigner(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        store_b = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if (0x80ac58cd00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
            return 0x80ac58cd00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        } else {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x081812fc
    /// @custom:signature   Unresolved_081812fc(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_081812fc(uint256 arg0) public view returns (address) {
        require(storage_map_d[arg0].field_0, "ERC721: approved query for nonexistent token");
        return storage_map_e[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public {
        require(true);
        require(!arg0);
        storage_map_e[arg1] = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_e[arg1];
        require(storage_map_d[arg1].field_0, "ERC721: owner query for nonexistent token");
        emit Event_8c5be1e5(storage_map_d[arg1].field_0.field_0, arg0, arg1);
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0, address arg1) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0, address arg1) public pure {
        require(true);
        require(true);
    }
    
    /// @custom:selector    0x3659cfe6
    /// @custom:signature   Unresolved_3659cfe6(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3659cfe6(address arg0) public {
        require(true);
        require(0x948ea9a7128d864e3b39ec4d61ffaca4d8d06610 != address(this), "Function must be called through delegatecall");
        require(store_f == 0x948ea9a7128d864e3b39ec4d61ffaca4d8d06610, "Function must be called through active proxy");
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        uint256 var_c = var_c + 0x20;
        if (!store_g) {
            require(arg0.code.length);
            (bool success, bytes memory ret0) = address(arg0).proxiableUUID(); // staticcall
            if (!success) {
                require(success, "ERC1967Upgrade: new implementation is not UUPS");
                uint256 var_a = var_a;
                require(0 == var_a, "ERC1967Upgrade: unsupported proxiableUUID");
                require(address(0x077c).code.length, "ERC1967: new implementation is not a contract");
                store_h = 0x077c | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                emit Event_bc7cd75a(0x077c);
                if (var_e > 0 && var_e > 0) {
                    require(address(0x077c).code.length, "Address: delegate call to non-contract");
                    (bool success, bytes memory ret0) = address(0x077c).Unresolved_(memory[var_c:var_c + (var_e + var_c - var_c)]); // delegatecall
                    if (ret0.length == 0) {
                        if (!success) {
                            require(var_g, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                        }
                    } else {
                        require(success);
                    }
                }
            } else {
                uint256 var_c = var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                require(var_c + ret0.length - var_c >= 0x20);
                uint256 var_a = var_a;
                require(var_k == var_a, "ERC1967Upgrade: unsupported proxiableUUID");
                require(arg0.code.length, "ERC1967: new implementation is not a contract");
                store_h = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                emit Event_bc7cd75a(arg0);
                require(var_k <= 0, "Address: delegate call to non-contract");
                revert("ERC1967Upgrade: new implementation is not UUPS");
            }
        } else {
            require(arg0.code.length, "ERC1967: new implementation is not a contract");
            store_h = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
        }
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public
    function Unresolved_3f4ba83a() public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        require(store_i, "Pausable: not paused");
        store_j = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_j;
        emit Event_5db9ee0a(msg.sender);
    }
    
    /// @custom:selector    0x42842e0e
    /// @custom:signature   Unresolved_42842e0e(address arg0, address arg1) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_42842e0e(address arg0, address arg1) public pure {
        require(true);
        require(true);
    }
    
    /// @custom:selector    0x4f1ef286
    /// @custom:signature   Unresolved_4f1ef286(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f1ef286(address arg0, uint256 arg1) public payable {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0x20 + (msg.data[0x04 + arg1] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (0x20 + (msg.data[0x04 + arg1] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            uint256 var_a = var_a + (0x20 + (msg.data[0x04 + arg1] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(0x948ea9a7128d864e3b39ec4d61ffaca4d8d06610 != address(this), "Function must be called through delegatecall");
            require(store_k == 0x948ea9a7128d864e3b39ec4d61ffaca4d8d06610, "Function must be called through active proxy");
            require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
            if (!store_g) {
                require(arg0.code.length);
                (bool success, bytes memory ret0) = address(arg0).proxiableUUID(); // staticcall
                if (!success) {
                    require(success, "ERC1967Upgrade: new implementation is not UUPS");
                    uint256 var_e = var_e;
                    require(0x01 == var_e, "ERC1967Upgrade: unsupported proxiableUUID");
                    require(address(0x0665).code.length, "ERC1967: new implementation is not a contract");
                    store_l = 0x0665 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_l;
                    emit Event_bc7cd75a(0x0665);
                    if (var_f > 0 && var_f > 0) {
                        require(address(0x0665).code.length, "Address: delegate call to non-contract");
                        (bool success, bytes memory ret0) = address(0x0665).Unresolved_(memory[var_a:var_a + (var_f + var_a - var_a)]); // delegatecall
                        if (ret0.length == 0) {
                            if (!success) {
                                require(var_h, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                            }
                        } else {
                            require(success);
                        }
                    }
                } else {
                    uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                    require(var_a + ret0.length - var_a >= 0x20);
                    uint256 var_e = var_e;
                    require(var_l == var_e, "ERC1967Upgrade: unsupported proxiableUUID");
                    require(arg0.code.length, "ERC1967: new implementation is not a contract");
                    store_l = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_l;
                    emit Event_bc7cd75a(arg0);
                    if (var_l > 0) {
                        require(var_l <= 0, "Address: delegate call to non-contract");
                    }
                    revert("ERC1967Upgrade: new implementation is not UUPS");
                }
            } else {
                require(arg0.code.length, "ERC1967: new implementation is not a contract");
                store_l = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_l;
            }
        }
    }
    
    /// @custom:selector    0x55f804b3
    /// @custom:signature   Unresolved_55f804b3(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_55f804b3(uint256 arg0) public {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0x20 + (msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (0x20 + (msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
            if ((store_m & 0x01) != (store_m / 0x02 < 0x20)) {
                store_m = 0x01 + (var_f + var_f);
            }
        }
    }
    
    /// @custom:selector    0x5c6d8da1
    /// @custom:signature   Unresolved_5c6d8da1(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_5c6d8da1(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0x20 + (msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (0x20 + (msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            require(arg1 <= 0xffffffffffffffff);
        }
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        return store_i;
    }
    
    /// @custom:selector    0x6352211e
    /// @custom:signature   Unresolved_6352211e(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6352211e(uint256 arg0) public view returns (address) {
        require(storage_map_d[arg0].field_0, "ERC721: owner query for nonexistent token");
        return storage_map_d[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        store_o = store_o & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public
    function Unresolved_8456cb59() public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        require(!store_i, "Pausable: paused");
        store_j = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_j;
        emit Event_62e78cea(msg.sender);
    }
    
    /// @custom:selector    0x97aba7f9
    /// @custom:signature   Unresolved_97aba7f9(uint256 arg0, uint256 arg1) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_97aba7f9(uint256 arg0, uint256 arg1) public returns (uint256) {
        if (!msg.value) {
            require(arg1 <= 0xffffffffffffffff);
            if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0x20 + (msg.data[0x04 + arg1] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (0x20 + (msg.data[0x04 + arg1] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
                uint256 var_a = var_a + (0x20 + (msg.data[0x04 + arg1] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                uint256 var_c = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
                if (0x41 != var_g) {
                    if (0x1b <= ~(var_h >> 0xff) && 0x1b != uint8(0x1b + (var_h >> 0xff))) {
                        uint256 var_a = 0x20 + var_a;
                        require(memory[0x20]);
                    }
                } else {
                    if (var_h <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                        uint256 var_a = 0x20 + var_a;
                        require(memory[0x20]);
                    } else {
                        if (0x03 <= 0x04) {
                            if (0x03 != 0) {
                                if (0x03 <= 0x04) {
                                    require(0x03 != 0x01, "ECDSA: invalid signature");
                                    if (0x03 <= 0x04) {
                                        require(0x03 != 0x02, "ECDSA: invalid signature length");
                                        require(0x03 > 0x04, "ECDSA: invalid signature 's' value");
                                    }
                                }
                            } else {
                                return 0;
                            }
                        }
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
        require(!arg1);
        require(msg.sender != arg0, "ERC721: approve to caller");
        storage_map_q[msg.sender][arg0] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_q[msg.sender][arg0];
        emit Event_17307eab(msg.sender, arg0, 0);
    }
    
    /// @custom:selector    0xacd379cc
    /// @custom:signature   Unresolved_acd379cc(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_acd379cc(uint256 arg0, uint256 arg1) public {
        if (!msg.value) {
            require(arg1 <= 0xffffffffffffffff);
            if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0x20 + (msg.data[0x04 + arg1] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (0x20 + (msg.data[0x04 + arg1] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
                uint256 var_a = var_a + (0x20 + (msg.data[0x04 + arg1] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                uint256 var_c = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
                if (0x41 != var_g) {
                    if (0x1b <= ~(var_h >> 0xff) && 0x1b != uint8(0x1b + (var_h >> 0xff))) {
                        uint256 var_a = 0x20 + var_a;
                        require(memory[0x20]);
                    }
                } else {
                    if (var_h <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                        uint256 var_a = 0x20 + var_a;
                        require(memory[0x20]);
                    } else {
                        if (0x03 <= 0x04) {
                            if (0x03 != 0) {
                                if (0x03 <= 0x04) {
                                    require(0x03 != 0x01, "ECDSA: invalid signature");
                                    if (0x03 <= 0x04) {
                                        require(0x03 != 0x02, "ECDSA: invalid signature length");
                                        require(0x03 > 0x04, "ECDSA: invalid signature 's' value");
                                    }
                                }
                            } else {
                                require(0 == store_r);
                                if ((store_s & 0x01) != (store_s / 0x02 < 0x20)) {
                                    uint256 var_a = 0x14 + (0x20 + var_a) + store_s / 0x02;
                                    require(keccak256(memory[0x20 + var_a:0x20 + var_a + var_g]) == arg0);
                                    require(msg.sender, "ERC721: balance query for the zero address");
                                    require(!unresolved_70a08231[msg.sender]);
                                    store_t += 0x01;
                                    require(msg.sender, "ERC721: mint to the zero address");
                                    require(!storage_map_d[store_t].field_0, "ERC721: token already minted");
                                    require(!store_i, "Pausable: paused");
                                    require(msg.sender, "ERC721: balance query for the zero address");
                                    require(!unresolved_70a08231[msg.sender], "Cannot transfer token");
                                    if (unresolved_70a08231[msg.sender] <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe) {
                                        unresolved_70a08231[msg.sender] += 0x01;
                                        storage_map_d[store_t] = msg.sender | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_d[store_t];
                                        emit Transfer(0, msg.sender, store_t);
                                        emit Mint(msg.sender, store_t, block.number);
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0xb88d4fde
    /// @custom:signature   Unresolved_b88d4fde(address arg0, address arg1) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b88d4fde(address arg0, address arg1) public pure {
        require(true);
        require(true);
    }
    
    /// @custom:selector    0xc87b56dd
    /// @custom:signature   Unresolved_c87b56dd(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c87b56dd(uint256 arg0) public view {
        revert();
    }
    
    /// @custom:selector    0xda9ab565
    /// @custom:signature   Unresolved_da9ab565(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_da9ab565(uint256 arg0) public {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0x20 + (msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (0x20 + (msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
            if ((store_s & 0x01) != (store_s / 0x02 < 0x20)) {
                store_s = 0x01 + (var_f + var_f);
            }
        }
    }
    
    /// @custom:selector    0xe985e9c5
    /// @custom:signature   Unresolved_e985e9c5(address arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e985e9c5(address arg0, address arg1) public view returns (bool) {
        require(true);
        require(true);
        return storage_map_q[arg0][arg1].field_0;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        require(arg0, "Ownable: new owner is the zero address");
        store_o = arg0 | store_o & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
    }
}