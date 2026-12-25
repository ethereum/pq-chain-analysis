// heimdall 0.9.2 (decompile), runtime code of 0xedff28d0ba83597bb79ad6aaf933e4b04b4ad31b, read at block 26,700,000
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
    uint256 public constant EntryPoint = 919346555661919120328003114047271114853032820133;
    uint256 public constant FallbackHandler = 707333243967620420209567320198062127495560685003;
    
    bytes32 store_a;
    address store_c;
    address public getOwner;
    bytes32 store_e;
    uint256 public nonce;
    bytes32 store_g;
    bytes32 store_i;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    
    event ExecutionFromModuleSuccess(address);
    event AAOwnerSet(address);
    event ImplementUpdated(address);
    event ExecutionFromModuleFailure(address);
    event ChangedGuard(address);
    event ChangedFallbackHandler(address);
    event EnabledModule(address);
    
    /// @custom:selector    0xe009cfde
    /// @custom:signature   Unresolved_e009cfde(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e009cfde(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xbfceb0e7
    /// @custom:signature   Unresolved_bfceb0e7(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_bfceb0e7(uint256 arg0) public view {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0 > 0xffffffffffffffff), "GS031");
        require(!(((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff)), "GS031");
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f));
        require(address(this) == msg.sender, "GS031");
        require(!(((0x20 + var_c) + var_c.length) - (0x20 + var_c)) < 0x20);
        require(!(var_j) > 0xffffffffffffffff);
        require(((0x20 + var_c) + (var_k) + 0x1f) < ((0x20 + var_c) + var_c.length));
        require(!(var_l) > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x83aa7c9e
    /// @custom:signature   Unresolved_83aa7c9e(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_83aa7c9e(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(0xa108ece2923fac15d5987f6b9010edf4bdf67da5 == msg.sender);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_c = var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f));
        require(!(0x20 + (0x04 + arg0)) < ((0x20 + (0x04 + arg0)) + (arg0 << 0x05)));
        require(!(0x20 + (arg0)) > 0xffffffffffffffff);
        require(!((var_c + 0xa0) < var_c) | ((var_c + 0xa0) > 0xffffffffffffffff));
        var_c = var_c + 0xa0;
        require((0x20 + (arg0)) + (0x20 + (arg0)) == ((0x20 + (arg0)) + (0x20 + (arg0))));
        require((0x20 + ((0x20 + (arg0)) + (0x20 + (arg0)))) == (address(0x20 + ((0x20 + (arg0)) + (0x20 + (arg0))))));
        require(!((0x20 + (arg0)) + (0x20 + (arg0)) + 0x60) > 0xffffffffffffffff);
        require(!((0x20 + (arg0)) + (0x20 + (arg0)) + ((0x20 + (arg0)) + (0x20 + (arg0)) + 0x60)) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (0x1f + ((0x20 + (arg0)) + (0x20 + (arg0)) + ((0x20 + (arg0)) + (0x20 + (arg0)) + 0x60)))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + ((0x20 + (arg0)) + (0x20 + (arg0)) + ((0x20 + (arg0)) + (0x20 + (arg0)) + 0x60)))) + 0x1f))) > 0xffffffffffffffff));
        var_c = var_c + (uint248((0x20 + (0x1f + ((0x20 + (arg0)) + (0x20 + (arg0)) + ((0x20 + (arg0)) + (0x20 + (arg0)) + 0x60)))) + 0x1f));
        uint256 var_j = 0;
        require(!((0x20 + (arg0)) + (0x20 + (arg0)) + 0x80) > 0xffffffffffffffff);
        require(address(store_a));
        address var_l = address(var_m);
        var_n = var_o;
        var_p = 0x80;
        require(!0 < (var_r));
        require(0 < 0x02);
        uint256 var_t = 0;
        require(address(store_a).code.length);
        (bool success, bytes memory ret0) = address(store_a).{ value: var_j ether }checkTransaction(var_l, var_n, var_p, var_t); // call
        require(!0 > 0x01);
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        require(!0 < (var_r));
        (bool success, bytes memory ret0) = address(var_m).transfer(var_o);
        require(ret0.length == 0);
        require(var_u);
        var_l = success;
        require(address(store_a).code.length);
        (bool success, bytes memory ret0) = address(store_a).{ value: var_t ether }checkAfterExecution(var_l); // call
        if (!var_v) {
        }
        if (!0 > 0x01) {
            require(!0 > 0x01);
        }
    }
    
    /// @custom:selector    0x06c4bacc
    /// @custom:signature   updateImplement(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function updateImplement(address arg0) public {
        require(arg0 == (address(arg0)));
        require(address(this) == msg.sender, "GS031");
        store_c = (address(arg0)) | (uint96(store_c));
        emit ImplementUpdated(address(arg0));
    }
    
    /// @custom:selector    0x70641a22
    /// @custom:signature   Unresolved_70641a22(address arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_70641a22(address arg0, uint256 arg1, uint256 arg2) public {
        require(arg0 == (address(arg0)));
        require(!arg2 > 0xffffffffffffffff);
        require(!(arg2) > 0xffffffffffffffff);
        require(0xa108ece2923fac15d5987f6b9010edf4bdf67da5 == msg.sender);
        require(!address(store_a));
        address var_c = address(arg0);
        uint256 var_h = 0;
        require(0 < 0x02);
        require(address(store_a).code.length);
        (bool success, bytes memory ret0) = address(store_a).{ value: var_h ether }Unresolved_c5caf0cd(var_c); // call
        uint256 var_b = 0;
        var_k = var_k + (0x20 + (((0x1f + (arg2)) / 0x20) * 0x20));
        var_o = msg.data[36:36];
        var_k = 0x20 + var_k;
        require(!0 > 0x01);
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        require(!0 < (var_s));
        (bool success, bytes memory ret0) = address(var_o).Unresolved_(var_u); // delegatecall
        require(ret0.length == 0);
        require(var_k.length);
        var_v = success;
        require(address(store_a).code.length);
        (bool success, bytes memory ret0) = address(store_a).{ value: var_b ether }Unresolved_30adc7da(var_v); // call
        var_x = success;
        require(address(store_a).code.length);
        (bool success, bytes memory ret0) = address(store_a).{ value: var_b ether }Unresolved_30adc7da(var_x); // call
        if (!0 < (var_s)) {
            (bool success, bytes memory ret0) = address(var_o).transfer(var_y);
            require(!(0 < (var_s)), "Not from entrypoint");
        }
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public returns (uint256) {
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg1)) / 0x20) * 0x20));
        require(0x41 - var_a.length, "ECDSA: invalid signature");
        require(!(var_e > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0), "ECDSA: invalid signature");
        require(!(0x03 > 0x04), "ECDSA: invalid signature");
        require(0x03, "ECDSA: invalid signature");
        require(!(0 == (address(getOwner))), "ECDSA: invalid signature");
        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
        return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
        require(!(0x03 > 0x04), "ECDSA: invalid signature");
        require(0x02, "ECDSA: invalid signature");
        require(!(0x03 > 0x04), "ECDSA: invalid signature length");
        require(0x01, "ECDSA: invalid signature length");
        require(!(0x03 > 0x04), "ECDSA: invalid signature 's' value");
        require(0, "ECDSA: invalid signature 's' value");
        require(var_s);
        if (address(var_t)) {
        }
    }
    
    /// @custom:selector    0x2d9ad53d
    /// @custom:signature   isModuleEnabled(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isModuleEnabled(address arg0) public view returns (bool) {
        require(arg0 == (address(arg0)));
        require(address(arg0) == 0x01);
        return !(address(arg0) == 0x01);
        address var_b = address(arg0);
        return !(!address(storage_map_d[var_b]));
    }
    
    /// @custom:selector    0xf08a0323
    /// @custom:signature   setFallbackHandler(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setFallbackHandler(address arg0) public {
        require(arg0 == (address(arg0)));
        require(address(this) == msg.sender, "GS031");
        store_e = arg0 << 0x60;
        emit ChangedFallbackHandler(address(arg0));
    }
    
    /// @custom:selector    0x856dfd99
    /// @custom:signature   getFallbackHandler() public view returns (address)
    function getFallbackHandler() public view returns (address) {
        return address(store_a >> 0x60);
    }
    
    /// @custom:selector    0x610b5925
    /// @custom:signature   enableModule(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function enableModule(address arg0) public {
        require(arg0 == (address(arg0)));
        require(address(this) == msg.sender, "GS031");
        require(!(address(arg0)), "GS101");
        require(!(0x01 == (address(arg0))), "GS101");
        address var_e = address(arg0);
        require(!(address(storage_map_f[var_e])), "GS102");
        var_e = address(arg0);
        storage_map_f[var_e] = (uint96(storage_map_f[var_e])) | (address(store_g));
        store_g = (address(arg0)) | (uint96(store_g));
        emit EnabledModule(address(arg0));
        require(!(!address(arg0)), "GS101");
    }
    
    /// @custom:selector    0x6b34af62
    /// @custom:signature   Unresolved_6b34af62(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    function Unresolved_6b34af62(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10) public returns (uint256) {
        require(!arg0 > 0xffffffffffffffff);
        require(arg2 == (address(arg2)));
        require(0xa108ece2923fac15d5987f6b9010edf4bdf67da5 == msg.sender);
        require(!arg3);
        (bool success, bytes memory ret0) = address(msg.sender).transfer(arg3);
        require(ret0.length == 0);
        nonce = nonce + 0x01;
        require((arg0 + 0x20) == nonce);
        return 0x02;
        require(!(arg0 + (arg0 + 0x0140)) > 0xffffffffffffffff);
        require(!0 > 0x01);
        require(!0x01 > (arg0 + (arg0 + 0x0140)));
        require(!0x01 < 0x01);
        require(!(bytes1(0 + (0x20 + (arg0 + (arg0 + 0x0140)))) >> 0xf8) > 0x01);
        require(!(bytes1(0 + (0x20 + (arg0 + (arg0 + 0x0140)))) >> 0xf8) > 0x01);
        require((bytes1(0 + (0x20 + (arg0 + (arg0 + 0x0140)))) >> 0xf8) == 0);
        require(!(arg0 + (arg0 + 0x40)) > 0xffffffffffffffff);
        require(!(arg0 + (arg0 + 0x60)) > 0xffffffffffffffff);
        require(!(arg0 + (arg0 + 0x0120)) > 0xffffffffffffffff);
        require(!(arg0 + (0x0140 + (arg0))) > 0xffffffffffffffff);
        require(!0x01 > 0x21);
        if (!0x21 > (arg0 + (0x0140 + (arg0)))) {
            require(!0x21 > (arg0 + (0x0140 + (arg0))));
        }
    }
    
    /// @custom:selector    0x5229073f
    /// @custom:signature   Unresolved_5229073f(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_5229073f(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public {
        require(arg0 == (address(arg0)));
        require(!arg2 > 0xffffffffffffffff);
        require(!(arg2) > 0xffffffffffffffff);
        require(arg3 < 0x02);
        address var_b = msg.sender;
        require(address(0xa108ece2923fac15d5987f6b9010edf4bdf67da5).code.length);
        (bool success, bytes memory ret0) = address(0xa108ece2923fac15d5987f6b9010edf4bdf67da5).{ value: 0 ether }Unresolved_09304923(var_b); // call
        require(!arg3 > 0x01);
        require(arg3 - 0);
        store_i = 0x01 | (msg.sender << 0x60);
        address var_c = msg.sender;
        require(address(storage_map_j[var_c]));
        var_f = var_f + (0x20 + (((0x1f + (arg2)) / 0x20) * 0x20));
        var_j = msg.data[36:36];
        var_f = 0x20 + var_f;
        require(!arg3 > 0x01);
        require(arg3 - 0x01);
        require(!0 < (var_n));
        (bool success, bytes memory ret0) = address(var_j).Unresolved_(var_p); // delegatecall
        require(ret0.length == 0);
        require(var_f.length);
        if (!0 < (var_n)) {
            (bool success, bytes memory ret0) = address(var_j).transfer(var_q);
            require(!(0 < (var_n)), "GS104");
        }
    }
    
    /// @custom:selector    0x2f54bf6e
    /// @custom:signature   isOwner(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isOwner(address arg0) public view returns (bool) {
        require(arg0 == (address(arg0)));
        return !(!(address(arg0)) == (address(getOwner)));
    }
    
    /// @custom:selector    0xe19a9dd9
    /// @custom:signature   setGuard(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setGuard(address arg0) public {
        require(arg0 == (address(arg0)));
        require(address(this) == msg.sender, "GS031");
        store_e = arg0;
        emit ChangedGuard(address(arg0));
    }
    
    /// @custom:selector    0xbfefafc6
    /// @custom:signature   Unresolved_bfefafc6(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_bfefafc6(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(0xa108ece2923fac15d5987f6b9010edf4bdf67da5 == msg.sender);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_c = var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f));
        require(!(0x20 + (0x04 + arg0)) < ((0x20 + (0x04 + arg0)) + (arg0 << 0x05)));
        require(!(0x20 + (arg0)) > 0xffffffffffffffff);
        require(!((var_c + 0xa0) < var_c) | ((var_c + 0xa0) > 0xffffffffffffffff));
        var_c = var_c + 0xa0;
        require((0x20 + (arg0)) + (0x20 + (arg0)) == ((0x20 + (arg0)) + (0x20 + (arg0))));
        require((0x20 + ((0x20 + (arg0)) + (0x20 + (arg0)))) == (address(0x20 + ((0x20 + (arg0)) + (0x20 + (arg0))))));
        require(!((0x20 + (arg0)) + (0x20 + (arg0)) + 0x60) > 0xffffffffffffffff);
        require(!((0x20 + (arg0)) + (0x20 + (arg0)) + ((0x20 + (arg0)) + (0x20 + (arg0)) + 0x60)) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (0x1f + ((0x20 + (arg0)) + (0x20 + (arg0)) + ((0x20 + (arg0)) + (0x20 + (arg0)) + 0x60)))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + ((0x20 + (arg0)) + (0x20 + (arg0)) + ((0x20 + (arg0)) + (0x20 + (arg0)) + 0x60)))) + 0x1f))) > 0xffffffffffffffff));
        var_c = var_c + (uint248((0x20 + (0x1f + ((0x20 + (arg0)) + (0x20 + (arg0)) + ((0x20 + (arg0)) + (0x20 + (arg0)) + 0x60)))) + 0x1f));
        uint256 var_j = 0;
        require(!((0x20 + (arg0)) + (0x20 + (arg0)) + 0x80) > 0xffffffffffffffff);
        require(address(store_a));
        address var_l = address(var_m);
        var_n = var_o;
        var_p = 0x80;
        require(!0 < (var_r));
        require(0 < 0x02);
        uint256 var_t = 0;
        require(address(store_a).code.length);
        (bool success, bytes memory ret0) = address(store_a).{ value: var_j ether }checkTransaction(var_l, var_n, var_p, var_t); // call
        require(!0 > 0x01);
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        require(!0 < (var_r));
        (bool success, bytes memory ret0) = address(var_m).Unresolved_(var_u); // delegatecall
        require(ret0.length == 0);
        require(var_v);
        var_l = success;
        require(address(store_a).code.length);
        (bool success, bytes memory ret0) = address(store_a).{ value: var_t ether }checkAfterExecution(var_l); // call
        if (!var_w) {
        }
        var_p = success;
        require(address(store_a).code.length);
        (bool success, bytes memory ret0) = address(store_a).{ value: var_t ether }checkAfterExecution(var_p); // call
        if (!0 < (var_r)) {
            (bool success, bytes memory ret0) = address(var_m).transfer(var_o);
            require(!0 < (var_r));
        }
    }
    
    /// @custom:selector    0x468721a7
    /// @custom:signature   Unresolved_468721a7(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_468721a7(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public {
        require(arg0 == (address(arg0)));
        require(!arg2 > 0xffffffffffffffff);
        require(!(arg2) > 0xffffffffffffffff);
        require(arg3 < 0x02);
        address var_b = msg.sender;
        require(address(0xa108ece2923fac15d5987f6b9010edf4bdf67da5).code.length);
        (bool success, bytes memory ret0) = address(0xa108ece2923fac15d5987f6b9010edf4bdf67da5).{ value: 0 ether }Unresolved_09304923(var_b); // call
        require(!arg3 > 0x01);
        require(arg3 - 0);
        store_i = 0x01 | (msg.sender << 0x60);
        address var_c = msg.sender;
        require(address(storage_map_j[var_c]));
        var_f = var_f + (0x20 + (((0x1f + (arg2)) / 0x20) * 0x20));
        var_j = msg.data[36:36];
        var_f = 0x20 + var_f;
        require(!arg3 > 0x01);
        require(arg3 - 0x01);
        require(!0 < (var_n));
        (bool success, bytes memory ret0) = address(var_j).Unresolved_(var_p); // delegatecall
        require(ret0.length == 0);
        require(var_f.length);
        emit ExecutionFromModuleFailure(msg.sender);
        store_i = (store_i >> 0x60) << 0x60;
        emit ExecutionFromModuleSuccess(msg.sender);
        store_i = (store_i >> 0x60) << 0x60;
        if (!0 < (var_n)) {
            (bool success, bytes memory ret0) = address(var_j).transfer(var_q);
            require(!(0 < (var_n)), "GS104");
        }
    }
    
    /// @custom:selector    0x36b14535
    /// @custom:signature   Initialize(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Initialize(address arg0) public {
        require(arg0 == (address(arg0)));
        require(address(getOwner) == 0, "account: have set up");
        getOwner = (address(arg0)) | (uint96(getOwner));
        emit AAOwnerSet(address(arg0));
        store_e = 0x7be5eb6d14f43b8a8f6f0dafc807086c8605e5cb000000000000000000000000;
        var_f = 0x01;
        store_g = var_f | (uint96(store_g));
    }
    
    /// @custom:selector    0x583d554b
    /// @custom:signature   Unresolved_583d554b(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    function Unresolved_583d554b(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10) public view returns (uint256) {
        require(arg0 < 0x02);
        require(arg1 == (address(arg1)));
        require(!arg2 > 0xffffffffffffffff);
        require(!arg0 > 0x01);
        require(arg0 == 0);
        require(!(arg2 + (arg2 + 0x40)) > 0xffffffffffffffff);
        require(!(arg2 + (arg2 + 0x60)) > 0xffffffffffffffff);
        require(!(arg2 + (arg2 + 0x0120)) > 0xffffffffffffffff);
        var_c = msg.data[36:36];
        require(!(arg2 + (arg2 + 0x0140)) > 0xffffffffffffffff);
        require(!0x01 > 0x21);
        require(!0x21 > (arg2 + (arg2 + 0x0140)));
        require(!0x20 < 0x20);
        uint256 var_r = 0x01a0 + (0x20 + var_r);
        return keccak256(var_t);
        return keccak256(var_t);
    }
    
    /// @custom:selector    0x3e728f84
    /// @custom:signature   Unresolved_3e728f84(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    function Unresolved_3e728f84(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10) public view returns (uint256) {
        require(arg0 < 0x02);
        require(arg1 == (address(arg1)));
        require(!arg2 > 0xffffffffffffffff);
        require(!arg0 > 0x01);
        require(arg0 == 0);
        require(!(arg2 + (arg2 + 0x40)) > 0xffffffffffffffff);
        require(!(arg2 + (arg2 + 0x60)) > 0xffffffffffffffff);
        require(!(arg2 + (arg2 + 0x0120)) > 0xffffffffffffffff);
        var_c = msg.data[36:36];
        require(!(arg2 + (0x0140 + (arg2))) > 0xffffffffffffffff);
        require(!0x01 > 0x21);
        require(!0x21 > (arg2 + (0x0140 + (arg2))));
        require(!0x20 < 0x20);
        uint256 var_r = 0x01a0 + (0x20 + var_r);
        var_r = (0x01a0 + (0x20 + var_r)) + 0x5c;
        return keccak256(var_x);
        var_r = 0x01a0 + (0x20 + var_r);
        return keccak256(var_x);
    }
    
    /// @custom:selector    0x0825d1fc
    /// @custom:signature   Unresolved_0825d1fc(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    function Unresolved_0825d1fc(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10) public returns (uint256) {
        require(!arg0 > 0xffffffffffffffff);
        require(arg2 == (address(arg2)));
        require(0xa108ece2923fac15d5987f6b9010edf4bdf67da5 == msg.sender);
        require(!arg3);
        (bool success, bytes memory ret0) = address(msg.sender).transfer(arg3);
        require(ret0.length == 0);
        nonce = nonce + 0x01;
        require((arg0 + 0x20) == nonce);
        return 0x02;
        require(!(arg0 + (arg0 + 0x0140)) > 0xffffffffffffffff);
        require(!0 > 0x01);
        require(!0x01 > (arg0 + (arg0 + 0x0140)));
        require(!0x01 < 0x01);
        require(!(bytes1(0 + (0x20 + (arg0 + (arg0 + 0x0140)))) >> 0xf8) > 0x01);
        require(!(bytes1(0 + (0x20 + (arg0 + (arg0 + 0x0140)))) >> 0xf8) > 0x01);
        require((bytes1(0 + (0x20 + (arg0 + (arg0 + 0x0140)))) >> 0xf8) == 0);
        require(!(arg0 + (arg0 + 0x40)) > 0xffffffffffffffff);
        require(!(arg0 + (arg0 + 0x60)) > 0xffffffffffffffff);
        require(!(arg0 + (arg0 + 0x0120)) > 0xffffffffffffffff);
        require(!(arg0 + (0x0140 + (arg0))) > 0xffffffffffffffff);
        require(!0x01 > 0x21);
        if (!0x21 > (arg0 + (0x0140 + (arg0)))) {
            require(!0x21 > (arg0 + (0x0140 + (arg0))));
        }
    }
    
    /// @custom:selector    0xae93dfbc
    /// @custom:signature   Unresolved_ae93dfbc(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ae93dfbc(uint256 arg0) public view {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0 > 0xffffffffffffffff), "GS031");
        require(!(((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff)), "GS031");
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f));
        require(address(this) == msg.sender, "GS031");
        require(!(((0x20 + var_c) + var_c.length) - (0x20 + var_c)) < 0x20);
        require(!(var_j) > 0xffffffffffffffff);
        require(((0x20 + var_c) + (var_k) + 0x1f) < ((0x20 + var_c) + var_c.length));
        require(!(var_l) > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xc9106389
    /// @custom:signature   getGuard() public view returns (address)
    function getGuard() public view returns (address) {
        return address(store_a);
    }
}