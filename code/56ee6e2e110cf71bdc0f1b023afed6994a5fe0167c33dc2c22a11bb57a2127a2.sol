// heimdall 0.9.2 (decompile), runtime code of 0x7ed3ba35dd2163074a0ee253de6c8d2af53fe22b, read at block 26,660,000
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
    uint256 public constant quoteSigner = 79912554312680183884033292045488776010683343838;
    uint256 public constant owner = 1225480333300032381117442042246984138319963576725;
    uint256 public constant authorizationVersion = 1;
    uint256 public constant treasury = 568265384564014724928910913847009275411458199215;
    
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_e;
    bool public paused;
    bytes32 store_b;
    bytes32 store_d;
    
    error Unauthorized();
    event Paused(address);
    event Unpaused(address);
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   pause() public payable
    function pause() public payable {
        require(0xd6a8704e1852431a8252d191ece35fef1d9f5995 == msg.sender, CustomError_d93c0665());
        require(!(bytes1(paused)), CustomError_d93c0665());
        paused = 0x01 | (uint248(paused));
        emit Paused(address(msg.sender));
    }
    
    /// @custom:selector    0x37c58153
    /// @custom:signature   Unresolved_37c58153(uint256 arg0, address arg1, address arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_37c58153(uint256 arg0, address arg1, address arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6) public payable {
        require(!arg6 > 0xffffffffffffffff);
        require(!(arg6) > 0xffffffffffffffff);
        require(!(bytes1(paused)), CustomError_d93c0665());
        require(0x02 - store_b, CustomError_3ee5aeb5());
        store_b = 0x02;
        require(!0x20 < 0x20);
        require(arg1 == (address(arg1)));
        require(address(arg1) == msg.sender, CustomError_f8618030());
        require(!arg0);
        require(!0x20 < 0x20);
        require(arg1 == (address(arg1)));
        require(address(arg1) == 0);
        require(!0x20 < 0x20);
        require(address(arg1) == 0);
        require(!0x20 < 0x20);
        require(address(arg1) == 0);
        require(!0x20 < 0x20);
        require(address(arg1) == 0);
        require(!0x20 < 0x20);
        require(address(arg1) == 0, CustomError_f8618030());
        require(address(this) == 0x6389e6b14ea0684efacc262eb50f88ca1f988eaf, CustomError_f8618030());
        require(!(address(this) == 0x6389e6b14ea0684efacc262eb50f88ca1f988eaf), CustomError_f8618030());
        require(!(block.timestamp > arg5), CustomError_1fb85d6e());
        uint256 var_b = arg0;
        var_c = 0x03;
        require(!(bytes1(storage_map_c[var_b])), CustomError_1fb85d6e());
        require(!0x20 < 0x20);
        require(arg1 == (address(arg1)));
        require(!0x20 < 0x20);
        require(arg2 == (address(arg2)));
        require(!0x20 < 0x20);
        require(arg3 == (address(arg3)));
        uint256 var_k = 0x0100 + var_k;
        require(!(0x7ed3ba35dd2163074a0ee253de6c8d2af53fe22b == address(this)), CustomError_8baa579f());
        require(!(block.chainid == 0x01), CustomError_8baa579f());
        var_k = var_k + (0x20 + (((0x1f + (arg6)) / 0x20) * 0x20));
        require(0x41 - var_k.length, CustomError_8baa579f());
        require(!(var_w > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0), CustomError_8baa579f());
        require(!(0x03 > 0x03), CustomError_8baa579f());
        require(0x03, CustomError_8baa579f());
        require(0 == 0x0dff672262c6360bcefbe17a7f889cee279763de, CustomError_8baa579f());
        require(!(0x03 > 0x03), CustomError_f645eedf());
        require(0x02, CustomError_f645eedf());
        require(!(0x03 > 0x03), CustomError_fce698f7());
        require(0x01, CustomError_fce698f7());
        require(!(0x03 > 0x03), CustomError_d78bce0c());
        require(0, CustomError_d78bce0c());
        require(var_c);
        if (address(var_ah)) {
        }
        if (!0x7ed3ba35dd2163074a0ee253de6c8d2af53fe22b == address(this)) {
        }
        require(arg4, CustomError_f8618030());
        if (address(arg1) == 0) {
        }
    }
    
    /// @custom:selector    0xadd89bb2
    /// @custom:signature   paid(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function paid(bytes32 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_c[var_b]));
    }
    
    /// @custom:selector    0x84e95239
    /// @custom:signature   Unresolved_84e95239(uint256 arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_84e95239(uint256 arg0, uint256 arg1, uint256 arg2) public pure {
        require(!arg6 > 0xffffffffffffffff);
        require(!(arg6) > 0xffffffffffffffff);
        require(!arg7 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   unpause() public payable
    function unpause() public payable {
        require(0xd6a8704e1852431a8252d191ece35fef1d9f5995 == msg.sender, CustomError_8dfc202b());
        require(bytes1(paused), CustomError_8dfc202b());
        paused = uint248(paused);
        emit Unpaused(address(msg.sender));
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   eip712Domain() public view returns (uint256)
    function eip712Domain() public view returns (uint256) {
        require(0x416e79426f756e6445726332305061796d656e74000000000000000000000014 == 0xff, CustomError_b3512b0c());
        require(bytes1(store_d), CustomError_b3512b0c());
        require(bytes1(store_d) - ((store_d >> 0x01) < 0x20), CustomError_b3512b0c());
        uint256 var_c = var_c + (0x20 + (((0x1f + (store_d >> 0x01)) / 0x20) * 0x20));
        require(bytes1(store_d), CustomError_b3512b0c());
        require(bytes1(store_d) - ((store_d >> 0x01) < 0x20), CustomError_b3512b0c());
        require(!(store_d >> 0x01), CustomError_b3512b0c());
        require(0x1f < (store_d >> 0x01), CustomError_b3512b0c());
        uint256 var_a = 0;
        require((0x20 + var_c) + (store_d >> 0x01) > (0x20 + (0x20 + var_c)), CustomError_b3512b0c());
        require(0x3100000000000000000000000000000000000000000000000000000000000001 == 0xff, CustomError_b3512b0c());
        require(!(0x01 > 0x1f), CustomError_b3512b0c());
        var_c = var_c + 0x20;
        return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, ((var_c + 0xe0) + (uint248(var_c.length + 0x1f)) + 0x20) - var_c, block.chainid, address(this), 0, (((var_c + 0xe0) + (uint248(var_c.length + 0x1f)) + 0x20) + (uint248(var_c.length + 0x1f)) + 0x20) - var_c, var_c.length, var_c.length, var_c.length);
    }
}