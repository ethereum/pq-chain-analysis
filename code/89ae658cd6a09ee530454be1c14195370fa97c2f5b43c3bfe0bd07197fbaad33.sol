// heimdall 0.9.2 (decompile), runtime code of 0x746b2c8655630f4689f13de66e09cc567f2c013e, read at block 26,660,000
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
    uint256 public constant unresolved_44ab613f = 383729706848401342124629491441490834404733931529;
    
    address public unresolved_8da5cb5b;
    
    event Event_e08f8925();
    error CustomError_00000000();
    event Event_8be0079c();
    
    /// @custom:selector    0x19822f7c
    /// @custom:signature   Unresolved_19822f7c(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_19822f7c(uint256 arg0, uint256 arg1) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120, CustomError_298aa82c());
        require(msg.sender - 0x433709009b8330fda32311df1c2afa402ed8d009, CustomError_298aa82c());
        require(((var_g + 0xc0) > 0xffffffffffffffff) | ((var_g + 0xc0) < var_g), CustomError_298aa82c());
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable
    function Unresolved_715018a6() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        unresolved_8da5cb5b = uint96(unresolved_8da5cb5b);
        emit Event_8be0079c(address(unresolved_8da5cb5b), 0);
    }
    
    /// @custom:selector    0xb61d27f6
    /// @custom:signature   Unresolved_b61d27f6(address arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_b61d27f6(address arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg2 > 0xffffffffffffffff);
        require(!(arg2 + 0x23) < msg.data.length);
        require(arg2 > 0xffffffffffffffff);
        require(((arg2 + (arg2)) + 0x24) > msg.data.length, CustomError_3ee5aeb5());
        require(!(0x433709009b8330fda32311df1c2afa402ed8d009 == msg.sender), CustomError_3ee5aeb5());
        require(!(0x433709009b8330fda32311df1c2afa402ed8d009 == msg.sender), CustomError_3ee5aeb5());
        require(transient[0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00], CustomError_3ee5aeb5());
        transient[0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00] = 0x01;
        require(!(arg2) < 0x04);
        require(0x04 > (arg2));
        require(uint32(msg.data[arg2 + 0x24]) == 0xa9059cbb00000000000000000000000000000000000000000000000000000000);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + ((arg2 + 0x24) + (arg2) - (arg2 + 0x24))) < 0x40);
        require((arg2 + 0x24)  - (address((arg2 + 0x24) )));
        uint256 var_c = address((arg2 + 0x24) );
        require(((var_f + 0x80) > 0xffffffffffffffff) | ((var_f + 0x80) < var_f));
        uint256 var_f = var_f + 0x80;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(var_c); // call
        require(ret0.length, CustomError_5274afe7());
        require(!(address(arg0).code.length), CustomError_5274afe7());
        var_a = 0x5274afe700000000000000000000000000000000000000000000000000000000;
        emit Event_e08f8925(address(arg0), uint32(msg.data[arg2 + 0x24]), 0);
        transient[0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00] = 0;
        require(!(0x01 == var_a), CustomError_5274afe7());
        emit Event_e08f8925(address(arg0), uint32(msg.data[arg2 + 0x24]), 0);
        transient[0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00] = 0;
        require(uint32(msg.data[arg2 + 0x24]) == 0x23b872dd00000000000000000000000000000000000000000000000000000000);
        require(0x04 > (arg2));
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + ((arg2 + 0x24) + (arg2) - (arg2 + 0x24))) < 0x60);
        (bool success, bytes memory ret0) = address(arg0).transfer(arg1);
        require(!ret0.length, CustomError_38fe2150());
        emit Event_e08f8925(address(arg0), uint32(msg.data[arg2 + 0x24]), arg1);
        transient[0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00] = 0;
        require(ret0.length > 0xffffffffffffffff, CustomError_38fe2150());
        require(((var_f + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_f + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_f), CustomError_38fe2150());
        var_f = var_f + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f));
        emit Event_e08f8925(address(arg0), uint32(msg.data[arg2 + 0x24]), arg1);
        transient[0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00] = 0;
        require(!(msg.sender == (address(unresolved_8da5cb5b))), CustomError_50e2c2e8());
    }
}