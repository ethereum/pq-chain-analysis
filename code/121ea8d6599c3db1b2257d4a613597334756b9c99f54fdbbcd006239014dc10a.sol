// heimdall 0.9.2 (decompile), runtime code of 0x152acac9406aa29c30c50cc95e68fb0e1f764cd2, read at block 26,660,000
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
    uint256 public constant unresolved_23d9ac9b = 1381477714244746301987742293631171207975773825367;
    uint256 public constant unresolved_b0d691fe = 547733466371960611141041528242004465362790066057;
    
    mapping(bytes32 => bytes32) storage_map_c;
    address public unresolved_8da5cb5b;
    mapping(bytes32 => bytes32) storage_map_b;
    
    event Event_8be0079c();
    
    /// @custom:selector    0xc399ec88
    /// @custom:signature   Unresolved_c399ec88() public payable returns (uint256)
    function Unresolved_c399ec88() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).Unresolved_70a08231(var_b); // staticcall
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
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint32(arg0)));
        require(msg.sender - (address(unresolved_8da5cb5b)), "Ownable: caller is not the owner");
        require(!address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).code.length);
        uint32 var_b = uint32(arg0);
        (bool success, bytes memory ret0) = address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).{ value: msg.value }Unresolved_0396cb60(var_b); // call
        return ;
        require(var_e > 0xffffffffffffffff);
        return ;
    }
    
    /// @custom:selector    0x94d4ad60
    /// @custom:signature   Unresolved_94d4ad60(uint256 arg0, uint48 arg1, uint48 arg2) public pure returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint48", "bytes6", "int48"]
    /// @param              arg2 ["uint48", "bytes6", "int48"]
    function Unresolved_94d4ad60(uint256 arg0, uint48 arg1, uint48 arg2) public pure returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(0x54 > (arg0));
        require(((arg0 + 0x20) + 0x14) - (uint48((arg0 + 0x20) + 0x14)));
        require(((arg0 + 0x20) + 0x34) - (uint48((arg0 + 0x20) + 0x34)));
        return abi.encodePacked(uint48((arg0 + 0x20) + 0x14), uint48((arg0 + 0x20) + 0x34));
    }
    
    /// @custom:selector    0x9c90b443
    /// @custom:signature   Unresolved_9c90b443(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9c90b443(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(address(arg0) - arg0);
        address var_a = address(arg0);
        return storage_map_b[var_a];
    }
    
    /// @custom:selector    0x205c2878
    /// @custom:signature   Unresolved_205c2878(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_205c2878(address arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(address(arg0) - arg0);
        require(msg.sender - (address(unresolved_8da5cb5b)), "Ownable: caller is not the owner");
        require(!address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).code.length);
        address var_b = address(arg0);
        (bool success, bytes memory ret0) = address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).{ value: 0 ether }Unresolved_205c2878(var_b); // call
        return ;
        require(var_e > 0xffffffffffffffff);
        return ;
    }
    
    /// @custom:selector    0xf465c77e
    /// @custom:signature   Unresolved_f465c77e(uint256 arg0, uint48 arg1, uint48 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint48", "bytes6", "int48"]
    /// @param              arg2 ["uint48", "bytes6", "int48"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_f465c77e(uint256 arg0, uint48 arg1, uint48 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(msg.sender - 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789);
        require(arg0 + (arg0 + 0x0120) > 0xffffffffffffffff);
        require(0x54 > (arg0 + (arg0 + 0x0120)));
        require(((0x20 + (arg0 + (arg0 + 0x0120))) + 0x14) - (uint48((0x20 + (arg0 + (arg0 + 0x0120))) + 0x14)));
        require(((0x20 + (arg0 + (arg0 + 0x0120))) + 0x34) - (uint48((0x20 + (arg0 + (arg0 + 0x0120))) + 0x34)));
        require(!(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffac + (arg0 + (arg0 + 0x0120))) == 0x40);
        require(!(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffac + (arg0 + (arg0 + 0x0120))) == 0x40);
        require(address(arg0) - (arg0));
        require(arg0 + (arg0 + 0x40) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x60) > 0xffffffffffffffff);
        var_a = msg.data[36:36];
        require(((var_l + 0x0140) > 0xffffffffffffffff) | ((var_l + 0x0140) < var_l));
        uint256 var_l = var_l + 0x0140;
        uint256 var_m = address(arg0);
        require(((var_l + (uint248((((var_l.length + 0x1f) + ((var_l + 0x20) + 0xc0) + 0x20) - var_l) + 0x1f))) > 0xffffffffffffffff) | ((var_l + (uint248((((var_l.length + 0x1f) + ((var_l + 0x20) + 0xc0) + 0x20) - var_l) + 0x1f))) < var_l));
        var_m = address(arg0);
        var_o = 0x01;
        require(storage_map_c[var_m] == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        var_m = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_c[var_m] = var_o + storage_map_c[var_m];
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffac + (arg0 + (arg0 + 0x0120))) > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xbb9fe6bf
    /// @custom:signature   Unresolved_bb9fe6bf() public payable returns (uint256)
    function Unresolved_bb9fe6bf() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(msg.sender - (address(unresolved_8da5cb5b)), "Ownable: caller is not the owner");
        var_b = 0x20;
        require(!address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).code.length);
        (bool success, bytes memory ret0) = address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).{ value: 0 ether }Unresolved_bb9fe6bf(var_b); // call
        return ;
        if (var_e > 0xffffffffffffffff) {
            return ;
        }
    }
    
    /// @custom:selector    0xa9a23409
    /// @custom:signature   Unresolved_a9a23409(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a9a23409(uint256 arg0, uint256 arg1) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(!arg0 < 0x03);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(msg.sender - 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789, "must override");
    }
    
    /// @custom:selector    0xc23a5cea
    /// @custom:signature   Unresolved_c23a5cea(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c23a5cea(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(address(arg0) - arg0);
        require(msg.sender - (address(unresolved_8da5cb5b)), "Ownable: caller is not the owner");
        require(!address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).code.length);
        address var_b = address(arg0);
        (bool success, bytes memory ret0) = address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).{ value: 0 ether }Unresolved_c23a5cea(var_b); // call
        return ;
        require(var_e > 0xffffffffffffffff);
        return ;
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable returns (uint256)
    function Unresolved_715018a6() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(msg.sender - (address(unresolved_8da5cb5b)), "Ownable: caller is not the owner");
        unresolved_8da5cb5b = uint96(unresolved_8da5cb5b);
        emit Event_8be0079c(address(unresolved_8da5cb5b), 0);
        return ;
    }
    
    /// @custom:selector    0x94e1fc19
    /// @custom:signature   Unresolved_94e1fc19(uint256 arg0, uint48 arg1, uint48 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint48", "bytes6", "int48"]
    /// @param              arg2 ["uint48", "bytes6", "int48"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_94e1fc19(uint256 arg0, uint48 arg1, uint48 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 - (uint48(arg1)));
        require(arg2 - (uint48(arg2)));
        require(address(arg0) - (arg0));
        require(arg0 + (arg0 + 0x40) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x60) > 0xffffffffffffffff);
        var_a = msg.data[36:36];
        require(((var_l + 0x0140) > 0xffffffffffffffff) | ((var_l + 0x0140) < var_l));
        uint256 var_l = var_l + 0x0140;
        uint256 var_m = address(arg0);
        require(((var_l + (uint248((((var_l.length + 0x1f) + ((var_l + 0x20) + 0xc0) + 0x20) - var_l) + 0x1f))) > 0xffffffffffffffff) | ((var_l + (uint248((((var_l.length + 0x1f) + ((var_l + 0x20) + 0xc0) + 0x20) - var_l) + 0x1f))) < var_l));
        return keccak256(var_y);
    }
    
    /// @custom:selector    0xd0e30db0
    /// @custom:signature   Unresolved_d0e30db0() public payable returns (uint256)
    function Unresolved_d0e30db0() public payable returns (uint256) {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(!address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).code.length);
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).{ value: msg.value }Unresolved_b760faf9(var_b); // call
        return ;
        if (var_c > 0xffffffffffffffff) {
            return ;
        }
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(address(arg0) - arg0);
        require(msg.sender - (address(unresolved_8da5cb5b)), "Ownable: caller is not the owner");
        require(!(address(arg0)), "Ownable: new owner is the zero address");
        unresolved_8da5cb5b = (address(arg0)) | (uint96(unresolved_8da5cb5b));
        emit Event_8be0079c(address(unresolved_8da5cb5b), address(arg0));
        return ;
    }
}