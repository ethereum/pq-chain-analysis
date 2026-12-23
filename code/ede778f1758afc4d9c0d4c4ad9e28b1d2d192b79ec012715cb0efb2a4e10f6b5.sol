// heimdall 0.9.2 (decompile), runtime code of 0x4711c03ffc4f5d621c6cf335a8673a6c8f439df7, read at block 26,660,000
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
    uint256 public constant unresolved_81902d8b = 601643091621667894216314186130029987067138335458;
    uint256 public constant executor = 414021968408071780361501670584743038581584695005;
    uint256 public constant usdc = 917551056842671309452305380979543736893630245704;
    
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_e;
    bytes32 store_a;
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_b;
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_f;
    
    error DeadlinePassed();
    
    /// @custom:selector    0x921ae0bb
    /// @custom:signature   Unresolved_921ae0bb(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint32 arg4, address arg5, uint256 arg6, address arg7) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint32", "bytes4", "int32"]
    /// @param              arg11 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_921ae0bb(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint32 arg4, address arg5, uint256 arg6, address arg7) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x01c0);
        require(0x0180 > (msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc));
        require(arg12 > 0xffffffffffffffff);
        require(arg12 > 0xffffffffffffffff);
        require(arg13 - (address(arg13)));
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(msg.sender - 0x4885631c7335290adcdc4b6b95f97549f5a40edd, CustomError_76699990());
        require(!(block.chainid == 0x018232), CustomError_76699990());
        require(block.chainid == 0x018232, CustomError_76699990());
        require(!(block.timestamp > arg8), CustomError_2214d32c());
        require(arg11 - (address(arg11)));
        require(address(arg11));
        require(!address(arg13));
        require(arg0 - 0x018232);
        require(arg9 - (uint32(arg9)));
        require(uint32(arg9));
        require(!(uint32(arg9)) == 0x02);
        require(!(uint32(arg9)) == 0x02);
        require(!(uint32(arg9)) == 0x02);
        require(!(uint32(arg9)) == 0x02);
        require(!(uint32(arg9)) == 0x02);
        require(!(uint32(arg9)) == 0x02);
        require(!(uint32(arg9)) == 0x02);
        require(!(uint32(arg9)) == 0x02);
        require(block.chainid == 0x01);
        require(block.chainid == 0x0a);
        require(0x02 - (uint32(arg9)));
        require(((var_b + 0x0180) > 0xffffffffffffffff) | ((var_b + 0x0180) < var_b));
        require(arg2 - (address(arg2)));
        require(block.chainid == 0x82, CustomError_637691ba());
        require(block.chainid == 0x89, CustomError_637691ba());
        require(block.chainid == 0x01e0, CustomError_637691ba());
        require(block.chainid == 0x2105, CustomError_637691ba());
        require(block.chainid == 0xa4b1, CustomError_637691ba());
        require(block.chainid == 0xe708, CustomError_637691ba());
        require(0x018232 == block.chainid, CustomError_637691ba());
        require(0 - (uint32(arg9)), CustomError_76699990());
        require(!(!uint32(arg9)), CustomError_637691ba());
        require(!(!uint32(arg9)), CustomError_637691ba());
        require(!(!uint32(arg9)), CustomError_637691ba());
        require(!(!uint32(arg9)), CustomError_637691ba());
        require(!(!uint32(arg9)), CustomError_637691ba());
        require(!(!uint32(arg9)), CustomError_637691ba());
        require(!(!uint32(arg9)), CustomError_637691ba());
        require(!(!uint32(arg9)), CustomError_637691ba());
        require(!(block.chainid == 0x01), CustomError_76699990());
        require(!(0x0a == block.chainid), CustomError_76699990());
        require(!(0x0a == block.chainid), CustomError_76699990());
        require(!(0x0a == block.chainid), CustomError_76699990());
        require(!(0x0a == block.chainid), CustomError_76699990());
        require(!(0x0a == block.chainid), CustomError_76699990());
        require(!(0x0a == block.chainid), CustomError_76699990());
        require(!(0x0a == block.chainid), CustomError_76699990());
        require(!(0x0a == block.chainid), CustomError_76699990());
        if (!block.chainid == 0x01) {
            if (!block.chainid == 0x01) {
                if (!block.chainid == 0x01) {
                    if (!block.chainid == 0x01) {
                        if (!block.chainid == 0x01) {
                            if (!block.chainid == 0x01) {
                                if (!block.chainid == 0x01) {
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xed5e8437
    /// @custom:signature   locks(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function locks(bytes32 arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return abi.encodePacked(address(storage_map_b[var_a]), address(storage_map_c[var_a]), address(storage_map_d[var_a]), storage_map_e[var_a], storage_map_f[var_a], uint24(storage_map_g[var_a]), storage_map_h[var_a], uint32(storage_map_i[var_a]), !(!bytes1(storage_map_i[var_a] >> 0x20)), !(!bytes1(storage_map_i[var_a] >> 0x28)), address(storage_map_i[var_a] >> 0x30));
    }
    
    /// @custom:selector    0x321dc71a
    /// @custom:signature   Unresolved_321dc71a(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4, uint24 arg5, uint256 arg6, uint32 arg7, uint256 arg8, address arg9) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint24", "bytes3", "int24"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint32", "bytes4", "int32"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_321dc71a(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4, uint24 arg5, uint256 arg6, uint32 arg7, uint256 arg8, address arg9) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x01c0);
        require(0x0180 > (msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc));
        require(arg12 > 0xffffffffffffffff);
        require(arg12 > 0xffffffffffffffff);
        require(arg13 - (address(arg13)));
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(msg.sender - 0x4885631c7335290adcdc4b6b95f97549f5a40edd, CustomError_76699990());
        require(!(block.chainid == 0x018232), CustomError_76699990());
        require(block.chainid == 0x018232, CustomError_76699990());
        require(block.timestamp > arg8);
        require(arg4 - (address(arg4)));
        require(address(arg4));
        require(address(arg4));
        require(address(arg4));
        require(arg5);
        require(arg6 - (uint24(arg6)));
        require(uint24(arg6));
        require(!address(arg13));
        require(arg0 - 0x018232);
        require(arg9 - (uint32(arg9)));
        require(uint32(arg9));
        require(!(uint32(arg9)) == 0x02);
        require(!(uint32(arg9)) == 0x02);
        require(!(uint32(arg9)) == 0x02);
        require(!(uint32(arg9)) == 0x02);
        require(!(uint32(arg9)) == 0x02);
        require(!(uint32(arg9)) == 0x02);
        require(!(uint32(arg9)) == 0x02);
        require(!(uint32(arg9)) == 0x02);
        require(block.chainid == 0x01);
        require(block.chainid == 0x0a);
        require(0x02 - (uint32(arg9)));
        require(((var_b + 0x0180) > 0xffffffffffffffff) | ((var_b + 0x0180) < var_b));
        require(arg2 - (address(arg2)));
        require(block.chainid == 0x82, CustomError_637691ba());
        require(block.chainid == 0x89, CustomError_637691ba());
        require(block.chainid == 0x01e0, CustomError_637691ba());
        require(block.chainid == 0x2105, CustomError_637691ba());
        require(block.chainid == 0xa4b1, CustomError_637691ba());
        require(block.chainid == 0xe708, CustomError_637691ba());
        require(0x018232 == block.chainid, CustomError_637691ba());
        require(0 - (uint32(arg9)), CustomError_76699990());
        require(!(!uint32(arg9)), CustomError_637691ba());
        require(!(!uint32(arg9)), CustomError_637691ba());
        require(!(!uint32(arg9)), CustomError_637691ba());
        require(!(!uint32(arg9)), CustomError_637691ba());
        require(!(!uint32(arg9)), CustomError_637691ba());
        require(!(!uint32(arg9)), CustomError_637691ba());
        require(!(!uint32(arg9)), CustomError_637691ba());
        require(!(!uint32(arg9)), CustomError_637691ba());
        require(!(block.chainid == 0x01), CustomError_76699990());
        require(!(0x0a == block.chainid), CustomError_76699990());
        require(!(0x0a == block.chainid), CustomError_76699990());
        require(!(0x0a == block.chainid), CustomError_76699990());
        require(!(0x0a == block.chainid), CustomError_76699990());
        require(!(0x0a == block.chainid), CustomError_76699990());
        require(!(0x0a == block.chainid), CustomError_76699990());
        require(!(0x0a == block.chainid), CustomError_76699990());
        require(!(0x0a == block.chainid), CustomError_76699990());
        if (!block.chainid == 0x01) {
            if (!block.chainid == 0x01) {
                if (!block.chainid == 0x01) {
                    if (!block.chainid == 0x01) {
                        if (!block.chainid == 0x01) {
                            if (!block.chainid == 0x01) {
                                if (!block.chainid == 0x01) {
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x01cbaa65
    /// @custom:signature   Unresolved_01cbaa65(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, address arg4, uint256 arg5, uint24 arg6, uint256 arg7, uint256 arg8, uint32 arg9, address arg10, address arg11, uint256 arg12, uint256 arg13) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint24", "bytes3", "int24"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint32", "bytes4", "int32"]
    /// @param              arg10 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg11 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["uint256", "bytes32", "int256"]
    function Unresolved_01cbaa65(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, address arg4, uint256 arg5, uint24 arg6, uint256 arg7, uint256 arg8, uint32 arg9, address arg10, address arg11, uint256 arg12, uint256 arg13) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x01c0);
        require(0x0180 > (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length));
        require(arg12 > 0xffffffffffffffff);
        require(arg12 > 0xffffffffffffffff);
        require(arg13 > 0xffffffffffffffff);
        require(arg13 > 0xffffffffffffffff);
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(msg.sender - 0x4885631c7335290adcdc4b6b95f97549f5a40edd, CustomError_76699990());
        require(!(block.chainid == 0x018232), CustomError_76699990());
        require(block.chainid == 0x018232, CustomError_76699990());
        require(arg0 - 0x018232);
        require(arg9 - (uint32(arg9)));
        require(uint32(arg9));
        require(!(uint32(arg9)) == 0x02);
        require(!(uint32(arg9)) == 0x02);
        require(!(uint32(arg9)) == 0x02);
        require(!(uint32(arg9)) == 0x02);
        require(!(uint32(arg9)) == 0x02);
        require(!(uint32(arg9)) == 0x02);
        require(!(uint32(arg9)) == 0x02);
        require(!(uint32(arg9)) == 0x02);
        require(block.chainid == 0x01);
        require(block.chainid == 0x0a);
        require(0x02 - (uint32(arg9)));
        require(((var_b + 0x0180) > 0xffffffffffffffff) | ((var_b + 0x0180) < var_b));
        uint256 var_b = var_b + 0x0180;
        uint256 var_d = arg0;
        require(arg2 - (address(arg2)));
        require(arg4 - (address(arg4)));
        require(arg6 - (uint24(arg6)));
        require(arg10 - (address(arg10)));
        require(arg11 - (address(arg11)));
        require(((var_b + 0x60) > 0xffffffffffffffff) | ((var_b + 0x60) < var_b), CustomError_560ff900());
        var_b = var_b + 0x60;
        var_a = keccak256(var_q);
        require(bytes1(storage_map_i[var_a] >> 0x28), CustomError_560ff900());
        var_a = keccak256(var_q);
        require(storage_map_b[var_a], CustomError_67b45400());
        require(arg12 < 0x0178, CustomError_8614ce09());
        uint256 var_w = ((arg12 + 0x20) + 0x0c);
        require(((var_b + 0x60) > 0xffffffffffffffff) | ((var_b + 0x60) < var_b), CustomError_8614ce09());
        (bool success, bytes memory ret0) = address(0x81d40f21f12a8f0e3252bccb954d722d4c464b64).Unresolved_feb61724(var_w); // staticcall
        require(!ret0.length, CustomError_8614ce09());
        require(((0x60 + var_y) - 0x60) < 0x20, CustomError_8614ce09());
        require(!(0x01 == var_d), CustomError_8614ce09());
        if (!var_y < 0x20) {
        }
        require(ret0.length > 0xffffffffffffffff, CustomError_c66788d4());
        require(block.chainid == 0x82, CustomError_637691ba());
        require(block.chainid == 0x89, CustomError_637691ba());
        require(block.chainid == 0x01e0, CustomError_637691ba());
        require(block.chainid == 0x2105, CustomError_637691ba());
        require(block.chainid == 0xa4b1, CustomError_637691ba());
        require(block.chainid == 0xe708, CustomError_637691ba());
        require(0x018232 == block.chainid, CustomError_637691ba());
        require(0 - (uint32(arg9)), CustomError_76699990());
        require(!(!uint32(arg9)), CustomError_637691ba());
        require(!(!uint32(arg9)), CustomError_637691ba());
        require(!(!uint32(arg9)), CustomError_637691ba());
        require(!(!uint32(arg9)), CustomError_637691ba());
        require(!(!uint32(arg9)), CustomError_637691ba());
        require(!(!uint32(arg9)), CustomError_637691ba());
        require(!(!uint32(arg9)), CustomError_637691ba());
        require(!(!uint32(arg9)), CustomError_637691ba());
        require(!(block.chainid == 0x01), CustomError_76699990());
        require(!(0x0a == block.chainid), CustomError_76699990());
        require(!(0x0a == block.chainid), CustomError_76699990());
        require(!(0x0a == block.chainid), CustomError_76699990());
        require(!(0x0a == block.chainid), CustomError_76699990());
        require(!(0x0a == block.chainid), CustomError_76699990());
        require(!(0x0a == block.chainid), CustomError_76699990());
        require(!(0x0a == block.chainid), CustomError_76699990());
        require(!(0x0a == block.chainid), CustomError_76699990());
        if (!block.chainid == 0x01) {
            if (!block.chainid == 0x01) {
                if (!block.chainid == 0x01) {
                    if (!block.chainid == 0x01) {
                        if (!block.chainid == 0x01) {
                            if (!block.chainid == 0x01) {
                                if (!block.chainid == 0x01) {
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x1c6ffa46
    /// @custom:signature   sourceChain() public view returns (uint256)
    function sourceChain() public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return block.chainid;
    }
    
    /// @custom:selector    0xd6621244
    /// @custom:signature   credited(bytes32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function credited(bytes32 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return storage_map_b[var_a];
    }
}