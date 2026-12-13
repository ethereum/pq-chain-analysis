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
    uint256 public constant localDomain = 1;
    uint256 public constant mailbox = 1096256940835987157046893801565148942405990732345;
    
    address public unresolved_8da5cb5b; // storage slot: 0x33
    bytes32 store_g; // storage slot: 0x33
    address store_h; // storage slot: 0x65
    bytes32 store_d; // storage slot: 0x65
    address public interchainSecurityModule; // storage slot: 0x66
    bytes32 store_e; // storage slot: 0x66
    bytes store_a; // storage slot: 0x67
    
    mapping(address => bytes) storage_map_f; // storage slot: 0x69
    
    event Event_8be0079c();
    
    /// @custom:selector    0x690cb786
    /// @custom:signature   getAnnouncedValidators() public view returns (bytes memory)
    function getAnnouncedValidators() public view returns (bytes memory) {
        return abi.encodePacked(0x20, var_f);
    }
    
    /// @custom:selector    0x3dfd3873
    /// @custom:signature   setHook(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setHook(address arg0) public payable {
        require(true);
        require(!arg0, "MailboxClient: invalid contract setting");
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        store_d = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_d;
    }
    
    /// @custom:selector    0x0e72cc06
    /// @custom:signature   setInterchainSecurityModule(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setInterchainSecurityModule(address arg0) public payable {
        require(true);
        require(!arg0, "MailboxClient: invalid contract setting");
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        store_e = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
    }
    
    /// @custom:selector    0x21f71781
    /// @custom:signature   Unresolved_21f71781(address arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_21f71781(address arg0, uint256 arg1, uint256 arg2) public pure {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(arg2 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x51abe7cc
    /// @custom:signature   Unresolved_51abe7cc(uint256 arg0, address arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_51abe7cc(uint256 arg0, address arg1) public view returns (bytes memory) {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff) {
            uint256 var_b = var_b + (0x20 + 0x20 * msg.data[0x04 + arg0]);
            if (0 >= msg.data[0x04 + arg0]) {
                return abi.encodePacked(0x20, var_e);
            } else {
                if (0 < msg.data[0x04 + arg0]) {
                    require(0x20 + (0x04 + arg0) + 0x20 - (0x20 + (0x04 + arg0)) >= 0x20);
                    require(msg.data[0x20 + (0x04 + arg0)] == address(msg.data[0x20 + (0x04 + arg0)]));
                    uint256 var_b = var_b + (0x20 + 0x20 * storage_map_f[address(msg.data[0x20 + (0x04 + arg0)])]);
                }
            }
        }
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable
    function Unresolved_715018a6() public payable {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        store_g = store_g & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x7f5a7c7b
    /// @custom:signature   Unresolved_7f5a7c7b() public view returns (address)
    function Unresolved_7f5a7c7b() public view returns (address) {
        return store_h;
    }
    
    /// @custom:selector    0xb91e6a51
    /// @custom:signature   Unresolved_b91e6a51(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b91e6a51(uint256 arg0) public pure returns (uint256) {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_a = 0x5a + var_a;
            uint256 var_a = 0x20 + (var_i + (0x20 + var_a));
            uint256 var_a = 0x20 + (var_i + (0x20 + var_a)) + 0x5c;
            return keccak256(memory[var_a + 0x20:var_a + 0x20 + var_i]);
        }
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        require(arg0, "Ownable: new owner is the zero address");
        store_g = arg0 | store_g & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
    }
}