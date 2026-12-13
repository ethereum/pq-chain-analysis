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
    uint256 tstore_a; // storage slot: unknown
    
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1 + 0x20 + 0x20] > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
            if (0x03 < 0x04) {
                if (!0x03) {
                    if (address(this) != 0) {
                        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                    } else {
                        return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                    }
                } else {
                    return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                }
            }
        } else {
            uint8 var_d = uint8(msg.data[0x04 + arg1 + 0x20 + 0x40]);
            uint256 var_e = msg.data[0x04 + arg1 + 0x20];
            uint256 var_f = msg.data[0x04 + arg1 + 0x20 + 0x20];
            require(memory[0x20]);
        }
    }
    
    /// @custom:selector    0x1b11d0ff
    /// @custom:signature   Unresolved_1b11d0ff(address arg0, uint256 arg1, address arg2, uint256 arg3) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_1b11d0ff(address arg0, uint256 arg1, address arg2, uint256 arg3) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(!(arg0 - arg0));
        require(!(arg3 - arg3));
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require(msg.sender == 0xc13e21b648a5ee794902342038ff3adab66be987, "only Spark, self-initiated");
        require(address(this) == arg3, "only Spark, self-initiated");
        if (msg.data[0x04 + arg4] <= 0xffffffffffffffff && !(var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg4]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg4]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
            require(0x04 + arg4 + 0x20 + msg.data[0x04 + arg4] > msg.data.length);
        }
    }
    
    /// @custom:selector    0x31f57072
    /// @custom:signature   Unresolved_31f57072(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_31f57072(uint256 arg0, uint256 arg1) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(!(msg.sender - 0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb), "only Morpho");
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
            require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] > msg.data.length);
        }
    }
    
    /// @custom:selector    0x4753af36
    /// @custom:signature   Unresolved_4753af36(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4753af36(uint256 arg0, uint256 arg1) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length - arg0 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0xa0);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x08) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(!(msg.sender - 0xba1333333333a1ba1108e8412f11850a5c319ba9), "only Balancer V3 Vault");
        if (msg.data.length <= 0xffffffffffffffff && !(var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
            require(msg.data.length > msg.data.length);
        }
    }
    
    /// @custom:selector    0x800d1133
    /// @custom:signature   Unresolved_800d1133(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_800d1133(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x80);
        require(arg0 <= 0xffffffffffffffff);
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + (msg.data.length - arg0) >= 0xa0);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x08) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(msg.sender == address(this), "self only");
        require(!tstore_a, "reentered");
        tstore_a = 0x01;
        uint256 var_e = var_e;
        (bool success, bytes memory ret0) = address(var_e).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        if (success) {
            if (!(var_f + 0x20 > 0xffffffffffffffff | var_f + 0x20 < var_f)) {
                uint256 var_f = var_f + 0x20;
                require(var_f + 0x20 - var_f < 0x20);
            }
        } else {
            require(msg.data[0x04 + arg0] - address(msg.data[0x04 + arg0]));
        }
    }
    
    /// @custom:selector    0x85082a62
    /// @custom:signature   Unresolved_85082a62(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_85082a62(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x80);
        require(arg0 <= 0xffffffffffffffff);
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + (msg.data.length - arg0) >= 0xa0);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x08) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(msg.sender == address(this), "self only");
        require(!tstore_a, "reentered");
        tstore_a = 0x01;
        uint256 var_e = var_e;
        (bool success, bytes memory ret0) = address(var_e).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        if (success) {
            if (!(var_f + 0x20 > 0xffffffffffffffff | var_f + 0x20 < var_f)) {
                uint256 var_f = var_f + 0x20;
                require(var_f + 0x20 - var_f < 0x20);
            }
        } else {
            require(msg.data[0x04 + arg0] - address(msg.data[0x04 + arg0]));
        }
    }
    
    /// @custom:selector    0x86c26e90
    /// @custom:signature   Unresolved_86c26e90(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_86c26e90(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xe0);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length - arg0 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0xa0);
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg3] << 0x08) + (0x04 + arg3) + 0x20 <= msg.data.length);
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg4] << 0x08) + (0x04 + arg4) + 0x20 <= msg.data.length);
        require(msg.sender == address(this), "self only");
        require(!tstore_a, "reentered");
        tstore_a = 0x01;
        uint256 var_e = var_e;
        (bool success, bytes memory ret0) = address(var_e).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        if (success) {
            if (!(var_f + 0x20 > 0xffffffffffffffff | var_f + 0x20 < var_f)) {
                uint256 var_f = var_f + 0x20;
                require(var_f + 0x20 - var_f >= 0x20);
                require(msg.data[0x04 + arg0] - address(msg.data[0x04 + arg0]));
            }
        } else {
            require(!(msg.data[0x04 + arg0] - address(msg.data[0x04 + arg0])));
            require(msg.data[0x04 + arg0] - address(msg.data[0x04 + arg0]));
        }
    }
    
    /// @custom:selector    0x91dd7346
    /// @custom:signature   Unresolved_91dd7346(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_91dd7346(uint256 arg0) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(!(msg.sender - 0x04444c5dc75cb358380d2e3de08a90), "only PoolManager");
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
            require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] > msg.data.length);
        }
    }
    
    /// @custom:selector    0xb4e2c5e1
    /// @custom:signature   Unresolved_b4e2c5e1(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_b4e2c5e1(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x80);
        require(arg0 <= 0xffffffffffffffff);
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + (msg.data.length - arg0) >= 0xa0);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x08) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(msg.sender == address(this), "self only");
        require(!tstore_a, "reentered");
        tstore_a = 0x01;
        uint256 var_e = var_e;
        (bool success, bytes memory ret0) = address(var_e).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        if (success) {
            if (!(var_f + 0x20 > 0xffffffffffffffff | var_f + 0x20 < var_f)) {
                uint256 var_f = var_f + 0x20;
                require(var_f + 0x20 - var_f < 0x20);
            }
        } else {
            require(msg.data[0x04 + arg0] - address(msg.data[0x04 + arg0]));
        }
    }
    
    /// @custom:selector    0xfa461e33
    /// @custom:signature   Unresolved_fa461e33(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_fa461e33(uint256 arg0, uint256 arg1) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] > msg.data.length);
        }
    }
}