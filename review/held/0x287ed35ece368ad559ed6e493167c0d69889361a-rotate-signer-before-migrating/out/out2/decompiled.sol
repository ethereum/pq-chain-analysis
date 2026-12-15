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
    address public unresolved_e30c3978;
    address public unresolved_8da5cb5b;
    address public unresolved_b60d4288;
    mapping(bytes32 => bytes32) storage_map_b;
    uint256 public unresolved_608fc813;
    uint256 public unresolved_f218f48c;
    address public unresolved_a3080cd8;
    address public unresolved_a4975f7b;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    uint256 public unresolved_3bf2073b;
    address public unresolved_4d655aff;
    
    event Event_de42a098();
    
    /// @custom:selector    0x0e21750f
    /// @custom:signature   Unresolved_0e21750f(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_0e21750f(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), "only Admin");
        address var_a = address(msg.sender);
        require(storage_map_b[var_a], "only Admin");
        unresolved_b60d4288 = (address(arg0)) | (uint96(unresolved_b60d4288));
        require(msg.sender == (address(unresolved_8da5cb5b)), "only Admin");
        unresolved_b60d4288 = (address(arg0)) | (uint96(unresolved_b60d4288));
    }
    
    /// @custom:selector    0x0e0380e8
    /// @custom:signature   Unresolved_0e0380e8(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_0e0380e8(address arg0) public view returns (bytes memory) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        return abi.encodePacked(address(storage_map_b[var_a] / 0x010000000000000000), uint32(storage_map_b[var_a]));
    }
    
    /// @custom:selector    0x65401882
    /// @custom:signature   Unresolved_65401882(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_65401882(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), "only Admin");
        address var_a = address(msg.sender);
        require(storage_map_b[var_a], "only Admin");
        unresolved_4d655aff = (address(arg0)) | (uint96(unresolved_4d655aff));
        require(msg.sender == (address(unresolved_8da5cb5b)), "only Admin");
        unresolved_4d655aff = (address(arg0)) | (uint96(unresolved_4d655aff));
    }
    
    /// @custom:selector    0xf8f40289
    /// @custom:signature   Unresolved_f8f40289(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f8f40289(address arg0) public view returns (bytes memory) {
        require(arg0 == (address(arg0)));
        var_a = 0x01;
        var_a = address(storage_map_b[var_a]);
        return abi.encodePacked(address(storage_map_b[var_a]), uint32(storage_map_b[var_a] / 0x0100000000));
    }
    
    /// @custom:selector    0x65059481
    /// @custom:signature   Unresolved_65059481(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_65059481(uint256 arg0) public payable {
        require(msg.sender == (address(unresolved_8da5cb5b)), "only Admin");
        address var_a = address(msg.sender);
        require(storage_map_b[var_a], "only Admin");
        unresolved_608fc813 = arg0;
        require(msg.sender == (address(unresolved_8da5cb5b)), "only Admin");
        unresolved_608fc813 = arg0;
    }
    
    /// @custom:selector    0xada10f71
    /// @custom:signature   Unresolved_ada10f71(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_ada10f71(address arg0) public view returns (bytes memory) {
        require(arg0 == (address(arg0)));
        address var_e = address(arg0);
        var_a = var_a + 0x60;
        return abi.encodePacked(uint32(var_a.length), uint32(var_o), address(var_p));
    }
    
    /// @custom:selector    0x3079861e
    /// @custom:signature   Unresolved_3079861e(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3079861e(address arg0) public view returns (bytes memory) {
        require(arg0 == (address(arg0)));
        uint256 var_b = var_b + 0xa0;
        require(!0 < 0x04);
        return abi.encodePacked(0x20, var_b.length);
        require(!0x01 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        var_f = 0x01;
        var_f = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
    }
    
    /// @custom:selector    0x4ff6428b
    /// @custom:signature   Unresolved_4ff6428b(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4ff6428b(address arg0, uint256 arg1) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), "only Owner");
        address var_e = address(arg0);
        storage_map_f[var_e] = arg1;
    }
    
    /// @custom:selector    0x8bd1d479
    /// @custom:signature   Unresolved_8bd1d479(uint32 arg0, address arg1) public payable returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8bd1d479(uint32 arg0, address arg1) public payable returns (bool) {
        require(arg0 == (uint32(arg0)));
        require(arg1 == (address(arg1)));
        var_a = 0x01;
        require(address(storage_map_b[var_a]), "err: BTC addr collision");
        require(!(!address(arg1)), "err: BTC addr collision");
        require(!(!address(arg1)), "err: BTC addr collision");
        var_a = address(arg1);
        uint256 var_c = var_c + 0x60;
        require(0 == (address(storage_map_b[var_a] / 0x010000000000000000)), "err: BTC addr collision");
        require(!(0x01 == (uint32(var_g))), "err: BTC addr collision");
        require(!(0x01 == 0x01), "err: BTC addr collision");
        require(0x01 == 0x01, "err: BTC addr collision");
        var_j = 0x17;
        require(!0x01 == 0x01);
        var_a = address(arg1);
        storage_map_b[var_a] = (uint96(uint32(var_c.length) | (uint192(storage_map_b[var_a])) | (0x0100000000 * (uint32(var_l))))) | (0x010000000000000000 * (address(var_m)));
        var_a = 0x01;
        storage_map_b[var_a] = (address(arg1)) | (uint96(storage_map_b[var_a]));
        emit Event_de42a098(0x01, uint32(arg0), address(arg1), address(msg.sender));
        return 0x01;
        address var_i = address(msg.sender);
        require(address(unresolved_4d655aff).code.length);
        (bool success, bytes memory ret0) = address(unresolved_4d655aff).{ value: 0 ether }Unresolved_6e981e74(var_i, var_j); // call
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x60), "cannot update refund address in outflow");
        require(!(((var_c + 0x60) < var_c) | ((var_c + 0x60) > 0xffffffffffffffff)), "cannot update refund address in outflow");
        var_c = var_c + 0x60;
        require(var_c.length == var_c.length, "cannot update refund address in outflow");
        require(var_r == (uint64(var_r)), "cannot update refund address in outflow");
        require(var_s == (address(var_s)), "cannot update refund address in outflow");
        require(!var_c.length, "cannot update refund address in outflow");
        var_a = address(arg1);
        storage_map_b[var_a] = (uint96(uint32(var_c.length) | (uint192(storage_map_b[var_a])) | (0x0100000000 * (uint32(var_l))))) | (0x010000000000000000 * (address(var_m)));
        var_a = 0x01;
        storage_map_b[var_a] = (address(arg1)) | (uint96(storage_map_b[var_a]));
        emit Event_de42a098(0x01, uint32(arg0), address(arg1), address(msg.sender));
        return 0x01;
        require(!(0x01 == (uint32(var_g))), "err: BTC addr collision");
        require(0x01 == (uint32(var_g)), "err: BTC addr collision");
    }
    
    /// @custom:selector    0x8edf4d4b
    /// @custom:signature   Unresolved_8edf4d4b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8edf4d4b(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), "only Admin");
        address var_a = address(msg.sender);
        require(storage_map_b[var_a], "only Admin");
        unresolved_a3080cd8 = (address(arg0)) | (uint96(unresolved_a3080cd8));
        require(msg.sender == (address(unresolved_8da5cb5b)), "only Admin");
        unresolved_a3080cd8 = (address(arg0)) | (uint96(unresolved_a3080cd8));
    }
    
    /// @custom:selector    0x429b62e5
    /// @custom:signature   Unresolved_429b62e5(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_429b62e5(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return storage_map_j[var_b];
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   Unresolved_79ba5097() public payable
    function Unresolved_79ba5097() public payable {
        require(msg.sender == (address(unresolved_e30c3978)), "pendingOwner");
        unresolved_8da5cb5b = (address(msg.sender)) | (uint96(unresolved_8da5cb5b));
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), "only Owner");
        unresolved_e30c3978 = (address(arg0)) | (uint96(unresolved_e30c3978));
    }
    
    /// @custom:selector    0x35d9db53
    /// @custom:signature   Unresolved_35d9db53(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_35d9db53(uint256 arg0) public payable {
        require(msg.sender == (address(unresolved_8da5cb5b)), "only Admin");
        address var_a = address(msg.sender);
        require(storage_map_b[var_a], "only Admin");
        unresolved_3bf2073b = arg0;
        require(msg.sender == (address(unresolved_8da5cb5b)), "only Admin");
        unresolved_3bf2073b = arg0;
    }
    
    /// @custom:selector    0x2b046956
    /// @custom:signature   Unresolved_2b046956() public payable
    function Unresolved_2b046956() public payable {
        address var_a = msg.sender;
        require(!storage_map_b[var_a], "not registered");
        require(!unresolved_f218f48c, "not registered");
        var_a = address(msg.sender);
        storage_map_b[var_a] = 0;
        address var_d = address(msg.sender);
        require(address(unresolved_a3080cd8).code.length);
        (bool success, bytes memory ret0) = address(unresolved_a3080cd8).{ value: storage_map_b[var_a] ether }Unresolved_a9059cbb(var_d); // call
        uint256 var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x20);
        require(var_g.length == var_g.length);
        require(storage_map_b[var_a], "not registered");
    }
    
    /// @custom:selector    0x549349f5
    /// @custom:signature   Unresolved_549349f5(uint32 arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_549349f5(uint32 arg0, uint256 arg1, uint256 arg2) public pure {
        require(arg0 == (uint32(arg0)));
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(!arg2 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x72a4916b
    /// @custom:signature   Unresolved_72a4916b(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_72a4916b(address arg0, uint256 arg1) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)));
        address var_a = address(msg.sender);
        require(storage_map_b[var_a]);
        uint256 var_d = arg1;
        require(address(unresolved_b60d4288).code.length);
        (bool success, bytes memory ret0) = address(unresolved_b60d4288).Unresolved_db8906d2(var_d); // staticcall
        uint256 var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!((var_e + ret0.length) - var_e) < 0x20);
        require(!(var_e.length) & (unresolved_608fc813 > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / var_e.length)));
        require(0x0de0b6b3a7640000);
        require(!unresolved_f218f48c > (~((var_e.length * unresolved_608fc813) / 0x0de0b6b3a7640000)));
        unresolved_f218f48c = unresolved_f218f48c + ((var_e.length * unresolved_608fc813) / 0x0de0b6b3a7640000);
        address var_h = address(arg0);
        require(address(unresolved_a3080cd8).code.length);
        (bool success, bytes memory ret0) = address(unresolved_a3080cd8).{ value: 0 ether }Unresolved_a9059cbb(var_h); // call
        var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!((var_e + ret0.length) - var_e) < 0x20);
        require(var_e.length == var_e.length);
        require(msg.sender == (address(unresolved_8da5cb5b)), "only Admin");
    }
    
    /// @custom:selector    0x6f39ce48
    /// @custom:signature   Unresolved_6f39ce48(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6f39ce48(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return storage_map_j[var_b];
    }
    
    /// @custom:selector    0x6e588a37
    /// @custom:signature   Unresolved_6e588a37(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6e588a37(uint256 arg0) public payable {
        require(msg.sender == (address(unresolved_8da5cb5b)), "only Admin");
        address var_a = address(msg.sender);
        require(storage_map_b[var_a], "only Admin");
        unresolved_f218f48c = arg0;
        require(msg.sender == (address(unresolved_8da5cb5b)), "only Admin");
        unresolved_f218f48c = arg0;
    }
    
    /// @custom:selector    0x0b6822cc
    /// @custom:signature   Unresolved_0b6822cc(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_0b6822cc(uint256 arg0) public payable {
        require(!unresolved_f218f48c < arg0);
        require(!unresolved_f218f48c < unresolved_f218f48c);
        unresolved_f218f48c = unresolved_f218f48c - unresolved_f218f48c;
        address var_d = address(msg.sender);
        require(address(unresolved_a3080cd8).code.length);
        (bool success, bytes memory ret0) = address(unresolved_a3080cd8).{ value: 0 ether }Unresolved_23b872dd(var_d); // call
        uint256 var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x20);
        require(var_g.length == var_g.length);
    }
    
    /// @custom:selector    0x71a173f3
    /// @custom:signature   Unresolved_71a173f3(address arg0, uint32 arg1) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    function Unresolved_71a173f3(address arg0, uint32 arg1) public pure {
        require(arg0 == (address(arg0)));
        require(arg1 == (uint32(arg1)));
    }
    
    /// @custom:selector    0xd715bb57
    /// @custom:signature   Unresolved_d715bb57(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_d715bb57(address arg0, uint256 arg1) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), "only Admin");
        address var_a = address(msg.sender);
        require(storage_map_b[var_a], "only Admin");
        var_a = address(arg0);
        storage_map_b[var_a] = arg1;
        require(msg.sender == (address(unresolved_8da5cb5b)), "only Admin");
        var_a = address(arg0);
        storage_map_b[var_a] = arg1;
    }
    
    /// @custom:selector    0xc0a9170c
    /// @custom:signature   Unresolved_c0a9170c(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c0a9170c(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x190b193c
    /// @custom:signature   Unresolved_190b193c(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_190b193c(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), "already registered");
        address var_a = address(msg.sender);
        require(storage_map_b[var_a], "already registered");
        var_a = address(arg0);
        require(!storage_map_b[var_a], "already registered");
        address var_d = address(arg0);
        require(address(unresolved_a3080cd8).code.length);
        (bool success, bytes memory ret0) = address(unresolved_a3080cd8).{ value: 0 ether }Unresolved_23b872dd(var_d); // call
        uint256 var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x20);
        require(var_g.length == var_g.length);
        var_a = address(arg0);
        storage_map_b[var_a] = unresolved_3bf2073b;
        require(msg.sender == (address(unresolved_8da5cb5b)), "only Admin");
    }
    
    /// @custom:selector    0xe07fa3c1
    /// @custom:signature   Unresolved_e07fa3c1() public payable
    function Unresolved_e07fa3c1() public payable {
        require(msg.sender == (address(unresolved_8da5cb5b)));
        address var_a = address(msg.sender);
        require(storage_map_b[var_a]);
        address var_d = address(this);
        require(address(unresolved_a3080cd8).code.length);
        (bool success, bytes memory ret0) = address(unresolved_a3080cd8).Unresolved_70a08231(var_d); // staticcall
        uint256 var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!((var_e + ret0.length) - var_e) < 0x20);
        address var_g = address(msg.sender);
        require(address(unresolved_a3080cd8).code.length);
        (bool success, bytes memory ret0) = address(unresolved_a3080cd8).{ value: 0 ether }Unresolved_a9059cbb(var_g); // call
        var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!((var_e + ret0.length) - var_e) < 0x20);
        require(var_e.length == var_e.length);
        require(msg.sender == (address(unresolved_8da5cb5b)), "only Admin");
    }
    
    /// @custom:selector    0x13af4035
    /// @custom:signature   Unresolved_13af4035(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_13af4035(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), "only Owner");
        unresolved_8da5cb5b = (address(arg0)) | (uint96(unresolved_8da5cb5b));
    }
}