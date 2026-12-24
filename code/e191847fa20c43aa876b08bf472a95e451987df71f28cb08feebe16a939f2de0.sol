// heimdall 0.9.2 (decompile), runtime code of 0x482b9816f1d818f265b52ef2a25bfb9090130b8e, read at block 26,690,000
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
    uint256 public constant entryPoint = 150797238586684342137401109178576904242;
    bytes public constant PAYMASTER_AND_DATA_LENGTH = 0000000000000000000000000000000000000000000000000000000000000081;
    uint256 public constant signer = 193023177189392371116850404885784424514677815890;
    uint256 public constant SPONSORSHIP_TYPEHASH = 64204096298681518964492185823385089848501589831801685870921905047397031425935;
    
    mapping(bytes32 => bytes32) storage_map_d;
    address public owner;
    bytes32 store_c;
    address public pendingOwner;
    
    error NoPostOp();
    event OwnershipTransferStarted(address, address);
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0xc399ec88
    /// @custom:signature   getDeposit() public returns (uint256)
    function getDeposit() public returns (uint256) {
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(0x71727de22e5e9d8baf0edac6f37da032).Unresolved_70a08231(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        return var_c.length;
    }
    
    /// @custom:selector    0x0396cb60
    /// @custom:signature   addStake(uint32 arg0) public payable
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function addStake(uint32 arg0) public payable {
        require(arg0 == (uint32(arg0)));
        require(msg.sender == (address(owner)), CustomError_118cdaa7());
        var_b = uint32(arg0);
        require(address(0x71727de22e5e9d8baf0edac6f37da032).code.length);
        (bool success, bytes memory ret0) = address(0x71727de22e5e9d8baf0edac6f37da032).{ value: msg.value }Unresolved_0396cb60(var_b); // call
    }
    
    /// @custom:selector    0x52b7512c
    /// @custom:signature   Unresolved_52b7512c(uint256 arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_52b7512c(uint256 arg0, uint256 arg1, uint256 arg2) public view {
        require(!arg0 > 0xffffffffffffffff);
        require(0x71727de22e5e9d8baf0edac6f37da032 == msg.sender, CustomError_1beb36f4());
        require(!(0x06 > 0x3a), CustomError_1beb36f4());
    }
    
    /// @custom:selector    0x7c627b21
    /// @custom:signature   Unresolved_7c627b21(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_7c627b21(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view {
        require(arg0 < 0x03);
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(0x71727de22e5e9d8baf0edac6f37da032 == msg.sender, CustomError_d7fa4019());
    }
    
    /// @custom:selector    0x205c2878
    /// @custom:signature   withdrawTo(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function withdrawTo(address arg0, uint256 arg1) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), CustomError_118cdaa7());
        require(address(arg0));
        var_b = address(arg0);
        require(address(0x71727de22e5e9d8baf0edac6f37da032).code.length);
        (bool success, bytes memory ret0) = address(0x71727de22e5e9d8baf0edac6f37da032).Unresolved_205c2878(var_b); // call
    }
    
    /// @custom:selector    0xbb9fe6bf
    /// @custom:signature   unlockStake() public
    function unlockStake() public {
        require(msg.sender == (address(owner)), CustomError_118cdaa7());
        require(address(0x71727de22e5e9d8baf0edac6f37da032).code.length);
        (bool success, bytes memory ret0) = address(0x71727de22e5e9d8baf0edac6f37da032).unlockStake(); // call
    }
    
    /// @custom:selector    0xda637d38
    /// @custom:signature   Unresolved_da637d38(uint256 arg0, uint48 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint48", "bytes6", "int48"]
    function Unresolved_da637d38(uint256 arg0, uint48 arg1) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(arg1 == (uint48(arg1)));
    }
    
    /// @custom:selector    0xc23a5cea
    /// @custom:signature   withdrawStake(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function withdrawStake(address arg0) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), CustomError_118cdaa7());
        require(address(arg0));
        var_b = address(arg0);
        require(address(0x71727de22e5e9d8baf0edac6f37da032).code.length);
        (bool success, bytes memory ret0) = address(0x71727de22e5e9d8baf0edac6f37da032).Unresolved_c23a5cea(var_b); // call
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   acceptOwnership() public
    function acceptOwnership() public {
        require(msg.sender == (address(pendingOwner)), CustomError_118cdaa7());
        pendingOwner = uint96(pendingOwner);
        owner = (address(msg.sender)) | (uint96(owner));
        emit OwnershipTransferred(address(owner), address(msg.sender));
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public view
    function renounceOwnership() public view {
        require(msg.sender == (address(owner)), CustomError_118cdaa7());
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), CustomError_118cdaa7());
        pendingOwner = (address(arg0)) | (uint96(pendingOwner));
        emit OwnershipTransferStarted(address(owner), address(arg0));
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   eip712Domain() public view returns (uint256)
    function eip712Domain() public view returns (uint256) {
        require(0x4e61626c657373205061796d6173746572000000000000000000000000000011 == 0xff, CustomError_b3512b0c());
        require(bytes1(store_c), CustomError_b3512b0c());
        require(bytes1(store_c) - ((store_c >> 0x01) < 0x20), CustomError_b3512b0c());
        uint256 var_c = var_c + (0x20 + (((0x1f + (store_c >> 0x01)) / 0x20) * 0x20));
        require(bytes1(store_c), CustomError_b3512b0c());
        require(bytes1(store_c) - ((store_c >> 0x01) < 0x20), CustomError_b3512b0c());
        require(!(store_c >> 0x01), CustomError_b3512b0c());
        require(0x1f < (store_c >> 0x01), CustomError_b3512b0c());
        uint256 var_a = 0;
        require((0x20 + var_c) + (store_c >> 0x01) > (0x20 + (0x20 + var_c)), CustomError_b3512b0c());
        require(0x3100000000000000000000000000000000000000000000000000000000000001 == 0xff, CustomError_b3512b0c());
        require(!(0x01 > 0x1f), CustomError_b3512b0c());
        var_c = var_c + 0x20;
        return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, ((var_c + 0xe0) + (uint248(var_c.length + 0x1f)) + 0x20) - var_c, block.chainid, address(this), 0, (((var_c + 0xe0) + (uint248(var_c.length + 0x1f)) + 0x20) + (uint248(var_c.length + 0x1f)) + 0x20) - var_c, var_c.length, var_c.length, var_c.length);
    }
    
    /// @custom:selector    0xd0e30db0
    /// @custom:signature   deposit() public payable
    function deposit() public payable {
        address var_b = address(this);
        require(address(0x71727de22e5e9d8baf0edac6f37da032).code.length);
        (bool success, bytes memory ret0) = address(0x71727de22e5e9d8baf0edac6f37da032).{ value: msg.value }Unresolved_b760faf9(var_b); // call
    }
}