// heimdall 0.9.2 (decompile), runtime code of 0x99d06328d55b177e58398efe420590eebb978f19, read at block 26,660,000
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
    uint256 public constant owner = 287298493629098834299531154672773755206463587960;
    uint256 public constant signer = 505541230440630700354093023838325262985199651240;
    uint256 public constant fopwCDKKK = 9457922232135339411832393790091408901673660156438418880699570962816003914502;
    
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_b;
    
    event TokenDeposited(address, address, uint256);
    event Registered(address, uint256);
    event EthDeposited(address, uint256);
    
    /// @custom:selector    0x3ccfd60b
    /// @custom:signature   withdraw() public
    function withdraw() public {
        require(0x3252e8f6a6e2b1f876d38600e3c604b27e1f0678 == msg.sender);
        (bool success, bytes memory ret0) = address(0x3252e8f6a6e2b1f876d38600e3c604b27e1f0678).transfer(address(this).balance);
        require(ret0.length == 0);
    }
    
    /// @custom:selector    0x9e281a98
    /// @custom:signature   withdrawToken(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function withdrawToken(address arg0, uint256 arg1) public {
        require(arg0 == (address(arg0)));
        require(0x3252e8f6a6e2b1f876d38600e3c604b27e1f0678 == msg.sender);
        var_b = 0x3252e8f6a6e2b1f876d38600e3c604b27e1f0678;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(var_b); // call
        uint256 var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!((var_d + ret0.length) - var_d) < 0x20);
        require(var_d.length == var_d.length);
        require(var_d.length);
    }
    
    /// @custom:selector    0xa878aee6
    /// @custom:signature   withdrawAllTokens(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function withdrawAllTokens(address arg0) public {
        require(arg0 == (address(arg0)));
        require(0x3252e8f6a6e2b1f876d38600e3c604b27e1f0678 == msg.sender);
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        var_e = 0x3252e8f6a6e2b1f876d38600e3c604b27e1f0678;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(var_e); // call
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(var_c.length == var_c.length);
        require(var_c.length);
    }
    
    /// @custom:selector    0xaa0b7db7
    /// @custom:signature   Unresolved_aa0b7db7(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_aa0b7db7(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(!arg2 > 0xffffffffffffffff);
        require(!(arg2) > 0xffffffffffffffff);
        uint256 var_g = 0xc0 + var_g;
        require(block.coinbase);
        require(block.basefee);
        require(tx.gasprice);
        require(blockhash(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + block.number), "too early");
        require(block.number > arg0, "too early");
        require(!(block.number > arg1), "wait 1 block");
        address var_l = address(msg.sender);
        require(0 - storage_map_a[var_l], "wait 1 block");
        require(block.number > storage_map_a[var_l], "wait 1 block");
        var_l = address(msg.sender);
        storage_map_a[var_l] = 0;
        var_l = keccak256(var_q);
        require(!(bytes1(storage_map_a[var_l])), "replay");
        var_l = keccak256(var_q);
        var_m = 0x01;
        storage_map_a[var_l] = var_m | (uint248(storage_map_a[var_l]));
        require(arg2 == 0x41);
        require(var_m);
        require(address(var_aa) == 0x588d40b73a0dddf1a13c4c41cd042a02722089a8, "bad sig");
        emit EthDeposited(msg.sender, msg.value);
    }
    
    /// @custom:selector    0x1aa3a008
    /// @custom:signature   register() public
    function register() public {
        address var_a = msg.sender;
        storage_map_b[var_a] = block.number;
        emit Registered(msg.sender, block.number);
    }
    
    /// @custom:selector    0x7185bbc0
    /// @custom:signature   Unresolved_7185bbc0(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_7185bbc0(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public {
        require(arg0 == (address(arg0)));
        require(!arg4 > 0xffffffffffffffff);
        require(!(arg4) > 0xffffffffffffffff);
        uint256 var_h = 0xe0 + var_h;
        require(block.coinbase);
        require(block.basefee);
        require(tx.gasprice);
        require(blockhash(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + block.number), "too early");
        require(block.number > arg2, "too early");
        require(!(block.number > arg3), "wait 1 block");
        address var_m = address(msg.sender);
        require(0 - storage_map_c[var_m], "wait 1 block");
        require(block.number > storage_map_c[var_m], "wait 1 block");
        var_m = address(msg.sender);
        storage_map_c[var_m] = 0;
        var_m = keccak256(var_r);
        require(!(bytes1(storage_map_c[var_m])), "replay");
        var_m = keccak256(var_r);
        var_n = 0x01;
        storage_map_c[var_m] = var_n | (uint248(storage_map_c[var_m]));
        require(arg4 == 0x41);
        require(var_n);
        require(address(var_ab) == 0x588d40b73a0dddf1a13c4c41cd042a02722089a8);
        address var_u = msg.sender;
        address var_v = address(this);
        uint256 var_ac = arg1;
        (bool success, bytes memory ret0) = address(arg0).transferFrom(var_u, var_v, var_ac); // call
        var_h = var_h + (uint248(ret0.length + 0x1f));
        require(!((var_h + ret0.length) - var_h) < 0x20);
        require(var_h.length == var_h.length);
        require(var_h.length);
        emit TokenDeposited(address(arg0), msg.sender, arg1);
    }
    
    /// @custom:selector    0xb2dd5c07
    /// @custom:signature   registered(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function registered(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return storage_map_d[var_b];
    }
}