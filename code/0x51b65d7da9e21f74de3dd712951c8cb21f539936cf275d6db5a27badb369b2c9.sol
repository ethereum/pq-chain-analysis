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
    uint256 public constant unresolved_2eb4a7ab = 76968194905916155156641204281960025368860554155470636600958163223189689029434;
    uint256 public constant unresolved_fc0c546a = 713482380663156795023000990709490223973647461703;
    
    bytes32 store_e; // storage slot: 0x00
    uint8 store_c; // storage slot: 0x00
    uint256 store_f; // storage slot: 0x01
    bytes public bech32Prefix; // storage slot: 0x02
    address public unresolved_570ca735; // storage slot: 0x03
    
    mapping(uint256 => uint8) storage_map_b; // storage slot: 0x04
    
    error CustomError_00000000();
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Recovered(address, address, uint256);
    
    /// @custom:selector    0xdbe7e3bd
    /// @custom:signature   claimed(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function claimed(uint256 arg0) public view returns (bool) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        return storage_map_b[arg0].field_0;
    }
    
    /// @custom:selector    0x9f56f8dc
    /// @custom:signature   recoverUnclaimedTokens() public payable
    function recoverUnclaimedTokens() public payable {
        require(store_c, CustomError_8dfc202b());
        require(msg.sender == unresolved_570ca735, CustomError_7c214f04());
        (bool success, bytes memory ret0) = address(0x7cf9a80db3b29ee8efe3710aadb7b95270572d47).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_c + ret0.length - var_c >= 0x20);
        (bool success, bytes memory ret0) = address(0x7cf9a80db3b29ee8efe3710aadb7b95270572d47).Unresolved_a9059cbb{ value: 0 }(unresolved_570ca735); // call
        require(success);
        if (ret0.length == 0) {
            require(address(0x7cf9a80db3b29ee8efe3710aadb7b95270572d47).code.length != 0, CustomError_5274afe7());
        } else {
            require(var_l == 0x01, CustomError_5274afe7());
        }
        emit Recovered(0x7cf9a80db3b29ee8efe3710aadb7b95270572d47, unresolved_570ca735, var_f);
    }
    
    /// @custom:selector    0x1171bda9
    /// @custom:signature   Unresolved_1171bda9(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1171bda9(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60);
        require(true);
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public payable
    function Unresolved_3f4ba83a() public payable {
        require(msg.sender == unresolved_570ca735, CustomError_7c214f04());
        require(store_c, CustomError_8dfc202b());
        store_e = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_e;
        emit Event_5db9ee0a(msg.sender);
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        return store_c;
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public payable
    function Unresolved_8456cb59() public payable {
        require(msg.sender == unresolved_570ca735, CustomError_7c214f04());
        require(!store_c, CustomError_d93c0665());
        store_e = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_e;
        emit Event_62e78cea(msg.sender);
    }
    
    /// @custom:selector    0xced7ccdf
    /// @custom:signature   Unresolved_ced7ccdf(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_ced7ccdf(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + (msg.data.length - 0x04) - (0x04 + arg0) >= 0x0120);
        require(!store_c, CustomError_d93c0665());
        require(store_f - 0x02, CustomError_3ee5aeb5());
        store_f = 0x02;
        require(0x60 + (0x04 + arg0) + 0x20 - (0x60 + (0x04 + arg0)) >= 0x20);
        require(msg.data[0x60 + (0x04 + arg0)] == address(msg.data[0x60 + (0x04 + arg0)]));
        require(address(msg.data[0x60 + (0x04 + arg0)]), CustomError_d92e233d());
        require(msg.data[0x0100 + (0x04 + arg0)] < msg.data.length - (0x04 + arg0) - 0x1f);
        require(msg.data[0x04 + arg0 + msg.data[0x0100 + (0x04 + arg0)]] <= 0xffffffffffffffff);
        require(0x04 + arg0 + msg.data[0x0100 + (0x04 + arg0)] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x0100 + (0x04 + arg0)]]);
        require(msg.data[0x04 + arg0 + msg.data[0x0100 + (0x04 + arg0)]] != 0, CustomError_09bde339());
        require(msg.data[0x0100 + (0x04 + arg0)] < msg.data.length - (0x04 + arg0) - 0x1f);
        require(msg.data[0x04 + arg0 + msg.data[0x0100 + (0x04 + arg0)]] <= 0xffffffffffffffff);
        require(0x04 + arg0 + msg.data[0x0100 + (0x04 + arg0)] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x0100 + (0x04 + arg0)]]);
        require(msg.data[0x04 + arg0 + msg.data[0x0100 + (0x04 + arg0)]] <= 0x5a, CustomError_09bde339());
        require(!storage_map_b[msg.data[0x04 + arg0]].field_0, CustomError_b3167bfa());
        require(msg.data[0x80 + (0x04 + arg0)] < msg.data.length - (0x04 + arg0) - 0x1f);
        require(msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]] <= 0xffffffffffffffff);
        require(0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]] * 0x20);
        require(msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]], CustomError_9ca717ed());
        require(msg.data[0xa0 + (0x04 + arg0)] != 0, CustomError_6e49c686());
        require(msg.data[0xe0 + (0x04 + arg0)] < msg.data.length - (0x04 + arg0) - 0x1f);
        require(msg.data[0x04 + arg0 + msg.data[0xe0 + (0x04 + arg0)]] <= 0xffffffffffffffff);
        require(0x04 + arg0 + msg.data[0xe0 + (0x04 + arg0)] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0xe0 + (0x04 + arg0)]] * 0x20);
    }
    
    /// @custom:selector    0xf61f410b
    /// @custom:signature   Unresolved_f61f410b(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f61f410b(uint256 arg0) public pure {
        revert();
    }
}