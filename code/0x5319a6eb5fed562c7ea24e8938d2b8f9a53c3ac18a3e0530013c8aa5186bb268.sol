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
    uint256 public constant canUnpauseAfter = 1609361138;
    uint256 public constant governance = 1324930417620164662353694239342945859607930743890;
    
    uint256 public unresolved_18160ddd; // storage slot: 0x02
    string public unresolved_06fdde03; // storage slot: 0x03
    string public unresolved_95d89b41; // storage slot: 0x04
    uint8 store_g; // storage slot: 0x05
    bytes32 store_i; // storage slot: 0x08
    uint8 store_c; // storage slot: 0x08
    
    mapping(address => uint256) public unresolved_70a08231; // storage slot: 0x00
    mapping(address => mapping(address => uint256)) storage_map_b; // storage slot: 0x01
    mapping(address => bytes32) storage_map_h; // storage slot: 0x06
    mapping(address => bytes32) storage_map_a; // storage slot: 0x09
    
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_8c5be1e5();
    event Transfer(address, address, uint256);
    
    /// @custom:selector    0x5d4545a0
    /// @custom:signature   allowedTransferee(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function allowedTransferee(address arg0) public view returns (bool) {
        require(true);
        return storage_map_a[arg0].field_0;
    }
    
    /// @custom:selector    0xadb61832
    /// @custom:signature   blockTimestamp() public view returns (uint256)
    function blockTimestamp() public view returns (uint256) {
        return block.timestamp;
    }
    
    /// @custom:selector    0xf9e54234
    /// @custom:signature   bulkResolve(bytes32[] arg0) public payable returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function bulkResolve(bytes32[] arg0) public payable returns (bytes memory) {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg0 + 0x1f);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(!(var_a + (0x20 * msg.data[0x04 + arg0] + 0x20) < var_a | var_a + (0x20 * msg.data[0x04 + arg0] + 0x20) > 0xffffffffffffffff));
        require(msg.data.length >= 0x20 + (0x04 + arg0 + msg.data[0x04 + arg0] * 0x20));
        require(var_c <= 0xffffffffffffffff);
        uint256 var_e = msg.data[msg.data.length:msg.data.length + var_c * 0x20];
        if (0 >= var_c) {
            return abi.encodePacked(0x20, var_c);
        } else {
            if (0 < var_c) {
                if (address(0x8595bfb0d940dfedc98943fa8a907091203f25ee).code.length) {
                    (bool success, bytes memory ret0) = address(0x8595bfb0d940dfedc98943fa8a907091203f25ee).Unresolved_0178b8bf(var_e, var_i); // staticcall
                    if (success) {
                        uint256 var_a = var_a + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        if (var_a + ret0.length - var_a >= 0x20 && (var_c == address(var_c) && address(var_c).code.length)) {
                            (bool success, bytes memory ret0) = address(address(var_c)).Unresolved_3b3b57de(var_e); // staticcall
                        }
                    }
                }
                revert();
            }
        }
    }
    
    /// @custom:selector    0x79cc6790
    /// @custom:signature   burnFrom(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function burnFrom(address arg0, uint256 arg1) public payable {
        require(true);
        require(arg1 <= storage_map_b[arg0][msg.sender], "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
        require(arg0, "ERC20: approve from the zero address");
        require(msg.sender, "ERC20: approve to the zero address");
        storage_map_b[arg0][msg.sender] -= arg1;
        emit Event_8c5be1e5(arg0, msg.sender, storage_map_b[arg0][msg.sender] - arg1);
        require(arg0, "ERC20: burn from the zero address");
        require(store_c, "TORN: paused");
        require(storage_map_a[arg0].field_0, "TORN: paused");
        require(address(this) != 0, "TORN: invalid recipient");
        require(arg1 <= unresolved_70a08231[arg0], "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
        unresolved_70a08231[arg0] -= arg1;
        if (arg1 <= unresolved_18160ddd) {
            unresolved_18160ddd -= arg1;
            emit Transfer(arg0, 0, arg1);
        } else {
            if (0 >= var_o) {
                revert("\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
            } else {
                revert("SafeMath: subtraction overflow");
            }
        }
    }
    
    /// @custom:selector    0xadc879e9
    /// @custom:signature   chainID() public view returns (uint256)
    function chainID() public view returns (uint256) {
        return block.chainid;
    }
    
    /// @custom:selector    0x5c23bdf5
    /// @custom:signature   resolve(bytes32 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function resolve(bytes32 arg0) public payable {
        if (address(0x8595bfb0d940dfedc98943fa8a907091203f25ee).code.length) {
            (bool success, bytes memory ret0) = address(0x8595bfb0d940dfedc98943fa8a907091203f25ee).Unresolved_0178b8bf(arg0); // staticcall
            if (success) {
                uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                if (var_c + ret0.length - var_c >= 0x20 && (var_d == address(var_d) && address(var_d).code.length)) {
                    (bool success, bytes memory ret0) = address(address(var_d)).Unresolved_3b3b57de(arg0); // staticcall
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (bool) {
        require(true);
        require(msg.sender, "ERC20: approve from the zero address");
        require(arg0, "ERC20: approve to the zero address");
        storage_map_b[msg.sender][arg0] = arg1;
        emit Event_8c5be1e5(msg.sender, arg0, arg1);
        return true;
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x313ce567
    /// @custom:signature   Unresolved_313ce567() public view returns (bool)
    function Unresolved_313ce567() public view returns (bool) {
        return store_g;
    }
    
    /// @custom:selector    0x39509351
    /// @custom:signature   Unresolved_39509351(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_39509351(address arg0, uint256 arg1) public payable returns (bool) {
        require(true);
        require(arg1 + storage_map_b[msg.sender][arg0] >= storage_map_b[msg.sender][arg0], "SafeMath: addition overflow");
        require(msg.sender, "ERC20: approve from the zero address");
        require(arg0, "ERC20: approve to the zero address");
        storage_map_b[msg.sender][arg0] += arg1;
        emit Event_8c5be1e5(msg.sender, arg0, arg1 + storage_map_b[msg.sender][arg0]);
        return true;
    }
    
    /// @custom:selector    0x3c8d76d1
    /// @custom:signature   Unresolved_3c8d76d1(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3c8d76d1(uint256 arg0, address arg1) public payable {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg0 + 0x1f);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(!(var_a + (0x20 * msg.data[0x04 + arg0] + 0x20) < var_a | var_a + (0x20 * msg.data[0x04 + arg0] + 0x20) > 0xffffffffffffffff));
        require(msg.data.length >= 0x20 + (0x04 + arg0 + msg.data[0x04 + arg0] * 0x20));
        if (0 >= msg.data[0x04 + arg0]) {
            require(msg.sender == 0xe813ef48dce01716fbea528791d485a1a7122c52, "TORN: only governance can perform this action");
            if (0 < var_c && 0 < var_c) {
                storage_map_a[address(var_e)] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[address(var_e)];
            }
        } else {
            require(msg.data[0x20 + (0x04 + arg0)] == address(msg.data[0x20 + (0x04 + arg0)]));
        }
    }
    
    /// @custom:selector    0x42966c68
    /// @custom:signature   Unresolved_42966c68(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_42966c68(uint256 arg0) public payable {
        require(msg.sender, "ERC20: burn from the zero address");
        require(store_c, "TORN: paused");
        require(storage_map_a[msg.sender].field_0, "TORN: paused");
        require(address(this) != 0, "TORN: invalid recipient");
        require(arg0 <= unresolved_70a08231[msg.sender], "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
        unresolved_70a08231[msg.sender] -= arg0;
        if (arg0 <= unresolved_18160ddd) {
            unresolved_18160ddd -= arg0;
            emit Transfer(msg.sender, 0, arg0);
        } else {
            if (0 >= var_n) {
                revert("\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
            } else {
                revert("SafeMath: subtraction overflow");
            }
        }
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        return store_c;
    }
    
    /// @custom:selector    0x7ecebe00
    /// @custom:signature   Unresolved_7ecebe00(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7ecebe00(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_h[arg0];
    }
    
    /// @custom:selector    0x81893c7c
    /// @custom:signature   Unresolved_81893c7c(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_81893c7c(uint256 arg0) public payable {
        require(msg.sender == 0xe813ef48dce01716fbea528791d485a1a7122c52, "TORN: only governance can perform this action");
        require(block.timestamp > 0x5fece6f2, "TORN: cannot change transferability yet");
        if (!arg0) {
            require(!store_c, "Pausable: paused");
            store_i = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_i;
            emit Event_62e78cea(msg.sender);
        } else {
            require(store_c, "Pausable: not paused");
            store_i = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_i;
            emit Event_5db9ee0a(msg.sender);
        }
    }
    
    /// @custom:selector    0x885ad0cf
    /// @custom:signature   Unresolved_885ad0cf(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_885ad0cf(uint256 arg0, address arg1) public payable {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg0 + 0x1f);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(!(var_a + (0x20 * msg.data[0x04 + arg0] + 0x20) < var_a | var_a + (0x20 * msg.data[0x04 + arg0] + 0x20) > 0xffffffffffffffff));
        require(msg.data.length >= 0x20 + (0x04 + arg0 + msg.data[0x04 + arg0] * 0x20));
        if (0 >= msg.data[0x04 + arg0]) {
            require(msg.sender == 0xe813ef48dce01716fbea528791d485a1a7122c52, "TORN: only governance can perform this action");
            if (0 < var_c && 0 < var_c) {
                storage_map_a[address(var_e)] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[address(var_e)];
            }
        } else {
            require(msg.data[0x20 + (0x04 + arg0)] == address(msg.data[0x20 + (0x04 + arg0)]));
        }
    }
    
    /// @custom:selector    0xa457c2d7
    /// @custom:signature   Unresolved_a457c2d7(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a457c2d7(address arg0, uint256 arg1) public payable returns (bool) {
        require(true);
        require(arg1 <= storage_map_b[msg.sender][arg0], "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
        require(msg.sender, "ERC20: approve from the zero address");
        require(arg0, "ERC20: approve to the zero address");
        storage_map_b[msg.sender][arg0] -= arg1;
        emit Event_8c5be1e5(msg.sender, arg0, storage_map_b[msg.sender][arg0] - arg1);
        return true;
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (bool) {
        require(true);
        require(msg.sender, "ERC20: transfer from the zero address");
        require(arg0, "ERC20: transfer to the zero address");
        require(store_c, "TORN: paused");
        require(storage_map_a[msg.sender].field_0, "TORN: paused");
        require(address(this) != arg0, "TORN: invalid recipient");
        require(arg1 <= unresolved_70a08231[msg.sender], "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
        unresolved_70a08231[msg.sender] -= arg1;
        require(arg1 + unresolved_70a08231[arg0] >= unresolved_70a08231[arg0], "SafeMath: addition overflow");
        unresolved_70a08231[arg0] += arg1;
        emit Transfer(msg.sender, arg0, arg1);
        return true;
    }
    
    /// @custom:selector    0xcea9d26f
    /// @custom:signature   Unresolved_cea9d26f(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_cea9d26f(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xd505accf
    /// @custom:signature   Unresolved_d505accf(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d505accf(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xdd62ed3e
    /// @custom:signature   Unresolved_dd62ed3e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dd62ed3e(address arg0) public pure {
        require(true);
    }
}