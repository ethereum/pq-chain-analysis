// heimdall 0.9.2 (decompile), runtime code of 0x756b16229ece045a2452bd27b0d9794e6e8d10e5, read at block 26,660,000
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
    uint256 public constant MSG = 42723034418311229847142739035388299626047314991543022454414095767005168542259;
    uint256 public constant DIGEST = 90729223547917260505320845778838981943657428985705168046548038221007974406266;
    
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_d;
    address public owner;
    mapping(bytes32 => bytes32) storage_map_e;
    mapping(bytes32 => bytes32) storage_map_b;
    
    event Withdraw(address, uint256);
    
    /// @custom:selector    0xa4a1edb1
    /// @custom:signature   Unresolved_a4a1edb1(uint256 arg0) public returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_a4a1edb1(uint256 arg0) public returns (address) {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248(((arg0 + 0x1f) + 0x20) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248(((arg0 + 0x1f) + 0x20) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248(((arg0 + 0x1f) + 0x20) + 0x1f));
        var_e = msg.data[36:36];
        require(var_c.length == 0x41);
        var_c = 0x20 + var_c;
        address var_q = ecrecover(keccak256(var_k), bytes1(var_m), var_e, var_p);
        require(var_r);
        return address(var_q);
    }
    
    /// @custom:selector    0xe949580e
    /// @custom:signature   Unresolved_e949580e(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_e949580e(uint256 arg0) public view returns (bool) {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248(((arg0 + 0x1f) + 0x20) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248(((arg0 + 0x1f) + 0x20) + 0x1f))) < var_c));
        var_e = msg.data[36:36];
        return !(!bytes1(storage_map_b[var_e] / 0x01));
    }
    
    /// @custom:selector    0xfc7e286d
    /// @custom:signature   deposits(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function deposits(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return storage_map_c[var_b];
    }
    
    /// @custom:selector    0xd0e30db0
    /// @custom:signature   deposit() public payable
    function deposit() public payable {
        require(msg.value > 0, "empty deposit");
        address var_a = address(msg.sender);
        require(!(storage_map_d[var_a] > (storage_map_d[var_a] + msg.value)), "empty deposit");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_d[var_a] = storage_map_d[var_a] + msg.value;
    }
    
    /// @custom:selector    0x0968f264
    /// @custom:signature   Unresolved_0968f264(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_0968f264(uint256 arg0) public payable {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0 > 0xffffffffffffffff), "Signature already used!");
        require(!(((var_c + (uint248(((arg0 + 0x1f) + 0x20) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248(((arg0 + 0x1f) + 0x20) + 0x1f))) < var_c)), "Signature already used!");
        uint256 var_c = var_c + (uint248(((arg0 + 0x1f) + 0x20) + 0x1f));
        var_e = msg.data[36:36];
        require(!(bytes1(storage_map_e[var_g] / 0x01)), "Signature already used!");
        require(var_c.length == 0x41);
        var_c = 0x20 + var_c;
        address var_u = ecrecover(keccak256(var_o), bytes1(var_q), var_e, var_t);
        require(var_v);
        require(address(var_u) - 0, "No permission!");
        require(address(var_u) == (address(owner / 0x01)), "No permission!");
        storage_map_e[var_g] = (0x01 * 0x01) | (uint248(storage_map_e[var_g]));
        address var_a = address(msg.sender);
        require(storage_map_d[var_a] > 0, "send failed");
        (bool success, bytes memory ret0) = address(msg.sender).transfer(storage_map_d[var_a]);
        require(ret0.length == 0, "send failed");
        emit Withdraw(address(msg.sender), storage_map_d[var_a]);
    }
}