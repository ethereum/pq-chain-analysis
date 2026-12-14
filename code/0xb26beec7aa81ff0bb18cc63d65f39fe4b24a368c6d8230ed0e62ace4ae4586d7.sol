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
    uint256 public constant SELF = 910325232921537636529015176990605466435676067084;
    
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_e; // storage slot: 0x00
    address public unresolved_e30c3978; // storage slot: 0x01
    bytes32 store_f; // storage slot: 0x01
    uint256 public authEpoch; // storage slot: 0x02
    bytes32 store_h; // storage slot: 0x04
    uint8 store_g; // storage slot: 0x04
    
    mapping(address => uint256) public unresolved_01965c53; // storage slot: 0x03
    
    event Event_50c35a67();
    event Event_7084f547();
    event Event_8be0079c();
    event Event_a686d540();
    event Event_f7762e85();
    event OwnershipTransferStarted(address, address);
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if ((0xffffffff00000000000000000000000000000000000000000000000000000000 & arg0) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000) {
            return (0xffffffff00000000000000000000000000000000000000000000000000000000 & arg0) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
        } else {
            return (0xffffffff00000000000000000000000000000000000000000000000000000000 & arg0) == 0x4e2312e000000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x150b7a02
    /// @custom:signature   Unresolved_150b7a02(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_150b7a02(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x80);
        require(true);
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (uint256) {
        if (!msg.value && 0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40) {
            require(arg1 <= 0xffffffffffffffff);
            require(0x04 + arg1 + 0x1f < 0x04 + (msg.data.length - 0x04));
            require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
            require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] <= 0x04 + (msg.data.length - 0x04));
            if (address(this) - 0x9f74652dc68f7352f05bd585bcb7f197279cd50c) {
                if (msg.data[0x04 + arg1] == 0x41) {
                    if (uint8(msg.data[0x04 + arg1 + 0x20 + 0x40]) == 0x1b) {
                        if (msg.data[0x04 + arg1 + 0x20 + 0x20] <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                            address var_g = ecrecover(arg0, uint8(msg.data[0x04 + arg1 + 0x20 + 0x40]), msg.data[0x04 + arg1 + 0x20], msg.data[0x04 + arg1 + 0x20 + 0x20]);
                            require(memory[0x20]);
                            if (address(var_g) == 0) {
                                if (address(var_g) == 0) {
                                    return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                                } else {
                                    return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                                }
                            } else {
                                if (address(var_g) != address(this)) {
                                    return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                                } else {
                                    return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                                }
                            }
                        } else {
                            return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                        }
                    } else {
                        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                    }
                } else {
                    return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                }
            } else {
                return 0xffffffff00000000000000000000000000000000000000000000000000000000;
            }
        }
        revert();
    }
    
    /// @custom:selector    0x4025feb2
    /// @custom:signature   Unresolved_4025feb2(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_4025feb2(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60);
        require(true);
    }
    
    /// @custom:selector    0x44004cc1
    /// @custom:signature   Unresolved_44004cc1(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_44004cc1(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60);
        require(true);
    }
    
    /// @custom:selector    0x747293fb
    /// @custom:signature   Unresolved_747293fb(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_747293fb(address arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(address(this) == 0x9f74652dc68f7352f05bd585bcb7f197279cd50c, "wrong context");
        require(msg.sender == unresolved_8da5cb5b, "not owner");
        unresolved_01965c53[arg0] = authEpoch;
        emit Event_f7762e85(arg0);
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   Unresolved_79ba5097() public
    function Unresolved_79ba5097() public {
        require(address(this) == 0x9f74652dc68f7352f05bd585bcb7f197279cd50c, "wrong context");
        require(msg.sender == unresolved_e30c3978, "not pending owner");
        emit Event_8be0079c(unresolved_8da5cb5b, unresolved_e30c3978);
        store_e = unresolved_e30c3978 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
        store_f = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
        if (authEpoch - type(uint256).max) {
            authEpoch += 0x01;
        }
    }
    
    /// @custom:selector    0xa0edb48b
    /// @custom:signature   Unresolved_a0edb48b(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a0edb48b(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x80);
        require(true);
    }
    
    /// @custom:selector    0xbc197c81
    /// @custom:signature   Unresolved_bc197c81(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_bc197c81(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0xa0);
        require(true);
    }
    
    /// @custom:selector    0xc9dc4d89
    /// @custom:signature   Unresolved_c9dc4d89(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_c9dc4d89(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0xa0 && (arg0 <= 0xffffffffffffffff && (0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04) && (msg.data[0x04 + arg0] <= 0xffffffffffffffff && (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] * 0x20 <= 0x04 + (msg.data.length - 0x04) && (arg2 <= 0xffffffffffffffff && (0x04 + arg2 + 0x1f < 0x04 + (msg.data.length - 0x04) && (msg.data[0x04 + arg2] <= 0xffffffffffffffff && (0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] * 0x20 <= 0x04 + (msg.data.length - 0x04) && (arg3 <= 0xffffffffffffffff && (0x04 + arg3 + 0x1f < 0x04 + (msg.data.length - 0x04) && (msg.data[0x04 + arg3] <= 0xffffffffffffffff && 0x04 + arg3 + 0x20 + msg.data[0x04 + arg3] * 0x20 <= 0x04 + (msg.data.length - 0x04))))))))))))) {
            require(address(this) == 0x9f74652dc68f7352f05bd585bcb7f197279cd50c, "wrong context");
            require(unresolved_01965c53[msg.sender] == authEpoch, "not authorized");
            require(!store_g, "reentrant");
            store_h = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_h;
            require(msg.data[0x04 + arg0] == msg.data[0x04 + arg2], "length mismatch");
            require(arg1 != 0x9f74652dc68f7352f05bd585bcb7f197279cd50c, "invalid target");
            uint256 var_f = 0x20 + var_f + 0x03 + 0x14;
            if (0 >= msg.data[0x04 + arg0]) {
                require(msg.value == arg4, "incorrect funding");
                if (0 >= msg.data[0x04 + arg0]) {
                    if (arg4 > 0) {
                        payable(address(address(block.coinbase))).transfer(arg4);
                        if (!success) {
                            emit Event_a686d540(arg4);
                        }
                    }
                    store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_h;
                }
            } else {
                if (0 < msg.data[0x04 + arg0]) {
                    require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
                    require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                    if (address(msg.data[0x04 + arg0 + 0x20]) == 0x9f74652dc68f7352f05bd585bcb7f197279cd50c) {
                        require(address(msg.data[0x04 + arg0 + 0x20]) != 0x9f74652dc68f7352f05bd585bcb7f197279cd50c, "invalid wallet");
                    } else {
                        if (0 < msg.data[0x04 + arg0]) {
                            require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
                            require(msg.data[0x04 + arg0 + 0x20] != address(msg.data[0x04 + arg0 + 0x20]), "invalid wallet");
                        }
                    }
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0xeef21cd2
    /// @custom:signature   Unresolved_eef21cd2(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_eef21cd2(address arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(address(this) == 0x9f74652dc68f7352f05bd585bcb7f197279cd50c, "wrong context");
        require(msg.sender == unresolved_8da5cb5b, "not owner");
        unresolved_01965c53[arg0] = 0;
        emit Event_50c35a67(arg0);
    }
    
    /// @custom:selector    0xf23a6e61
    /// @custom:signature   Unresolved_f23a6e61(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f23a6e61(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0xa0);
        require(true);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(address(this) == 0x9f74652dc68f7352f05bd585bcb7f197279cd50c, "wrong context");
        require(msg.sender == unresolved_8da5cb5b, "not owner");
        require(arg0, "zero address");
        store_f = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
        emit OwnershipTransferStarted(unresolved_8da5cb5b, arg0);
    }
    
    /// @custom:selector    0xf7f35c3e
    /// @custom:signature   Unresolved_f7f35c3e(address arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_f7f35c3e(address arg0, uint256 arg1, uint256 arg2) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60);
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] <= 0x04 + (msg.data.length - 0x04));
        require(address(this) - 0x9f74652dc68f7352f05bd585bcb7f197279cd50c, "not delegated context");
        require(msg.sender == 0x9f74652dc68f7352f05bd585bcb7f197279cd50c, "not coordinator");
        require(msg.value == arg2, "value mismatch");
        payable(address(arg0)).transfer(arg2);
        if (ret0.length != 0) {
            uint256 var_a = var_a + (ret0.length + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        }
        require(success);
    }
    
    /// @custom:selector    0x4782f779
    /// @custom:signature   withdrawETH(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function withdrawETH(address arg0, uint256 arg1) public {
        if (!msg.value && 0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40) {
            require(address(this) == 0x9f74652dc68f7352f05bd585bcb7f197279cd50c, "wrong context");
            require(msg.sender == unresolved_8da5cb5b, "not owner");
            require(arg0, "zero address");
            payable(address(arg0)).transfer(arg1);
            require(success, "withdraw failed");
            emit Event_7084f547(arg0, arg1);
        }
        revert();
    }
}