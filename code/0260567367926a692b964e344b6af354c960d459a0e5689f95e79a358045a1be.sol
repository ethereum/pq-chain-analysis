// heimdall 0.9.2 (decompile), runtime code of 0x69886d67711237d34d903e41b3ca09d1a1fd30d8, read at block 26,680,000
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
    uint256 public constant relayer = 448809983762685658279609546127475616345588673475;
    uint256 public constant INTENT_TYPEHASH = 28107139503789624718837854388603942371093215729465114507247902630556257657996;
    uint256 public constant WETH = 1097077688018008265106216665536940668749033598146;
    uint256 public constant USDC = 917551056842671309452305380979543736893630245704;
    uint256 public constant MAX_INTENT_TTL = 3600;
    uint256 public constant SWAP_ROUTER = 597733001430176024049334587394716596403930790981;
    
    bytes32 store_b;
    mapping(bytes32 => bytes32) storage_map_a;
    
    error InvalidAddress();
    
    /// @custom:selector    0x7ecebe00
    /// @custom:signature   nonces(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function nonces(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0xe3945e43
    /// @custom:signature   Unresolved_e3945e43(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint24 arg7) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint24", "bytes3", "int24"]
    function Unresolved_e3945e43(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint24 arg7) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0100);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg7 - (uint24(arg7)));
        require(((var_k + 0x0140) > 0xffffffffffffffff) | ((var_k + 0x0140) < var_k));
        uint256 var_k = var_k + 0x0140;
        require(((var_k + 0xc0) > 0xffffffffffffffff) | ((var_k + 0xc0) < var_k));
        var_k = var_k + 0xc0;
        require(((var_k + 0x80) > 0xffffffffffffffff) | ((var_k + 0x80) < var_k));
        return keccak256(var_v);
    }
    
    /// @custom:selector    0xcc72ef2d
    /// @custom:signature   Unresolved_cc72ef2d(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint24 arg6, uint256 arg7) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint24", "bytes3", "int24"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_cc72ef2d(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint24 arg6, uint256 arg7) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x01c0);
        require(0x0100 > (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length));
        require(arg8 > 0xffffffffffffffff);
        require(!(arg8 + 0x23) < msg.data.length);
        require(arg8 > 0xffffffffffffffff);
        require(((arg8 + (arg8)) + 0x24) > msg.data.length, CustomError_ab143c06());
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffedc + msg.data.length) < 0xa0, CustomError_ab143c06());
        require(msg.sender - 0x4e9d55f143a28aa6b4ef07af2fb67e58150aabc3, CustomError_ab143c06());
        require(store_b, CustomError_ab143c06());
        store_b = 0x01;
        require(arg0 - (address(arg0)));
        require(address(arg0));
        require(arg0 - (address(arg0)));
        require(!(address(arg0) == 0x4e9d55f143a28aa6b4ef07af2fb67e58150aabc3), CustomError_e6c4247b());
        require(!(address(arg0) == 0x4e9d55f143a28aa6b4ef07af2fb67e58150aabc3), CustomError_e6c4247b());
        require(!(address(arg0) == 0x4e9d55f143a28aa6b4ef07af2fb67e58150aabc3), CustomError_e6c4247b());
        require(!(address(arg0) == 0x4e9d55f143a28aa6b4ef07af2fb67e58150aabc3), CustomError_e6c4247b());
        require(!(address(arg0) == 0x4e9d55f143a28aa6b4ef07af2fb67e58150aabc3), CustomError_e6c4247b());
        require(!(address(arg0) == 0x4e9d55f143a28aa6b4ef07af2fb67e58150aabc3), CustomError_e6c4247b());
        require(!(address(arg0) == 0x4e9d55f143a28aa6b4ef07af2fb67e58150aabc3), CustomError_e6c4247b());
        require(!(address(arg0) == 0x4e9d55f143a28aa6b4ef07af2fb67e58150aabc3), CustomError_e6c4247b());
        require(address(arg0) == 0x4e9d55f143a28aa6b4ef07af2fb67e58150aabc3, CustomError_e6c4247b());
        require(arg2, CustomError_2c5211c6());
        require(!(arg2 > 0xffffffffffffffffffffffffffffffff), CustomError_2c5211c6());
        require(!(arg2 > 0xffffffffffffffffffffffffffffffff), CustomError_2c5211c6());
        require(!(arg2 > 0xffffffffffffffffffffffffffffffff), CustomError_2c5211c6());
        require(arg2 > 0xffffffffffffffffffffffffffffffff, CustomError_2c5211c6());
        require(arg6 > block.timestamp, CustomError_769d11e4());
        require(block.timestamp > (block.timestamp + 0x0e10), CustomError_769d11e4());
        require(arg6 > (block.timestamp + 0x0e10), CustomError_769d11e4());
        require(arg7 - (uint24(arg7)));
        require(!(uint24(arg7) == 0x64), CustomError_1213a0ab());
        require(!(uint24(arg7) == 0x64), CustomError_1213a0ab());
        require(!(uint24(arg7) == 0x64), CustomError_1213a0ab());
        require(!(uint24(arg7) == 0x64), CustomError_1213a0ab());
        require(arg7 - (uint24(arg7)));
        require(arg7 - (uint24(arg7)));
        require(arg7 - (uint24(arg7)));
        require(!(arg6 > block.timestamp), CustomError_769d11e4());
        require(!(arg4 < arg3), CustomError_2c5211c6());
        if (arg3) {
            if (arg3) {
            }
        }
        if (arg2) {
        }
        require(arg1 - (address(arg1)));
        require(arg1 - (address(arg1)));
        require(arg1 - (address(arg1)));
        require(arg1 - (address(arg1)));
        require(!(address(this) == (address(arg1))), CustomError_e6c4247b());
        require(!(address(this) == (address(arg1))), CustomError_e6c4247b());
        require(!(address(this) == (address(arg1))), CustomError_e6c4247b());
        require(address(this) == (address(arg1)), CustomError_e6c4247b());
        require(arg1 - (address(arg1)));
        require(arg1 - (address(arg1)));
        if (address(arg1)) {
            if (address(arg1)) {
                if (address(arg1)) {
                }
            }
        }
        if (address(arg0)) {
            if (address(arg0)) {
            }
        }
    }
}