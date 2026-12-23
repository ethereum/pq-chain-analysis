// heimdall 0.9.2 (decompile), runtime code of 0x0176816786f55a17e49e29c52a16138fb6d10a23, read at block 26,660,000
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
    uint256 public constant creator = 625686854582892228117596523122833529105574034281;
    uint256 public constant TICKET_TYPEHASH = 17028157991567859430103829147030324391673405633477183377340153606300992729365;
    uint256 public constant MAX_TTL = 600;
    uint256 public constant sequencer = 886136895635160419368089133681380773886180053857;
    uint256 public constant platform = 153411373113636494503422659087503952658660955948;
    uint256 public constant token = 884787895973917317936228719156782450489715070867;
    uint256 public constant poolCap = 50000000000000000000000000;
    uint256 public constant coinId = 69949987699267209187034042095655307241145110422482863591867849720284009378902;
    uint256 public constant FEE_BPS = 100;
    uint256 public constant fopwCDKKK = 11574580449353537983859038319189284564794330231855279380710130587447646256686;
    uint256 public constant CREATOR_SHARE_BPS = 8000;
    
    mapping(bytes32 => bytes32) storage_map_a;
    uint256 public platformOwed;
    uint256 public mintAllowance;
    bool public graduated;
    uint256 public creatorOwed;
    
    
    /// @custom:selector    0xa90fbfb4
    /// @custom:signature   Unresolved_a90fbfb4(uint64 arg0) public pure
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function Unresolved_a90fbfb4(uint64 arg0) public pure {
        require(arg0 == (uint64(arg0)));
    }
    
    /// @custom:selector    0x1e704bdb
    /// @custom:signature   Unresolved_1e704bdb(uint64 arg0) public view returns (bool)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function Unresolved_1e704bdb(uint64 arg0) public view returns (bool) {
        require(arg0 == (uint64(arg0)));
        uint64 var_b = arg0;
        return !(!bytes1(storage_map_a[var_b]));
    }
    
    /// @custom:selector    0x515d198f
    /// @custom:signature   Unresolved_515d198f(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_515d198f(uint256 arg0, address arg1) public {
        require(arg1 == (address(arg1)));
        require(0x9b37c0af2f923b963a018911e821cc8b2ca5d361 == msg.sender, "done");
        require(!(bytes1(graduated)), "done");
        require(address(arg1), "cap");
        require(!(arg0 > 0x295be96e64066972000000), "cap");
        graduated = 0x01 | (uint248(graduated));
        mintAllowance = 0;
        require(!((address(this).balance - creatorOwed) > address(this).balance), "to");
    }
    
    /// @custom:selector    0x232adc65
    /// @custom:signature   claimCreator() public
    function claimCreator() public {
        creatorOwed = 0;
        (bool success, bytes memory ret0) = address(0x6d98c4d75d696a5f1ae33152f0aef5139a387b69).transfer(creatorOwed);
        require(ret0.length == 0, "pay");
    }
    
    /// @custom:selector    0xaf06f6eb
    /// @custom:signature   Unresolved_af06f6eb(uint64 arg0) public pure
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function Unresolved_af06f6eb(uint64 arg0) public pure {
        require(arg0 == (uint64(arg0)));
    }
    
    /// @custom:selector    0x1150e874
    /// @custom:signature   claimPlatform() public
    function claimPlatform() public {
        platformOwed = 0;
        (bool success, bytes memory ret0) = address(0x1adf34321e0f8ad7002452cedda4ca8299f5972c).transfer(platformOwed);
        require(ret0.length == 0, "pay");
    }
}