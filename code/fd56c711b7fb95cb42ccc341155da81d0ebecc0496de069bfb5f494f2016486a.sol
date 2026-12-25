// heimdall 0.9.2 (decompile), runtime code of 0x300df87b383c94d9a3ba01060147f45efd2844b9, read at block 26,680,000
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
    uint256 public constant MANDATE_TYPEHASH = 79115966891250176658903239353739890195535978332138603032499649266044721325046;
    
    mapping(bytes32 => bytes32) storage_map_c;
    address public feeRecipient;
    address public puller;
    address public pendingOwner;
    mapping(bytes32 => bytes32) storage_map_f;
    address public owner;
    
    event Event_d8417a16();
    event FeeRecipientChanged(address, address);
    event OwnershipTransferStarted(address, address);
    error NotOwner();
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0x5b758da0
    /// @custom:signature   Unresolved_5b758da0(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint64 arg7) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint64", "bytes8", "int64"]
    function Unresolved_5b758da0(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint64 arg7) public view {
        require(!0x20 < 0x20);
        require(arg0 == (address(arg0)));
        require(address(msg.sender) == (address(arg0)), CustomError_0b95173d());
        require(!0x20 < 0x20);
        require(arg0 == (address(arg0)));
        require(!0x20 < 0x20);
        require(arg1 == (address(arg1)));
        require(!0x20 < 0x20);
        require(arg2 == (address(arg2)));
        require(!0x20 < 0x20);
        require(arg7 == (uint64(arg7)));
    }
    
    /// @custom:selector    0x328a93e8
    /// @custom:signature   revoked(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function revoked(bytes32 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_c[var_b]));
    }
    
    /// @custom:selector    0xf698da25
    /// @custom:signature   domainSeparator() public view returns (uint256)
    function domainSeparator() public view returns (uint256) {
        return keccak256(var_i);
    }
    
    /// @custom:selector    0xae20bed3
    /// @custom:signature   spent(bytes32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function spent(bytes32 arg0) public view returns (uint256) {
        uint256 var_b = arg0;
        return storage_map_c[var_b];
    }
    
    /// @custom:selector    0x3cd43571
    /// @custom:signature   Unresolved_3cd43571(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint64 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint64", "bytes8", "int64"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    function Unresolved_3cd43571(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint64 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12) public payable {
        require(!arg9 > 0xffffffffffffffff);
        require(!(arg9) > 0xffffffffffffffff);
        require(msg.sender == (address(puller)), CustomError_474ade97());
        address var_b = arg12;
        require(!(bytes1(storage_map_c[var_b])), CustomError_de68f310());
        var_b = arg12;
        storage_map_c[var_b] = 0x01 | (uint248(storage_map_c[var_b]));
        require(!0x20 < 0x20);
        require(arg7 == (uint64(arg7)));
        require(block.timestamp < (uint64(arg7)));
        require(!0x20 < 0x20);
        require(arg0 == (address(arg0)));
        require(!0x20 < 0x20);
        require(arg1 == (address(arg1)));
        require(!0x20 < 0x20);
        require(arg2 == (address(arg2)));
        require(!0x20 < 0x20);
        require(arg7 == (uint64(arg7)));
        uint256 var_o = 0x0160 + var_o;
        var_o = 0xc0 + var_o;
        var_b = keccak256(var_x);
        require(!(bytes1(storage_map_c[var_b])), CustomError_44825a4b());
    }
    
    /// @custom:selector    0x98a483bd
    /// @custom:signature   Unresolved_98a483bd(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint64 arg7, uint256 arg8) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint64", "bytes8", "int64"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_98a483bd(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint64 arg7, uint256 arg8) public view returns (uint256) {
        require(!0x20 < 0x20);
        require(arg0 == (address(arg0)));
        require(!0x20 < 0x20);
        require(arg1 == (address(arg1)));
        require(!0x20 < 0x20);
        require(arg2 == (address(arg2)));
        require(!0x20 < 0x20);
        require(arg7 == (uint64(arg7)));
        uint256 var_l = 0x0160 + var_l;
        var_l = 0xc0 + var_l;
        return keccak256(var_u);
    }
    
    /// @custom:selector    0xe74b981b
    /// @custom:signature   setFeeRecipient(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setFeeRecipient(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), CustomError_30cd7471());
        require(address(arg0), CustomError_d92e233d());
        emit FeeRecipientChanged(address(feeRecipient), address(arg0));
        feeRecipient = (address(arg0)) | (uint96(feeRecipient));
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   acceptOwnership() public payable
    function acceptOwnership() public payable {
        require(msg.sender == (address(pendingOwner)), CustomError_1853971c());
        emit OwnershipTransferred(address(owner), msg.sender);
        owner = msg.sender | (uint96(owner));
        pendingOwner = uint96(pendingOwner);
    }
    
    /// @custom:selector    0x72b3734f
    /// @custom:signature   setPuller(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setPuller(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), CustomError_30cd7471());
        emit Event_d8417a16(address(puller), address(arg0));
        puller = (address(arg0)) | (uint96(puller));
    }
    
    /// @custom:selector    0x5d64e3fb
    /// @custom:signature   Unresolved_5d64e3fb(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5d64e3fb(uint256 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_c[var_b]));
    }
    
    /// @custom:selector    0x275b3d46
    /// @custom:signature   Unresolved_275b3d46(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint64 arg7, uint256 arg8) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint64", "bytes8", "int64"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_275b3d46(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint64 arg7, uint256 arg8) public view returns (uint256) {
        require(!0x20 < 0x20);
        require(arg0 == (address(arg0)));
        require(!0x20 < 0x20);
        require(arg1 == (address(arg1)));
        require(!0x20 < 0x20);
        require(arg2 == (address(arg2)));
        require(!0x20 < 0x20);
        require(arg7 == (uint64(arg7)));
        uint256 var_l = 0x0160 + var_l;
        var_l = 0xc0 + var_l;
        var_x = keccak256(var_u);
        require(bytes1(storage_map_f[var_x]));
        require(!bytes1(storage_map_f[var_x]));
        return 0;
        var_x = keccak256(var_u);
        require(storage_map_f[var_x] < arg4);
        require(!(arg4 - storage_map_f[var_x]) > arg4);
        return 0;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), CustomError_30cd7471());
        require(address(arg0), CustomError_d92e233d());
        pendingOwner = (address(arg0)) | (uint96(pendingOwner));
        emit OwnershipTransferStarted(address(owner), address(arg0));
    }
}