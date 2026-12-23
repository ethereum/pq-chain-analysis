// heimdall 0.9.2 (decompile), runtime code of 0x6f8eac7fd5d4c647f94be10fc7c973986f38e4c1, read at block 26,660,000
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
    bytes32 store_f;
    mapping(bytes32 => bytes32) storage_map_d;
    uint256 public unresolved_843b1a09;
    uint256 public unresolved_dc8452cd;
    bytes32 store_b;
    mapping(bytes32 => bytes32) storage_map_e;
    mapping(bytes32 => bytes32) storage_map_g;
    
    event Event_c9dcd069();
    
    /// @custom:selector    0xda1a35d5
    /// @custom:signature   Unresolved_da1a35d5(address arg0, address arg1, uint256 arg2) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_da1a35d5(address arg0, address arg1, uint256 arg2) public view returns (uint256) {
        require(!address(this) == (address(arg1)));
        return keccak256(var_i);
    }
    
    /// @custom:selector    0x98ad68a7
    /// @custom:signature   Unresolved_98ad68a7(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_98ad68a7(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public {
        require(!arg3 > 0x0100000000);
        require(!arg4 > 0x0100000000);
        require(!arg5 > 0x0100000000);
        var_a = var_a + (0x20 + (0x20 * (arg5)));
        require(msg.sender == (address(store_b)));
        require(var_a.length == unresolved_dc8452cd);
        require(var_a.length == unresolved_dc8452cd);
        require(var_a.length == unresolved_dc8452cd);
        require(address(arg1));
        require(!address(this) == (address(arg1)));
        var_a = var_a + (0x20 + (0x20 * var_a.length));
        require(!var_a.length);
        var_c = this.code[2418:2418];
        require(!address(this) == (address(arg1)));
        var_a = 0x40 + var_a;
        require(var_a.length < 0x20);
        require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        require(!0 < unresolved_dc8452cd);
        var_a = 0x20 + var_a;
        require(var_aa);
        require(!(address(var_c)) == 0);
        uint256 var_ab = address(var_ac);
        require(bytes1(storage_map_d[var_ab]));
        require(!(address(var_c)) == (address(var_ad)));
        require(0x01);
        require(0x01);
        require(address(arg0));
        uint256 var_ae = address(this);
        require(address(arg0).code.length);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(var_ae, var_af); // staticcall
        require(!ret0.length < 0x20);
        require(!var_a.length < arg2);
        var_ae = address(arg1);
        uint256 var_af = arg2;
        require(address(arg0).code.length);
        (bool success, bytes memory ret0) = address(arg0).{ value: 0 ether }Unresolved_a9059cbb(var_ae, var_af, var_ag); // call
        unresolved_843b1a09 = 0x01 + unresolved_843b1a09;
        emit Event_c9dcd069(0x01 + unresolved_843b1a09);
        require(!arg2 > address(this).balance);
        (bool success, bytes memory ret0) = address(arg1).transfer(arg2);
        unresolved_843b1a09 = 0x01 + unresolved_843b1a09;
        emit Event_c9dcd069(0x01 + unresolved_843b1a09);
    }
    
    /// @custom:selector    0x2f54bf6e
    /// @custom:signature   Unresolved_2f54bf6e(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f54bf6e(address arg0) public view returns (bool) {
        address var_b = address(arg0);
        return !(!bytes1(storage_map_e[var_b]));
    }
    
    /// @custom:selector    0x025e7c27
    /// @custom:signature   Unresolved_025e7c27(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_025e7c27(uint256 arg0) public view returns (address) {
        require(arg0 < store_f);
        var_a = 0x01;
        return address(storage_map_g[var_a]);
    }
}