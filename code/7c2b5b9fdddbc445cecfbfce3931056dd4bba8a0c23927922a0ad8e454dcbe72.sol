// heimdall 0.9.2 (decompile), runtime code of 0x995e4c5239afc2883f7bef7c338aa18eef0cee3e, read at block 26,680,000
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
    uint256 public constant unresolved_2b1dac12 = 597733001430176024049334587394716596403930790981;
    uint256 public constant CORE_DEPOSIT_WALLET = 0;
    uint256 public constant unresolved_9c8e484e = 0;
    uint256 public constant TREASURY = 465604498593789730489738635464642709564775406071;
    uint256 public constant USDC = 917551056842671309452305380979543736893630245704;
    uint256 public constant unresolved_1dd73745 = 2;
    uint256 public constant SELF = 875578506498272820370798912619578937298767375934;
    uint256 public constant MESSAGE_TRANSMITTER = 741188885652535800488315185647004519499628432228;
    uint256 public constant unresolved_acdee474 = 1;
    uint256 public constant MAGIC = 30439760750174281222889892576179727058958973563146185767350742502438755893248;
    uint256 public constant AUTHORIZED_CALLER = 0;
    uint256 public constant VERSION = 1;
    
    bytes32 store_a;
    
    error FailedCall();
    
    /// @custom:selector    0x87b1fb43
    /// @custom:signature   Unresolved_87b1fb43(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_87b1fb43(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x653ce021
    /// @custom:signature   Unresolved_653ce021(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_653ce021(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure {
        require(arg1 == (address(arg1)));
        require(!arg2 > 0xffffffffffffffff);
        require(!(arg2) > 0xffffffffffffffff);
        require(!arg4 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x34fcd5be
    /// @custom:signature   Unresolved_34fcd5be(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_34fcd5be(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(address(this) == msg.sender, CustomError_82b42900());
        require(!0 < (arg0));
        require(0 < (arg0));
        require(!((((0x20 + (arg0)) + 0) + (0x20 + (0x04 + arg0)) + 0x20) - (((0x20 + (arg0)) + 0) + (0x20 + (0x04 + arg0)))) < 0x20);
        require(((0x20 + (arg0)) + 0) + (0x20 + (arg0)) == (address(((0x20 + (arg0)) + 0) + (0x20 + (arg0)))));
        require(0 < (arg0));
        require(0 < (arg0));
        require(!(((0x20 + (arg0)) + 0) + (0x20 + (arg0)) + (((0x20 + (arg0)) + 0) + (0x20 + (arg0)) + 0x40)) > 0xffffffffffffffff);
        (bool success, bytes memory ret0) = address(((0x20 + (arg0)) + 0) + (0x20 + (arg0))).transfer(0x20 + (((0x20 + (arg0)) + 0) + (0x20 + (arg0))));
        require(ret0.length == 0);
        require(!var_c);
        uint256 var_d = var_d + (uint248(ret0.length + 0x3f));
        require(!var_d.length, CustomError_d6bda275());
    }
    
    /// @custom:selector    0x1f6a1eb9
    /// @custom:signature   Unresolved_1f6a1eb9(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1f6a1eb9(uint256 arg0, uint256 arg1) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!arg1 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x62c06767
    /// @custom:signature   Unresolved_62c06767(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_62c06767(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xaffed0e0
    /// @custom:signature   nonce() public view returns (uint256)
    function nonce() public view returns (uint256) {
        return store_a;
    }
}