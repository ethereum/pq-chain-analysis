// heimdall 0.9.2 (decompile), runtime code of 0xe7541057f03f28f7250dcf929d7188b17921bd94, read at block 26,660,000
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
    uint256 public constant unresolved_e3f5aa51 = 1500000;
    uint256 public constant unresolved_e3bbb4f1 = 100000000000;
    
    mapping(bytes32 => bytes32) storage_map_c;
    address public unresolved_8da5cb5b;
    address public unresolved_23d9ac9b;
    
    event Event_51d754ac();
    error CustomError_00000000();
    event Event_8be0079c();
    
    /// @custom:selector    0xc399ec88
    /// @custom:signature   Unresolved_c399ec88() public payable returns (uint256)
    function Unresolved_c399ec88() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(0x433709009b8330fda32311df1c2afa402ed8d009).Unresolved_70a08231(var_b); // staticcall
        return 0;
        require(0x20 > ret0.length);
        require(((var_c + 0x20) > 0xffffffffffffffff) | ((var_c + 0x20) < var_c));
        uint256 var_c = var_c + 0x20;
        require(((var_c + 0x20) - var_c) < 0x20);
        return var_c.length;
    }
    
    /// @custom:selector    0xf5cba98c
    /// @custom:signature   Unresolved_f5cba98c(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f5cba98c(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(!(address(arg0)), CustomError_e88ad971());
        unresolved_23d9ac9b = (address(arg0)) | (uint96(unresolved_23d9ac9b));
        emit Event_51d754ac(address(arg0));
        return ;
    }
    
    /// @custom:selector    0x0396cb60
    /// @custom:signature   Unresolved_0396cb60(uint32 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_0396cb60(uint32 arg0) public payable returns (uint256) {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint32(arg0)));
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(!address(0x433709009b8330fda32311df1c2afa402ed8d009).code.length);
        uint32 var_d = uint32(arg0);
        (bool success, bytes memory ret0) = address(0x433709009b8330fda32311df1c2afa402ed8d009).{ value: msg.value }Unresolved_0396cb60(var_d); // call
        return ;
        require(((var_e + 0) > 0xffffffffffffffff) | ((var_e + 0) < var_e));
    }
    
    /// @custom:selector    0x7c627b21
    /// @custom:signature   Unresolved_7c627b21(uint256 arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_7c627b21(uint256 arg0, uint256 arg1) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(!arg0 < 0x03);
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1 > 0xffffffffffffffff);
        require((0x24 + (arg1 + (arg1))) > msg.data.length, CustomError_5799ab04());
        require(msg.sender - 0x433709009b8330fda32311df1c2afa402ed8d009, CustomError_5799ab04());
        return ;
    }
    
    /// @custom:selector    0x52b7512c
    /// @custom:signature   Unresolved_52b7512c(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_52b7512c(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120);
        require(msg.sender - 0x433709009b8330fda32311df1c2afa402ed8d009);
        require(arg0 + (arg0 + 0xe0) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0xe0) < 0x80, CustomError_506248a4());
        require(0x3a > (arg0 + (arg0 + 0xe0)), CustomError_506248a4());
        require(arg0 + (arg0 + 0xe0) < 0x40, CustomError_506248a4());
        require(!((((0x20 + (arg0 + (arg0 + 0xe0))) + 0x34) >> 0xd0) > (((0x20 + (arg0 + (arg0 + 0xe0))) + 0x3a) >> 0xd0)), CustomError_506248a4());
        require((((0x20 + (arg0 + (arg0 + 0xe0))) + 0x34) >> 0xd0) - (((0x20 + (arg0 + (arg0 + 0xe0))) + 0x3a) >> 0xd0) > 0xffffffffffff, CustomError_506248a4());
        require(uint48((((0x20 + (arg0 + (arg0 + 0xe0))) + 0x34) >> 0xd0) - (((0x20 + (arg0 + (arg0 + 0xe0))) + 0x3a) >> 0xd0)) > 0x0e10, CustomError_506248a4());
        require(((arg0 + 0x80) >> 0x80) + (address(arg0 + 0x80)) > 0xffffffffffffffffffffffffffffffff, CustomError_15190d07());
        require(address(((arg0 + 0x80) >> 0x80) + (arg0 + 0x80)) > 0x16e360, CustomError_15190d07());
        require(((arg0 + 0xc0) >> 0x80) > 0x174876e800, CustomError_187e4864());
        require(arg0 - (address(arg0)));
        require(arg0 + (arg0 + 0x40) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x40) > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg0 + (arg0 + 0x40) + 0x1f)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg0 + (arg0 + 0x40) + 0x1f)) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248((0x20 + (arg0 + (arg0 + 0x40) + 0x1f)) + 0x1f));
        require(arg0 + (arg0 + 0x60) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x60) > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg0 + (arg0 + 0x60) + 0x1f)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg0 + (arg0 + 0x60) + 0x1f)) + 0x1f))) < var_c));
        require(arg0 - (address(arg0)));
    }
    
    /// @custom:selector    0x205c2878
    /// @custom:signature   Unresolved_205c2878(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_205c2878(address arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(!address(0x433709009b8330fda32311df1c2afa402ed8d009).code.length);
        address var_d = address(arg0);
        (bool success, bytes memory ret0) = address(0x433709009b8330fda32311df1c2afa402ed8d009).Unresolved_205c2878(var_d); // call
        return ;
        require(((var_f + 0) > 0xffffffffffffffff) | ((var_f + 0) < var_f));
        require(0);
        return ;
    }
    
    /// @custom:selector    0x9c90b443
    /// @custom:signature   Unresolved_9c90b443(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9c90b443(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_c[var_a];
    }
    
    /// @custom:selector    0x5829c5f5
    /// @custom:signature   Unresolved_5829c5f5(uint256 arg0, uint48 arg1, uint48 arg2, uint256 arg3) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint48", "bytes6", "int48"]
    /// @param              arg2 ["uint48", "bytes6", "int48"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_5829c5f5(uint256 arg0, uint48 arg1, uint48 arg2, uint256 arg3) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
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
        require(arg0 - (address(arg0)));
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
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(!(address(arg0)), CustomError_1e4fbdf7());
        unresolved_8da5cb5b = (address(arg0)) | (uint96(unresolved_8da5cb5b));
        emit Event_8be0079c(address(unresolved_8da5cb5b), address(arg0));
        return ;
    }
    
    /// @custom:selector    0xd0e30db0
    /// @custom:signature   Unresolved_d0e30db0() public payable returns (uint256)
    function Unresolved_d0e30db0() public payable returns (uint256) {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(!address(0x433709009b8330fda32311df1c2afa402ed8d009).code.length);
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(0x433709009b8330fda32311df1c2afa402ed8d009).{ value: msg.value }Unresolved_b760faf9(var_b); // call
        return ;
        require(((var_c + 0) > 0xffffffffffffffff) | ((var_c + 0) < var_c));
        require(0);
        return ;
    }
}