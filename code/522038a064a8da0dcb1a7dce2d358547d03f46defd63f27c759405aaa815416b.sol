// heimdall 0.9.2 (decompile), runtime code of 0xe6baf1794013366a395f9f49145f7b7277903434, read at block 26,660,000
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
    uint256 public constant DEFAULT_DEADLINE_WINDOW = 1800;
    uint256 public constant unresolved_b43d8f6c = 1;
    uint256 public constant MAX_DEADLINE_WINDOW = 86400;
    uint256 public constant unresolved_dcfd1e08 = 308901372969704314329426587018209641438397097997;
    
    uint256 public deadlineWindow;
    mapping(bytes32 => bytes32) storage_map_a;
    address public paymaster;
    address public owner;
    mapping(bytes32 => bytes32) storage_map_b;
    address public pendingOwner;
    
    event KeeperUpdated(address, bool);
    event DeadlineWindowUpdated(uint256);
    event OwnershipTransferStarted(address, address);
    error OwnableUnauthorizedAccount(address);
    event PaymasterUpdated(address);
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0x97003203
    /// @custom:signature   Unresolved_97003203(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_97003203(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120);
        require(arg0 - (address(arg0)));
        require(msg.sender == (address(arg0)));
        require(msg.sender == (address(arg0)));
        require(msg.sender == (address(arg0)));
        require(msg.sender == (address(arg0)));
        require(msg.sender == (address(arg0)));
        require(!msg.sender == (address(arg0)));
        return 0x01;
        require(arg0 + (arg0 + 0x0100) > 0xffffffffffffffff);
        require(!(arg0 + (arg0 + 0x0100)) < 0x14);
        require(0x14 > (arg0 + (arg0 + 0x0100)));
        require(!address(this) == ((0x20 + (arg0 + (arg0 + 0x0100))) >> 0x60));
        require(!0);
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf);
        require(((0x20 + (arg0 + (arg0 + 0x0100))) + 0x20) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0);
        require(!0x03 < 0x04);
        require(!0x03);
        uint256 var_b = 0;
        var_d = 0x05;
        require(!bytes1(storage_map_a[var_b]));
        return 0;
        return 0x01;
        address var_b = ecrecover(arg1, bytes1((0x20 + (arg0 + (arg0 + 0x0100))) + 0x40), (0x20 + (arg0 + (arg0 + 0x0100))), ((0x20 + (arg0 + (arg0 + 0x0100))) + 0x20));
        require(!var_d);
        if (!address(var_b)) {
        }
        return 0x01;
        require(0x14 > (arg0 + (arg0 + 0x0100)));
        require(!0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffec + (arg0 + (arg0 + 0x0100)));
        return 0x01;
        if (arg0 + (arg0 + 0x0100) < 0x14) {
        }
        require(arg0 + (arg0 + 0x60) > 0xffffffffffffffff);
        require(!(arg0 + (arg0 + 0x60)) < 0x9c);
        require(0x04 > (arg0 + (arg0 + 0x60)));
        require(uint32(0x20 + (arg0 + (arg0 + 0x60))) == 0xe9ae5c5300000000000000000000000000000000000000000000000000000000);
        require(0x24 > (arg0 + (arg0 + 0x60)));
        require((0x20 + (arg0 + (arg0 + 0x60))) );
        require(!0);
        return 0x01;
        require(0x44 > (arg0 + (arg0 + 0x60)));
        require(0x20 < 0x20);
        require(uint256(0x24 + (0x20 + (arg0 + (arg0 + 0x60)))) - 0x40);
        require(0x64 > (arg0 + (arg0 + 0x60)));
        if (!(uint32(0x20 + (arg0 + (arg0 + 0x60)))) == 0xe9ae5c5300000000000000000000000000000000000000000000000000000000) {
        }
        if ((0x01 | (address(this << 0x20))) == ((0x20 + (arg0)) >> 0x40)) {
            if ((0x01 | (address(this << 0x20))) == ((0x20 + (arg0)) >> 0x40)) {
            }
        }
        address var_h = msg.sender;
        (bool success, bytes memory ret0) = address(0x361b9ddb37c457d1e56cd83cd669d134d9c4680d).isAccountAllowed(var_h); // staticcall
        if (0) {
        }
        require(0x20 > ret0.length);
        require(((var_i + 0x20) > 0xffffffffffffffff) | ((var_i + 0x20) < var_i));
        uint256 var_i = var_i + 0x20;
        require(((var_i + 0x20) - var_i) < 0x20);
        require(var_i.length - var_i.length);
        var_b = msg.sender;
        if (storage_map_a[var_b]) {
        }
    }
    
    /// @custom:selector    0x6ba42aaa
    /// @custom:signature   isKeeper(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isKeeper(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_b[var_a]));
    }
    
    /// @custom:selector    0xc4162b2b
    /// @custom:signature   isInstalled(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isInstalled(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_b[var_a]));
    }
    
    /// @custom:selector    0x8a91b0e3
    /// @custom:signature   Unresolved_8a91b0e3(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8a91b0e3(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        address var_a = msg.sender;
        storage_map_b[var_a] = uint248(storage_map_b[var_a]);
    }
    
    /// @custom:selector    0xf551e2ee
    /// @custom:signature   Unresolved_f551e2ee(address arg0, uint256 arg1) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_f551e2ee(address arg0, uint256 arg1) public pure returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x2a97fa77
    /// @custom:signature   setPaymaster(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setPaymaster(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        paymaster = (address(arg0)) | (uint96(paymaster));
        emit PaymasterUpdated(address(arg0));
    }
    
    /// @custom:selector    0x6d61fe70
    /// @custom:signature   Unresolved_6d61fe70(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6d61fe70(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        address var_a = msg.sender;
        require(bytes1(storage_map_b[var_a]), CustomError_b9fd5ced());
        var_a = msg.sender;
        storage_map_b[var_a] = 0x01 | (uint248(storage_map_b[var_a]));
    }
    
    /// @custom:selector    0xecd05961
    /// @custom:signature   isModuleType(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function isModuleType(uint256 arg0) public pure returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        return arg0 == 0x01;
    }
    
    /// @custom:selector    0xa7aaf114
    /// @custom:signature   Unresolved_a7aaf114(uint256 arg0, uint32 arg1, uint256 arg2) public pure returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_a7aaf114(uint256 arg0, uint32 arg1, uint256 arg2) public pure returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(!(arg0) < 0x9c);
        require(0x04 > (arg0));
        require(uint32(arg0 + 0x20) == 0xe9ae5c5300000000000000000000000000000000000000000000000000000000);
        require(0x24 > (arg0));
        require((arg0 + 0x20) );
        return 0;
        require(0x44 > (arg0));
        require(0x20 < 0x20);
        require(uint256(0x24 + (arg0 + 0x20)) - 0x40);
        require(0x64 > (arg0));
        return 0;
        require(!(uint32(arg0 + 0x20)) == 0xe9ae5c5300000000000000000000000000000000000000000000000000000000);
        return 0;
    }
    
    /// @custom:selector    0xd1b9e853
    /// @custom:signature   Unresolved_d1b9e853(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_d1b9e853(address arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - arg1);
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(!(address(arg0)), CustomError_c52a9bd3());
        address var_a = address(arg0);
        storage_map_b[var_a] = (bytes1(arg1)) | (uint248(storage_map_b[var_a]));
        emit KeeperUpdated(address(arg0), arg1);
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public payable
    function renounceOwnership() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        pendingOwner = uint96(pendingOwner);
        owner = uint96(owner);
        emit OwnershipTransferred(address(owner), 0);
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   Unresolved_79ba5097() public payable
    function Unresolved_79ba5097() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(address(pendingOwner) - msg.sender, CustomError_118cdaa7());
        address var_b = msg.sender;
        pendingOwner = uint96(pendingOwner);
        owner = var_b | (uint96(owner));
        emit OwnershipTransferred(address(owner), msg.sender);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        pendingOwner = (uint96(pendingOwner)) | (address(arg0));
        emit OwnershipTransferStarted(address(owner), address(arg0));
    }
    
    /// @custom:selector    0x8432e3a6
    /// @custom:signature   setDeadlineWindow(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setDeadlineWindow(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_118cdaa7());
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(arg0, CustomError_c52a9bd3());
        require(arg0 > 0x015180, CustomError_c52a9bd3());
        deadlineWindow = arg0;
        emit DeadlineWindowUpdated(arg0);
        require(!arg0, CustomError_c52a9bd3());
        deadlineWindow = arg0;
        emit DeadlineWindowUpdated(arg0);
    }
}