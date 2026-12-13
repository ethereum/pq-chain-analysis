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
    string public unresolved_06fdde03; // storage slot: 0x02
    string public unresolved_95d89b41; // storage slot: 0x03
    bytes32[] store_j; // storage slot: 0x0a
    address public unresolved_8da5cb5b; // storage slot: 0x0c
    bytes32 store_q; // storage slot: 0x0c
    bytes public unresolved_6c0360eb; // storage slot: 0x0d
    uint256 store_v; // storage slot: 0x0e
    uint256 store_x; // storage slot: 0x0f
    bytes public unresolved_e8a3d485; // storage slot: 0x10
    uint256 public unresolved_13faede6; // storage slot: 0x11
    uint256 public unresolved_d5abeb01; // storage slot: 0x12
    uint256 public unresolved_239c70ae; // storage slot: 0x13
    uint256 public unresolved_ba7d2c76; // storage slot: 0x14
    bytes32 store_e; // storage slot: 0x15
    uint8 store_p; // storage slot: 0x15
    bytes32 store_r; // storage slot: 0x17
    uint8 store_w; // storage slot: 0x17
    
    mapping(uint256 => bytes) storage_map_l; // storage slot: 0x01
    mapping(uint256 => address) public unresolved_6352211e; // storage slot: 0x04
    mapping(address => bytes) storage_map_m; // storage slot: 0x05
    mapping(uint256 => bytes32) storage_map_g; // storage slot: 0x06
    mapping(address => mapping(address => bytes32)) storage_map_h; // storage slot: 0x07
    mapping(address => mapping(uint256 => bytes)) storage_map_n; // storage slot: 0x08
    mapping(address => uint256) public unresolved_18cae269; // storage slot: 0x16
    
    event Event_17307eab();
    event Event_8be0079c();
    event Event_8c5be1e5();
    
    /// @custom:selector    0x12065fe0
    /// @custom:signature   getBalance() public view returns (uint256)
    function getBalance() public view returns (uint256) {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        return address(this).balance;
    }
    
    /// @custom:selector    0x89868610
    /// @custom:signature   interestPayments(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function interestPayments(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        if (0x01 < unresolved_d5abeb01 && unresolved_6352211e[0x01].field_0) {
            require(unresolved_6352211e[0x01].field_0, "ERC721: owner query for nonexistent token");
            payable(address(unresolved_6352211e[0x01].field_0.field_0)).transfer(arg0);
            require(success, "insufficient funds!");
        }
    }
    
    /// @custom:selector    0x94d036f8
    /// @custom:signature   replenishBalance() public view
    function replenishBalance() public view {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
    }
    
    /// @custom:selector    0x7f00c7a6
    /// @custom:signature   setmaxMintAmount(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setmaxMintAmount(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        unresolved_239c70ae = arg0;
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if (0x780e9d6300000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
            return 0x780e9d6300000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        } else {
            if (0x80ac58cd00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
                return 0x80ac58cd00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
            } else {
                if (0x2a55205a00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
                    return 0x2a55205a00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
                } else {
                    return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
                }
            }
        }
    }
    
    /// @custom:selector    0x02329a29
    /// @custom:signature   Unresolved_02329a29(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_02329a29(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        store_e = arg0 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_e;
    }
    
    /// @custom:selector    0x081812fc
    /// @custom:signature   Unresolved_081812fc(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_081812fc(uint256 arg0) public view returns (address) {
        require(unresolved_6352211e[arg0].field_0, "ERC721: approved query for nonexistent token");
        return storage_map_g[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public {
        require(true);
        require(unresolved_6352211e[arg1].field_0, "ERC721: owner query for nonexistent token");
        require(arg0 != unresolved_6352211e[arg1].field_0.field_0, "ERC721: approval to current owner");
        require(unresolved_6352211e[arg1].field_0.field_0 != msg.sender, "ERC721: approve caller is not owner nor approved for all");
        require(storage_map_h[unresolved_6352211e[arg1].field_0.field_0][msg.sender].field_0, "ERC721: approve caller is not owner nor approved for all");
        storage_map_g[arg1] = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_g[arg1];
        require(unresolved_6352211e[arg1].field_0, "ERC721: owner query for nonexistent token");
        emit Event_8c5be1e5(unresolved_6352211e[arg1].field_0.field_0, arg0, arg1);
    }
    
    /// @custom:selector    0x18160ddd
    /// @custom:signature   Unresolved_18160ddd() public view returns (uint256)
    function Unresolved_18160ddd() public view returns (uint256) {
        return store_j;
    }
    
    /// @custom:selector    0x1c83c632
    /// @custom:signature   Unresolved_1c83c632(uint256 arg0, bool arg1) public returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_1c83c632(uint256 arg0, bool arg1) public returns (bool) {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_c = msg.data[0x04 + arg0 + 0x20:0x04 + arg0 + 0x20 + msg.data[0x04 + arg0]];
            require(arg1 == uint8(arg1));
            uint256 var_a = var_a + 0x49;
            if (0x41 != var_j) {
                if (0x1b <= ~(var_l >> 0xff) && 0x1b != uint8(0x1b + (var_l >> 0xff))) {
                    uint256 var_a = var_a + 0x20;
                    require(memory[0x20]);
                }
            } else {
                if (var_l <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                    uint256 var_a = var_a + 0x20;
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
                            if (0 != msg.sender) {
                                return abi.encodePacked(0, 0);
                            } else {
                                return abi.encodePacked(0, 0x01);
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x2a55205a
    /// @custom:signature   Unresolved_2a55205a(uint256 arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_2a55205a(uint256 arg0, uint256 arg1) public view returns (bytes memory) {
        if (!(arg1 & uint96(var_f) > type(uint256).max / arg1)) {
            return abi.encodePacked(address(var_h), arg1 * uint96(var_f) / 0x2710);
        }
    }
    
    /// @custom:selector    0x2f745c59
    /// @custom:signature   Unresolved_2f745c59(address arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_2f745c59(address arg0, uint256 arg1) public view returns (uint256) {
        require(true);
        require(arg0, "ERC721: balance query for the zero address");
        require(arg1 < storage_map_m[arg0], "ERC721Enumerable: owner index out of bounds");
        return storage_map_n[arg0][arg1];
    }
    
    /// @custom:selector    0x3c952764
    /// @custom:signature   Unresolved_3c952764(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_3c952764(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        store_e = 0x010000 * arg0 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ffff & store_e;
        if (!uint8((0x010000 * arg0 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ffff & store_e) / 0x010000)) {
            unresolved_239c70ae = 0x0a;
        } else {
            unresolved_239c70ae = 0x01;
        }
    }
    
    /// @custom:selector    0x3ccfd60b
    /// @custom:signature   Unresolved_3ccfd60b() public
    function Unresolved_3ccfd60b() public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        payable(address(unresolved_8da5cb5b)).transfer(address(this).balance);
        require(success);
    }
    
    /// @custom:selector    0x42842e0e
    /// @custom:signature   Unresolved_42842e0e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_42842e0e(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x44a0d68a
    /// @custom:signature   Unresolved_44a0d68a(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_44a0d68a(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        unresolved_13faede6 = arg0;
    }
    
    /// @custom:selector    0x4f6ccce7
    /// @custom:signature   Unresolved_4f6ccce7(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4f6ccce7(uint256 arg0) public view returns (uint256) {
        require(arg0 < store_j, "ERC721Enumerable: global index out of bounds");
        if (arg0 < store_j) {
            return store_j[arg0];
        }
    }
    
    /// @custom:selector    0x51830227
    /// @custom:signature   Unresolved_51830227() public view returns (bool)
    function Unresolved_51830227() public view returns (bool) {
        return uint8(store_e / 0x0100);
    }
    
    /// @custom:selector    0x55f804b3
    /// @custom:signature   Unresolved_55f804b3(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_55f804b3(uint256 arg0) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg0 + 0x1f);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
            if ((unresolved_6c0360eb & 0x01) != (unresolved_6c0360eb >> 0x01 < 0x20)) {
                unresolved_6c0360eb = 0x01 + (var_f + var_f);
            }
        }
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        return store_p;
    }
    
    /// @custom:selector    0x6f8b44b0
    /// @custom:signature   Unresolved_6f8b44b0(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6f8b44b0(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        unresolved_d5abeb01 = arg0;
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   Unresolved_70a08231(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_70a08231(address arg0) public view returns (uint256) {
        require(true);
        require(arg0, "ERC721: balance query for the zero address");
        return storage_map_m[arg0];
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        store_q = store_q & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x89055754
    /// @custom:signature   Unresolved_89055754(uint256 arg0) public returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_89055754(uint256 arg0) public returns (bool) {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_c = msg.data[0x04 + arg0 + 0x20:0x04 + arg0 + 0x20 + msg.data[0x04 + arg0]];
            uint256 var_a = var_a + 0x49;
            if (0x41 != var_j) {
                if (0x1b <= ~(var_l >> 0xff) && 0x1b != uint8(0x1b + (var_l >> 0xff))) {
                    uint256 var_a = var_a + 0x20;
                    require(memory[0x20]);
                }
            } else {
                if (var_l <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                    uint256 var_a = var_a + 0x20;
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
                            if (0 != msg.sender) {
                                return false;
                            } else {
                                return true;
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x938e3d7b
    /// @custom:signature   Unresolved_938e3d7b(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_938e3d7b(uint256 arg0) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg0 + 0x1f);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
            if ((unresolved_e8a3d485 & 0x01) != (unresolved_e8a3d485 >> 0x01 < 0x20)) {
                unresolved_e8a3d485 = 0x01 + (var_f + var_f);
            }
        }
    }
    
    /// @custom:selector    0x9c70b512
    /// @custom:signature   Unresolved_9c70b512() public view returns (bool)
    function Unresolved_9c70b512() public view returns (bool) {
        return uint8(store_e / 0x010000);
    }
    
    /// @custom:selector    0xa22cb465
    /// @custom:signature   Unresolved_a22cb465(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a22cb465(address arg0, uint256 arg1) public {
        require(true);
        require(msg.sender != arg0, "ERC721: approve to caller");
        storage_map_h[msg.sender][arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_h[msg.sender][arg0];
        emit Event_17307eab(msg.sender, arg0, arg1);
    }
    
    /// @custom:selector    0xa475b5dd
    /// @custom:signature   Unresolved_a475b5dd() public
    function Unresolved_a475b5dd() public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        store_e = 0x0100 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_e;
    }
    
    /// @custom:selector    0xb88d4fde
    /// @custom:signature   Unresolved_b88d4fde(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b88d4fde(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xc87b56dd
    /// @custom:signature   Unresolved_c87b56dd(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c87b56dd(uint256 arg0) public view {
        require(unresolved_6352211e[arg0].field_0, "ERC721Metadata: URI query for nonexistent token");
    }
    
    /// @custom:selector    0xd0eb26b0
    /// @custom:signature   Unresolved_d0eb26b0(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d0eb26b0(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        unresolved_ba7d2c76 = arg0;
    }
    
    /// @custom:selector    0xda3ef23f
    /// @custom:signature   Unresolved_da3ef23f(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_da3ef23f(uint256 arg0) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg0 + 0x1f);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
            if ((store_v & 0x01) != (store_v >> 0x01 < 0x20)) {
                store_v = 0x01 + (var_f + var_f);
            }
        }
    }
    
    /// @custom:selector    0xdb7fd408
    /// @custom:signature   Unresolved_db7fd408(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_db7fd408(uint256 arg0, uint256 arg1) public payable {
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_c = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
            require(!store_p, "the contract is paused");
            require(arg0 > 0, "need to mint at least 1 NFT");
            if (store_j <= ~arg0) {
                require(store_j + arg0 <= unresolved_d5abeb01, "max NFT limit exceeded");
                if (msg.sender != unresolved_8da5cb5b) {
                    uint256 var_a = var_a + 0x49;
                    if (0x41 != var_m) {
                        if (0x1b <= ~(var_o >> 0xff) && 0x1b != uint8(0x1b + (var_o >> 0xff))) {
                            uint256 var_a = var_a + 0x20;
                            require(memory[0x20]);
                        }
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
                                if (0 != msg.sender) {
                                    uint256 var_a = var_a + 0x49;
                                    if (0x41 != var_m) {
                                        if (0x1b <= ~(var_o >> 0xff) && 0x1b != uint8(0x1b + (var_o >> 0xff))) {
                                            uint256 var_a = var_a + 0x20;
                                            require(memory[0x20]);
                                        }
                                    } else {
                                        if (var_o <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                                            uint256 var_a = var_a + 0x20;
                                            require(memory[0x20]);
                                        } else {
                                            if (0x03 <= 0x04) {
                                                require(0x03 != 0, "user is not whitelisted");
                                                if (0x03 <= 0x04) {
                                                    require(0x03 != 0x01, "ECDSA: invalid signature");
                                                    if (0x03 <= 0x04) {
                                                        require(0x03 != 0x02, "ECDSA: invalid signature length");
                                                        require(0x03 > 0x04, "ECDSA: invalid signature 's' value");
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    if (unresolved_18cae269[msg.sender] <= ~arg0) {
                                        require(unresolved_18cae269[msg.sender] + arg0 <= 0x02, "max NFT per address exceeded");
                                        require(arg0 <= 0x02, "max mint amount per session exceeded");
                                        if (!(unresolved_13faede6 & arg0 > type(uint256).max / unresolved_13faede6)) {
                                            require(msg.value >= unresolved_13faede6 * arg0, "insufficient funds!");
                                            if (0x01 <= arg0 && unresolved_18cae269[msg.sender] != type(uint256).max) {
                                                unresolved_18cae269[msg.sender] += 0x01;
                                                if (store_j <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe) {
                                                    require(msg.sender, "ERC721: mint to the zero address");
                                                    if (!unresolved_6352211e[store_j + 0x01].field_0) {
                                                        revert("ERC721: balance query for the zero address");
                                                    } else {
                                                        revert("ERC721: token already minted");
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
    
    /// @custom:selector    0xe985e9c5
    /// @custom:signature   Unresolved_e985e9c5(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e985e9c5(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xf2c4ce1e
    /// @custom:signature   Unresolved_f2c4ce1e(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f2c4ce1e(uint256 arg0) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg0 + 0x1f);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
            if ((store_x & 0x01) != (store_x >> 0x01 < 0x20)) {
                store_x = 0x01 + (var_f + var_f);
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
        store_q = arg0 | store_q & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
    }
    
    /// @custom:selector    0x438b6300
    /// @custom:signature   walletOfOwner(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function walletOfOwner(address arg0) public view returns (bytes memory) {
        require(true);
        require(arg0, "ERC721: balance query for the zero address");
        if (storage_map_m[arg0] <= 0xffffffffffffffff) {
            if (0 >= storage_map_m[arg0]) {
                return abi.encodePacked(0x20, var_h);
            } else {
                require(arg0, "ERC721: balance query for the zero address");
                require(0 < storage_map_m[arg0], "ERC721Enumerable: owner index out of bounds");
            }
        }
    }
}