// heimdall 0.9.2 (decompile), runtime code of 0xf8722a4e1f541a113404b3856ac00d7ab53a8ecb, read at block 26,680,000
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
    uint256 public constant CLAIM_TYPEHASH = 71389085787373333765047328152162520184179316177384515951824547728297555517897;
    
    uint256 public feeBps;
    address public owner;
    address public feeWallet;
    address public receiver;
    address public relayer;
    uint256 public sweepCount;
    
    event FeeWalletChanged(address, address);
    event FeeBpsChanged(uint256, uint256);
    event RelayerChanged(address, address);
    event Paused(bool);
    event ReceiverChanged(address, address);
    
    /// @custom:selector    0x16c38b3c
    /// @custom:signature   Unresolved_16c38b3c(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_16c38b3c(uint256 arg0) public payable {
        require(arg0 == arg0);
        require(msg.sender == (address(owner)), "owner");
        receiver = (uint248(receiver)) | (0x010000000000000000000000000000000000000000 * arg0);
        emit Paused(arg0);
    }
    
    /// @custom:selector    0x718da7ee
    /// @custom:signature   setReceiver(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setReceiver(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), "owner");
        require(address(arg0), "r");
        emit ReceiverChanged(address(receiver), address(arg0));
        receiver = (address(arg0)) | (uint96(receiver));
    }
    
    /// @custom:selector    0x90d49b9d
    /// @custom:signature   setFeeWallet(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setFeeWallet(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), "owner");
        emit FeeWalletChanged(address(feeWallet), address(arg0));
        feeWallet = (address(arg0)) | (uint96(feeWallet));
    }
    
    /// @custom:selector    0x1e2c9761
    /// @custom:signature   Unresolved_1e2c9761(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_1e2c9761(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        require(!(msg.data.length - 0x24) < 0x80);
        uint256 var_g = 0xc0 + var_g;
        require(!0x20 < 0x20);
        require(arg1 == (address(arg1)));
        require(!0x20 < 0x20);
        require(arg2 == (address(arg2)));
        var_g = 0xc0 + var_g;
        return keccak256(var_p);
    }
    
    /// @custom:selector    0x72c27b62
    /// @custom:signature   setFeeBps(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setFeeBps(uint256 arg0) public payable {
        require(msg.sender == (address(owner)), "owner");
        require(!(arg0 > 0x2710), "bps");
        emit FeeBpsChanged(feeBps, arg0);
        feeBps = arg0;
    }
    
    /// @custom:selector    0x6548e9bc
    /// @custom:signature   setRelayer(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setRelayer(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), "owner");
        require(address(arg0), "r");
        emit RelayerChanged(address(relayer), address(arg0));
        relayer = (address(arg0)) | (uint96(relayer));
    }
    
    /// @custom:selector    0x62c06767
    /// @custom:signature   Unresolved_62c06767(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_62c06767(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x3644e515
    /// @custom:signature   fopwCDKKK() public view returns (uint256)
    function fopwCDKKK() public view returns (uint256) {
        return keccak256(var_i);
    }
    
    /// @custom:selector    0x6eb53288
    /// @custom:signature   Unresolved_6eb53288(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6eb53288(uint256 arg0, address arg1) public pure {
        require(arg0 < 0x03);
        require(arg1 == (address(arg1)));
    }
    
    /// @custom:selector    0xbae1face
    /// @custom:signature   Unresolved_bae1face(address arg0, address arg1, uint256 arg2, uint256 arg3, address arg4, bool arg5, uint256 arg6, uint256 arg7) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_bae1face(address arg0, address arg1, uint256 arg2, uint256 arg3, address arg4, bool arg5, uint256 arg6, uint256 arg7) public payable {
        require(arg4 == (address(arg4)));
        require(arg5 == (bytes1(arg5)));
        require(msg.sender == (address(relayer)), "relayer");
        require(!(bytes1(receiver / 0x010000000000000000000000000000000000000000)), "paused");
        require(!block.timestamp > arg3);
        uint256 var_j = 0xc0 + var_j;
        require(!0x20 < 0x20);
        require(arg0 == (address(arg0)));
        require(!0x20 < 0x20);
        require(arg1 == (address(arg1)));
        var_j = 0xc0 + var_j;
        address var_aa = ecrecover(keccak256(var_s), bytes1(arg5), arg6, arg7);
        require(var_ab);
        require(!(address(var_aa) == (address(arg4))), "sig");
        require(address(var_aa) == (address(arg4)), "sig");
        require(!(!address(arg4)), "sig");
    }
}