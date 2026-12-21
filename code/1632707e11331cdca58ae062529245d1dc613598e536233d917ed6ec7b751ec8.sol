// heimdall 0.9.2 (decompile), runtime code of 0x58ccb05aea29e62c821f49395865c1fce3f5a884, read at block 26,660,000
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
    address public unresolved_b0d691fe;
    address public unresolved_8da5cb5b;
    address public unresolved_90337953;
    
    
    /// @custom:selector    0x365a76d8
    /// @custom:signature   Unresolved_365a76d8(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, address arg5, uint256 arg6, uint256 arg7, address arg8) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_365a76d8(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, address arg5, uint256 arg6, uint256 arg7, address arg8) public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x01a0);
        require(arg2 > 0xffffffffffffffff);
        require(((msg.data.length - arg2) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xe0);
        require(arg3 - (address(arg3)));
        require(arg5 > 0xffffffffffffffff);
        require(((msg.data.length - arg5) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xe0);
        require(arg6 - (address(arg6)));
        require(arg8 > 0xffffffffffffffff);
        require(arg8 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg8))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg8))) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg8))) + 0x1f));
        require(arg10 > 0xffffffffffffffff);
        require(arg10 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg10))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg10))) + 0x1f))) < var_c));
        require(arg12 - (address(arg12)));
        require(msg.sender - (address(unresolved_b0d691fe)), "account: not from EntryPoint");
        require(!address(unresolved_90337953).code.length);
        require((arg2 + 0x40) - (address(arg2 + 0x40)));
    }
    
    /// @custom:selector    0xd087d288
    /// @custom:signature   Unresolved_d087d288() public payable returns (uint256)
    function Unresolved_d087d288() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(unresolved_b0d691fe).Unresolved_35567e1a(var_b); // staticcall
        return 0;
        require(0x20 > ret0.length);
        require(((var_d + 0x20) > 0xffffffffffffffff) | ((var_d + 0x20) < var_d));
        uint256 var_d = var_d + 0x20;
        require(((var_d + 0x20) - var_d) < 0x20);
        return var_d.length;
    }
    
    /// @custom:selector    0x584465f2
    /// @custom:signature   Unresolved_584465f2(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_584465f2(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(unresolved_8da5cb5b)), "Only contract account owner can call this function");
        unresolved_b0d691fe = (uint96(unresolved_b0d691fe)) | (address(arg0));
        return ;
    }
    
    /// @custom:selector    0x3a871cdd
    /// @custom:signature   Unresolved_3a871cdd(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    function Unresolved_3a871cdd(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0160, "account: not from EntryPoint");
        require(msg.sender - (address(unresolved_b0d691fe)), "account: not from EntryPoint");
        require(arg0 + (arg0 + 0x0140) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x0140) > 0xffffffffffffffff, "ECDSA: invalid signature");
        require(((var_h + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x0140)))) + 0x1f))) > 0xffffffffffffffff) | ((var_h + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x0140)))) + 0x1f))) < var_h), "ECDSA: invalid signature");
        uint256 var_h = var_h + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x0140)))) + 0x1f));
        var_i = msg.data[36:36];
        require(0 == (var_h.length == 0x41), "ECDSA: invalid signature");
        require(var_k > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, "ECDSA: invalid signature");
        require(!(0x03 < 0x05), "ECDSA: invalid signature");
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(0x03, "ECDSA: invalid signature");
        require(0 - (address(unresolved_8da5cb5b)), "ECDSA: invalid signature");
        require(arg2, "ECDSA: invalid signature");
        (bool success, bytes memory ret0) = address(msg.sender).transfer(arg2);
        require(!ret0.length, "ECDSA: invalid signature");
        return 0x01;
        return 0x01;
        require(arg2, "ECDSA: invalid signature");
        return 0;
        require(0x02, "ECDSA: invalid signature");
        require(0x01, "ECDSA: invalid signature length");
        require(0x03 == 0x03, "ECDSA: invalid signature 's' value");
        address var_e = ecrecover(keccak256(var_e), bytes1(var_o), var_i, var_k);
        require(!var_r);
        if (!address(var_e)) {
        }
    }
    
    /// @custom:selector    0xf5537ede
    /// @custom:signature   Unresolved_f5537ede(address arg0, address arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_f5537ede(address arg0, address arg1, uint256 arg2) public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(!arg2);
        address var_b = msg.sender;
        (bool success, bytes memory ret0) = address(unresolved_90337953).Unresolved_847798c5(var_b); // staticcall
        require(!0, "Fail to transfer ERC20 token");
        require(0 == (!address(arg0)), "Fail to transfer ERC20 token");
        address var_d = address(arg1);
        var_a = 0x44;
        require(((var_f + 0x80) > 0xffffffffffffffff) | ((var_f + 0x80) < var_f), "Fail to transfer ERC20 token");
        uint256 var_f = var_f + 0x80;
        (bool success, bytes memory ret0) = address(arg0).{ value: 0 ether }Unresolved_a9059cbb(var_d); // call
        require(!ret0.length, "Fail to transfer ERC20 token");
        require((((0x60 + var_i) + 0x20) - 0x80) < 0x20, "Fail to transfer ERC20 token");
        require(var_a - var_a, "Fail to transfer ERC20 token");
        require(!var_a, "Fail to transfer ERC20 token");
        return ;
        require(ret0.length > 0xffffffffffffffff);
        require(((var_f + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_f + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_f));
        (bool success, bytes memory ret0) = address(arg1).transfer(arg2);
        return ;
        require(0x20 > ret0.length);
        require(((var_f + 0x20) > 0xffffffffffffffff) | ((var_f + 0x20) < var_f));
        var_f = var_f + 0x20;
        require(((var_f + 0x20) - var_f) < 0x20);
        require(var_f.length - var_f.length, "The dex manager admins can transfer tokens");
        require(!var_f.length, "The dex manager admins can transfer tokens");
    }
}