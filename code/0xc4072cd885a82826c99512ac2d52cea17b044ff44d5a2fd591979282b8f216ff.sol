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
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_f; // storage slot: 0x00
    bytes store_c; // storage slot: 0x01
    address store_g; // storage slot: 0x03
    address public feeToken; // storage slot: 0x04
    address store_h; // storage slot: 0x04
    uint256 public feeAmount; // storage slot: 0x05
    
    mapping(bytes32 => uint256) storage_map_d; // storage slot: 0x02
    
    event Event_2c91fe02();
    event Event_8be0079c();
    event WithdrawFees(uint256);
    
    /// @custom:selector    0xb8fcc8fd
    /// @custom:signature   signingDomain() public view returns (uint256)
    function signingDomain() public view returns (uint256) {
        return store_c;
    }
    
    /// @custom:selector    0x0cff9f04
    /// @custom:signature   Unresolved_0cff9f04(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, address arg7, uint256 arg8, bool arg9) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_0cff9f04(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, address arg7, uint256 arg8, bool arg9) public view returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x0140);
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x0140);
        require(!(var_a + 0x0140 > 0xffffffffffffffff | var_a + 0x0140 < var_a));
        uint256 var_a = var_a + 0xe0;
        uint256 var_m = this.code[0x27b4:0x27b4 + 0xb0];
        uint256 var_a = var_o + (0x20 + var_a);
        uint256 var_a = 0x20 + var_a + 0x0160;
        uint256 var_a = 0x20 + (0x20 + (0x02 + (0x20 + var_a)));
        return keccak256(memory[0x20 + var_a:0x20 + var_a + var_o]);
    }
    
    /// @custom:selector    0x2c2ca756
    /// @custom:signature   Unresolved_2c2ca756(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2c2ca756(uint256 arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(!(var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20) > 0xffffffffffffffff | var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20) < var_a));
        require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] <= 0x04 + (msg.data.length - 0x04));
        uint256 var_a = var_a + 0x0140;
        require(0x20 + var_a + var_x - (0x20 + var_a) >= 0x01a0);
        require(0x20 + var_a + var_x - (0x20 + var_a) >= 0x0140);
        require(!(var_a + 0x0140 > 0xffffffffffffffff | var_a + 0x0140 < var_a));
        uint256 var_a = var_a + 0xe0;
        uint256 var_z = this.code[0x27b4:0x27b4 + 0xb0];
        uint256 var_a = var_x + (0x20 + var_a);
        uint256 var_a = 0x20 + var_a + 0x0160;
        if (uint8(var_bt) != 0) {
            uint256 var_a = 0x20 + var_a;
            address var_cb = ecrecover();
            require(memory[0x20]);
            require(msg.sender == address(var_cb), "ACCESS_DENIED");
            storage_map_d[keccak256(memory[0x20 + var_a:0x20 + var_a + var_x])] = type(uint256).max;
            emit Event_2c91fe02(keccak256(memory[0x20 + var_a:0x20 + var_a + var_x]));
        }
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(msg.sender == unresolved_8da5cb5b);
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
        store_f = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
    }
    
    /// @custom:selector    0x8f32d59b
    /// @custom:signature   Unresolved_8f32d59b() public view returns (bool)
    function Unresolved_8f32d59b() public view returns (bool) {
        return msg.sender == unresolved_8da5cb5b;
    }
    
    /// @custom:selector    0xc16e50ef
    /// @custom:signature   Unresolved_c16e50ef(uint256 arg0) public returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c16e50ef(uint256 arg0) public returns (bytes memory) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(!(var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20) > 0xffffffffffffffff | var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20) < var_a));
        require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] <= 0x04 + (msg.data.length - 0x04));
        uint256 var_c = msg.data[0x04 + arg0 + 0x20:0x04 + arg0 + 0x20 + msg.data[0x04 + arg0]];
        uint256 var_a = var_a + 0x0140;
        require(0x20 + var_a + var_x - (0x20 + var_a) >= 0x01a0);
        require(0x20 + var_a + var_x - (0x20 + var_a) >= 0x0140);
        require(!(var_a + 0x0140 > 0xffffffffffffffff | var_a + 0x0140 < var_a));
        uint256 var_a = var_a + 0xe0;
        uint256 var_z = this.code[0x27b4:0x27b4 + 0xb0];
        uint256 var_a = var_x + (0x20 + var_a);
        uint256 var_a = 0x20 + var_a + 0x0160;
        if (uint8(var_bt) != 0) {
            uint256 var_a = 0x20 + var_a;
            address var_cb = ecrecover();
            require(memory[0x20]);
            if (var_bd == 0) {
                if (var_bf) {
                    require(var_bf * 0x0de0b6b3a7640000 / var_bf == 0x0de0b6b3a7640000);
                }
            } else {
                if (address(var_cb) == address(var_z)) {
                    if (store_g.code.length) {
                        (bool success, bytes memory ret0) = address(store_g).Unresolved_(memory[var_a:var_a + (0x04 + var_a + 0x40 - var_a)]); // staticcall
                        if (success) {
                            uint256 var_a = var_a + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                            if (var_a + ret0.length - var_a >= 0x20 && store_h.code.length) {
                                (bool success, bytes memory ret0) = address(store_h).Unresolved_(memory[var_a:var_a + (0x04 + var_a + 0x40 - var_a)]); // staticcall
                                if (success) {
                                    uint256 var_a = var_a + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                    if (var_a + ret0.length - var_a >= 0x20) {
                                        if (var_bd == 0) {
                                            if (store_h.code.length) {
                                                (bool success, bytes memory ret0) = address(store_h).Unresolved_(memory[var_a:var_a + (0x04 + var_a + 0x20 - var_a)]); // staticcall
                                            }
                                        } else {
                                            if (store_g.code.length) {
                                                (bool success, bytes memory ret0) = address(store_g).Unresolved_(memory[var_a:var_a + (0x04 + var_a + 0x40 - var_a)]); // staticcall
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                    revert();
                } else {
                    uint256 var_a = var_a + 0x40;
                    return ;
                }
            }
        }
    }
    
    /// @custom:selector    0xce5993fd
    /// @custom:signature   Unresolved_ce5993fd(uint256 arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_ce5993fd(uint256 arg0, uint256 arg1, uint256 arg2) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        require(0x04 + arg2 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] <= 0x04 + (msg.data.length - 0x04));
        uint256 var_a = var_a + 0x0140;
        require(0x20 + var_a + var_ah - (0x20 + var_a) >= 0x01a0);
    }
    
    /// @custom:selector    0xe9d09c8d
    /// @custom:signature   Unresolved_e9d09c8d(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_e9d09c8d(uint256 arg0) public view returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        return storage_map_d[arg0];
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(msg.sender == unresolved_8da5cb5b);
        require(arg0 != 0);
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
        store_f = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
    }
    
    /// @custom:selector    0x9012c4a8
    /// @custom:signature   updateFee(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function updateFee(uint256 arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(msg.sender == unresolved_8da5cb5b);
        feeAmount = arg0;
    }
    
    /// @custom:selector    0x476343ee
    /// @custom:signature   withdrawFees() public
    function withdrawFees() public {
        require(msg.sender == unresolved_8da5cb5b);
        require(store_h.code.length);
        (bool success, bytes memory ret0) = address(store_h).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_c + ret0.length - var_c >= 0x20);
        require(store_h.code.length);
        (bool success, bytes memory ret0) = address(store_h).Unresolved_a9059cbb{ value: 0 }(msg.sender); // call
        require(success);
        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_c + ret0.length - var_c >= 0x20);
        emit WithdrawFees(var_g);
    }
}