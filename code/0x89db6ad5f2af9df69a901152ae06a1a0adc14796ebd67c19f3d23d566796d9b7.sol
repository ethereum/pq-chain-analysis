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
    uint256 public constant unresolved_72aa036a = 168910594813313800972600413015001674852357571839;
    
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_f; // storage slot: 0x00
    address public unresolved_5b7633d0; // storage slot: 0x01
    bytes32 store_e; // storage slot: 0x01
    uint256 public mintPrice; // storage slot: 0x02
    bytes32 store_a; // storage slot: 0x03
    
    mapping(uint256 => uint8) storage_map_g; // storage slot: 0x04
    
    error CustomError_00000000();
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_8be0079c();
    event MintPriceUpdated(uint256, uint256);
    event SignerUpdated(address, address);
    
    /// @custom:selector    0x620a2358
    /// @custom:signature   lastMintedId() public view returns (uint256)
    function lastMintedId() public view returns (uint256) {
        return store_a;
    }
    
    /// @custom:selector    0xf4a0a528
    /// @custom:signature   setMintPrice(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setMintPrice(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        emit MintPriceUpdated(mintPrice, arg0);
        mintPrice = arg0;
    }
    
    /// @custom:selector    0x046dc166
    /// @custom:signature   Unresolved_046dc166(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_046dc166(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(arg0, CustomError_d92e233d());
        emit SignerUpdated(unresolved_5b7633d0, arg0);
        store_e = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
    }
    
    /// @custom:selector    0x3ccfd60b
    /// @custom:signature   Unresolved_3ccfd60b() public
    function Unresolved_3ccfd60b() public {
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        payable(address(unresolved_8da5cb5b)).transfer(address(this).balance);
        require(success, CustomError_750b219c());
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public
    function Unresolved_3f4ba83a() public {
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(uint8(store_f / 0x010000000000000000000000000000000000000000), CustomError_8dfc202b());
        store_f = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_f;
        emit Event_5db9ee0a(msg.sender);
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        return uint8(store_f / 0x010000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        store_f = store_f & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public
    function Unresolved_8456cb59() public {
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(!uint8(store_f / 0x010000000000000000000000000000000000000000), CustomError_d93c0665());
        store_f = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_f;
        emit Event_62e78cea(msg.sender);
    }
    
    /// @custom:selector    0x9f230daf
    /// @custom:signature   Unresolved_9f230daf(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_9f230daf(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(arg0, CustomError_1e4fbdf7());
        store_f = arg0 | store_f & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
    }
    
    /// @custom:selector    0xf978fd61
    /// @custom:signature   usedSignatures(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function usedSignatures(bytes32 arg0) public view returns (bool) {
        return storage_map_g[arg0].field_0;
    }
}