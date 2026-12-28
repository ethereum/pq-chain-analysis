// heimdall 0.9.2 (decompile), runtime code of 0xd49b81757285cebcff901fc772e55299ddb23097, read at block 26,590,000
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
    uint256 public constant keeper = 1249632335729078017485318591492141691811191204070;
    uint256 public constant TYPEHASH = 77027819840884699960472900253985211652827298936437571549386520226140772686394;
    uint256 public constant receiverHash = 38504664959248268679046408295874616018479859962508240874421811059436330379337;
    uint256 public constant feeReceiver = 233296259510488324561318481424209688953876674832;
    uint256 public constant attestor = 65431055252528801609211142048543285605199348076;
    uint256 public constant FEE_BPS = 500;
    uint256 public constant permit2 = 180847076211518657644945212059388835;
    
    bytes32 store_g;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_e;
    mapping(bytes32 => bytes32) storage_map_d;
    bytes32 store_b;
    bytes32 store_f;
    
    error InvalidShortString();
    
    /// @custom:selector    0x255854ba
    /// @custom:signature   Unresolved_255854ba(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_255854ba(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0x96355ad6
    /// @custom:signature   Unresolved_96355ad6(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, address arg4, address arg5, uint16 arg6, uint48 arg7, uint16 arg8, uint256 arg9, uint256 arg10) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint16", "bytes2", "int16"]
    /// @param              arg7 ["uint48", "bytes6", "int48"]
    /// @param              arg8 ["uint16", "bytes2", "int16"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    function Unresolved_96355ad6(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, address arg4, address arg5, uint16 arg6, uint48 arg7, uint16 arg8, uint256 arg9, uint256 arg10) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0160);
        require(0x0120 > (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length));
        require(arg9 > 0xffffffffffffffff);
        require(!(arg9 + 0x23) < msg.data.length);
        require(arg9 > 0xffffffffffffffff);
        require(((arg9 + (arg9 << 0x05)) + 0x24) > msg.data.length);
        require(arg10 > 0xffffffffffffffff);
        require(!(arg10 + 0x23) < msg.data.length);
        require(arg10 > 0xffffffffffffffff);
        require(((arg10 + (arg10)) + 0x24) > msg.data.length, CustomError_3ee5aeb5());
        require(store_b == 0x02, CustomError_3ee5aeb5());
        store_b = 0x02;
        require(arg1 - (address(arg1)));
        require(((var_c + 0x80) > 0xffffffffffffffff) | ((var_c + 0x80) < var_c));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_c = var_c + 0x80;
        require(arg0 - (address(arg0)));
        require(msg.sender == (address(arg0)), "NOT_OWNER");
        require(msg.sender == (address(arg0)), "NOT_OWNER");
        require(msg.sender == (address(arg0)), "NOT_OWNER");
        require(msg.sender == (address(arg0)), "NOT_OWNER");
        require(msg.sender == (address(arg0)), "NOT_OWNER");
        require(!(msg.sender == (address(arg0))), "NOT_OWNER");
        var_a = msg.sender;
        var_b = 0x03;
        require(storage_map_a[var_a] == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, "INVALID_REVIEW");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_a[var_a] = 0x01 + storage_map_a[var_a];
        require(arg3 == storage_map_a[var_a], "INVALID_REVIEW");
        require(arg3 == storage_map_a[var_a], "INVALID_REVIEW");
        require(arg3 == storage_map_a[var_a], "INVALID_REVIEW");
        require(arg3 == storage_map_a[var_a], "INVALID_REVIEW");
        require(arg3 == storage_map_a[var_a], "INVALID_REVIEW");
        require(arg3 == storage_map_a[var_a], "INVALID_REVIEW");
        require(!(arg3 == storage_map_a[var_a]), "INVALID_REVIEW");
        require(arg8 - (uint16(arg8)));
        require(uint16(arg8) - 0x01f4);
        require(arg1 - (address(arg1)));
        require(((var_c + 0x0120) > 0xffffffffffffffff) | ((var_c + 0x0120) < var_c));
        var_c = var_c + 0x0120;
        require(((var_c + 0xa0) > 0xffffffffffffffff) | ((var_c + 0xa0) < var_c));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = var_c + 0xa0;
        require(0 == (bytes1(var_c.length) == 0x04));
        uint256 var_aa = arg2;
        (bool success, bytes memory ret0) = address(arg1).Unresolved_7ba03aad(var_aa); // staticcall
        var_aa = arg2;
        (bool success, bytes memory ret0) = address(arg1).Unresolved_1efeed33(var_aa); // staticcall
        require(((var_c + 0x60) > 0xffffffffffffffff) | ((var_c + 0x60) < var_c));
        var_c = var_c + 0x60;
        address var_af = keccak256(var_ag);
        (bool success, bytes memory ret0) = address(var_ah).Unresolved_1e2eaeaf(var_af); // staticcall
        require(address(var_ag) > (address(var_c.length)), "INVALID_POSITION");
        require(address(var_ag) > (address(var_c.length)), "INVALID_POSITION");
        require(!(address(var_ag) > (address(var_c.length))), "INVALID_POSITION");
        require(arg5 - (address(arg5)));
        if (!(address(var_ak)) > (address(arg5))) {
        }
        require(!(11 > 11), "INVALID_POSITION");
        if (address(var_ah)) {
        }
        if (0x20 > ret0.length) {
        }
        require(0x20 > ret0.length);
        require(((var_c + 0x20) > 0xffffffffffffffff) | ((var_c + 0x20) < var_c));
        var_c = var_c + 0x20;
        require(((var_c + 0x20) - var_c) < 0x20);
        require(var_c.length - (address(var_c.length)));
        require(0xc0 > ret0.length);
        require(((var_c + 0xc0) > 0xffffffffffffffff) | ((var_c + 0xc0) < var_c));
        var_c = var_c + 0xc0;
        require(((var_c + 0xc0) - var_c) < 0xc0);
        require(0xa0 > ((var_c + 0xc0) - var_c));
        var_aa = arg2;
        (bool success, bytes memory ret0) = address(arg1).positions(var_aa); // staticcall
        (bool success, bytes memory ret0) = address(arg1).factory(); // staticcall
        var_aa = address(var_c.length);
        address var_al = address(var_ag);
        address var_am = 0;
        (bool success, bytes memory ret0) = address(0).getPool(var_aa, var_al, var_am); // staticcall
        (bool success, bytes memory ret0) = address(0).slot0(); // staticcall
        if (address(var_ag) > (address(var_c.length))) {
        }
        if (0xe0 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
        if (0x0180 > ret0.length) {
        }
        require(arg4 - (address(arg4)));
        require(!(!address(arg4)), "INVALID_REVIEW");
        require(!(address(arg4)), "INVALID_REVIEW");
        require(arg6 - (uint16(arg6)));
        require(arg7 - (uint48(arg7)));
        require(block.timestamp > (block.timestamp + 0x04b0));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(arg7 - (uint48(arg7)));
        if (!(uint48(arg7)) < block.timestamp) {
            if (!(uint48(arg7)) < block.timestamp) {
                if (!(uint48(arg7)) < block.timestamp) {
                    if (!(uint48(arg7)) < block.timestamp) {
                    }
                }
            }
        }
        require(arg1 - (address(arg1)));
        uint256 var_j = arg2;
        (bool success, bytes memory ret0) = address(arg1).ownerOf(var_j); // staticcall
        if (0x20 > ret0.length) {
        }
        require(0x5520de38f8534d2257cf43eed4da40e4bce738918ef5441c3b72e1a4bfe76849 == address(0x28dd5db7ce6e7e0373102d977905f2e207647910).codehash, "NOT_OWNER");
        require(!(0x5520de38f8534d2257cf43eed4da40e4bce738918ef5441c3b72e1a4bfe76849 == address(0x28dd5db7ce6e7e0373102d977905f2e207647910).codehash), "NOT_OWNER");
        if (!0x03 == (storage_map_a[var_a])) {
            require(!0x03 == (bytes1(storage_map_a[var_a])));
        }
        require(arg1 - (address(arg1)));
        if (storage_map_a[var_a]) {
            if (storage_map_a[var_a]) {
            }
        }
    }
    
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
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   eip712Domain() public view returns (uint256)
    function eip712Domain() public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(0x436f707957616c6c6574204d616e75616c205265696e7665737400000000001a == 0xff, CustomError_b3512b0c());
        require(!(bytes1(store_f)), CustomError_b3512b0c());
        require(bytes1(store_f) == ((store_f >> 0x01) < 0x20), CustomError_b3512b0c());
        require(!(bytes1(store_f)), CustomError_b3512b0c());
        require(0x01 == (bytes1(store_f)), CustomError_b3512b0c());
        require(0 < (store_f >> 0x01), CustomError_b3512b0c());
        require(((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) < var_d), CustomError_b3512b0c());
        uint248 var_d = var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f));
        require(0x3100000000000000000000000000000000000000000000000000000000000001 == 0xff, CustomError_b3512b0c());
        require(!(bytes1(store_g)), CustomError_b3512b0c());
        require(bytes1(store_g) == ((store_g >> 0x01) < 0x20), CustomError_b3512b0c());
        require(!(bytes1(store_g)), CustomError_b3512b0c());
        require(0x01 == (bytes1(store_g)), CustomError_b3512b0c());
        require(0 < (store_g >> 0x01), CustomError_b3512b0c());
        require(((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) < var_d), CustomError_b3512b0c());
        var_d = var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f));
        require(((var_d + 0x20) > 0xffffffffffffffff) | ((var_d + 0x20) < var_d), CustomError_b3512b0c());
        var_d = var_d + 0x20;
        return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, (uint248(0x1f + var_d.length) + (var_d + 0xe0) + 0x20) - var_d, block.chainid, address(this), 0, (uint248(0x1f + var_d.length) + (uint248(0x1f + var_d.length) + (var_d + 0xe0) + 0x20) + 0x20) - var_d, var_d.length, var_d.length, var_d.length);
        require(0x01 > 0x1f, CustomError_b3512b0c());
        require(0x1a > 0x1f, CustomError_b3512b0c());
    }
}