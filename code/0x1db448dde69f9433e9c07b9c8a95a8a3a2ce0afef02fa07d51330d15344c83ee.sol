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
    uint256 public constant unresolved_313ce567 = 18;
    
    bytes32 store_c; // storage slot: 0x02
    string public unresolved_06fdde03; // storage slot: 0x03
    string public unresolved_95d89b41; // storage slot: 0x04
    address public unresolved_8da5cb5b; // storage slot: 0x05
    bytes32 store_f; // storage slot: 0x05
    bytes32 store_g; // storage slot: 0x06
    bytes32 store_i; // storage slot: 0x07
    bytes32 store_j; // storage slot: 0x08
    uint8 store_h; // storage slot: 0x09
    bytes32 store_l; // storage slot: 0x0a
    bytes32 store_m; // storage slot: 0x0b
    uint8 store_k; // storage slot: 0x0c
    
    mapping(address => uint256) public unresolved_70a08231; // storage slot: 0x00
    mapping(address => mapping(address => uint256)) storage_map_b; // storage slot: 0x01
    
    event Event_8be0079c();
    event Event_8c5be1e5();
    event Transfer(address, address, uint256);
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public returns (bool) {
        require(true);
        require(msg.sender, "ERC20: approve from the zero address");
        require(arg0, "ERC20: approve to the zero address");
        storage_map_b[msg.sender][arg0] = arg1;
        emit Event_8c5be1e5(msg.sender, arg0, arg1);
        return true;
    }
    
    /// @custom:selector    0x18160ddd
    /// @custom:signature   Unresolved_18160ddd() public view returns (uint256)
    function Unresolved_18160ddd() public view returns (uint256) {
        return store_c;
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x39509351
    /// @custom:signature   Unresolved_39509351(address arg0, uint256 arg1) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_39509351(address arg0, uint256 arg1) public returns (bool) {
        require(true);
        if (storage_map_b[msg.sender][arg0] <= arg1 + storage_map_b[msg.sender][arg0]) {
            require(msg.sender, "ERC20: approve from the zero address");
            require(arg0, "ERC20: approve to the zero address");
            storage_map_b[msg.sender][arg0] += arg1;
            emit Event_8c5be1e5(msg.sender, arg0, arg1 + storage_map_b[msg.sender][arg0]);
            return true;
        }
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        store_f = store_f & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x7556a6ea
    /// @custom:signature   Unresolved_7556a6ea() public
    function Unresolved_7556a6ea() public {
        require(memory[0x20]);
        address var_g = ecrecover(store_g, store_k, store_l, store_m);
        require(memory[0x20]);
        require(address(var_g) == msg.sender, "");
        if (!address(this).balance) {
            payable(address(msg.sender)).transfer(address(this).balance);
            require(success, "");
        } else {
            payable(address(msg.sender)).transfer(address(this).balance);
        }
    }
    
    /// @custom:selector    0xa457c2d7
    /// @custom:signature   Unresolved_a457c2d7(address arg0, uint256 arg1) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a457c2d7(address arg0, uint256 arg1) public returns (bool) {
        require(true);
        require(storage_map_b[msg.sender][arg0] >= arg1, "ERC20: decreased allowance below zero");
        require(msg.sender, "ERC20: approve from the zero address");
        require(arg0, "ERC20: approve to the zero address");
        storage_map_b[msg.sender][arg0] -= arg1;
        emit Event_8c5be1e5(msg.sender, arg0, storage_map_b[msg.sender][arg0] - arg1);
        return true;
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   Unresolved_a9059cbb(address arg0, uint256 arg1) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a9059cbb(address arg0, uint256 arg1) public returns (bool) {
        require(true);
        require(unresolved_70a08231[msg.sender] >= arg1, "ERC20: transfer amount exceeds balance");
        unresolved_70a08231[msg.sender] -= arg1;
        unresolved_70a08231[arg0] += arg1;
        emit Transfer(msg.sender, arg0, arg1);
        return true;
    }
    
    /// @custom:selector    0xd11633dc
    /// @custom:signature   Unresolved_d11633dc(uint256 arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_d11633dc(uint256 arg0, uint256 arg1, uint256 arg2) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg0 + 0x1f);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) > 0xffffffffffffffff)) {
            if (0x04 + arg0 + 0x20 >= 0x04 + arg0 + (msg.data[0x04 + arg0] << 0x05) + 0x20) {
                require(memory[0x20]);
                uint256 var_a = var_a + 0x20;
                address var_h = ecrecover(store_g, store_k, store_l, store_m);
                require(memory[0x20]);
                require(address(var_h) == msg.sender, "");
                if (0 < var_j && (0 < var_j && (0 < var_j && 0 < var_j))) {
                    payable(address(address(var_l))).transfer(var_m);
                }
            } else {
                require(msg.data[0x04 + arg0 + 0x20] <= 0xffffffffffffffff);
                require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 + (msg.data.length - (0x04 + arg0 + msg.data[0x04 + arg0 + 0x20])) >= 0x60);
                if (!(var_a + 0x60 < var_a | var_a + 0x60 > 0xffffffffffffffff)) {
                    require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x20] + 0x20] == address(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x20] + 0x20]));
                    require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x20] + 0x40] <= 0xffffffffffffffff);
                }
            }
        }
    }
    
    /// @custom:selector    0xdd62ed3e
    /// @custom:signature   Unresolved_dd62ed3e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dd62ed3e(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        require(arg0, "Ownable: new owner is the zero address");
        store_f = arg0 | store_f & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
    }
}