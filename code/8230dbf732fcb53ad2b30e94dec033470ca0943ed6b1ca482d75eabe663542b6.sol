// heimdall 0.9.2 (decompile), runtime code of 0x9d6776c134472939c8a6f37f37d2238a674cde12, read at block 26,660,000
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
    uint256 public constant unresolved_23d9ac9b = 1065373362305937171047165012147980742317074751611;
    uint256 public constant unresolved_b0d691fe = 547733466371960611141041528242004465362790066057;
    bytes public constant unresolved_d0e30db0 = 08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000d757365206465706f736974546f00000000000000000000000000000000000000;
    
    mapping(bytes32 => bytes32) storage_map_d;
    address public unresolved_8da5cb5b;
    bytes32 store_c;
    mapping(bytes32 => bytes32) storage_map_b;
    
    event Event_f3994e32();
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
    
    /// @custom:selector    0xa86d42cd
    /// @custom:signature   Unresolved_a86d42cd(uint256 arg0, uint48 arg1, uint48 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint48", "bytes6", "int48"]
    /// @param              arg2 ["uint48", "bytes6", "int48"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_a86d42cd(uint256 arg0, uint48 arg1, uint48 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 - (uint48(arg1)));
        require(arg2 - (uint48(arg2)));
        require(arg0 + (arg0 + 0x40) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x60) > 0xffffffffffffffff);
        var_a = msg.data[36:36];
        require(((var_j + 0x0100) > 0xffffffffffffffff) | ((var_j + 0x0100) < var_j));
    }
    
    /// @custom:selector    0x0674ad93
    /// @custom:signature   Unresolved_0674ad93(uint256 arg0, address arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_0674ad93(uint256 arg0, address arg1) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(address(arg1) - arg1);
        var_a = address(arg1);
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
    /// @custom:signature   Unresolved_f465c77e(uint256 arg0, uint256 arg1, uint48 arg2, uint48 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint48", "bytes6", "int48"]
    /// @param              arg3 ["uint48", "bytes6", "int48"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_f465c77e(uint256 arg0, uint256 arg1, uint48 arg2, uint48 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(msg.sender - 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789);
        require(arg0 + (arg0 + 0x0120) > 0xffffffffffffffff);
        require(0x34 > (arg0 + (arg0 + 0x0120)));
        require(0x74 > (arg0 + (arg0 + 0x0120)));
        require(((0x20 + (arg0 + (arg0 + 0x0120))) + 0x34) - (uint48((0x20 + (arg0 + (arg0 + 0x0120))) + 0x34)));
        require(((0x20 + (arg0 + (arg0 + 0x0120))) + 0x54) - (uint48((0x20 + (arg0 + (arg0 + 0x0120))) + 0x54)));
        require(0x74 > (arg0 + (arg0 + 0x0120)));
        require(arg0 + (arg0 + 0x0120) > (arg0 + (arg0 + 0x0120)));
        require(!(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff8c + (arg0 + (arg0 + 0x0120))) == 0x41);
        require(arg0 + (arg0 + 0x40) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x60) > 0xffffffffffffffff);
        var_a = msg.data[36:36];
        require(((var_j + 0x0100) > 0xffffffffffffffff) | ((var_j + 0x0100) < var_j));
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
    
    /// @custom:selector    0x77826ba6
    /// @custom:signature   Unresolved_77826ba6(uint256 arg0, address arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_77826ba6(uint256 arg0, address arg1) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(address(arg1) - arg1);
        var_a = address(arg1);
        return storage_map_b[var_a];
    }
    
    /// @custom:selector    0xa6fb97d1
    /// @custom:signature   Unresolved_a6fb97d1(uint256 arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_a6fb97d1(uint256 arg0, address arg1, uint256 arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(address(arg1) - arg1);
        require(store_c == 0x02, "ReentrancyGuard: reentrant call");
        store_c = 0x02;
        require(!(address(arg1)), "Insufficient balance");
        uint256 var_e = arg0;
        require(!(!storage_map_d[var_e] < arg2), "Insufficient balance");
        var_e = msg.sender;
        require(!(!storage_map_d[var_e] < arg2), "Insufficient user balance");
        var_e = address(msg.sender);
        require((storage_map_d[var_e] - arg2) > storage_map_d[var_e], "invalid address");
    }
    
    /// @custom:selector    0xa9a23409
    /// @custom:signature   Unresolved_a9a23409(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_a9a23409(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(!arg0 < 0x03);
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1 > 0xffffffffffffffff);
        require(((arg1 + (arg1)) + 0x24) > msg.data.length, "Paymaster: Insufficient balance");
        require(msg.sender - 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789, "Paymaster: Insufficient balance");
        require((arg1 + 0x24) + (arg1) - (arg1 + 0x24) < 0x20, "Paymaster: Insufficient balance");
        require(!(!arg2 | (0x05 == ((arg2 * 0x05) / arg2))), "Paymaster: Insufficient balance");
        require(arg2 > (arg2 + ((arg2 * 0x05) / 0x64)), "Paymaster: Insufficient balance");
        uint256 var_a = msg.data[arg1 + 0x24];
        require(storage_map_b[var_a] < (arg2 + ((arg2 * 0x05) / 0x64)), "Paymaster: Insufficient balance");
        var_a = msg.data[arg1 + 0x24];
        require(storage_map_b[var_a] - (arg2 + ((arg2 * 0x05) / 0x64)) > storage_map_b[var_a]);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_b[var_a] = storage_map_b[var_a] - (arg2 + ((arg2 * 0x05) / 0x64));
        emit Event_f3994e32(msg.data[arg1 + 0x24], arg2 + ((arg2 * 0x05) / 0x64));
    }
    
    /// @custom:selector    0x8e739461
    /// @custom:signature   Unresolved_8e739461(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8e739461(uint256 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return storage_map_b[var_a];
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public view
    function Unresolved_715018a6() public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - (address(unresolved_8da5cb5b)), "Ownable: caller is not the owner");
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
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(address(arg0) - arg0);
        require(msg.sender - (address(unresolved_8da5cb5b)), "Ownable: caller is not the owner");
        require(!(address(arg0)), "Paymaster: owner cannot be the verifyingSigner");
        require(0xba9cfe6a44979adddbf9f4342c65c4da9c5b207b == (address(arg0)), "Paymaster: owner cannot be the verifyingSigner");
        unresolved_8da5cb5b = (address(arg0)) | (uint96(unresolved_8da5cb5b));
        emit Event_8be0079c(address(unresolved_8da5cb5b), address(arg0));
    }
}