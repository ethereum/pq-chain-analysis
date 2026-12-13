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
    uint256 public constant DELEGATION_TYPEHASH = 103359069561928152843793640083012950350530901667116492021891118459870908603103;
    uint256 public constant DOMAIN_TYPEHASH = 63630494520926674092677056046569304749177344945028501797992170511073678501990;
    
    bytes32 store_d; // storage slot: 0x02
    string public unresolved_06fdde03; // storage slot: 0x03
    string public unresolved_95d89b41; // storage slot: 0x04
    uint8 store_h; // storage slot: 0x05
    bytes32 store_a; // storage slot: 0x06
    address public unresolved_8da5cb5b; // storage slot: 0x07
    bytes32 store_k; // storage slot: 0x07
    
    mapping(address => uint256) public unresolved_70a08231; // storage slot: 0x00
    mapping(address => mapping(address => uint256)) public unresolved_dd62ed3e; // storage slot: 0x01
    mapping(address => bytes32) storage_map_i; // storage slot: 0x08
    mapping(address => mapping(uint32 => bytes32)) storage_map_b; // storage slot: 0x09
    mapping(bytes32 => address) storage_map_j; // storage slot: 0x0a
    mapping(address => uint256) public unresolved_7ecebe00; // storage slot: 0x0b
    
    event DelegateChanged(address, address, address);
    event DelegateVotesChanged(address, uint256, uint256);
    event Event_8be0079c();
    event Event_8c5be1e5();
    event Transfer(address, address, uint256);
    
    /// @custom:selector    0x355274ea
    /// @custom:signature   cap() public view returns (uint256)
    function cap() public view returns (uint256) {
        return store_a;
    }
    
    /// @custom:selector    0xf1127ed8
    /// @custom:signature   checkpoints(address arg0, uint32 arg1) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    function checkpoints(address arg0, uint32 arg1) public view returns (bytes memory) {
        return abi.encodePacked(storage_map_b[arg0][arg1].field_0.field_0, storage_map_b[arg0][arg1].field_1);
    }
    
    /// @custom:selector    0x40c10f19
    /// @custom:signature   mint(address arg0, uint256 arg1) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function mint(address arg0, uint256 arg1) public view {
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        require(arg0 != 0, "ERC20: mint to the zero address");
        if (store_d + arg1 >= store_d) {
            revert("ERC20Capped: cap exceeded");
        } else {
            revert("SafeMath: addition overflow");
        }
        revert("SafeMath: addition overflow");
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (bool) {
        require(msg.sender != 0, "ERC20: approve from the zero address");
        require(arg0 != 0, "ERC20: approve to the zero address");
        unresolved_dd62ed3e[msg.sender][arg0] = arg1;
        emit Event_8c5be1e5(msg.sender, arg0, arg1);
        return true;
    }
    
    /// @custom:selector    0x18160ddd
    /// @custom:signature   Unresolved_18160ddd() public view returns (uint256)
    function Unresolved_18160ddd() public view returns (uint256) {
        return store_d;
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_23b872dd(address arg0, address arg1, uint256 arg2) public payable {
        require(arg0 != 0, "ERC20: transfer from the zero address");
        require(arg1 != 0, "ERC20: transfer to the zero address");
        if (arg0 != 0) {
            uint256 var_a = 0x60 + var_a;
            require(arg2 <= unresolved_70a08231[arg0], "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
            unresolved_70a08231[arg0] -= arg2;
            revert("SafeMath: addition overflow");
        } else {
            if (store_d + arg2 >= store_d) {
                revert("ERC20Capped: cap exceeded");
            } else {
                revert("SafeMath: addition overflow");
            }
        }
    }
    
    /// @custom:selector    0x313ce567
    /// @custom:signature   Unresolved_313ce567() public view returns (bool)
    function Unresolved_313ce567() public view returns (bool) {
        return store_h;
    }
    
    /// @custom:selector    0x39509351
    /// @custom:signature   Unresolved_39509351(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_39509351(address arg0, uint256 arg1) public payable returns (bool) {
        require(unresolved_dd62ed3e[msg.sender][arg0] + arg1 >= unresolved_dd62ed3e[msg.sender][arg0], "SafeMath: addition overflow");
        require(msg.sender != 0, "ERC20: approve from the zero address");
        require(arg0 != 0, "ERC20: approve to the zero address");
        unresolved_dd62ed3e[msg.sender][arg0] += arg1;
        emit Event_8c5be1e5(msg.sender, arg0, unresolved_dd62ed3e[msg.sender][arg0] + arg1);
        return true;
    }
    
    /// @custom:selector    0x587cde1e
    /// @custom:signature   Unresolved_587cde1e(address arg0) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_587cde1e(address arg0) public view returns (address) {
        return storage_map_i[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0x5c19a95c
    /// @custom:signature   Unresolved_5c19a95c(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_5c19a95c(address arg0) public payable {
        storage_map_i[msg.sender] = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_i[msg.sender];
        emit DelegateChanged(msg.sender, storage_map_i[msg.sender].field_0.field_0, arg0);
        if (storage_map_i[msg.sender] > 0) {
            require(storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)] <= storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_1, "SafeMath: subtraction overflow");
            require(block.number < 0x0100000000, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
            storage_map_b[storage_map_b[storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_1 -= storage_map_b[storage_map_b[storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)];
            emit DelegateVotesChanged(storage_map_b[storage_map_b[storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0, storage_map_b[storage_map_b[storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_1, storage_map_b[storage_map_b[storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_1 - storage_map_b[storage_map_b[storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[msg.sender].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)]);
            if (arg0 != 0) {
                require(storage_map_b[arg0][uint32(storage_map_b[arg0].field_0 - 0x01)].field_1 + storage_map_b[arg0][uint32(storage_map_b[arg0].field_0 - 0x01)] >= storage_map_b[arg0][uint32(storage_map_b[arg0].field_0 - 0x01)].field_1, "SafeMath: addition overflow");
                uint256 var_c = 0x60 + var_c;
            }
        }
    }
    
    /// @custom:selector    0x6fcfff45
    /// @custom:signature   Unresolved_6fcfff45(address arg0) public view returns (uint32)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6fcfff45(address arg0) public view returns (uint32) {
        return storage_map_j[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable
    function Unresolved_715018a6() public payable {
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
        store_k = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_k;
    }
    
    /// @custom:selector    0x782d6fe1
    /// @custom:signature   Unresolved_782d6fe1(address arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_782d6fe1(address arg0, uint256 arg1) public view returns (uint256) {
        require(arg1 < block.number, "SUSHI::getPriorVotes: not yet determined");
        if (storage_map_j[arg0].field_0.field_0 != 0) {
            if (storage_map_b[arg0][uint32(storage_map_b[arg0].field_0 - 0x01)].field_0.field_0 > arg1) {
                if (storage_map_b[arg0][0].field_0.field_0 <= arg1) {
                    if (uint32(storage_map_b[arg0][0].field_0 - 0x01) <= 0) {
                        return storage_map_b[arg0][0].field_1;
                    } else {
                        uint256 var_d = 0x40 + var_d;
                        if (uint32(var_h) == arg1) {
                            return var_j;
                        }
                    }
                } else {
                    return 0;
                }
            } else {
                uint32 var_a = uint32(storage_map_b[arg0].field_0 - 0x01);
                var_c = storage_map_b[arg0][var_a].field_1;
                return var_c;
            }
        } else {
            return 0;
        }
    }
    
    /// @custom:selector    0xa457c2d7
    /// @custom:signature   Unresolved_a457c2d7(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a457c2d7(address arg0, uint256 arg1) public payable returns (bool) {
        uint256 var_a = 0x60 + var_a;
        require(arg1 <= unresolved_dd62ed3e[msg.sender][arg0], "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
        require(msg.sender != 0, "ERC20: approve from the zero address");
        require(arg0 != 0, "ERC20: approve to the zero address");
        unresolved_dd62ed3e[msg.sender][arg0] -= arg1;
        emit Event_8c5be1e5(msg.sender, arg0, unresolved_dd62ed3e[msg.sender][arg0] - arg1);
        return true;
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (bool) {
        require(msg.sender != 0, "ERC20: transfer from the zero address");
        require(arg0 != 0, "ERC20: transfer to the zero address");
        if (msg.sender != 0) {
            uint256 var_a = 0x60 + var_a;
            require(arg1 <= unresolved_70a08231[msg.sender], "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
            unresolved_70a08231[msg.sender] -= arg1;
            require(unresolved_70a08231[arg0] + arg1 >= unresolved_70a08231[arg0], "SafeMath: addition overflow");
            unresolved_70a08231[arg0] += arg1;
            emit Transfer(msg.sender, arg0, arg1);
            return true;
        } else {
            if (store_d + arg1 >= store_d) {
                revert("ERC20Capped: cap exceeded");
            } else {
                revert("SafeMath: addition overflow");
            }
        }
    }
    
    /// @custom:selector    0xb4b5ea57
    /// @custom:signature   Unresolved_b4b5ea57(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b4b5ea57(address arg0) public view returns (uint256) {
        if (storage_map_j[arg0].field_0.field_0 > 0) {
            return storage_map_b[arg0][uint32(storage_map_b[arg0].field_0 - 0x01)].field_1;
        } else {
            return 0;
        }
    }
    
    /// @custom:selector    0xc3cda520
    /// @custom:signature   Unresolved_c3cda520(address arg0, uint256 arg1, uint256 arg2, bool arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_c3cda520(address arg0, uint256 arg1, uint256 arg2, bool arg3, uint256 arg4, uint256 arg5) public payable {
        uint256 var_a = var_a + (0x20 + (0x1f + (0x0100 * !(0x01 & unresolved_06fdde03) - 0x01 & unresolved_06fdde03) / 0x02) / 0x20 * 0x20);
        uint256 var_a = 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a))));
        uint256 var_a = 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a))));
        uint256 var_a = 0x20 + var_a;
        address var_x = ecrecover(keccak256(memory[0x20 + var_a:0x20 + var_a + var_g]), uint8(arg3), arg4, arg5);
        require(memory[0x20]);
        require(address(var_x) != 0, "SUSHI::delegateBySig: invalid signature");
        unresolved_7ecebe00[address(var_x)] += 0x01;
        require(arg1 == unresolved_7ecebe00[address(var_x)], "SUSHI::delegateBySig: invalid nonce");
        require(block.timestamp <= arg2, "SUSHI::delegateBySig: signature expired");
        storage_map_i[address(var_x)] = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_i[address(var_x)];
        emit DelegateChanged(address(var_x), storage_map_i[address(var_x)].field_0.field_0, arg0);
        if (storage_map_i[address(var_x)] > 0) {
            require(storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)] <= storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_1, "SafeMath: subtraction overflow");
            require(block.number < 0x0100000000, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
            storage_map_b[storage_map_b[storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_1 -= storage_map_b[storage_map_b[storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)];
            emit DelegateVotesChanged(storage_map_b[storage_map_b[storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0, storage_map_b[storage_map_b[storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_1, storage_map_b[storage_map_b[storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_1 - storage_map_b[storage_map_b[storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0][uint32(storage_map_b[storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0][uint32(storage_map_b[storage_map_j[storage_map_i[address(var_x)].field_0.field_0.field_0].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)].field_0.field_0.field_0].field_0 - 0x01)]);
            if (arg0 != 0) {
                require(storage_map_b[arg0][uint32(storage_map_b[arg0].field_0 - 0x01)].field_1 + storage_map_b[arg0][uint32(storage_map_b[arg0].field_0 - 0x01)] >= storage_map_b[arg0][uint32(storage_map_b[arg0].field_0 - 0x01)].field_1, "SafeMath: addition overflow");
                uint256 var_a = 0x60 + var_a;
            }
        }
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        require(arg0 != 0, "Ownable: new owner is the zero address");
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
        store_k = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_k;
    }
}