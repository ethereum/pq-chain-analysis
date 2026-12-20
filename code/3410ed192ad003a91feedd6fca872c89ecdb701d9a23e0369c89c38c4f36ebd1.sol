// heimdall 0.9.2 (decompile), runtime code of 0xf580ae27e854554f7b95c63487770efeb267bf86, read at block 26,660,000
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
    
    /// @custom:selector    0xdae21454
    /// @custom:signature   Unresolved_dae21454(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_dae21454(uint256 arg0) public pure returns (uint256) {
        uint256 var_a = 0x20 + (var_a + (0x20 * ((arg0 + 0x1f) / 0x20)));
        var_c = msg.data[36:36];
        require(var_a.length > 0);
        var_a = 0x40 + var_a;
        require(!var_a.length);
        var_a = var_a + 0x20;
        require(!0);
        var_g = this.code[3350:3350];
        require(!var_a.length);
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff < var_a.length);
        require(var_a.length < 0x20);
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        require(var_a.length < 0x20);
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        require(var_a.length < 0x20);
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        var_a = var_a.length + (((0x20 + var_a) + var_a.length) + var_a.length);
        require(var_a.length < 0x20);
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        return keccak256(var_r);
        return keccak256(var_r);
    }
    
    /// @custom:selector    0x1445f713
    /// @custom:signature   Unresolved_1445f713(uint256 arg0) public pure returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_1445f713(uint256 arg0) public pure returns (bytes memory) {
        uint256 var_a = 0x20 + (var_a + (0x20 * ((arg0 + 0x1f) / 0x20)));
        require(!var_a.length % 0x02);
        var_a = var_a + (0x20 + (uint248(0x1f + (var_a.length / 0x02))));
        require(!var_a.length / 0x02);
        require(!0 > 0x01);
        require(!0 < 0);
        if (!0x01 > var_a.length) {
            var_a = var_a + 0x40;
            require(!0x01 > var_a.length);
            require(!0x01);
            var_g = var_g;
            require(!0 < 0x01);
        }
        if (!var_a.length) {
            return abi.encodePacked(0x20, var_a.length, (~((0x0100 ** (0x20 - (bytes1(var_a.length)))) - 0x01)) & (var_k));
            return abi.encodePacked(0x20, var_a.length);
        }
    }
    
    /// @custom:selector    0x1dcd9b55
    /// @custom:signature   Unresolved_1dcd9b55(uint256 arg0, uint256 arg1, uint256 arg2) public pure returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_1dcd9b55(uint256 arg0, uint256 arg1, uint256 arg2) public pure returns (bytes memory) {
        uint256 var_a = 0x20 + (var_a + (0x20 * ((arg0 + 0x1f) / 0x20)));
        require(!arg1 > arg2);
        require(!arg1 < 0);
        require(!arg2 > var_a.length);
        var_a = var_a + (0x20 + (uint248(0x1f + (arg2 - arg1))));
        if (!arg2 - arg1) {
            if (!arg1 < arg2) {
                if (arg1 < var_a.length) {
                    if ((arg1 - arg1) < var_a.length) {
                        if (!var_a.length) {
                            return abi.encodePacked(0x20, var_a.length, (~((0x0100 ** (0x20 - (bytes1(var_a.length)))) - 0x01)) & (var_i));
                            return abi.encodePacked(0x20, var_a.length);
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x38b025b2
    /// @custom:signature   Unresolved_38b025b2(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_38b025b2(uint256 arg0) public pure returns (uint256) {
        var_d = var_d;
        require(~(var_d) & (0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)) < 0x3000000000000000000000000000000000000000000000000000000000000000);
        var_d = var_d;
        require(~(var_d) & (0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)) > 0x3900000000000000000000000000000000000000000000000000000000000000);
        var_d = var_d;
        require(~(var_d) & (0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)) < 0x4100000000000000000000000000000000000000000000000000000000000000);
        var_d = var_d;
        require(~(var_d) & (0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)) > 0x4600000000000000000000000000000000000000000000000000000000000000);
        var_d = var_d;
        require(~(var_d) & (0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)) < 0x6100000000000000000000000000000000000000000000000000000000000000);
        var_d = var_d;
        require(~(var_d) & (0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)) > 0x6600000000000000000000000000000000000000000000000000000000000000);
        return ((0x0100000000000000000000000000000000000000000000000000000000000000 * (var_g / 0x0100000000000000000000000000000000000000000000000000000000000000)) / 0x0100000000000000000000000000000000000000000000000000000000000000) - 0x57;
        require(~(var_d) & (0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)) < 0x6100000000000000000000000000000000000000000000000000000000000000);
        return ((0x0100000000000000000000000000000000000000000000000000000000000000 * (var_g / 0x0100000000000000000000000000000000000000000000000000000000000000)) / 0x0100000000000000000000000000000000000000000000000000000000000000) - 0x37;
        if (~(var_d) & (0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)) < 0x4100000000000000000000000000000000000000000000000000000000000000) {
        }
        return ((0x0100000000000000000000000000000000000000000000000000000000000000 * (var_g / 0x0100000000000000000000000000000000000000000000000000000000000000)) / 0x0100000000000000000000000000000000000000000000000000000000000000) - 0x30;
        if (~(var_d) & (0x0100000000000000000000000000000000000000000000000000000000000000 * (var_e / 0x0100000000000000000000000000000000000000000000000000000000000000)) < 0x3000000000000000000000000000000000000000000000000000000000000000) {
        }
    }
    
    /// @custom:selector    0x886d3db9
    /// @custom:signature   Unresolved_886d3db9(uint256 arg0) public pure returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_886d3db9(uint256 arg0) public pure returns (bytes memory) {
        uint256 var_b = 0x40 + var_b;
        if (!var_b.length) {
            return abi.encodePacked(0x20, var_b.length, (~((0x0100 ** (0x20 - (bytes1(var_b.length)))) - 0x01)) & (var_h));
            return abi.encodePacked(0x20, var_b.length);
        }
    }
    
    /// @custom:selector    0xe9395679
    /// @custom:signature   Unresolved_e9395679(uint256 arg0) public pure returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_e9395679(uint256 arg0) public pure returns (bytes memory) {
        if (!arg0) {
            uint256 var_b = var_b + 0x20;
            if (!0) {
                if (!arg0) {
                    if (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff < var_b.length) {
                        if (!var_b.length) {
                            return abi.encodePacked(0x20, var_b.length, (~((0x0100 ** (0x20 - (bytes1(var_b.length)))) - 0x01)) & (var_g));
                            return abi.encodePacked(0x20, var_b.length);
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x1052506f
    /// @custom:signature   Unresolved_1052506f(uint256 arg0, uint256 arg1, address arg2) public payable returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1052506f(uint256 arg0, uint256 arg1, address arg2) public payable returns (bool) {
        var_c = msg.data[36:36];
        require(address(arg2));
        require(arg0);
        var_a = var_a + 0x40;
        require(var_a.length < 0x20);
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        var_a = 0x20 + ((0x20 + var_a) + var_a.length);
        require(var_a.length < 0x20);
        require(0x84 == var_a.length);
        require(!0x02 > 0x84);
        require(!0x02 < 0);
        require(!0x84 > var_a.length);
        var_a = var_a + 0xc0;
        require(!0x82);
        require(!0x02 < 0x84);
        require(!var_a.length % 0x02);
        var_a = var_a + (0x20 + (uint248(0x1f + (var_a.length / 0x02))));
        require(!var_a.length / 0x02);
        require(!(bytes1(var_o)) < 0x1b);
        require(bytes1(var_o) < 0x1b);
        require(!(bytes1(var_o)) > 0x1c);
        return !(!(address(arg2)) == 0);
        var_a = var_a + 0x20;
        address var_w = ecrecover(keccak256(var_r), bytes1(var_o), var_c, var_v);
        require(var_w);
        return !(!(address(arg2)) == (address(var_x)));
        if (!(var_o) < 0x1b) {
            return !(!(address(arg2)) == 0);
            require(!(bytes1(var_o)) < 0x1b);
        }
        require(!0 > 0x01);
        require(!0 < 0);
        require(!0x01 > var_a.length);
        var_a = var_a + 0x40;
        if (!0x01) {
            require(!0x01);
            var_y = var_y;
            require(!0 < 0x01);
        }
        return !(!(address(arg2)) == 0);
        if ((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
        }
    }
    
    /// @custom:selector    0xdca95419
    /// @custom:signature   Unresolved_dca95419(uint256 arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_dca95419(uint256 arg0, uint256 arg1) public payable returns (uint256) {
        var_c = msg.data[36:36];
        require(arg0);
        var_a = var_a + 0x40;
        require(var_a.length < 0x20);
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        var_a = 0x20 + ((0x20 + var_a) + var_a.length);
        require(var_a.length < 0x20);
        require(0x84 == var_a.length);
        require(!0x02 > 0x84);
        require(!0x02 < 0);
        require(!0x84 > var_a.length);
        var_a = var_a + 0xc0;
        require(!0x82);
        require(!0x02 < 0x84);
        require(!var_a.length % 0x02);
        var_a = var_a + (0x20 + (uint248(0x1f + (var_a.length / 0x02))));
        require(!var_a.length / 0x02);
        require(!(bytes1(var_o)) < 0x1b);
        require(bytes1(var_o) < 0x1b);
        require(!(bytes1(var_o)) > 0x1c);
        return 0;
        var_a = var_a + 0x20;
        address var_w = ecrecover(keccak256(var_r), bytes1(var_o), var_c, var_v);
        require(var_w);
        return address(var_x);
        if (!(var_o) < 0x1b) {
            return 0;
            require(!(bytes1(var_o)) < 0x1b);
        }
        require(!0 > 0x01);
        require(!0 < 0);
        require(!0x01 > var_a.length);
        var_a = var_a + 0x40;
        if (!0x01) {
            require(!0x01);
            var_y = var_y;
            require(!0 < 0x01);
        }
        return 0;
        if ((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
        }
    }
}