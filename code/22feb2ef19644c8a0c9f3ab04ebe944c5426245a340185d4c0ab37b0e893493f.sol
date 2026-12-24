// heimdall 0.9.2 (decompile), runtime code of 0x18346b4f3dc3e1deeb142a00bfb5182bd90e187a, read at block 26,690,000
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
    uint256 public constant verifyingSigner = 1104989104305053966497554529635731307066358922185;
    uint256 public constant entryPoint = 547733466371960611141041528242004465362790066057;
    
    mapping(bytes32 => bytes32) storage_map_b;
    address public owner;
    
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0xc399ec88
    /// @custom:signature   getDeposit() public returns (uint256)
    function getDeposit() public returns (uint256) {
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).Unresolved_70a08231(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        return var_c.length;
    }
    
    /// @custom:selector    0x0396cb60
    /// @custom:signature   addStake(uint32 arg0) public payable
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function addStake(uint32 arg0) public payable {
        require(arg0 == (uint32(arg0)));
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        uint32 var_b = uint32(arg0);
        require(address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).code.length);
        (bool success, bytes memory ret0) = address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).{ value: msg.value }Unresolved_0396cb60(var_b); // call
    }
    
    /// @custom:selector    0x94d4ad60
    /// @custom:signature   Unresolved_94d4ad60(uint256 arg0, uint48 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint48", "bytes6", "int48"]
    function Unresolved_94d4ad60(uint256 arg0, uint48 arg1) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!0x14 > 0x54);
        require(!0x54 > (arg0));
        require(!(((0x14 + ((0x04 + arg0) + 0x20)) + 0x40) - (0x14 + ((0x04 + arg0) + 0x20))) < 0x40);
        require((0x14 + (arg0 + 0x20)) == (uint48(0x14 + (arg0 + 0x20))));
    }
    
    /// @custom:selector    0x9c90b443
    /// @custom:signature   senderNonce(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function senderNonce(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return storage_map_b[var_b];
    }
    
    /// @custom:selector    0x205c2878
    /// @custom:signature   withdrawTo(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function withdrawTo(address arg0, uint256 arg1) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        address var_b = address(arg0);
        require(address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).code.length);
        (bool success, bytes memory ret0) = address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).{ value: 0 ether }Unresolved_205c2878(var_b); // call
    }
    
    /// @custom:selector    0xf465c77e
    /// @custom:signature   Unresolved_f465c77e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_f465c77e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view {
        require(!arg0 > 0xffffffffffffffff);
        require(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789 == msg.sender);
        require(!(arg0 + (arg0 + 0x0120)) > 0xffffffffffffffff);
        require(!0x14 > 0x54);
        require(!0x54 > (arg0 + (arg0 + 0x0120)));
        require(!(((0x14 + (0x20 + ((0x04 + arg0) + (arg0 + 0x0120)))) + 0x40) - (0x14 + (0x20 + ((0x04 + arg0) + (arg0 + 0x0120))))) < 0x40);
        require((0x14 + (0x20 + (arg0 + (arg0 + 0x0120)))) == (uint48(0x14 + (0x20 + (arg0 + (arg0 + 0x0120))))));
    }
    
    /// @custom:selector    0xbb9fe6bf
    /// @custom:signature   unlockStake() public
    function unlockStake() public {
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        require(address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).code.length);
        (bool success, bytes memory ret0) = address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).{ value: 0 ether }unlockStake(); // call
    }
    
    /// @custom:selector    0xa9a23409
    /// @custom:signature   Unresolved_a9a23409(uint256 arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_a9a23409(uint256 arg0, uint256 arg1, uint256 arg2) public view {
        require(arg0 < 0x03);
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789 == msg.sender, "must override");
    }
    
    /// @custom:selector    0xc23a5cea
    /// @custom:signature   withdrawStake(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function withdrawStake(address arg0) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        address var_b = address(arg0);
        require(address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).code.length);
        (bool success, bytes memory ret0) = address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).{ value: 0 ether }Unresolved_c23a5cea(var_b); // call
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public
    function renounceOwnership() public {
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        owner = 0 | (uint96(owner));
        emit OwnershipTransferred(address(owner), 0);
    }
    
    /// @custom:selector    0x94e1fc19
    /// @custom:signature   Unresolved_94e1fc19(uint256 arg0, uint48 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint48", "bytes6", "int48"]
    function Unresolved_94e1fc19(uint256 arg0, uint48 arg1) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(arg1 == (uint48(arg1)));
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        require(address(arg0), "Ownable: new owner is the zero address");
        owner = (address(arg0)) | (uint96(owner));
        emit OwnershipTransferred(address(owner), address(arg0));
    }
    
    /// @custom:selector    0xd0e30db0
    /// @custom:signature   deposit() public payable
    function deposit() public payable {
        address var_b = address(this);
        require(address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).code.length);
        (bool success, bytes memory ret0) = address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).{ value: msg.value }Unresolved_b760faf9(var_b); // call
    }
}