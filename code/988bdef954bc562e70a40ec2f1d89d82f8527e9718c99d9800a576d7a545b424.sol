// heimdall 0.9.2 (decompile), runtime code of 0x22ec430bbb76c82cab7542e29fda250103f7e521, read at block 26,660,000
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
    mapping(bytes32 => bytes32) storage_map_c;
    uint256 public amountPerDonation;
    address public caller;
    string public signPrefix;
    mapping(bytes32 => bytes32) storage_map_f;
    address public owner;
    
    
    /// @custom:selector    0x99e5670c
    /// @custom:signature   Unresolved_99e5670c(uint256 arg0, address arg1, bool arg2, uint256 arg3, uint256 arg4) public returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_99e5670c(uint256 arg0, address arg1, bool arg2, uint256 arg3, uint256 arg4) public returns (bool) {
        require(!(((0x0100 * (!bytes1(signPrefix))) - 0x01) & (signPrefix)) / 0x02);
        require(0x1f < (((0x0100 * (!bytes1(signPrefix))) - 0x01) & (signPrefix) / 0x02));
        var_a = 0x04;
        require((var_c + (((0x0100 * (!bytes1(signPrefix))) - 0x01) & (signPrefix) / 0x02)) > (0x20 + var_c));
        address var_k = ecrecover(uint256(keccak256(var_g)), bytes1(arg2), uint256(arg3), uint256(arg4));
        require(var_k);
        return !(!(address(var_k)) == (address(owner / 0x01)));
    }
    
    /// @custom:selector    0x30228532
    /// @custom:signature   Unresolved_30228532(address arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_30228532(address arg0, uint256 arg1) public view returns (uint256) {
        if (!(((0x0100 * (!signPrefix)) - 0x01) & (signPrefix)) / 0x02) {
            if (0x1f < (((0x0100 * (!signPrefix)) - 0x01) & (signPrefix) / 0x02)) {
                var_a = 0x04;
                if ((var_c + (((0x0100 * (!signPrefix)) - 0x01) & (signPrefix) / 0x02)) > (0x20 + var_c)) {
                    return uint256(keccak256(var_f));
                    return uint256(keccak256(var_f));
                    return uint256(keccak256(var_f));
                }
            }
        }
    }
    
    /// @custom:selector    0x271f88b4
    /// @custom:signature   setAmount(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setAmount(uint256 arg0) public {
        require(!(!(address(msg.sender)) == (address(owner / 0x01))), "nice try");
        amountPerDonation = arg0;
    }
    
    /// @custom:selector    0xac307773
    /// @custom:signature   claimFunds() public
    function claimFunds() public {
        require(address(msg.sender) == (address(owner / 0x01)));
        (bool success, bytes memory ret0) = address(msg.sender).transfer(address(this).balance);
    }
    
    /// @custom:selector    0x12065fe0
    /// @custom:signature   getBalance() public view returns (uint256)
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }
    
    /// @custom:selector    0x4d61223e
    /// @custom:signature   Unresolved_4d61223e(bool arg0, uint256 arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_4d61223e(bool arg0, uint256 arg1, uint256 arg2, uint256 arg3) public {
        require(!arg3 < block.timestamp);
        require(address(msg.sender) == (address(caller / 0x01)));
        require(!(((0x0100 * (!bytes1(signPrefix))) - 0x01) & (signPrefix)) / 0x02);
        require(0x1f < (((0x0100 * (!bytes1(signPrefix))) - 0x01) & (signPrefix) / 0x02));
        var_a = 0x04;
        require((var_c + (((0x0100 * (!bytes1(signPrefix))) - 0x01) & (signPrefix) / 0x02)) > (0x20 + var_c));
        address var_k = ecrecover(uint256(keccak256(var_g)), bytes1(arg0), uint256(arg1), uint256(arg2));
        require(var_k);
        require(!(address(var_k) == (address(owner / 0x01))) == 0);
        address var_a = address(msg.sender);
        storage_map_c[var_a] = (0x01 * 0x01) | (uint248(storage_map_c[var_a]));
        (bool success, bytes memory ret0) = address(tx.origin).transfer(amountPerDonation);
    }
    
    /// @custom:selector    0x8a868f48
    /// @custom:signature   alreadyRecieved(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function alreadyRecieved(address arg0) public view returns (bool) {
        address var_b = address(arg0);
        return !(!bytes1(storage_map_f[var_b] / 0x01));
    }
    
    /// @custom:selector    0xbeb92f55
    /// @custom:signature   setCaller(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setCaller(address arg0) public {
        require(!(!(address(msg.sender)) == (address(owner / 0x01))), "nice try");
        caller = (address(arg0) * 0x01) | (uint96(caller));
    }
}