// heimdall 0.9.2 (decompile), runtime code of 0x0553dc50c7006f0c9fba0b5ac6f045b5b3718cf1, read at block 26,680,000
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
    uint256 public constant VERSION = 0;
    uint256 public constant FP_CONTRACT_NAME = 2;
    
    mapping(bytes32 => bytes32) storage_map_h;
    uint256 public nonce;
    uint256 store_e;
    mapping(bytes32 => bytes32) storage_map_b;
    bytes32 store_g;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_d;
    bool public _initialized;
    
    event BCash(address, uint256);
    event SelfCash(address, uint256);
    error AlreadyInitialized();
    event Stake(address, uint256);
    
    /// @custom:selector    0x5f2f537b
    /// @custom:signature   bCash(address arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function bCash(address arg0, uint256 arg1, uint256 arg2) public {
        require(arg0 == (address(arg0)));
        require(!tx.origin == msg.sender);
        require(!tx.origin == msg.sender);
        require(0 > 0);
        require(!arg2 < block.timestamp);
        nonce = 0x01 + nonce;
        address var_b = address(arg0);
        require(address(0xe4ccddaa9dedf142a813f5f95bae1c).code.length);
        (bool success, bytes memory ret0) = address(0xe4ccddaa9dedf142a813f5f95bae1c).{ value: 0 ether }Unresolved_5b205424(var_b); // call
        emit BCash(address(arg0), arg1);
        require(0x01 > 0, "S");
        if (!tx.origin == 0x0aa3f528c107f052b1cd1a60991074ed18cc3ce2) {
        }
    }
    
    /// @custom:selector    0x1150f0f3
    /// @custom:signature   Unresolved_1150f0f3(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_1150f0f3(uint256 arg0) public view returns (bool) {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        var_a = msg.data[36:36];
        return !(!storage_map_b[var_a] > 0);
    }
    
    /// @custom:selector    0xb8940d60
    /// @custom:signature   Unresolved_b8940d60(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b8940d60(uint256 arg0, address arg1) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248(((arg0 << 0x05) + 0x20) + 0x1f))) < var_c) | ((var_c + (uint248(((arg0 << 0x05) + 0x20) + 0x1f))) > 0xffffffffffffffff));
        require(!(0x20 + (0x04 + arg0)) < (0x20 + ((0x04 + arg0) + (arg0 << 0x05))));
        require((0x20 + (arg0)) == (address(0x20 + (arg0))));
        require(!(tx.origin == msg.sender), "Dp");
        require(tx.origin == msg.sender, "Dp");
        require(!address(this).balance);
        address var_f = address(this);
        (bool success, bytes memory ret0) = address(var_i).Unresolved_70a08231(var_f); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(0 - var_c.length);
        require(0x01);
        uint256 var_n = 0;
        (bool success, bytes memory ret0) = address(var_o).transfer(0);
        require(ret0.length == 0);
        address var_q = address(tx.origin);
        (bool success, bytes memory ret0) = address(var_i).{ value: var_n ether }Unresolved_095ea7b3(var_q); // call
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(var_c.length == var_c.length);
        (bool success, bytes memory ret0) = address(tx.origin).transfer(address(this).balance);
        require(ret0.length == 0);
        require(tx.origin == 0xd6f3cbc86d6f17b100c0f76d2c64d8489036944b, "Dp");
    }
    
    /// @custom:selector    0x99d1d805
    /// @custom:signature   Unresolved_99d1d805(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_99d1d805(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(!arg2 > 0xffffffffffffffff);
        require(!(arg2) > 0xffffffffffffffff);
        require(!(arg1 < block.timestamp), "b");
        require(!(tx.origin == msg.sender), "b");
        require(tx.origin == msg.sender, "b");
        var_e = msg.data[36:36];
        require(0 == storage_map_c[var_e], "s1");
        var_e = msg.data[36:36];
        storage_map_c[var_e] = 0x01;
        uint256 var_f = var_f + (0x20 + (((0x1f + (arg2)) / 0x20) * 0x20));
        var_g = msg.data[36:36];
        var_f = 0xc0 + var_f;
        require(var_f.length < 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000);
        require((var_f.length / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) < 0x04ee2d6d415b85acef8100000000);
        require(((var_f.length / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) / 0x04ee2d6d415b85acef8100000000) < 0x2386f26fc10000);
        require((((var_f.length / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) / 0x04ee2d6d415b85acef8100000000) / 0x2386f26fc10000) < 0x05f5e100);
        require(((((var_f.length / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) / 0x04ee2d6d415b85acef8100000000) / 0x2386f26fc10000) / 0x05f5e100) < 0x2710);
        require((((((var_f.length / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) / 0x04ee2d6d415b85acef8100000000) / 0x2386f26fc10000) / 0x05f5e100) / 0x2710) < 0x64);
        require(((((((var_f.length / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) / 0x04ee2d6d415b85acef8100000000) / 0x2386f26fc10000) / 0x05f5e100) / 0x2710) / 0x64) < 0x0a);
        require(!0x80 > 0xffffffffffffffff);
        var_f = var_f + 0xa0;
        require(!0x80);
        require(var_f.length / 0x0a);
        uint256 var_s = 0;
        var_f = 0x1a + (var_f.length + ((0x20 + var_f) + var_f.length));
        require(0x41 == var_f.length);
        require(!(var_v) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0);
        require(!0x03 > 0x04);
        require(0x03);
        require(var_ad);
        require(address(var_ae));
        require(0x0aa3f528c107f052b1cd1a60991074ed18cc3ce2 == (address(var_ae)));
        nonce = storage_map_c[var_e] + nonce;
        address var_af = msg.sender;
        uint256 var_ag = arg0;
        require(address(0xe4ccddaa9dedf142a813f5f95bae1c).code.length);
        (bool success, bytes memory ret0) = address(0xe4ccddaa9dedf142a813f5f95bae1c).{ value: var_s ether }Unresolved_5b205424(var_af, var_ag, var_ah); // call
        emit SelfCash(msg.sender, arg0);
        require(!(0x01 > 0x04), "ECDSA: invalid signature length");
        require(0x01, "ECDSA: invalid signature length");
        require(!(0x01 > 0x04), "ECDSA: invalid signature length");
        require(0, "ECDSA: invalid signature length");
        require(!(0x01 > 0x04), "ECDSA: invalid signature length");
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, "ECDSA: invalid signature length");
        require(!(0x01 > 0x04), "ECDSA: invalid signature 's' value");
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe, "ECDSA: invalid signature 's' value");
        address var_n = address(msg.sender);
        require(!(bytes1(storage_map_d[var_n])), "b");
        require(!0x01, "b");
        require(!((store_e - 0x01) > store_e), "EXPIRED");
        require(0 > (store_e - 0x01), "EXPIRED");
        require(!(0 > ((store_e - 0x01) + 0)), "EXPIRED");
        require(0x02, "EXPIRED");
        require((((store_e - 0x01) + 0) / 0x02) == (((((store_e - 0x01) + 0) / 0x02) * 0x10) / 0x10) | !0x10, "EXPIRED");
    }
    
    /// @custom:selector    0xb92802f0
    /// @custom:signature   Unresolved_b92802f0(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b92802f0(uint256 arg0) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0 > 0xffffffffffffffff), "Sdf");
        require(!(((var_c + (uint248((0x20 + (arg0 + 0x1f)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (arg0 + 0x1f)) + 0x1f))) > 0xffffffffffffffff)), "Sdf");
        uint256 var_c = var_c + (uint248((0x20 + (arg0 + 0x1f)) + 0x1f));
        require(!(!bytes1(_initialized / 0x0100)), "Sdf");
        require(!(bytes1(_initialized / 0x0100)), "Sdf");
        require(address(this).code.length, "Sdf");
        require(!(!bytes1(_initialized)), "Sdf");
        _initialized = 0x01 | (uint248(_initialized));
        require(!(!bytes1(_initialized / 0x0100)), "Sdf");
        require(0x10, "Sdf");
        store_e = var_c.length / 0x10;
        require(!(0x01 > (var_c.length + 0x01)), "Sdf");
        var_c = 0x0b + (var_c.length + (0x20 + var_c));
        assembly { addr := create(0, var_c + 0x20, var_c.length) }
        require(address(240), "Sdf");
        store_g = (address(240)) | (uint96(store_g));
        require(!(!bytes1(_initialized / 0x0100)), CustomError_0dc149f0());
        _initialized = uint248(_initialized);
        require(!(bytes1(_initialized / 0x0100)), CustomError_0dc149f0());
    }
    
    /// @custom:selector    0xadc9772e
    /// @custom:signature   stake(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function stake(address arg0, uint256 arg1) public payable {
        require(arg0 == (address(arg0)));
        require(!(tx.origin == msg.sender), "b");
        require(tx.origin == msg.sender, "b");
        uint256 var_e = arg1;
        uint256 var_a = 0x64 + (var_f - var_f);
        require(address(arg0).code.length > 0, "Address: call to non-contract");
        var_l = 0x20;
        uint256 var_o = 0;
        (bool success, bytes memory ret0) = address(arg0).{ value: var_o ether }Unresolved_08c379a0(var_l); // call
        require(ret0.length == 0);
        require(!var_p);
        require(!var_p, "SafeERC20: ERC20 operation did not succeed");
        require(!(((0x80 + var_p) - 0x80) < 0x20), "SafeERC20: ERC20 operation did not succeed");
        require(var_a == var_a, "SafeERC20: ERC20 operation did not succeed");
        require(var_a, "SafeERC20: ERC20 operation did not succeed");
        require(0xe4ccddaa9dedf142a813f5f95bae1c == (address(arg0)));
        require(0xe4ccddaa9dedf142a813f5f95bae1c == (address(arg0)));
        require(0xe4ccddaa9dedf142a813f5f95bae1c == (address(arg0)));
        require(!0xe4ccddaa9dedf142a813f5f95bae1c == (address(arg0)));
        require(!0x01);
        require(address(arg0) == 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2);
        require(address(arg0) == 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2);
        require(!(address(arg0)) == 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2);
        require(!arg1 < 0x2386f26fc10000);
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa);
        emit Stake(msg.sender, arg1);
        require(!0x12 > 0x0c);
        emit Stake(msg.sender, var_e * 0);
        require(0x0f4240);
        emit Stake(msg.sender, var_e / 0x0f4240);
        require(address(arg0) + 0xffffffffffffffffffffffffffffffffff1b33225562120ebd57ec0a06a451e4);
        require(!arg1 < 0x02540be400);
        require(0);
        require(!0x0c > 0x0c);
        emit Stake(msg.sender, var_e * 0x01);
        emit Stake(msg.sender, arg1);
        require(address(arg0) == 0xdac17f958d2ee523a2206206994597c13d831ec7);
        require(!(address(arg0)) == 0xdac17f958d2ee523a2206206994597c13d831ec7);
        require(!arg1 < 0x2710);
        require(0x2260fac5e5542a773aa44fbcfedf7c193bc2c599 - (address(arg0)));
        require(!arg1 < 0x0f4240);
        require(0x04);
        emit Stake(msg.sender, arg1);
        (bool success, bytes memory ret0) = address(arg0).decimals(); // staticcall
        var_f = var_f + (uint248(ret0.length + 0x1f));
        require(!((var_f + ret0.length) - var_f) < 0x20);
        require(var_f.length == (bytes1(var_f.length)));
        require(bytes1(var_f.length) > 0);
        require(!arg1 < (0x0a ** (bytes1(var_f.length) - 0x02)));
        require(!0);
        var_f = var_f + (uint248(ret0.length + 0x3f));
        require(!var_f.length);
        if (!var_f.length) {
        }
        address var_q = address(msg.sender);
        require(!(bytes1(storage_map_h[var_q])), "b");
        require(!0x01, "b");
        require(!(store_e - 0x01) > store_e);
        require(0 > (store_e - 0x01));
        require(!0 > ((store_e - 0x01) + 0));
        require(0x02);
        require((((store_e - 0x01) + 0) / 0x02) == (((((store_e - 0x01) + 0) / 0x02) * 0x10) / 0x10) | !0x10);
    }
    
    /// @custom:selector    0xb1b22a1e
    /// @custom:signature   Unresolved_b1b22a1e(uint256 arg0, address arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b1b22a1e(uint256 arg0, address arg1) public view {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!(tx.origin == msg.sender), "G");
        require(tx.origin == msg.sender, "G");
        require(!0 < (arg0));
        require(0 < (arg0));
        require(!(((0 + (0x20 + (0x04 + arg0))) + 0x20) - (0 + (0x20 + (0x04 + arg0)))) < 0x20);
        require((0 + (0x20 + (arg0))) == (address(0 + (0x20 + (arg0)))));
        require(tx.origin == 0x92c56e712889300d927e5380e7d7de786cf673e9, "G");
        require(tx.origin == 0x92c56e712889300d927e5380e7d7de786cf673e9, "G");
    }
    
    /// @custom:selector    0x5f3264d9
    /// @custom:signature   Unresolved_5f3264d9() public
    function Unresolved_5f3264d9() public {
        require(!(!bytes1(_initialized / 0x0100)), CustomError_0dc149f0());
        require(!(bytes1(_initialized / 0x0100)), CustomError_0dc149f0());
        require(address(this).code.length, CustomError_0dc149f0());
        require(!(!bytes1(_initialized)), CustomError_0dc149f0());
        _initialized = 0x01 | (uint248(_initialized));
        require(!(!bytes1(_initialized / 0x0100)), CustomError_0dc149f0());
        require(!(!bytes1(_initialized / 0x0100)), CustomError_0dc149f0());
        _initialized = uint248(_initialized);
        require(!(bytes1(_initialized / 0x0100)), CustomError_0dc149f0());
    }
}