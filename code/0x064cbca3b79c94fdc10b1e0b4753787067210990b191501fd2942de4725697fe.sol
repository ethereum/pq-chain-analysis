// heimdall 0.9.2 decompile of 0x3022415b85f4d1e6ce8e9a25904f018455607416, runtime code at block 26,660,000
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
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_e;
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_b;
    mapping(bytes32 => bytes32) storage_map_c;
    bytes32 storage_map_c[storage_map_b[var_g] + keccak256(var_g)];
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_f;
    
    event Event_f8d49fc5();
    event Event_8c5be1e5();
    event Event_9465fa0c();
    event Event_ddf252ad();
    event Event_8e05e0e3();
    
    /// @custom:selector    0x06fdde03
    /// @custom:signature   Unresolved_06fdde03() public view returns (string memory)
    function Unresolved_06fdde03() public view returns (string memory) {
        var_f = keccak256(var_g);
        if (storage_map_a[var_f]) {
            if (storage_map_a[var_f] - ((storage_map_a[var_f] >> 0x01) < 0x20)) {
                var_f = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                var_e = var_e + (0x20 + (((0x1f + (storage_map_a[var_f] >> 0x01)) / 0x20) * 0x20));
                if (storage_map_a[var_f]) {
                    if (storage_map_a[var_f] - ((storage_map_a[var_f] >> 0x01) < 0x20)) {
                        var_f = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                        if (!storage_map_a[var_f] >> 0x01) {
                            if (0x1f < (storage_map_a[var_f] >> 0x01)) {
                                var_f = keccak256(var_f);
                                if ((0x20 + var_e) + (storage_map_a[var_f] >> 0x01) > (0x20 + (0x20 + var_e))) {
                                    return abi.encodePacked(0x20, var_e.length);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xb41a88c0
    /// @custom:signature   Unresolved_b41a88c0() public view returns (bytes memory)
    function Unresolved_b41a88c0() public view returns (bytes memory) {
        var_f = keccak256(var_g);
        var_e = var_e + (0x20 + (0x20 * storage_map_a[var_f]));
        if (!storage_map_a[var_f]) {
            var_f = keccak256(var_f);
            if ((0x20 + var_e) + (0x20 * storage_map_a[var_f]) > (0x20 + (0x20 + var_e))) {
                return abi.encodePacked(0x20, var_e.length);
            }
        }
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   Unresolved_a9059cbb(address arg0, uint256 arg1) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a9059cbb(address arg0, uint256 arg1) public returns (bool) {
        require(arg0 == (address(arg0)));
        uint256 var_f = 0x80 + (0x20 + var_f);
        var_g = keccak256(var_h);
        require(!arg1 > storage_map_b[var_g]);
        require(!(storage_map_b[var_g] - arg1) > storage_map_b[var_g]);
        var_f = 0x80 + (0x20 + var_f);
        var_g = keccak256(var_h);
        storage_map_b[var_g] = storage_map_b[var_g] - arg1;
        var_f = 0x80 + (0x20 + var_f);
        var_g = keccak256(var_h);
        require(!storage_map_b[var_g] > (arg1 + storage_map_b[var_g]));
        var_g = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(arg1 + storage_map_b[var_g]) < storage_map_b[var_g]);
        var_g = keccak256(var_h);
        storage_map_b[var_g] = arg1 + storage_map_b[var_g];
        emit Event_ddf252ad(msg.sender, address(arg0), arg1);
        return 0x01;
    }
    
    /// @custom:selector    0x94cf795e
    /// @custom:signature   Unresolved_94cf795e() public view returns (bytes memory)
    function Unresolved_94cf795e() public view returns (bytes memory) {
        var_f = keccak256(var_g);
        var_e = var_e + (0x20 + (0x20 * storage_map_a[var_f]));
        if (!storage_map_a[var_f]) {
            var_f = keccak256(var_f);
            if ((0x20 + var_e) + (0x20 * storage_map_a[var_f]) > (0x20 + (0x20 + var_e))) {
                return abi.encodePacked(0x20, var_e.length);
            }
        }
    }
    
    /// @custom:selector    0xbc3962b5
    /// @custom:signature   Unresolved_bc3962b5() public view returns (uint256)
    function Unresolved_bc3962b5() public view returns (uint256) {
        var_f = keccak256(var_g);
        return storage_map_a[var_f];
    }
    
    /// @custom:selector    0x9a493e75
    /// @custom:signature   Unresolved_9a493e75(uint256 arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_9a493e75(uint256 arg0, uint256 arg1, uint256 arg2) public pure {
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(!((var_c + (uint248(0x3f + (arg1 + 0x1f)))) < var_c) | ((var_c + (uint248(0x3f + (arg1 + 0x1f)))) > 0xffffffffffffffff));
        require(!arg2 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x173825d9
    /// @custom:signature   Unresolved_173825d9(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_173825d9(address arg0) public {
        require(arg0 == (address(arg0)));
        uint256 var_f = 0x80 + (0x20 + var_f);
        var_g = keccak256(var_h);
        if (storage_map_b[var_g]) {
            var_f = 0x80 + (0x20 + var_f);
            var_g = keccak256(var_h);
            if (storage_map_b[var_g]) {
                require(bytes1(storage_map_b[var_g]));
                require(bytes1(storage_map_b[var_g]));
                var_f = 0x60 + (0x20 + var_f);
                var_g = keccak256(var_h);
                require(address(arg0));
                require(address(arg0) - msg.sender);
                require(!(storage_map_b[var_g] - 0x01) > storage_map_b[var_g]);
                var_g = keccak256(var_g);
                storage_map_c[storage_map_b[var_g] + keccak256(var_g)] = uint96(storage_map_c[storage_map_b[var_g] + keccak256(var_g)]);
                storage_map_b[var_g] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + storage_map_b[var_g];
                var_f = 0x60 + (0x20 + var_f);
                var_g = keccak256(var_h);
                storage_map_b[var_g] = storage_map_b[var_g];
                var_g = keccak256(var_g);
                require(!0 < (storage_map_b[var_g] - 0x01));
                require(storage_map_b[var_g]);
                var_g = keccak256(var_h);
                storage_map_b[var_g] = uint248(storage_map_b[var_g]);
                emit Event_f8d49fc5(address(arg0));
                var_g = keccak256(var_g);
                require(!storage_map_b[var_g]);
            }
        }
        var_g = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(0 < storage_map_b[var_g]);
        var_g = keccak256(var_g);
        require(address(storage_map_d[var_g]) - (address(arg0)));
        require(0x01);
        var_g = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_b[var_g] - 0x01) > storage_map_b[var_g]);
        require((storage_map_b[var_g] - 0x01) < storage_map_b[var_g]);
        var_g = keccak256(var_g);
        require(0 < storage_map_b[var_g]);
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   Unresolved_70a08231(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_70a08231(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        var_g = keccak256(var_h);
        return storage_map_b[var_g];
    }
    
    /// @custom:selector    0x5c60da1b
    /// @custom:signature   Unresolved_5c60da1b() public view returns (address)
    function Unresolved_5c60da1b() public view returns (address) {
        var_f = keccak256(var_g);
        return address(storage_map_a[var_f]);
    }
    
    /// @custom:selector    0x18160ddd
    /// @custom:signature   Unresolved_18160ddd() public view returns (uint256)
    function Unresolved_18160ddd() public view returns (uint256) {
        uint256 var_f = 0x80 + (0x20 + var_f);
        var_g = keccak256(var_h);
        require(!storage_map_b[var_g] > storage_map_b[var_g]);
        if (!(storage_map_b[var_g] - storage_map_b[var_g]) > storage_map_b[var_g]) {
            var_g = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            return storage_map_b[var_g] - storage_map_b[var_g];
        }
    }
    
    /// @custom:selector    0xb4368904
    /// @custom:signature   Unresolved_b4368904(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_b4368904(uint256 arg0, uint256 arg1) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        uint256 var_f = 0x80 + (0x20 + var_f);
        var_g = keccak256(var_h);
        require(bytes1(storage_map_b[var_g]), "signaturesRequired must be less or equal than the number of signers");
        require(arg1 > 0, "signaturesRequired must be less or equal than the number of signers");
        require(arg0, "signaturesRequired must be less or equal than the number of signers");
        require(!(arg1 > (arg0)), "signaturesRequired must be less or equal than the number of signers");
        var_f = 0x60 + (0x20 + var_f);
        var_g = keccak256(var_h);
        storage_map_b[var_g] = 0;
        var_g = keccak256(var_g);
        require(!(keccak256(var_g) + storage_map_b[var_g]) > keccak256(var_g));
        var_f = 0x60 + (0x20 + var_f);
        var_g = keccak256(var_h);
        require(!0 < (arg0));
        require(0 < (arg0));
        require(!(((0 + (0x20 + (0x04 + arg0))) + 0x20) - (0 + (0x20 + (0x04 + arg0)))) < 0x20);
        require((0 + (0x20 + (arg0))) == (address(0 + (0x20 + (arg0)))));
        storage_map_b[var_g] = storage_map_b[var_g] + 0x01;
        var_g = keccak256(var_g);
        storage_map_e[var_g] = (address(0 + (0x20 + (arg0)))) | (uint96(storage_map_e[var_g]));
        require(0x01, "newSigners must be greater than 0");
        var_f = 0x60 + (0x20 + var_f);
        var_g = keccak256(var_h);
        storage_map_b[var_g] = storage_map_b[var_g];
        var_g = keccak256(var_g);
        require(!storage_map_b[var_g], "newSigners must be greater than 0");
        var_g = keccak256(var_g);
        require(!(keccak256(var_g) + storage_map_b[var_g] > keccak256(var_g)), "newSigners must be greater than 0");
        require(!(keccak256(var_g) + storage_map_b[var_g] > keccak256(var_g)), "newSigners must be greater than 0");
        var_g = keccak256(var_h);
        storage_map_b[var_g] = arg1;
    }
    
    /// @custom:selector    0x0776076f
    /// @custom:signature   Unresolved_0776076f(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_0776076f(address arg0) public view returns (bool) {
        require(arg0 == (address(arg0)));
        var_g = keccak256(var_h);
        return !(!bytes1(storage_map_b[var_g]));
    }
    
    /// @custom:selector    0x313ce567
    /// @custom:signature   Unresolved_313ce567() public view returns (bool)
    function Unresolved_313ce567() public view returns (bool) {
        var_f = keccak256(var_g);
        return bytes1(storage_map_a[var_f]);
    }
    
    /// @custom:selector    0x95d89b41
    /// @custom:signature   Unresolved_95d89b41() public view returns (string memory)
    function Unresolved_95d89b41() public view returns (string memory) {
        var_f = keccak256(var_g);
        if (storage_map_a[var_f]) {
            if (storage_map_a[var_f] - ((storage_map_a[var_f] >> 0x01) < 0x20)) {
                var_f = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                var_e = var_e + (0x20 + (((0x1f + (storage_map_a[var_f] >> 0x01)) / 0x20) * 0x20));
                if (storage_map_a[var_f]) {
                    if (storage_map_a[var_f] - ((storage_map_a[var_f] >> 0x01) < 0x20)) {
                        var_f = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                        if (!storage_map_a[var_f] >> 0x01) {
                            if (0x1f < (storage_map_a[var_f] >> 0x01)) {
                                var_f = keccak256(var_f);
                                if ((0x20 + var_e) + (storage_map_a[var_f] >> 0x01) > (0x20 + (0x20 + var_e))) {
                                    return abi.encodePacked(0x20, var_e.length);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xdd62ed3e
    /// @custom:signature   Unresolved_dd62ed3e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dd62ed3e(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x7065cb48
    /// @custom:signature   Unresolved_7065cb48(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7065cb48(address arg0) public {
        require(arg0 == (address(arg0)));
        uint256 var_f = 0x80 + (0x20 + var_f);
        var_g = keccak256(var_h);
        require(bytes1(storage_map_b[var_g]));
        var_f = 0x80 + (0x20 + var_f);
        var_g = keccak256(var_h);
        require(!bytes1(storage_map_b[var_g]));
        if (address(arg0)) {
            var_f = 0x60 + (0x20 + var_f);
            var_g = keccak256(var_h);
            storage_map_b[var_g] = storage_map_b[var_g] + 0x01;
            var_g = keccak256(var_g);
            storage_map_f[var_g] = (address(arg0)) | (uint96(storage_map_f[var_g]));
            var_f = 0x60 + (0x20 + var_f);
            var_g = keccak256(var_h);
            storage_map_b[var_g] = storage_map_b[var_g];
            var_g = keccak256(var_g);
            if (!storage_map_b[var_g]) {
                require(address(arg0));
                var_f = 0x80 + (0x20 + var_f);
                var_g = keccak256(var_h);
                storage_map_b[var_g] = 0x01 | (uint248(storage_map_b[var_g]));
                emit Event_9465fa0c(address(arg0));
                storage_map_b[var_g] = 0;
                require(!storage_map_b[var_g]);
                var_g = keccak256(var_h);
                storage_map_b[var_g] = 0x01 | (uint248(storage_map_b[var_g]));
                emit Event_9465fa0c(address(arg0));
                var_g = keccak256(var_g);
                require(!(keccak256(var_g) + storage_map_b[var_g]) > keccak256(var_g));
                storage_map_b[var_g] = storage_map_b[var_g];
                require(!(keccak256(var_g) + storage_map_b[var_g]) > keccak256(var_g));
            }
        }
    }
    
    /// @custom:selector    0x5a8b1a9f
    /// @custom:signature   Unresolved_5a8b1a9f(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_5a8b1a9f(uint256 arg0, address arg1) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248(0x3f + (arg0 + 0x1f)))) < var_c) | ((var_c + (uint248(0x3f + (arg0 + 0x1f)))) > 0xffffffffffffffff));
        uint256 var_c = var_c + (uint248(0x3f + (arg0 + 0x1f)));
        require(arg1 == (address(arg1)));
        var_c = 0x80 + (0x20 + var_c);
        var_a = keccak256(var_k);
        if (storage_map_g[var_a]) {
            var_c = 0x60 + (0x20 + var_c);
            var_a = keccak256(var_k);
            require(bytes1(storage_map_g[var_a]));
            var_c = 0x60 + (0x20 + var_c);
            var_a = keccak256(var_k);
            require(address(storage_map_g[var_a]) - (address(arg1)));
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(!var_c.length > 0xffffffffffffffff);
            require(bytes1(storage_map_g[var_a]));
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(bytes1(storage_map_g[var_a]) - ((storage_map_g[var_a] >> 0x01) < 0x20));
            var_a = keccak256(var_a);
            require(!(storage_map_g[var_a] >> 0x01) > 0x1f);
            require(!var_c.length < 0x20);
            require(!(keccak256(var_a) + ((var_c.length + 0x1f) >> 0x05)) < (keccak256(var_a) + (((storage_map_g[var_a] >> 0x01) + 0x1f) >> 0x05)));
            var_a = keccak256(var_a);
            require((var_c.length > 0x1f) == 0x01);
            require(!0 < (uint248(var_c.length)));
            storage_map_g[var_a] = (~(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff >> (bytes1(var_c.length << 0x03)))) & (var_u);
            storage_map_g[var_a] = (var_c.length << 0x01) + 0x01;
            var_c = 0x60 + (0x20 + var_c);
            var_a = keccak256(var_k);
            storage_map_g[var_a] = (address(arg1)) | (uint96(storage_map_g[var_a]));
            emit Event_8e05e0e3(keccak256(var_aa), address(arg1));
            require(!(uint248(var_c.length)) < var_c.length);
        }
    }
    
    /// @custom:selector    0xdd6ad77e
    /// @custom:signature   Unresolved_dd6ad77e(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_dd6ad77e(uint256 arg0) public view returns (bool) {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248(0x3f + (arg0 + 0x1f)))) < var_c) | ((var_c + (uint248(0x3f + (arg0 + 0x1f)))) > 0xffffffffffffffff));
        uint256 var_c = var_c + (uint248(0x3f + (arg0 + 0x1f)));
        var_a = keccak256(var_s);
        return !(!bytes1(storage_map_g[var_a]));
    }
    
    /// @custom:selector    0xf5d124de
    /// @custom:signature   Unresolved_f5d124de(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_f5d124de(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view {
        require(arg0 == (address(arg0)));
        require(!arg2 > 0xffffffffffffffff);
        require(!(arg2) > 0xffffffffffffffff);
        require(!((var_c + (uint248(0x3f + (arg2 + 0x1f)))) < var_c) | ((var_c + (uint248(0x3f + (arg2 + 0x1f)))) > 0xffffffffffffffff));
        uint256 var_c = var_c + (uint248(0x3f + (arg2 + 0x1f)));
        require(!arg3 > 0xffffffffffffffff);
        require(!(arg3) > 0xffffffffffffffff);
        var_a = keccak256(var_s);
        require(!(bytes1(storage_map_g[var_a])), "TFT transacton ID already known");
    }
    
    /// @custom:selector    0x54fd4d50
    /// @custom:signature   Unresolved_54fd4d50() public view returns (bytes memory)
    function Unresolved_54fd4d50() public view returns (bytes memory) {
        var_f = keccak256(var_g);
        if (storage_map_a[var_f]) {
            if (storage_map_a[var_f] - ((storage_map_a[var_f] >> 0x01) < 0x20)) {
                var_f = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                var_e = var_e + (0x20 + (((0x1f + (storage_map_a[var_f] >> 0x01)) / 0x20) * 0x20));
                if (storage_map_a[var_f]) {
                    if (storage_map_a[var_f] - ((storage_map_a[var_f] >> 0x01) < 0x20)) {
                        var_f = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                        if (!storage_map_a[var_f] >> 0x01) {
                            if (0x1f < (storage_map_a[var_f] >> 0x01)) {
                                var_f = keccak256(var_f);
                                if ((0x20 + var_e) + (storage_map_a[var_f] >> 0x01) > (0x20 + (0x20 + var_e))) {
                                    return abi.encodePacked(0x20, var_e.length);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public returns (bool) {
        require(arg0 == (address(arg0)));
        var_h = keccak256(var_i);
        storage_map_h[var_h] = arg1;
        emit Event_8c5be1e5(msg.sender, address(arg0), arg1);
        return 0x01;
    }
}