// heimdall 0.9.2 (decompile), runtime code of 0x3fb287d2b9a433c4cda02cd1622c48032a1eba90, read at block 26,679,000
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
    uint256 public constant unresolved_89a30271 = 917551056842671309452305380979543736893630245704;
    uint256 public constant unresolved_ccd34cd5 = 1000000000000000000;
    uint256 public constant unresolved_8f10369a = 14500000000000000000;
    uint256 public constant unresolved_541bcb76 = 180374059643543449999388718682590567161426737540;
    uint256 public constant unresolved_529704e4 = 486401887130712880835087183761819226613961925134;
    uint256 public constant unresolved_70abf808 = 1000000000000000000000000;
    uint256 public constant unresolved_e24b85e7 = 854506163767955309106753415133821742388812760270;
    uint256 public constant unresolved_ed338ff1 = 1774895400;
    uint256 public constant unresolved_1cbaee2d = 1748716200;
    uint256 public constant unresolved_e9d8280c = 314366280520380085212010435768059063829494370906;
    uint256 public constant unresolved_404cd855 = 544110644340816939372220746866710871299132720153;
    uint256 public constant unresolved_c54e44eb = 1248875146012964071876423320777688075155124985543;
    uint256 public constant unresolved_ff6e5da8 = 133264814406006537432674261773379459674750145791;
    
    mapping(bytes32 => bytes32) storage_map_u;
    mapping(bytes32 => bytes32) storage_map_p;
    mapping(bytes32 => bytes32) storage_map_z;
    mapping(bytes32 => bytes32) storage_map_w;
    uint256 public unresolved_b2812faa;
    uint256 public unresolved_e9483ac0;
    mapping(bytes32 => bytes32) storage_map_y;
    bytes32 store_h;
    bytes32 store_s;
    mapping(bytes32 => bytes32) storage_map_x;
    mapping(bytes32 => bytes32) storage_map_t;
    uint256 public unresolved_6657687d;
    mapping(bytes32 => bytes32) storage_map_v;
    uint256 public unresolved_61a88204;
    bool public unresolved_d1d7422a;
    mapping(bytes32 => bytes32) storage_map_ab;
    bytes32 store_f;
    uint256 public unresolved_468350fc;
    uint256 public unresolved_519ee19e;
    mapping(bytes32 => bytes32) storage_map_aa;
    mapping(bytes32 => bytes32) storage_map_g;
    uint256 public unresolved_8a19c8bc;
    uint256 public unresolved_446a2ec8;
    address public unresolved_8da5cb5b;
    bool public unresolved_24aeeb74;
    uint256 public unresolved_3ae73259;
    uint256 public unresolved_9231cf74;
    bytes32 store_q;
    
    event Event_c75413bb();
    event Event_52db71cf();
    error CustomError_00000000();
    event Event_0e2fb031();
    event Event_04023a74();
    event Event_8be0079c();
    
    /// @custom:selector    0x690d8320
    /// @custom:signature   Unresolved_690d8320(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_690d8320(address arg0) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(store_f - 0x02, CustomError_3ee5aeb5());
        store_f = 0x02;
        require(address(arg0), "No ETH to withdraw");
        require(address(this).balance, "No ETH to withdraw");
        (bool success, bytes memory ret0) = address(arg0).transfer(address(this).balance);
        require(ret0.length == 0, "ETH transfer failed");
        store_f = 0x01;
    }
    
    /// @custom:selector    0x309fddcb
    /// @custom:signature   Unresolved_309fddcb(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_309fddcb(uint256 arg0, uint256 arg1) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!arg1 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x7271ae9c
    /// @custom:signature   Unresolved_7271ae9c() public returns (uint256)
    function Unresolved_7271ae9c() public returns (uint256) {
        (bool success, bytes memory ret0) = address(0x3710abeb1a0fc7c2ec59c26c8daa7a448ff6125a).Unresolved_feaf968c(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0xa0);
        require(var_c.length == (uint80(var_c.length)));
        require(var_d == (uint80(var_d)));
        require(!((block.timestamp - (var_e)) > block.timestamp), "Price outside reasonable bounds");
        require((block.timestamp - (var_e)) < 0x0e10, "Price outside reasonable bounds");
        require(var_h > 0, "Price outside reasonable bounds");
        require(!(!(var_h) < 0x03e8), "Price outside reasonable bounds");
        require(!(var_h > 0x5af3107a4000), "Price outside reasonable bounds");
        return var_h;
        require(!(var_h < 0x03e8), "Price outside reasonable bounds");
        return var_h;
    }
    
    /// @custom:selector    0xbbe768a4
    /// @custom:signature   Unresolved_bbe768a4(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_bbe768a4(address arg0) public view returns (bool) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return !(!bytes1(storage_map_g[var_b]));
    }
    
    /// @custom:selector    0xd4ddce8a
    /// @custom:signature   Unresolved_d4ddce8a(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d4ddce8a(uint256 arg0) public view returns (uint256) {
        require(arg0 < 0x0f);
        return store_h;
    }
    
    /// @custom:selector    0xecbfc077
    /// @custom:signature   Unresolved_ecbfc077() public view
    function Unresolved_ecbfc077() public view {
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(!(bytes1(unresolved_24aeeb74 / 0x010000000000000000000000000000000000000000)), "Claim already started");
        if (!0x0e > 0x0f) {
            if (!unresolved_8a19c8bc < 0x0e) {
                if (!unresolved_8a19c8bc < 0x0e) {
                    if (block.timestamp < 0x69cac128) {
                        if (!unresolved_3ae73259) {
                            if (!block.timestamp > unresolved_9231cf74) {
                                if (!unresolved_519ee19e > (unresolved_61a88204 + unresolved_519ee19e)) {
                                    if (!(block.timestamp - unresolved_9231cf74) > block.timestamp) {
                                        if ((0xc93a592cfb2a0000 == ((0xc93a592cfb2a0000 * (block.timestamp - unresolved_9231cf74)) / (block.timestamp - unresolved_9231cf74))) | (!block.timestamp - unresolved_9231cf74)) {
                                            if ((0x0de0b6b3a7640000 == ((0x0de0b6b3a7640000 * (0xc93a592cfb2a0000 * (block.timestamp - unresolved_9231cf74))) / (0xc93a592cfb2a0000 * (block.timestamp - unresolved_9231cf74)))) | (!0xc93a592cfb2a0000 * (block.timestamp - unresolved_9231cf74))) {
                                                if (unresolved_3ae73259) {
                                                    if (!unresolved_446a2ec8 > (((0x0de0b6b3a7640000 * (0xc93a592cfb2a0000 * (block.timestamp - unresolved_9231cf74))) / unresolved_3ae73259) + unresolved_446a2ec8)) {
                                                        if (!unresolved_3ae73259) {
                                                        }
                                                    }
                                                    if (unresolved_8a19c8bc + 0x01) {
                                                        if (unresolved_8a19c8bc < 0x0f) {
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
    
    /// @custom:selector    0xf40f0f52
    /// @custom:signature   Unresolved_f40f0f52(address arg0) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f40f0f52(address arg0) public view {
        require(arg0 == (address(arg0)));
        require(!unresolved_3ae73259);
        require(block.timestamp < 0x69cac128);
        require(!(block.timestamp - unresolved_9231cf74) > block.timestamp);
        require((0xc93a592cfb2a0000 == ((0xc93a592cfb2a0000 * (block.timestamp - unresolved_9231cf74)) / (block.timestamp - unresolved_9231cf74))) | (!block.timestamp - unresolved_9231cf74));
        require((0x0de0b6b3a7640000 == ((0x0de0b6b3a7640000 * (0xc93a592cfb2a0000 * (block.timestamp - unresolved_9231cf74))) / (0xc93a592cfb2a0000 * (block.timestamp - unresolved_9231cf74)))) | (!0xc93a592cfb2a0000 * (block.timestamp - unresolved_9231cf74)));
        require(unresolved_3ae73259);
        require(!unresolved_446a2ec8 > (((0x0de0b6b3a7640000 * (0xc93a592cfb2a0000 * (block.timestamp - unresolved_9231cf74))) / unresolved_3ae73259) + unresolved_446a2ec8));
    }
    
    /// @custom:selector    0x4886f62c
    /// @custom:signature   Unresolved_4886f62c() public
    function Unresolved_4886f62c() public {
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(!(bytes1(unresolved_24aeeb74 / 0x01000000000000000000000000000000000000000000000000)), "Migration already completed");
        require(unresolved_d1d7422a > 0, "No users migrated");
        unresolved_24aeeb74 = 0x01000000000000000000000000000000000000000000000000 | (uint248(unresolved_24aeeb74));
        emit Event_52db71cf(unresolved_d1d7422a, unresolved_61a88204);
    }
    
    /// @custom:selector    0x3aeac4e1
    /// @custom:signature   Unresolved_3aeac4e1(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3aeac4e1(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(address(arg0), CustomError_1e4fbdf7());
        unresolved_8da5cb5b = (address(arg0)) | (uint96(unresolved_8da5cb5b));
        emit Event_8be0079c(address(unresolved_8da5cb5b), address(arg0));
    }
    
    /// @custom:selector    0xfb068788
    /// @custom:signature   Unresolved_fb068788(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_fb068788(address arg0) public view returns (bool) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_p[var_a]));
    }
    
    /// @custom:selector    0x94dc9cf3
    /// @custom:signature   Unresolved_94dc9cf3(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_94dc9cf3(uint256 arg0) public payable {
        require(store_f - 0x02, CustomError_3ee5aeb5());
        store_f = 0x02;
        require(!(bytes1(unresolved_24aeeb74 / 0x010000000000000000000000000000000000000000000000)), "Paused");
        require(!address(msg.sender).code.length, "Sale not active");
        require(msg.value > 0, "Sale not active");
        require(!(bytes1(unresolved_24aeeb74 / 0x01000000000000000000000000000000000000000000)), "Sale not active");
        require(!(!block.timestamp < 0x683b4aa8), "Sale not active");
        require(!(block.timestamp < 0x683b4aa8), "Sale not active");
        var_b = 0x20;
        require(!0x0e > 0x0f);
        require(!unresolved_8a19c8bc < 0x0e);
        require(!unresolved_8a19c8bc < 0x0e);
        require(block.timestamp < 0x69cac128);
        require(!unresolved_3ae73259);
        require(!block.timestamp > unresolved_9231cf74);
        require(unresolved_8a19c8bc < 0x0f);
        (bool success, bytes memory ret0) = address(0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419).Unresolved_feaf968c(var_b); // staticcall
        uint256 var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0xa0);
        require(var_g.length == (uint80(var_g.length)));
        require(var_h == (uint80(var_h)));
        require(!((block.timestamp - (var_i)) > block.timestamp), "Price outside reasonable bounds");
        require((block.timestamp - (var_i)) < 0x0e10, "Price outside reasonable bounds");
        require(var_j > 0, "Price outside reasonable bounds");
        require(!(!(var_j) < 0x03e8), "Price outside reasonable bounds");
        require(!(var_j > 0x5af3107a4000), "Price outside reasonable bounds");
        require((msg.value == ((msg.value * (var_j)) / (var_j))) | (!var_j), "Slippage too high");
        require(0x05f5e100, "Slippage too high");
        require(((msg.value * (var_j)) / 0x05f5e100) == ((((msg.value * (var_j)) / 0x05f5e100) * 0x0de0b6b3a7640000) / 0x0de0b6b3a7640000) | !0x0de0b6b3a7640000, "Slippage too high");
        require(store_q, "Slippage too high");
        require(!((((msg.value * (var_j)) / 0x05f5e100) * 0x0de0b6b3a7640000) / (store_q) < arg0), "Slippage too high");
        require(!((((msg.value * (var_j)) / 0x05f5e100) * 0x0de0b6b3a7640000) / (store_q) > 0xd3c21bcecceda1000000), "Purchase too large");
        require(!(unresolved_519ee19e > ((((msg.value * (var_j)) / 0x05f5e100) * 0x0de0b6b3a7640000) / (store_q) + unresolved_519ee19e)), CustomError_f8d69d5a());
        require(!(((((msg.value * (var_j)) / 0x05f5e100) * 0x0de0b6b3a7640000) / (store_q) + unresolved_519ee19e) > unresolved_468350fc), CustomError_f8d69d5a());
        require(0x0de0b6b3a7640000, "Price outside reasonable bounds");
        require(!(unresolved_b2812faa > ((((msg.value * (var_j)) / 0x05f5e100) / 0x0de0b6b3a7640000) + unresolved_b2812faa)), "Price outside reasonable bounds");
        require(!(var_j < 0x03e8), "Price outside reasonable bounds");
        if (!unresolved_3ae73259) {
        }
        require(unresolved_8a19c8bc + 0x01, "Sale not active");
        require(unresolved_8a19c8bc < 0x0f, "Sale not active");
        require(!(block.timestamp > 0x69cac128), "Sale not active");
        if (!unresolved_24aeeb74 / 0x01000000000000000000000000000000000000000000) {
        }
    }
    
    /// @custom:selector    0x4451d89f
    /// @custom:signature   Unresolved_4451d89f() public
    function Unresolved_4451d89f() public {
        require(store_f - 0x02, CustomError_3ee5aeb5());
        store_f = 0x02;
        require(!(bytes1(unresolved_24aeeb74 / 0x010000000000000000000000000000000000000000000000)), "Paused");
        require(!address(msg.sender).code.length, "Token claim has not started yet");
        require(bytes1(unresolved_24aeeb74 / 0x010000000000000000000000000000000000000000), "Token claim has not started yet");
        require(!unresolved_3ae73259, "Token claim has not started yet");
        require(block.timestamp < 0x69cac128, "Token claim has not started yet");
        require(!((block.timestamp - unresolved_9231cf74) > block.timestamp), "Token claim has not started yet");
        require((0xc93a592cfb2a0000 == ((0xc93a592cfb2a0000 * (block.timestamp - unresolved_9231cf74)) / (block.timestamp - unresolved_9231cf74))) | (!block.timestamp - unresolved_9231cf74), "Token claim has not started yet");
        require((0x0de0b6b3a7640000 == ((0x0de0b6b3a7640000 * (0xc93a592cfb2a0000 * (block.timestamp - unresolved_9231cf74))) / (0xc93a592cfb2a0000 * (block.timestamp - unresolved_9231cf74)))) | (!0xc93a592cfb2a0000 * (block.timestamp - unresolved_9231cf74)), "Token claim has not started yet");
        require(unresolved_3ae73259, "Token claim has not started yet");
        require(!(unresolved_446a2ec8 > (((0x0de0b6b3a7640000 * (0xc93a592cfb2a0000 * (block.timestamp - unresolved_9231cf74))) / unresolved_3ae73259) + unresolved_446a2ec8)), "Token claim has not started yet");
    }
    
    /// @custom:selector    0x8e15f473
    /// @custom:signature   Unresolved_8e15f473() public returns (uint256)
    function Unresolved_8e15f473() public returns (uint256) {
        (bool success, bytes memory ret0) = address(0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419).Unresolved_feaf968c(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0xa0);
        require(var_c.length == (uint80(var_c.length)));
        require(var_d == (uint80(var_d)));
        require(!((block.timestamp - (var_e)) > block.timestamp), "Price outside reasonable bounds");
        require((block.timestamp - (var_e)) < 0x0e10, "Price outside reasonable bounds");
        require(var_h > 0, "Price outside reasonable bounds");
        require(!(!(var_h) < 0x03e8), "Price outside reasonable bounds");
        require(!(var_h > 0x5af3107a4000), "Price outside reasonable bounds");
        return var_h;
        require(!(var_h < 0x03e8), "Price outside reasonable bounds");
        return var_h;
    }
    
    /// @custom:selector    0x5554d765
    /// @custom:signature   Unresolved_5554d765(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5554d765(uint256 arg0) public view returns (uint256) {
        require(arg0 < 0x0f);
        return store_s;
    }
    
    /// @custom:selector    0x4ff53cdc
    /// @custom:signature   Unresolved_4ff53cdc(address arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_4ff53cdc(address arg0, uint256 arg1, uint256 arg2) public {
        require(arg0 == (address(arg0)));
        require(store_f - 0x02, "Paused");
        store_f = 0x02;
        require(!(bytes1(unresolved_24aeeb74 / 0x010000000000000000000000000000000000000000000000)), "Paused");
        require(!address(msg.sender).code.length, "Sale not active");
        require(arg1 > 0, "Sale not active");
        require(!(bytes1(unresolved_24aeeb74 / 0x01000000000000000000000000000000000000000000)), "Sale not active");
        require(!(!block.timestamp < 0x683b4aa8), "Sale not active");
        require(!(block.timestamp < 0x683b4aa8), "Sale not active");
        require(address(arg0) == 0xdac17f958d2ee523a2206206994597c13d831ec7);
        require(address(arg0) == 0xdac17f958d2ee523a2206206994597c13d831ec7);
        require(address(arg0) == 0xdac17f958d2ee523a2206206994597c13d831ec7);
        require(address(arg0) == 0xdac17f958d2ee523a2206206994597c13d831ec7);
        address var_b = msg.sender;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(var_b); // staticcall
        uint256 var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!(((var_e + ret0.length) - var_e) < 0x20), CustomError_f4d678b8());
        require(!(var_e.length < arg1), CustomError_f4d678b8());
        address var_c = msg.sender;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_dd62ed3e(var_c); // staticcall
        require(!(block.timestamp > 0x69cac128), "Sale not active");
        if (!unresolved_24aeeb74 / 0x01000000000000000000000000000000000000000000) {
        }
    }
    
    /// @custom:selector    0x3aa0a2de
    /// @custom:signature   Unresolved_3aa0a2de(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_3aa0a2de(uint256 arg0, uint256 arg1) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!arg1 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xbc6bb405
    /// @custom:signature   Unresolved_bc6bb405(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_bc6bb405(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(store_f - 0x02, "Paused");
        store_f = 0x02;
        require(!(bytes1(unresolved_24aeeb74 / 0x010000000000000000000000000000000000000000000000)), "Paused");
        require(!(bytes1(unresolved_24aeeb74 / 0x01000000000000000000000000000000000000000000000000)), "Migration already completed");
        require(address(arg0), "Invalid round number");
        require(arg1 > 0, "Invalid round number");
        require(arg2 > 0, "Invalid round number");
        require(arg3 < 0x0f, "Invalid round number");
        address var_e = address(arg0);
        require(!(bytes1(storage_map_t[var_e])), "User already migrated");
        require(!(bytes1(unresolved_24aeeb74 / 0x01000000000000000000000000000000000000000000)), "Cannot migrate during active sale");
        var_e = address(arg0);
        require(!(storage_map_u[var_e]), "User already has tokens");
        storage_map_t[var_e] = arg2;
        storage_map_u[var_e] = arg1;
        require((unresolved_446a2ec8 == ((unresolved_446a2ec8 * arg1) / arg1)) | !arg1, "USD amount must be greater than 0");
        require(0x0de0b6b3a7640000, "USD amount must be greater than 0");
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_v[var_e] = (unresolved_446a2ec8 * arg1) / 0x0de0b6b3a7640000;
        require(!(unresolved_3ae73259 > (arg1 + unresolved_3ae73259)), "USD amount must be greater than 0");
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        unresolved_3ae73259 = storage_map_u[var_e] + unresolved_3ae73259;
        require(unresolved_d1d7422a + 0x01, "USD amount must be greater than 0");
    }
    
    /// @custom:selector    0x1548d77e
    /// @custom:signature   Unresolved_1548d77e() public returns (uint256)
    function Unresolved_1548d77e() public returns (uint256) {
        (bool success, bytes memory ret0) = address(0x553303d460ee0afb37edff9be42922d8ff63220e).Unresolved_feaf968c(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0xa0);
        require(var_c.length == (uint80(var_c.length)));
        require(var_d == (uint80(var_d)));
        require(!((block.timestamp - (var_e)) > block.timestamp), "Price outside reasonable bounds");
        require((block.timestamp - (var_e)) < 0x0e10, "Price outside reasonable bounds");
        require(var_h > 0, "Price outside reasonable bounds");
        require(!(!(var_h) < 0x03e8), "Price outside reasonable bounds");
        require(!(var_h > 0x5af3107a4000), "Price outside reasonable bounds");
        return var_h;
        require(!(var_h < 0x03e8), "Price outside reasonable bounds");
        return var_h;
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        unresolved_8da5cb5b = 0 | (uint96(unresolved_8da5cb5b));
        emit Event_8be0079c(address(unresolved_8da5cb5b), 0);
    }
    
    /// @custom:selector    0x2bbfa6bb
    /// @custom:signature   Unresolved_2bbfa6bb(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2bbfa6bb(uint256 arg0, address arg1) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_c = var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f));
        require(!((0x04 + arg0) + 0x20) < ((0x04 + arg0) + (arg0 << 0x05) + 0x20));
        require((arg0 + 0x20) == (address(arg0 + 0x20)));
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1 > 0xffffffffffffffff), CustomError_118cdaa7());
        require(!(((var_c + (uint248((0x20 + (arg1 << 0x05)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (arg1 << 0x05)) + 0x1f))) > 0xffffffffffffffff)), CustomError_118cdaa7());
        var_c = var_c + (uint248((0x20 + (arg1 << 0x05)) + 0x1f));
        require(!(((0x04 + arg1) + 0x20) < ((0x04 + arg1) + (arg1 << 0x05) + 0x20)), CustomError_118cdaa7());
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(store_f - 0x02, "Paused");
        store_f = 0x02;
        require(!(bytes1(unresolved_24aeeb74 / 0x010000000000000000000000000000000000000000000000)), "Paused");
        require(var_c.length == var_c.length, "Mismatched array lengths");
        require(!(var_c.length > 0x32), "Batch limit 50");
        require(var_j > 0, "Zero address");
        require(address(var_j) - 0, "Zero address");
        address var_a = address(var_j);
        require(!(storage_map_w[var_a] > (var_j + (storage_map_w[var_a]))), "Zero address");
        store_f = 0x01;
    }
    
    /// @custom:selector    0x02329a29
    /// @custom:signature   Unresolved_02329a29(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_02329a29(uint256 arg0) public {
        require(arg0 == arg0);
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        unresolved_24aeeb74 = (uint248(unresolved_24aeeb74)) | (0x010000000000000000000000000000000000000000000000 * arg0);
        emit Event_0e2fb031(arg0);
    }
    
    /// @custom:selector    0x04f81b11
    /// @custom:signature   Unresolved_04f81b11(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_04f81b11(address arg0) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(address(arg0), CustomError_d92e233d());
        unresolved_24aeeb74 = (address(arg0)) | (uint96(unresolved_24aeeb74));
        emit Event_04023a74(address(arg0));
    }
    
    /// @custom:selector    0x0a088949
    /// @custom:signature   Unresolved_0a088949(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_0a088949(uint256 arg0) public {
        require(arg0 == arg0);
        require(msg.sender == (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require((bytes1(unresolved_24aeeb74 / 0x01000000000000000000000000000000000000000000)) - arg0, "Claim must be stopped before starting presale");
        require(!(0x0e > 0x0f), "Claim must be stopped before starting presale");
        require(!(unresolved_8a19c8bc < 0x0e), "Claim must be stopped before starting presale");
        require(!(unresolved_8a19c8bc < 0x0e), "Claim must be stopped before starting presale");
        require(block.timestamp < 0x69cac128, "Claim must be stopped before starting presale");
        require(!unresolved_3ae73259, "Claim must be stopped before starting presale");
        require(!(block.timestamp > unresolved_9231cf74), "Claim must be stopped before starting presale");
        require(!arg0, "Claim must be stopped before starting presale");
        require(!(bytes1(unresolved_24aeeb74 / 0x010000000000000000000000000000000000000000)), "Claim must be stopped before starting presale");
        unresolved_24aeeb74 = (uint248(unresolved_24aeeb74)) | (0x01000000000000000000000000000000000000000000 * arg0);
        emit Event_c75413bb(arg0);
        unresolved_24aeeb74 = (uint248(unresolved_24aeeb74)) | (0x01000000000000000000000000000000000000000000 * arg0);
        emit Event_c75413bb(arg0);
        if (!(block.timestamp - unresolved_9231cf74) > block.timestamp) {
            require(!((block.timestamp - unresolved_9231cf74) > block.timestamp), "Sale status already set");
            require((0xc93a592cfb2a0000 == ((0xc93a592cfb2a0000 * (block.timestamp - unresolved_9231cf74)) / (block.timestamp - unresolved_9231cf74))) | (!block.timestamp - unresolved_9231cf74), "Sale status already set");
            require((0x0de0b6b3a7640000 == ((0x0de0b6b3a7640000 * (0xc93a592cfb2a0000 * (block.timestamp - unresolved_9231cf74))) / (0xc93a592cfb2a0000 * (block.timestamp - unresolved_9231cf74)))) | (!0xc93a592cfb2a0000 * (block.timestamp - unresolved_9231cf74)), "Sale status already set");
            require(unresolved_3ae73259, "Sale status already set");
            require(!(unresolved_446a2ec8 > (((0x0de0b6b3a7640000 * (0xc93a592cfb2a0000 * (block.timestamp - unresolved_9231cf74))) / unresolved_3ae73259) + unresolved_446a2ec8)), "Sale status already set");
        }
        require(unresolved_8a19c8bc + 0x01, "Sale status already set");
        require(unresolved_8a19c8bc < 0x0f, "Sale status already set");
    }
    
    /// @custom:selector    0x63256fbf
    /// @custom:signature   Unresolved_63256fbf(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_63256fbf(address arg0) public view returns (bytes memory) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return abi.encodePacked(storage_map_g[var_b], storage_map_x[var_b], storage_map_y[var_b], storage_map_z[var_b], storage_map_aa[var_b], storage_map_ab[var_b]);
    }
}