// heimdall 0.9.2 (decompile), runtime code of 0xa227c933a3775356d527f3946a1a82e4fd6f33e8, read at block 26,660,000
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
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_p;
    mapping(bytes32 => bytes32) storage_map_r;
    mapping(bytes32 => bytes32) storage_map_s;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    mapping(bytes32 => bytes32) storage_map_m;
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_e;
    address public unresolved_1d143848;
    mapping(bytes32 => bytes32) storage_map_n;
    mapping(bytes32 => bytes32) storage_map_b;
    uint256 public unresolved_5eb54160;
    mapping(bytes32 => bytes32) storage_map_q;
    mapping(bytes32 => bytes32) storage_map_t;
    mapping(bytes32 => bytes32) storage_map_o;
    mapping(bytes32 => bytes32) storage_map_k;
    address public unresolved_b7ec1a33;
    
    event Event_c8305077();
    event Event_86b5d149();
    event Event_5b6b431d();
    
    /// @custom:selector    0xdf324380
    /// @custom:signature   Unresolved_df324380(address arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_df324380(address arg0, uint256 arg1, uint256 arg2) public {
        require(!arg2 > 0x0100000000);
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg2)) / 0x20) * 0x20));
        var_c = msg.data[36:36];
        require(address(msg.sender) == (address(unresolved_1d143848 / 0x01)), "SimpleSwap: not issuer");
        var_a = 0x20 + (0x14 + (0x14 + (0x20 + var_a)));
        var_a = 0x20 + (0x1c + (0x20 + var_a));
        require(var_a.length == 0x41, "SimpleSwap: invalid beneficiarySig");
        require(!((var_n >> 0) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0), "SimpleSwap: invalid beneficiarySig");
        require(address(arg0) == 0, "SimpleSwap: invalid beneficiarySig");
        address var_s = address(arg0);
        storage_map_b[var_s] = arg1;
        var_s = address(arg0);
        var_t = 0x02;
        emit Event_86b5d149(address(arg0), storage_map_b[var_s]);
        require(bytes1(var_u) == 0x1b);
        require(bytes1(var_u) == 0x1b);
        require(var_t);
    }
    
    /// @custom:selector    0x0d5f2659
    /// @custom:signature   Unresolved_0d5f2659(address arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_0d5f2659(address arg0, uint256 arg1, uint256 arg2) public {
        require(!arg2 > 0x0100000000);
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg2)) / 0x20) * 0x20));
        var_c = msg.data[36:36];
        require(address(msg.sender) == (address(unresolved_1d143848 / 0x01)), "SimpleSwap: invalid issuerSig");
        var_a = 0x20 + (0x14 + (0x14 + (0x20 + var_a)));
        var_a = 0x20 + (0x1c + (0x20 + var_a));
        require(var_a.length == 0x41, "SimpleSwap: invalid issuerSig");
        require(!((var_k >> 0) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0), "SimpleSwap: invalid issuerSig");
        require(address(unresolved_1d143848 / 0x01) == 0, "SimpleSwap: invalid issuerSig");
        address var_p = address(msg.sender);
        require(!(storage_map_c[var_p] > arg1), "SafeMath: subtraction overflow");
        var_p = address(msg.sender);
        require(!(unresolved_b7ec1a33 > (address(this).balance)), "SafeMath: subtraction overflow");
        require(!((address(this).balance - unresolved_b7ec1a33) + (storage_map_e[var_p]) < (address(this).balance - unresolved_b7ec1a33)), "SafeMath: addition overflow");
        require((arg1 - storage_map_c[var_p]) < ((address(this).balance - unresolved_b7ec1a33) + (storage_map_e[var_p])), "SimpleSwap: cannot pay caller");
        var_p = address(msg.sender);
        var_q = 0x02;
        require((address(this).balance - unresolved_b7ec1a33) + (storage_map_e[var_p]) < (storage_map_e[var_p]), "SimpleSwap: cannot pay caller");
        require(!((address(this).balance - unresolved_b7ec1a33) + (storage_map_e[var_p]) < 0), "SimpleSwap: cannot pay caller");
        if ((address(this).balance - unresolved_b7ec1a33) + (storage_map_e[var_p]) == 0) {
        }
        require(bytes1(var_r) == 0x1b);
        require(bytes1(var_r) == 0x1b);
        require(var_q);
    }
    
    /// @custom:selector    0x065c804f
    /// @custom:signature   Unresolved_065c804f(address arg0) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_065c804f(address arg0) public view returns (address) {
        address var_a = address(arg0);
        require(!(unresolved_b7ec1a33 > (address(this).balance)), "SafeMath: subtraction overflow");
        require(!((address(this).balance - unresolved_b7ec1a33) + (storage_map_f[var_a]) < (address(this).balance - unresolved_b7ec1a33)), "SafeMath: addition overflow");
        return (address(this).balance - unresolved_b7ec1a33) + (storage_map_f[var_a]);
    }
    
    /// @custom:selector    0x338f3fed
    /// @custom:signature   Unresolved_338f3fed(address arg0, uint256 arg1) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_338f3fed(address arg0, uint256 arg1) public view {
        require(address(msg.sender) == (address(unresolved_1d143848 / 0x01)), "SimpleSwap: not issuer");
        require(!((unresolved_b7ec1a33 + arg1) < unresolved_b7ec1a33), "SafeMath: addition overflow");
        require(!((unresolved_b7ec1a33 + arg1) > (address(this).balance)), "SimpleSwap: hard deposit cannot be more than balance");
    }
    
    /// @custom:selector    0x81f03fcb
    /// @custom:signature   Unresolved_81f03fcb(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_81f03fcb(address arg0) public view returns (uint256) {
        address var_b = address(arg0);
        return storage_map_g[var_b];
    }
    
    /// @custom:selector    0xb7770350
    /// @custom:signature   Unresolved_b7770350(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_b7770350(address arg0, uint256 arg1) public {
        require(address(msg.sender) == (address(unresolved_1d143848 / 0x01)), "SimpleSwap: not issuer");
        address var_f = address(arg0);
        require(!(arg1 > (storage_map_h[var_f])), "SimpleSwap: hard deposit not sufficient");
        require(storage_map_i[var_f] == 0);
        storage_map_j[var_f] = block.timestamp + (storage_map_i[var_f]);
        storage_map_k[var_f] = arg1;
        emit Event_c8305077(address(arg0), arg1);
        storage_map_j[var_f] = block.timestamp + unresolved_5eb54160;
        storage_map_k[var_f] = arg1;
        emit Event_c8305077(address(arg0), arg1);
    }
    
    /// @custom:selector    0x2e1a7d4d
    /// @custom:signature   Unresolved_2e1a7d4d(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2e1a7d4d(uint256 arg0) public {
        require(address(msg.sender) == (address(unresolved_1d143848 / 0x01)), "SimpleSwap: not issuer");
        require(!(unresolved_b7ec1a33 > (address(this).balance)), "SafeMath: subtraction overflow");
        require(!(arg0 > (address(this).balance - unresolved_b7ec1a33)), "SimpleSwap: liquidBalance not sufficient");
        (bool success, bytes memory ret0) = address(unresolved_1d143848 / 0x01).transfer(arg0);
        emit Event_5b6b431d(arg0);
    }
    
    /// @custom:selector    0x946f46a2
    /// @custom:signature   Unresolved_946f46a2(address arg0) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_946f46a2(address arg0) public view {
        address var_a = address(arg0);
        require(!(!block.timestamp < (storage_map_m[var_a])), "SimpleSwap: deposit not yet timed out");
        require(!(block.timestamp < (storage_map_m[var_a])), "SimpleSwap: deposit not yet timed out");
        require(!(storage_map_n[var_a] > (storage_map_f[var_a])), "SafeMath: subtraction overflow");
        require(!(storage_map_m[var_a] == 0), "SimpleSwap: deposit not yet timed out");
    }
    
    /// @custom:selector    0xb6343b0d
    /// @custom:signature   Unresolved_b6343b0d(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b6343b0d(address arg0) public view returns (bytes memory) {
        address var_b = address(arg0);
        return abi.encodePacked(storage_map_o[var_b], storage_map_p[var_b], storage_map_q[var_b], storage_map_r[var_b]);
    }
    
    /// @custom:selector    0x1633fb1d
    /// @custom:signature   Unresolved_1633fb1d(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_1633fb1d(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public {
        require(!arg3 > 0x0100000000);
        require(!arg5 > 0x0100000000);
        var_a = var_a + (0x20 + (((0x1f + (arg5)) / 0x20) * 0x20));
        var_c = msg.data[36:36];
        var_a = 0x20 + (0x14 + (0x20 + (0x14 + (0x14 + (0x20 + var_a)))));
        var_a = 0x20 + (0x1c + (0x20 + var_a));
        require(var_a.length == 0x41, "SimpleSwap: invalid beneficiarySig");
        require(!((var_n >> 0) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0), "SimpleSwap: invalid beneficiarySig");
        require(address(arg0) == 0, "SimpleSwap: invalid beneficiarySig");
        require(address(msg.sender) == (address(unresolved_1d143848 / 0x01)), "SimpleSwap: invalid issuerSig");
        var_a = 0x20 + (0x14 + (0x14 + (0x20 + var_a)));
        var_a = 0x20 + (0x1c + (0x20 + var_a));
        require(var_a.length == 0x41, "SimpleSwap: invalid issuerSig");
        require(!((var_n >> 0) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0), "SimpleSwap: invalid issuerSig");
        require(address(unresolved_1d143848 / 0x01) == 0, "SimpleSwap: invalid issuerSig");
        uint256 var_ac = address(arg0);
        require(!(storage_map_s[var_ac] > arg2), "SafeMath: subtraction overflow");
        var_ac = address(arg0);
        require(!(unresolved_b7ec1a33 > (address(this).balance)), "SafeMath: subtraction overflow");
        require(!((address(this).balance - unresolved_b7ec1a33) + (storage_map_t[var_ac]) < (address(this).balance - unresolved_b7ec1a33)), "SafeMath: addition overflow");
        require((arg2 - storage_map_s[var_ac]) < ((address(this).balance - unresolved_b7ec1a33) + (storage_map_t[var_ac])), "SimpleSwap: cannot pay caller");
        var_ac = address(arg0);
        var_ad = 0x02;
        require((address(this).balance - unresolved_b7ec1a33) + (storage_map_t[var_ac]) < (storage_map_t[var_ac]), "SimpleSwap: cannot pay caller");
        require(!((address(this).balance - unresolved_b7ec1a33) + (storage_map_t[var_ac]) < arg4), "SimpleSwap: cannot pay caller");
        if ((address(this).balance - unresolved_b7ec1a33) + (storage_map_t[var_ac]) == 0) {
        }
        require(bytes1(var_ae) == 0x1b);
        require(bytes1(var_ae) == 0x1b);
        require(var_ad);
    }
}