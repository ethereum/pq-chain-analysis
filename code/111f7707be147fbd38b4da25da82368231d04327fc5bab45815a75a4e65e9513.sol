// heimdall 0.9.2 (decompile), runtime code of 0x495677903ab406a65d177f995bdca10a3beee92d, read at block 26,660,000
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
    uint256 public constant unresolved_94430fa5 = 150797238586684342137401109178576904242;
    uint256 public constant unresolved_313ce567 = 18;
    uint256 public constant unresolved_254bf3d7 = 1071858940950066435376502451883423430928814914968;
    
    bytes32 store_a;
    bytes32 store_c;
    mapping(bytes32 => bytes32) storage_map_b;
    uint256 public unresolved_18160ddd;
    bytes32 store_g;
    address public unresolved_8da5cb5b;
    bytes32 store_d;
    
    event Event_ddf252ad();
    event Event_8c5be1e5();
    
    /// @custom:selector    0x06fdde03
    /// @custom:signature   Unresolved_06fdde03() public view returns (string memory)
    function Unresolved_06fdde03() public view returns (string memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (!store_a) {
            if (store_a == ((store_a >> 0x01) < 0x20)) {
                if (!store_a) {
                    if (0x01 == (store_a)) {
                        if (0 < (store_a >> 0x01)) {
                            if (((var_d + (uint248((((var_d + 0x20) + 0) - var_d) + 0x1f))) < var_d) | ((var_d + (uint248((((var_d + 0x20) + 0) - var_d) + 0x1f))) > 0xffffffffffffffff)) {
                                uint248 var_d = var_d + (uint248((((var_d + 0x20) + 0) - var_d) + 0x1f));
                                return abi.encodePacked(0x20, var_d.length);
                                if (((var_d + (uint248((0 - var_d) + 0x1f))) < var_d) | ((var_d + (uint248((0 - var_d) + 0x1f))) > 0xffffffffffffffff)) {
                                    var_d = var_d + (uint248((0 - var_d) + 0x1f));
                                    var_d = 0;
                                    return abi.encodePacked(0x20, var_d.length);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x150b7a02
    /// @custom:signature   Unresolved_150b7a02(address arg0, address arg1, uint256 arg2) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_150b7a02(address arg0, address arg1, uint256 arg2) public pure returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(address(arg0) - arg0);
        require(address(arg1) - arg1);
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        return 0x150b7a0200000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(address(arg0) - arg0);
        address var_a = msg.sender;
        require(!(!storage_map_b[var_a] < arg1), "ERC20: insufficient balance");
        var_a = msg.sender;
        storage_map_b[var_a] = storage_map_b[var_a] - arg1;
        var_a = address(arg0);
        require(storage_map_b[var_a] > (storage_map_b[var_a] + arg1));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_b[var_a] = storage_map_b[var_a] + arg1;
        emit Event_ddf252ad(msg.sender, address(arg0), arg1);
        return 0x01;
    }
    
    /// @custom:selector    0xc3a2ed42
    /// @custom:signature   Unresolved_c3a2ed42(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_c3a2ed42(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(!((arg3 + 0x23) < msg.data.length), "length mismatch");
        require(arg3 > 0xffffffffffffffff, "length mismatch");
        require(((var_c + (uint248((0x20 + (0x1f + (arg3))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg3))) + 0x1f))) > 0xffffffffffffffff), "length mismatch");
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg3))) + 0x1f));
        require(((arg3 + (arg3)) + 0x24) > msg.data.length, "length mismatch");
        var_e = msg.data[36:36];
        require(!(msg.sender == 0x71727de22e5e9d8baf0edac6f37da032), "length mismatch");
        require(arg0 == (arg1), "length mismatch");
        require(!(arg0 == (arg1)), "length mismatch");
        require(((var_c + 0x80) < var_c) | ((var_c + 0x80) > 0xffffffffffffffff), "chunk overflow");
        var_c = var_c + 0x80;
        store_d = (keccak256(var_e)) % 0x07e1;
        require(store_c > (store_c + (keccak256(var_e) % 0x07e1)), "chunk overflow");
        require((store_c + (keccak256(var_e) % 0x07e1)) > ((store_c + (keccak256(var_e) % 0x07e1)) + 0x01), "chunk overflow");
        store_c = ((store_c + (keccak256(var_e) % 0x07e1)) + 0x01) % 0x0fff;
        require(0 < (arg0), "chunk overflow");
        require(!(0 < (arg2)), "chunk overflow");
        require((0 + (arg2 + 0x20)) > ((0 + (arg2 + 0x20)) + 0x20), "chunk overflow");
        require(!(!var_c.length < ((0 + (arg2 + 0x20)) + 0x20)), "chunk overflow");
        require(!(var_m > var_c.length), "chunk overflow");
        require((0 + (arg2 + 0x20)) > ((0 + (arg2 + 0x20)) + 0x20), "chunk overflow");
        require(((0 + (arg2 + 0x20)) + 0x20) > (((0 + (arg2 + 0x20)) + 0x20) + (var_m)), "chunk overflow");
        require(!(!var_c.length < (((0 + (arg2 + 0x20)) + 0x20) + (var_n))), "chunk overflow");
        require(var_m > 0xffffffffffffffff, "chunk overflow");
        require(((var_c + (uint248((0x20 + (0x1f + (var_n))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (var_n))) + 0x1f))) > 0xffffffffffffffff), "chunk overflow");
        require(var_m > 0xffffffffffffffff, "chunk overflow");
        require(!(var_m), "chunk overflow");
        require(0 < (var_m >> 0x05), "chunk overflow");
        require(bytes1(var_m), "chunk overflow");
        require(!((!bytes1(var_m)) | (0x08 == ((bytes1(var_m) << 0x03) / (bytes1(var_m))))), "chunk overflow");
        require(((0x01 << (bytes1(var_m) << 0x03)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > (0x01 << (bytes1(var_m) << 0x03)), "chunk overflow");
        require(gasleft() - gasleft() > gasleft(), "not owner");
        require(gasleft() - gasleft() < 0x88b8, "not owner");
        require(!(gasleft() - gasleft() < 0x88b8), "not owner");
        require(0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, "not owner");
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0, address arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_23b872dd(address arg0, address arg1, uint256 arg2) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(address(arg0) - arg0);
        require(address(arg1) - arg1);
        var_a = address(msg.sender);
        require(storage_map_b[var_a] < arg2, "ERC20: insufficient allowance");
        var_a = address(arg0);
        require(!(!storage_map_b[var_a] < arg2), "ERC20: insufficient balance");
        var_a = address(msg.sender);
        storage_map_b[var_a] = storage_map_b[var_a] - arg2;
        var_a = address(arg0);
        storage_map_b[var_a] = storage_map_b[var_a] - arg2;
        var_a = address(arg1);
        require(storage_map_b[var_a] > (storage_map_b[var_a] + arg2));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_b[var_a] = storage_map_b[var_a] + arg2;
        emit Event_ddf252ad(address(arg0), address(arg1), arg2);
        return 0x01;
    }
    
    /// @custom:selector    0xba89d93b
    /// @custom:signature   Unresolved_ba89d93b(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ba89d93b(uint256 arg0, uint256 arg1) public payable {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        var_a = var_a;
        require(var_a - arg1);
        require(((var_f + 0x80) < var_f) | ((var_f + 0x80) > 0xffffffffffffffff));
        uint256 var_f = var_f + 0x80;
        store_d = (keccak256(var_h)) % 0x07e1;
        require(store_c > (store_c + (keccak256(var_h) % 0x07e1)));
        require((store_c + (keccak256(var_h) % 0x07e1)) > ((store_c + (keccak256(var_h) % 0x07e1)) + 0x01));
        store_c = ((store_c + (keccak256(var_h) % 0x07e1)) + 0x01) % 0x0fff;
        require(arg0);
        require(unresolved_18160ddd > (unresolved_18160ddd + arg0));
        unresolved_18160ddd = unresolved_18160ddd + arg0;
        address var_a = address(msg.sender);
        require(storage_map_b[var_a] > (storage_map_b[var_a] + arg0));
        var_a = var_a;
        storage_map_b[var_a] = storage_map_b[var_a] + arg0;
        emit Event_ddf252ad(0, address(msg.sender), arg0);
        require(gasleft() - gasleft() > gasleft());
        require(gasleft() - gasleft() < 0x88b8);
        require(!(gasleft() - gasleft()) < 0x88b8);
        require(0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        require(0 > 0x01);
        require(((var_f + (uint248(((var_f + 0x74) - var_f) + 0x1f))) < var_f) | ((var_f + (uint248(((var_f + 0x74) - var_f) + 0x1f))) > 0xffffffffffffffff));
        require(msg.value);
        (bool success, bytes memory ret0) = address(msg.sender).transfer(msg.value);
        require(!ret0.length);
        require(ret0.length > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   Unresolved_70a08231(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_70a08231(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(address(arg0) - arg0);
        address var_a = address(arg0);
        return storage_map_b[var_a];
    }
    
    /// @custom:selector    0x7031ac7c
    /// @custom:signature   Unresolved_7031ac7c(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_7031ac7c(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(address(arg0) - arg0);
        require(arg1 > 0xffffffffffffffff);
        require(((msg.data.length - arg1) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(!msg.sender == 0x71727de22e5e9d8baf0edac6f37da032);
        require(((var_e + 0x80) < var_e) | ((var_e + 0x80) > 0xffffffffffffffff));
        uint256 var_e = var_e + 0x80;
        store_d = (keccak256(var_h)) % 0x07e1;
        require(store_c > (store_c + (keccak256(var_h) % 0x07e1)));
        require((store_c + (keccak256(var_h) % 0x07e1)) > ((store_c + (keccak256(var_h) % 0x07e1)) + 0x01));
        store_c = ((store_c + (keccak256(var_h) % 0x07e1)) + 0x01) % 0x0fff;
        address var_j = address(arg0);
        require(arg1 + (arg1) > 0xffffffffffffffff);
        require(0 < (arg1 + (arg1)));
        require(address(arg1 + (arg1) + 0x20) - (arg1 + (arg1) + 0x20));
        require(0 < (arg2));
        require(address((arg2 + 0x20) + (arg2 + 0x20)) - ((arg2 + 0x20) + (arg2 + 0x20)));
        require(((arg2 + 0x20) + (arg2 + 0x20) + 0x20) - ((arg2 + 0x20) + (arg2 + 0x20) + 0x20));
        require(((arg2 + 0x20) + (arg2 + 0x20) + 0x60) + ((arg2 + 0x20) + (arg2 + 0x20)) > 0xffffffffffffffff);
        (bool success, bytes memory ret0) = address(0xbbbfd134e9b44bfb5123898ba36b01de7ab93d98).Unresolved_33739082(var_j); // call
        require(gasleft() - gasleft() > gasleft());
        var_f = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(gasleft() - gasleft() < 0x88b8);
        require(!(gasleft() - gasleft()) < 0x88b8);
        require(0 < var_f);
        return abi.encodePacked(0x20, var_f);
        require(0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
    }
    
    /// @custom:selector    0x52c13136
    /// @custom:signature   Unresolved_52c13136(uint256 arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_52c13136(uint256 arg0, address arg1, uint256 arg2) public payable {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(address(arg1) - arg1);
        var_a = var_a;
        require(var_a - arg2);
        require(((var_f + 0x80) < var_f) | ((var_f + 0x80) > 0xffffffffffffffff));
        uint256 var_f = var_f + 0x80;
        store_d = (keccak256(var_h)) % 0x07e1;
        require(store_c > (store_c + (keccak256(var_h) % 0x07e1)));
        require((store_c + (keccak256(var_h) % 0x07e1)) > ((store_c + (keccak256(var_h) % 0x07e1)) + 0x01));
        store_c = ((store_c + (keccak256(var_h) % 0x07e1)) + 0x01) % 0x0fff;
        require(arg0);
        require(unresolved_18160ddd > (unresolved_18160ddd + arg0));
        unresolved_18160ddd = unresolved_18160ddd + arg0;
        address var_a = address(arg1);
        require(storage_map_b[var_a] > (storage_map_b[var_a] + arg0));
        var_a = var_a;
        storage_map_b[var_a] = storage_map_b[var_a] + arg0;
        emit Event_ddf252ad(0, address(arg1), arg0);
        require(gasleft() - gasleft() > gasleft());
        require(gasleft() - gasleft() < 0x88b8);
        require(!(gasleft() - gasleft()) < 0x88b8);
        require(0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        require(0 > 0x01);
        require(((var_f + (uint248(((var_f + 0x74) - var_f) + 0x1f))) < var_f) | ((var_f + (uint248(((var_f + 0x74) - var_f) + 0x1f))) > 0xffffffffffffffff));
        require(msg.value);
        (bool success, bytes memory ret0) = address(msg.sender).transfer(msg.value);
        require(!ret0.length);
        require(ret0.length > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x95d89b41
    /// @custom:signature   Unresolved_95d89b41() public view returns (string memory)
    function Unresolved_95d89b41() public view returns (string memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (!store_g) {
            if (store_g == ((store_g >> 0x01) < 0x20)) {
                if (!store_g) {
                    if (0x01 == (store_g)) {
                        if (0 < (store_g >> 0x01)) {
                            if (((var_d + (uint248((((var_d + 0x20) + 0) - var_d) + 0x1f))) < var_d) | ((var_d + (uint248((((var_d + 0x20) + 0) - var_d) + 0x1f))) > 0xffffffffffffffff)) {
                                uint248 var_d = var_d + (uint248((((var_d + 0x20) + 0) - var_d) + 0x1f));
                                return abi.encodePacked(0x20, var_d.length);
                                if (((var_d + (uint248((0 - var_d) + 0x1f))) < var_d) | ((var_d + (uint248((0 - var_d) + 0x1f))) > 0xffffffffffffffff)) {
                                    var_d = var_d + (uint248((0 - var_d) + 0x1f));
                                    var_d = 0;
                                    return abi.encodePacked(0x20, var_d.length);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xdd62ed3e
    /// @custom:signature   Unresolved_dd62ed3e(address arg0, address arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dd62ed3e(address arg0, address arg1) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(address(arg0) - arg0);
        require(address(arg1) - arg1);
        var_a = address(arg1);
        return storage_map_b[var_a];
    }
    
    /// @custom:selector    0x03d994b8
    /// @custom:signature   Unresolved_03d994b8(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, bool arg6, uint256 arg7, uint256 arg8) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_03d994b8(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, bool arg6, uint256 arg7, uint256 arg8) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0120);
        require(address(arg0) - arg0);
        require(address(arg1) - arg1);
        require(arg6 - (bytes1(arg6)));
        require(!msg.sender == 0x71727de22e5e9d8baf0edac6f37da032);
        require(((var_e + 0x80) < var_e) | ((var_e + 0x80) > 0xffffffffffffffff));
        store_d = (keccak256(var_h)) % 0x07e1;
        require(store_c > (store_c + (keccak256(var_h) % 0x07e1)));
        require((store_c + (keccak256(var_h) % 0x07e1)) > ((store_c + (keccak256(var_h) % 0x07e1)) + 0x01));
        store_c = ((store_c + (keccak256(var_h) % 0x07e1)) + 0x01) % 0x0fff;
        require(!address(arg0).code.length);
        address var_j = address(arg1);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_e3ee160e(var_j); // call
        require(gasleft() - gasleft() > gasleft(), "not owner");
        require(gasleft() - gasleft() < 0x88b8, "not owner");
        require(!(gasleft() - gasleft() < 0x88b8), "not owner");
        require(0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, "not owner");
    }
    
    /// @custom:selector    0x3ccfd60b
    /// @custom:signature   Unresolved_3ccfd60b() public payable
    function Unresolved_3ccfd60b() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(!(msg.sender == 0x71727de22e5e9d8baf0edac6f37da032), "withdraw failed");
        require(((var_e + 0x80) < var_e) | ((var_e + 0x80) > 0xffffffffffffffff), "withdraw failed");
        store_d = (keccak256(var_h)) % 0x07e1;
        require(store_c > (store_c + (keccak256(var_h) % 0x07e1)), "withdraw failed");
        require((store_c + (keccak256(var_h) % 0x07e1)) > ((store_c + (keccak256(var_h) % 0x07e1)) + 0x01), "withdraw failed");
        store_c = ((store_c + (keccak256(var_h) % 0x07e1)) + 0x01) % 0x0fff;
        (bool success, bytes memory ret0) = address(unresolved_8da5cb5b).transfer(address(this).balance);
        require(!ret0.length, "withdraw failed");
        require(ret0.length > 0xffffffffffffffff, "not owner");
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(address(arg0) - arg0);
        require(msg.sender, "ERC20: zero address");
        require(!(address(arg0)), "ERC20: zero address");
        var_a = address(arg0);
        storage_map_b[var_a] = arg1;
        emit Event_8c5be1e5(msg.sender, address(arg0), arg1);
        return 0x01;
    }
    
    /// @custom:selector    0x19822f7c
    /// @custom:signature   Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, bool arg3, uint256 arg4) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, bool arg3, uint256 arg4) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120);
        require(!msg.sender == 0x71727de22e5e9d8baf0edac6f37da032);
        require(((var_d + (uint248(((var_d + 0x5c) - var_d) + 0x1f))) < var_d) | ((var_d + (uint248(((var_d + 0x5c) - var_d) + 0x1f))) > 0xffffffffffffffff));
        require(arg0 + (msg.data[arg0 + 0x0104]) > 0xffffffffffffffff);
        require(arg0 + (msg.data[arg0 + 0x0104]) - 0x41);
        require(0x20 > (arg0 + (msg.data[arg0 + 0x0104])));
        require(0x20 < 0x20);
        require(0x40 > (arg0 + (msg.data[arg0 + 0x0104])));
        require(0x20 < 0x20);
        require(!0x40 < (arg0 + (msg.data[arg0 + 0x0104])));
        require(bytes1((0x40 + (0x20 + (arg0 + (msg.data[arg0 + 0x0104])))) >> 0xf8) < 0x1b);
        require(uint256(0x20 + (0x20 + (arg0 + (msg.data[arg0 + 0x0104])))) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0);
        require(0 - (address(unresolved_8da5cb5b)));
        require(arg2);
        (bool success, bytes memory ret0) = address(msg.sender).transfer(arg2);
        require(!ret0.length);
        return 0x01;
        require(ret0.length > 0xffffffffffffffff);
        return 0x01;
        require(arg2);
        return 0;
        require(!var_l);
        if ((((0x40 + (0x20 + (arg0 + (msg.data[arg0 + 0x0104])))) >> 0xf8) + 0x1b) > 0xff) {
            require((bytes1((0x40 + (0x20 + (arg0 + (msg.data[arg0 + 0x0104])))) >> 0xf8) + 0x1b) > 0xff);
        }
        require(!0x40 < (arg0 + (msg.data[arg0 + 0x0104])));
        require(bytes1((0x40 + (0x20 + (arg0 + (msg.data[arg0 + 0x0104])))) >> 0xf8) < 0x1b);
        require((bytes1((0x40 + (0x20 + (arg0 + (msg.data[arg0 + 0x0104])))) >> 0xf8) + 0x1b) > 0xff);
        require(0x40 > (arg0 + (msg.data[arg0 + 0x0104])));
        require(0x20 < 0x20);
        require(!0x40 < (arg0 + (msg.data[arg0 + 0x0104])));
        require(!0x40 < (arg0 + (msg.data[arg0 + 0x0104])));
    }
}