// heimdall 0.9.2 (decompile), runtime code of 0xcbac92a70fb50ab97990774566d50949ada0bb3d, read at block 26,660,000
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
    uint256 public constant unresolved_23d9ac9b = 515020477926261381778941222090294156943531646982;
    uint256 public constant unresolved_b0d691fe = 383729645941358223586800115189053225969362399496;
    
    address public unresolved_e30c3978;
    address public unresolved_8da5cb5b;
    
    event Event_8be0079c();
    error CustomError_00000000();
    event Event_38d16b8c();
    
    /// @custom:selector    0xc399ec88
    /// @custom:signature   Unresolved_c399ec88() public payable returns (uint256)
    function Unresolved_c399ec88() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).Unresolved_70a08231(var_b); // staticcall
        return 0;
        require(0x20 > ret0.length);
        require(((var_c + 0x20) > 0xffffffffffffffff) | ((var_c + 0x20) < var_c));
        uint256 var_c = var_c + 0x20;
        require(((var_c + 0x20) - var_c) < 0x20);
        return var_c.length;
    }
    
    /// @custom:selector    0x0396cb60
    /// @custom:signature   Unresolved_0396cb60(uint32 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_0396cb60(uint32 arg0) public payable returns (uint256) {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 - (uint32(arg0)));
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(!address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).code.length);
        uint32 var_d = uint32(arg0);
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).{ value: msg.value }Unresolved_0396cb60(var_d); // call
        return ;
        require(((var_e + 0) > 0xffffffffffffffff) | ((var_e + 0) < var_e));
    }
    
    /// @custom:selector    0x7c627b21
    /// @custom:signature   Unresolved_7c627b21(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_7c627b21(uint256 arg0, uint256 arg1) public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x80);
        require(!arg0 < 0x03);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(msg.sender - 0x4337084d9e255ff0702461cf8895ce9e3b5ff108, "must override");
    }
    
    /// @custom:selector    0x52b7512c
    /// @custom:signature   Unresolved_52b7512c(uint256 arg0, uint48 arg1, uint48 arg2, uint256 arg3) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint48", "bytes6", "int48"]
    /// @param              arg3 ["uint48", "bytes6", "int48"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_52b7512c(uint256 arg0, uint48 arg1, uint48 arg2, uint256 arg3) public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120);
        require(msg.sender - 0x4337084d9e255ff0702461cf8895ce9e3b5ff108);
        require(arg0 + (arg0 + 0xe0) > 0xffffffffffffffff);
        require(0x34 > (arg0 + (arg0 + 0xe0)));
        require(((0x20 + ((0x04 + arg0) + (arg0 + 0xe0))) + (arg0 + (arg0 + 0xe0)) - (0x20 + ((0x04 + arg0) + (arg0 + 0xe0))) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffcc) < 0x40);
        require(((0x20 + (arg0 + (arg0 + 0xe0))) + 0x34) - (uint48((0x20 + (arg0 + (arg0 + 0xe0))) + 0x34)));
        require(((0x20 + (arg0 + (arg0 + 0xe0))) + 0x54) - (uint48((0x20 + (arg0 + (arg0 + 0xe0))) + 0x54)));
        require(0x74 > (arg0 + (arg0 + 0xe0)));
        require(!(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff8c + (arg0 + (arg0 + 0xe0))) == 0x40);
        require(!(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff8c + (arg0 + (arg0 + 0xe0))) == 0x40);
        require(arg0 - (address(arg0)));
        require(arg0 + (arg0 + 0x40) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x40) > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg0 + (arg0 + 0x40) + 0x1f)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg0 + (arg0 + 0x40) + 0x1f)) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248((0x20 + (arg0 + (arg0 + 0x40) + 0x1f)) + 0x1f));
        require(arg0 + (arg0 + 0x60) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x60) > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg0 + (arg0 + 0x60) + 0x1f)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg0 + (arg0 + 0x60) + 0x1f)) + 0x1f))) < var_c));
    }
    
    /// @custom:selector    0x205c2878
    /// @custom:signature   Unresolved_205c2878(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_205c2878(address arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(!address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).code.length);
        address var_d = address(arg0);
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).Unresolved_205c2878(var_d); // call
        return ;
        require(((var_f + 0) > 0xffffffffffffffff) | ((var_f + 0) < var_f));
        require(0);
        return ;
    }
    
    /// @custom:selector    0x94d4ad60
    /// @custom:signature   Unresolved_94d4ad60(uint256 arg0, uint48 arg1, uint48 arg2) public pure returns (uint48)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint48", "bytes6", "int48"]
    /// @param              arg3 ["uint48", "bytes6", "int48"]
    function Unresolved_94d4ad60(uint256 arg0, uint48 arg1, uint48 arg2) public pure returns (uint48) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(0x34 > (arg0));
        require((((0x04 + arg0) + 0x20) + (arg0) - ((0x04 + arg0) + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffcc) < 0x40);
        require(((arg0 + 0x20) + 0x34) - (uint48((arg0 + 0x20) + 0x34)));
        require(((arg0 + 0x20) + 0x54) - (uint48((arg0 + 0x20) + 0x54)));
        require(0x74 > (arg0));
        return uint48((arg0 + 0x20) + 0x34);
    }
    
    /// @custom:selector    0x5829c5f5
    /// @custom:signature   Unresolved_5829c5f5(uint256 arg0, uint48 arg1, uint48 arg2, uint256 arg3) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint48", "bytes6", "int48"]
    /// @param              arg2 ["uint48", "bytes6", "int48"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_5829c5f5(uint256 arg0, uint48 arg1, uint48 arg2, uint256 arg3) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120);
        require(arg1 - (uint48(arg1)));
        require(arg2 - (uint48(arg2)));
        require(arg0 - (address(arg0)));
        require(arg0 + (arg0 + 0x40) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x40) > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg0 + (arg0 + 0x40) + 0x1f)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg0 + (arg0 + 0x40) + 0x1f)) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248((0x20 + (arg0 + (arg0 + 0x40) + 0x1f)) + 0x1f));
        require(arg0 + (arg0 + 0x60) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x60) > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg0 + (arg0 + 0x60) + 0x1f)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg0 + (arg0 + 0x60) + 0x1f)) + 0x1f))) < var_c));
    }
    
    /// @custom:selector    0xbb9fe6bf
    /// @custom:signature   Unresolved_bb9fe6bf() public payable returns (uint256)
    function Unresolved_bb9fe6bf() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(!address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).code.length);
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).Unresolved_bb9fe6bf(var_d); // call
        return ;
        require(((var_e + 0) > 0xffffffffffffffff) | ((var_e + 0) < var_e));
        require(0);
        return ;
    }
    
    /// @custom:selector    0xc23a5cea
    /// @custom:signature   Unresolved_c23a5cea(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c23a5cea(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(!address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).code.length);
        address var_d = address(arg0);
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).Unresolved_c23a5cea(var_d); // call
        return ;
        require(((var_e + 0) > 0xffffffffffffffff) | ((var_e + 0) < var_e));
        require(0);
        return ;
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable returns (uint256)
    function Unresolved_715018a6() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        unresolved_e30c3978 = uint96(unresolved_e30c3978);
        unresolved_8da5cb5b = uint96(unresolved_8da5cb5b);
        emit Event_8be0079c(address(unresolved_8da5cb5b), 0);
        return ;
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   Unresolved_79ba5097() public payable returns (uint256)
    function Unresolved_79ba5097() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(address(unresolved_e30c3978) - msg.sender, CustomError_118cdaa7());
        unresolved_e30c3978 = uint96(unresolved_e30c3978);
        unresolved_8da5cb5b = (uint96(unresolved_8da5cb5b)) | msg.sender;
        emit Event_8be0079c(address(unresolved_8da5cb5b), msg.sender);
        return ;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        unresolved_e30c3978 = (uint96(unresolved_e30c3978)) | (address(arg0));
        emit Event_38d16b8c(address(unresolved_8da5cb5b), address(arg0));
        return ;
    }
    
    /// @custom:selector    0xd0e30db0
    /// @custom:signature   Unresolved_d0e30db0() public payable returns (uint256)
    function Unresolved_d0e30db0() public payable returns (uint256) {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(!address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).code.length);
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).{ value: msg.value }Unresolved_b760faf9(var_b); // call
        return ;
        require(((var_c + 0) > 0xffffffffffffffff) | ((var_c + 0) < var_c));
        require(0);
        return ;
    }
}