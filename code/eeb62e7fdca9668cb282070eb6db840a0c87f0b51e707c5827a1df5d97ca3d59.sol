// heimdall 0.9.2 (decompile), runtime code of 0xbc3926fe3d052f5451af02ba04e134edcb741977, read at block 26,700,000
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
    uint256 public constant entryPoint = 383729706908689876756243230905231928101318747913;
    
    error NotFromEntryPoint(address, address, address);
    
    /// @custom:selector    0x150b7a02
    /// @custom:signature   Unresolved_150b7a02(address arg0, address arg1, uint256 arg2) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_150b7a02(address arg0, address arg1, uint256 arg2) public pure returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x80);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg3))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg3))) + 0x1f))) < var_c));
        return 0x150b7a0200000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff, CustomError_f645eedf());
        require(((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) < var_c), CustomError_f645eedf());
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f));
        var_e = msg.data[36:36];
        require(var_c.length - 0x41, CustomError_f645eedf());
        require(var_g > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, CustomError_f645eedf());
        require(!(0x03 < 0x04), CustomError_f645eedf());
        require(0x03, CustomError_f645eedf());
        require(address(this) - 0, CustomError_f645eedf());
        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
        return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
        require(0x02, CustomError_f645eedf());
        require(0x01, CustomError_fce698f7());
        require(0x03 == 0x03, CustomError_d78bce0c());
        address var_a = ecrecover(arg0, bytes1(var_i), var_e, var_g);
        require(!var_l);
        if (!address(var_a)) {
        }
    }
    
    /// @custom:selector    0x34fcd5be
    /// @custom:signature   Unresolved_34fcd5be(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_34fcd5be(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(!(arg0 + 0x23) < msg.data.length);
        require(arg0 > 0xffffffffffffffff);
        require(((arg0 + (arg0 << 0x05)) + 0x24) > msg.data.length);
        require(!msg.sender == address(this));
        require(!0x43370900c8de573db349bed8dd53b4ebd3cce709 == msg.sender);
        require(!0 < (arg0));
        require(!(msg.data[(arg0 + 0) + 0x24]) < ((msg.data.length - arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff7d));
        require(msg.data[(arg0 + (msg.data[(arg0 + 0) + 0x24])) + 0x24] - (address(msg.data[(arg0 + (msg.data[(arg0 + 0) + 0x24])) + 0x24])));
        require(!(msg.data[(arg0 + (msg.data[(arg0 + 0) + 0x24])) + 0x64]) < ((msg.data.length - ((arg0 + (msg.data[(arg0 + 0) + 0x24])) + 0x24)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1));
        require(msg.data[((arg0 + (msg.data[(arg0 + 0) + 0x24])) + 0x24) + (msg.data[(arg0 + (msg.data[(arg0 + 0) + 0x24])) + 0x64])] > 0xffffffffffffffff);
        require((0x20 + (((arg0 + (msg.data[(arg0 + 0) + 0x24])) + 0x24) + (msg.data[(arg0 + (msg.data[(arg0 + 0) + 0x24])) + 0x64]))) > (msg.data.length - (msg.data[((arg0 + (msg.data[(arg0 + 0) + 0x24])) + 0x24) + (msg.data[(arg0 + (msg.data[(arg0 + 0) + 0x24])) + 0x64])])));
        require(msg.data[((arg0 + (msg.data[(arg0 + 0) + 0x24])) + 0x24) + (msg.data[(arg0 + (msg.data[(arg0 + 0) + 0x24])) + 0x64])] > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (msg.data[((arg0 + (msg.data[(arg0 + 0) + 0x24])) + 0x24) + (msg.data[(arg0 + (msg.data[(arg0 + 0) + 0x24])) + 0x64])]))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (msg.data[((arg0 + (msg.data[(arg0 + 0) + 0x24])) + 0x24) + (msg.data[(arg0 + (msg.data[(arg0 + 0) + 0x24])) + 0x64])]))) + 0x1f))) < var_c));
        require((0x20 + (((arg0 + (msg.data[(arg0 + 0) + 0x24])) + 0x24) + (msg.data[(arg0 + (msg.data[(arg0 + 0) + 0x24])) + 0x64]))) + (msg.data[((arg0 + (msg.data[(arg0 + 0) + 0x24])) + 0x24) + (msg.data[(arg0 + (msg.data[(arg0 + 0) + 0x24])) + 0x64])]) > msg.data.length);
        (bool success, bytes memory ret0) = address(msg.data[(arg0 + (msg.data[(arg0 + 0) + 0x24])) + 0x24]).transfer(msg.data[(arg0 + (msg.data[(arg0 + 0) + 0x24])) + 0x44]);
        require(arg0 - 0x01);
        var_c = (var_c + ret0.length) + 0x20;
        require(!(msg.sender == address(this)), CustomError_fe34a6d3());
    }
    
    /// @custom:selector    0xd087d288
    /// @custom:signature   getNonce() public payable returns (uint256)
    function getNonce() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(0x43370900c8de573db349bed8dd53b4ebd3cce709).Unresolved_35567e1a(var_b); // staticcall
        return 0;
        require(0x20 > ret0.length);
        require(((var_d + 0x20) > 0xffffffffffffffff) | ((var_d + 0x20) < var_d));
        uint256 var_d = var_d + 0x20;
        require(((var_d + 0x20) - var_d) < 0x20);
        return var_d.length;
    }
    
    /// @custom:selector    0xbc197c81
    /// @custom:signature   Unresolved_bc197c81(address arg0, address arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_bc197c81(address arg0, address arg1, uint256 arg2, uint256 arg3) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xa0);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(((var_c + (uint248(((arg2 << 0x05) + 0x20) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248(((arg2 << 0x05) + 0x20) + 0x1f))) < var_c));
        require((0x20 + (0x04 + arg2)) < ((0x04 + arg2) + (arg2 << 0x05) + 0x20));
        require(arg3 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xf23a6e61
    /// @custom:signature   Unresolved_f23a6e61(address arg0, address arg1, uint256 arg2) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_f23a6e61(address arg0, address arg1, uint256 arg2) public pure returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xa0);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg4))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg4))) + 0x1f))) < var_c));
        return 0xf23a6e6100000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x19822f7c
    /// @custom:signature   Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120);
        require(!msg.sender == 0x43370900c8de573db349bed8dd53b4ebd3cce709);
        require(arg0 + (msg.data[arg0 + 0x0104]) > 0xffffffffffffffff);
        require(arg0 + (msg.data[arg0 + 0x0104]) > 0xffffffffffffffff, CustomError_f645eedf());
        require(((var_c + (uint248((0x20 + (0x1f + (arg0 + (msg.data[arg0 + 0x0104])))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg0 + (msg.data[arg0 + 0x0104])))) + 0x1f))) < var_c), CustomError_f645eedf());
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg0 + (msg.data[arg0 + 0x0104])))) + 0x1f));
        var_e = msg.data[36:36];
        require(var_c.length - 0x41, CustomError_f645eedf());
        require(var_g > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, CustomError_f645eedf());
        require(!(0x03 < 0x04), CustomError_f645eedf());
        require(0x03, CustomError_f645eedf());
        require(address(this) - 0, CustomError_f645eedf());
        require(arg2, CustomError_f645eedf());
        (bool success, bytes memory ret0) = address(msg.sender).transfer(arg2);
        require(!ret0.length, CustomError_f645eedf());
        return 0x01;
        return 0x01;
        require(arg2, CustomError_f645eedf());
        return 0;
        require(0x02, CustomError_f645eedf());
        require(0x01, CustomError_fce698f7());
        require(0x03 == 0x03, CustomError_d78bce0c());
        address var_a = ecrecover(arg1, bytes1(var_i), var_e, var_g);
        require(!var_l);
        if (!address(var_a)) {
        }
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   supportsInterface(bytes4 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function supportsInterface(bytes4 arg0) public pure returns (bool) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 - (uint32(arg0)));
        require(!(uint32(arg0)) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000);
        require(!(uint32(arg0)) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000);
        require(!(uint32(arg0)) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000);
        require(!(uint32(arg0)) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000);
        return !(!(uint32(arg0)) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000);
        return !(!(uint32(arg0)) == 0x150b7a0200000000000000000000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0xb61d27f6
    /// @custom:signature   Unresolved_b61d27f6(address arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_b61d27f6(address arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg2 > 0xffffffffffffffff);
        require(!(arg2 + 0x23) < msg.data.length);
        require(arg2 > 0xffffffffffffffff);
        require(((arg2 + (arg2)) + 0x24) > msg.data.length);
        require(!msg.sender == address(this));
        require(!0x43370900c8de573db349bed8dd53b4ebd3cce709 == msg.sender);
        require(arg2 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg2))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg2))) + 0x1f))) < var_c));
        uint256 var_d = (arg2);
        require((arg2 + 0x24) + var_d > msg.data.length);
        (bool success, bytes memory ret0) = address(arg0).transfer(arg1);
        var_c = (var_c + ret0.length) + 0x20;
        require(!(msg.sender == address(this)), CustomError_fe34a6d3());
        require(arg2 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg2))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg2))) + 0x1f))) < var_c));
        var_d = (arg2);
        require((arg2 + 0x24) + var_d > msg.data.length);
    }
}