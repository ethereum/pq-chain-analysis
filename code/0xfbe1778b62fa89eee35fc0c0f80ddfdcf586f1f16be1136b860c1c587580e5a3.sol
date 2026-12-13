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
    address store_a; // storage slot: 0x01
    
    mapping(address => uint8) storage_map_b; // storage slot: 0x02
    
    
    /// @custom:selector    0x4d33678a
    /// @custom:signature   Unresolved_4d33678a(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4d33678a(address arg0, uint256 arg1) public {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg1 + 0x1f);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(!(var_a + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1])) < var_a | var_a + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1])) > 0xffffffffffffffff));
        require(store_a == msg.sender, "e:u2");
        payable(address(arg0)).transfer(0);
        require(success);
    }
    
    /// @custom:selector    0x91dd7346
    /// @custom:signature   Unresolved_91dd7346(uint256 arg0) public returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_91dd7346(uint256 arg0) public returns (bytes memory) {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(address(0x807ae23a45e8fb36431b40bc69ccc7ca626b6792).code.length);
        (bool success, bytes memory ret0) = address(0x807ae23a45e8fb36431b40bc69ccc7ca626b6792).Unresolved_09d6276d{ value: 0 }(0x20); // call
        require(success);
        return abi.encodePacked(0x20, var_j);
    }
    
    /// @custom:selector    0xdc9bd510
    /// @custom:signature   Unresolved_dc9bd510(uint256 arg0, uint256 arg1, bool arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg16 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_dc9bd510(uint256 arg0, uint256 arg1, bool arg2) public pure {
        if (!msg.value && (msg.data.length >= 0x0204 && (msg.data.length - 0x04 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe00 >= 0xc0 && !(var_a + 0xc0 < var_a | var_a + 0xc0 > 0xffffffffffffffff)))) {
            require(arg17 == uint8(arg17));
        }
        revert();
    }
    
    /// @custom:selector    0xf3fef3a3
    /// @custom:signature   Unresolved_f3fef3a3(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_f3fef3a3(address arg0, uint256 arg1) public {
        require(true);
        require(store_a == msg.sender, "e:u2");
        if (arg0) {
            if (arg1) {
                require(arg1 > 0, "0");
                payable(address(arg0)).transfer(0);
                if (ret0.length == 0) {
                    if (!success) {
                        require(success, "B_ST");
                    } else {
                        require(!var_k);
                    }
                } else {
                    if (!success) {
                        require(success, "B_ST");
                    } else {
                        require(!var_o, "B_ST");
                    }
                }
            } else {
                require(arg0.code.length);
                (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this), 0x01); // staticcall
                require(success);
                uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_d + ret0.length - var_d < 0x20, "0");
            }
        } else {
            require(arg1, "0");
            require(arg1 > 0, "0");
            payable(address(msg.sender)).transfer(arg1);
            require(success);
        }
    }
    
    /// @custom:selector    0xfde6db1d
    /// @custom:signature   Unresolved_fde6db1d(uint256 arg0, bool arg1, uint256 arg2, address arg3) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_fde6db1d(uint256 arg0, bool arg1, uint256 arg2, address arg3) public {
        require(msg.data.length >= 0x0204);
        require(storage_map_b[tx.origin].field_0, "e:u1");
        uint256 var_a = var_a + 0xa0;
        uint256 var_a = var_a + 0x01c0;
        if (0 >= 0x03) {
            uint256 var_a = 0x01c0 + var_a;
            if (0 < var_az && (0 < var_bb && (0 < var_az && (0x01 < var_az && uint8(var_bd) <= 0x96)))) {
                require(address(var_be) != address(var_bg), "eqT");
                require(address(var_be), "E0T");
                if (address(var_bi).code.length) {
                    (bool success, bytes memory ret0) = address(address(var_bi)).Unresolved_0902f1ac(var_bj); // staticcall
                }
                revert();
            }
        } else {
            if (0 < 0x03) {
                require(0x24 + (msg.data.length - 0x24) - 0x24 >= 0xa0);
                require(!(var_a + 0xa0 < var_a | var_a + 0xa0 > 0xffffffffffffffff));
                require(arg1 == uint8(arg1));
                require(true);
            }
        }
    }
}