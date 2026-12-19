// heimdall 0.9.2 (decompile), runtime code of 0x73fb1ea645e109048820e5ee3d8e3b6ad58706a9, read at block 26,660,000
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
    uint256 public constant unresolved_23d9ac9b = 930045668916208599390318091471343549368176733903;
    uint256 public constant unresolved_b0d691fe = 150797238586684342137401109178576904242;
    
    address public unresolved_8da5cb5b;
    
    error CustomError_00000000();
    event Event_8be0079c();
    
    /// @custom:selector    0xc399ec88
    /// @custom:signature   Unresolved_c399ec88() public payable returns (uint256)
    function Unresolved_c399ec88() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(0x71727de22e5e9d8baf0edac6f37da032).Unresolved_70a08231(var_b); // staticcall
        return 0;
        require(0x20 > ret0.length);
        require(((var_c + 0x20) > 0xffffffffffffffff) | ((var_c + 0x20) < var_c));
        uint256 var_c = var_c + 0x20;
        require(((var_c + 0x20) - var_c) < 0x20);
        return var_c.length;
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
        require(msg.sender - 0x71727de22e5e9d8baf0edac6f37da032);
        require(arg0 + (arg0 + 0xe0) > 0xffffffffffffffff);
        require(0x34 > (arg0 + (arg0 + 0xe0)));
        require(((0x20 + ((0x04 + arg0) + (arg0 + 0xe0))) + (arg0 + (arg0 + 0xe0)) - (0x20 + ((0x04 + arg0) + (arg0 + 0xe0))) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffcc) < 0x40);
        require(((0x20 + (arg0 + (arg0 + 0xe0))) + 0x34) - (uint48((0x20 + (arg0 + (arg0 + 0xe0))) + 0x34)));
        require(((0x20 + (arg0 + (arg0 + 0xe0))) + 0x54) - (uint48((0x20 + (arg0 + (arg0 + 0xe0))) + 0x54)));
        require(0x74 > (arg0 + (arg0 + 0xe0)));
        require(!(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff8c + (arg0 + (arg0 + 0xe0))) == 0x40);
        require(!(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff8c + (arg0 + (arg0 + 0xe0))) == 0x40);
        require(arg0 + (arg0 + 0x40) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x40) > 0xffffffffffffffff);
        require(((var_c + (uint248(((arg0 + (arg0 + 0x40) + 0x1f) + 0x20) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248(((arg0 + (arg0 + 0x40) + 0x1f) + 0x20) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248(((arg0 + (arg0 + 0x40) + 0x1f) + 0x20) + 0x1f));
        require(arg0 + (arg0 + 0x60) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x60) > 0xffffffffffffffff);
        require(((var_c + (uint248(((arg0 + (arg0 + 0x60) + 0x1f) + 0x20) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248(((arg0 + (arg0 + 0x60) + 0x1f) + 0x20) + 0x1f))) < var_c));
    }
    
    /// @custom:selector    0x0396cb60
    /// @custom:signature   Unresolved_0396cb60(uint32 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_0396cb60(uint32 arg0) public payable returns (uint256) {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 - (uint32(arg0)));
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(!address(0x71727de22e5e9d8baf0edac6f37da032).code.length);
        var_b = uint32(arg0);
        (bool success, bytes memory ret0) = address(0x71727de22e5e9d8baf0edac6f37da032).{ value: msg.value }Unresolved_0396cb60(var_b); // call
        return ;
        require(var_c > 0xffffffffffffffff);
        return ;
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
        require(msg.sender - 0x71727de22e5e9d8baf0edac6f37da032, "must override");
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
        require(!address(0x71727de22e5e9d8baf0edac6f37da032).code.length);
        var_b = address(arg0);
        (bool success, bytes memory ret0) = address(0x71727de22e5e9d8baf0edac6f37da032).{ value: 0 ether }Unresolved_205c2878(var_b); // call
        return ;
        require(var_d > 0xffffffffffffffff);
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
        require(arg0 + (arg0 + 0x40) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x40) > 0xffffffffffffffff);
        require(((var_c + (uint248(((arg0 + (arg0 + 0x40) + 0x1f) + 0x20) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248(((arg0 + (arg0 + 0x40) + 0x1f) + 0x20) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248(((arg0 + (arg0 + 0x40) + 0x1f) + 0x20) + 0x1f));
        require(arg0 + (arg0 + 0x60) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x60) > 0xffffffffffffffff);
        require(((var_c + (uint248(((arg0 + (arg0 + 0x60) + 0x1f) + 0x20) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248(((arg0 + (arg0 + 0x60) + 0x1f) + 0x20) + 0x1f))) < var_c));
    }
    
    /// @custom:selector    0xbb9fe6bf
    /// @custom:signature   Unresolved_bb9fe6bf() public payable returns (uint256)
    function Unresolved_bb9fe6bf() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        address var_b = msg.sender;
        require(!address(0x71727de22e5e9d8baf0edac6f37da032).code.length);
        (bool success, bytes memory ret0) = address(0x71727de22e5e9d8baf0edac6f37da032).{ value: 0 ether }Unresolved_bb9fe6bf(var_b); // call
        return ;
        require(var_c > 0xffffffffffffffff);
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
        require(!address(0x71727de22e5e9d8baf0edac6f37da032).code.length);
        var_b = address(arg0);
        (bool success, bytes memory ret0) = address(0x71727de22e5e9d8baf0edac6f37da032).{ value: 0 ether }Unresolved_c23a5cea(var_b); // call
        return ;
        require(var_c > 0xffffffffffffffff);
        require(0);
        return ;
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable returns (uint256)
    function Unresolved_715018a6() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        unresolved_8da5cb5b = uint96(unresolved_8da5cb5b);
        emit Event_8be0079c(address(unresolved_8da5cb5b), 0);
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
        require(!(address(arg0)), CustomError_1e4fbdf7());
        unresolved_8da5cb5b = (uint96(unresolved_8da5cb5b)) | (address(arg0));
        emit Event_8be0079c(address(unresolved_8da5cb5b), address(arg0));
        return ;
    }
    
    /// @custom:selector    0xd0e30db0
    /// @custom:signature   Unresolved_d0e30db0() public payable returns (uint256)
    function Unresolved_d0e30db0() public payable returns (uint256) {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(!address(0x71727de22e5e9d8baf0edac6f37da032).code.length);
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(0x71727de22e5e9d8baf0edac6f37da032).{ value: msg.value }Unresolved_b760faf9(var_b); // call
        return ;
        require(var_c > 0xffffffffffffffff);
        require(0);
        return ;
    }
}