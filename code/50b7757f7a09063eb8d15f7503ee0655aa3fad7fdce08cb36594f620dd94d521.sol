// heimdall 0.9.2 (decompile), runtime code of 0xd1ad1336e4671f6d0f8fd20d6bf9d27eaa42b5c3, read at block 26,590,000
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
    uint256 public constant attestor = 65431055252528801609211142048543285605199348076;
    uint256 public constant keeper = 1249632335729078017485318591492141691811191204070;
    uint256 public constant TYPEHASH = 14642922684580548757040819773764116518707201321009282044047067806723186641924;
    uint256 public constant receiverHash = 38504664959248268679046408295874616018479859962508240874421811059436330379337;
    uint256 public constant feeReceiver = 233296259510488324561318481424209688953876674832;
    uint256 public constant FEE_BPS = 500;
    uint256 public constant permit2 = 180847076211518657644945212059388835;
    
    mapping(bytes32 => bytes32) storage_map_e;
    bytes32 store_a;
    bytes32 store_h;
    mapping(bytes32 => bytes32) storage_map_b;
    bytes32 store_g;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_f;
    
    event Event_df83bf11();
    event KeeperFunded(address, uint256);
    event Event_d31a5482();
    error CustomError_00000000();
    event GasRefunded(address, uint256);
    event GasFunded(address, uint256);
    
    /// @custom:selector    0x2852aebe
    /// @custom:signature   Unresolved_2852aebe() public returns (uint256)
    function Unresolved_2852aebe() public returns (uint256) {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(!msg.value, "TRANSFER_FAILED");
        (bool success, bytes memory ret0) = address(0xdae373b222cf7ca4f3701f7961cf6342073228e6).transfer(msg.value);
        require(!ret0.length, "TRANSFER_FAILED");
        emit KeeperFunded(msg.sender, msg.value);
        store_a = 0x01;
        return ;
        require(ret0.length > 0xffffffffffffffff, "ZERO_AMOUNT");
        require(((var_g + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_g + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_g), "ZERO_AMOUNT");
        emit KeeperFunded(msg.sender, msg.value);
        store_a = 0x01;
        return ;
    }
    
    /// @custom:selector    0x91657544
    /// @custom:signature   withdrawGas(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function withdrawGas(uint256 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, "INVALID_AMOUNT");
        require(store_a == 0x02, "INVALID_AMOUNT");
        store_a = 0x02;
        require(arg0, "INVALID_AMOUNT");
        address var_a = msg.sender;
        require(!(!arg0 > storage_map_b[var_a]), "INVALID_AMOUNT");
        var_a = msg.sender;
        require((storage_map_b[var_a] - arg0) > storage_map_b[var_a], "TRANSFER_FAILED");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_b[var_a] = storage_map_b[var_a] - arg0;
        require(!arg0, "TRANSFER_FAILED");
        (bool success, bytes memory ret0) = address(msg.sender).transfer(arg0);
        require(!ret0.length, "TRANSFER_FAILED");
        emit GasRefunded(msg.sender, arg0);
        store_a = 0x01;
        return ;
        require(ret0.length > 0xffffffffffffffff, "INVALID_AMOUNT");
        require(((var_h + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_h + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_h), "INVALID_AMOUNT");
        emit GasRefunded(msg.sender, arg0);
        store_a = 0x01;
        return ;
        require(!arg0, "INVALID_AMOUNT");
    }
    
    /// @custom:selector    0x9e317f12
    /// @custom:signature   nonces(bytes32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function nonces(bytes32 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return storage_map_b[var_a];
    }
    
    /// @custom:selector    0x25a51718
    /// @custom:signature   Unresolved_25a51718(uint256 arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_25a51718(uint256 arg0, uint256 arg1) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        var_a = arg1;
        return storage_map_b[var_a];
    }
    
    /// @custom:selector    0x5c584c88
    /// @custom:signature   feeCredit(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function feeCredit(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_b[var_a];
    }
    
    /// @custom:selector    0xa4f0e6db
    /// @custom:signature   key(address arg0, uint256 arg1) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function key(address arg0, uint256 arg1) public pure returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(((var_d + 0x60) > 0xffffffffffffffff) | ((var_d + 0x60) < var_d));
        return keccak256(var_h);
    }
    
    /// @custom:selector    0x6fa80387
    /// @custom:signature   remit(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function remit(address arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(store_a == 0x02, "INVALID_REMIT");
        store_a = 0x02;
        require(0x5520de38f8534d2257cf43eed4da40e4bce738918ef5441c3b72e1a4bfe76849 == address(0x28dd5db7ce6e7e0373102d977905f2e207647910).codehash, "INVALID_REMIT");
        require(arg1, "INVALID_REMIT");
        address var_a = address(arg0);
        require(!(!arg1 > storage_map_b[var_a]), "INVALID_REMIT");
        var_a = address(arg0);
        require((storage_map_b[var_a] - arg1) > storage_map_b[var_a], CustomError_5274afe7());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_b[var_a] = storage_map_b[var_a] - arg1;
        require(!arg1, CustomError_5274afe7());
        require(address(arg0), CustomError_5274afe7());
        var_a = 0xa9059cbb00000000000000000000000000000000000000000000000000000000;
        var_g = 0x28dd5db7ce6e7e0373102d977905f2e207647910;
        uint256 var_h = arg1;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(var_g, var_h); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        emit Event_df83bf11(address(arg0), 0x28dd5db7ce6e7e0373102d977905f2e207647910, arg1);
        store_a = 0x01;
        return ;
        require(bytes1(!success));
        var_i = var_i;
        require(!((!ret0.length) & (address(arg0).code.length) & (success)), CustomError_5274afe7());
        emit Event_df83bf11(address(arg0), 0x28dd5db7ce6e7e0373102d977905f2e207647910, arg1);
        store_a = 0x01;
        return ;
        (bool success, bytes memory ret0) = address(0x28dd5db7ce6e7e0373102d977905f2e207647910).transfer(arg1);
        require(!ret0.length, "TRANSFER_FAILED");
        emit Event_df83bf11(address(arg0), 0x28dd5db7ce6e7e0373102d977905f2e207647910, arg1);
        store_a = 0x01;
        return ;
        require(ret0.length > 0xffffffffffffffff, "INVALID_REMIT");
        require(((var_i + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_i + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_i), "INVALID_REMIT");
        emit Event_df83bf11(address(arg0), 0x28dd5db7ce6e7e0373102d977905f2e207647910, arg1);
        store_a = 0x01;
        return ;
        require(!arg1, "INVALID_REMIT");
    }
    
    /// @custom:selector    0x3ee77fcd
    /// @custom:signature   Unresolved_3ee77fcd(address arg0, uint256 arg1, bool arg2, uint32 arg3, uint48 arg4, uint16 arg5, address arg6, address arg7, address arg8, uint256 arg9) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg3 ["uint32", "bytes4", "int32"]
    /// @param              arg4 ["uint48", "bytes6", "int48"]
    /// @param              arg5 ["uint16", "bytes2", "int16"]
    /// @param              arg6 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg7 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg8 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_3ee77fcd(address arg0, uint256 arg1, bool arg2, uint32 arg3, uint48 arg4, uint16 arg5, address arg6, address arg7, address arg8, uint256 arg9) public payable returns (uint256) {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0140);
        require(arg0 - (address(arg0)));
        require(arg2 - (bytes1(arg2)));
        require(arg3 - (uint32(arg3)));
        require(arg4 - (uint48(arg4)));
        require(arg5 - (uint16(arg5)));
        require(arg6 - (address(arg6)));
        require(arg7 - (address(arg7)));
        require(arg8 - (address(arg8)));
        require(arg9 - arg9);
        require(store_a == 0x02, "NOT_OWNER");
        store_a = 0x02;
        require(((var_c + 0x80) > 0xffffffffffffffff) | ((var_c + 0x80) < var_c), "NOT_OWNER");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_c = var_c + 0x80;
        require(!(!bytes1(storage_map_b[var_a])), "NOT_OWNER");
        require(address(arg0).codehash == (storage_map_c[var_a]), "NOT_OWNER");
        require(!(address(arg0).codehash == (storage_map_c[var_a])), "NOT_OWNER");
        require(!(bytes1(arg2) > 0x03), "INVALID_POLICY");
        require(!(bytes1(arg2) > 0x03), "INVALID_POLICY");
        require(!(bytes1(arg2) > 0x03), "INVALID_POLICY");
        require(!(bytes1(arg2) > 0x03), "INVALID_POLICY");
        require(!(bytes1(arg2) > 0x03), "INVALID_POLICY");
        require(!(bytes1(arg2) > 0x03), "INVALID_POLICY");
        require(!(bytes1(arg2) > 0x03), "INVALID_POLICY");
        require(!(bytes1(arg2) > 0x03), "INVALID_POLICY");
        require(!(bytes1(arg2) > 0x03), "INVALID_POLICY");
        require(!(!(bytes1(arg2)) > 0x03), "INVALID_POLICY");
        require(((var_c + 0x60) > 0xffffffffffffffff) | ((var_c + 0x60) < var_c), "INVALID_POLICY");
        var_c = var_c + 0x60;
        var_a = keccak256(var_o);
        require((uint64(storage_map_e[var_a]) + 0x01) > 0xffffffffffffffff, "INVALID_POLICY");
        require(((var_c + 0x0180) > 0xffffffffffffffff) | ((var_c + 0x0180) < var_c), "INVALID_POLICY");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = var_c + 0x0180;
        var_a = keccak256(var_o);
        storage_map_b[var_a] = (uint208(uint56(storage_map_b[var_a]) | (address(var_c.length))) | (bytes1(var_ab << 0xa0)) | (uint32(var_ac << 0xa8))) | (uint48(var_ad << 0xc8));
        storage_map_c[var_a] = (uint208(storage_map_c[var_a])) | (uint48(var_ae));
        storage_map_c[var_a] = (uint208(storage_map_c[var_a])) | (uint48(var_af << 0x30));
        storage_map_c[var_a] = (uint112(storage_map_c[var_a]) | (uint16(var_ag << 0x60))) | (address(var_ah << 0x70));
        storage_map_d[var_a] = (address(var_ai << 0x80)) | (address(var_aj));
        storage_map_f[var_a] = (uint192(storage_map_f[var_a])) | (uint64(var_ak));
        storage_map_f[var_a] = (uint248(storage_map_f[var_a])) | (bytes1((var_al) << 0x40));
        var_a = keccak256(var_o);
        require(storage_map_b[var_a] == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, "INVALID_POLICY");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_b[var_a] = 0x01 + storage_map_b[var_a];
        require(msg.value, "INVALID_POLICY");
        var_a = msg.sender;
        require(storage_map_b[var_a] > (storage_map_b[var_a] + msg.value), "INVALID_POLICY");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_b[var_a] = storage_map_b[var_a] + msg.value;
        emit GasFunded(msg.sender, msg.value);
        emit Event_d31a5482(msg.sender, address(arg0), arg1, uint64(storage_map_e[var_a] + 0x01), arg9);
        var_a = var_a;
        store_a = 0x01;
        return ;
        emit Event_d31a5482(msg.sender, address(arg0), arg1, uint64(storage_map_e[var_a] + 0x01), arg9);
        store_a = 0x01;
        return ;
        require(!(!address(arg7)), "INVALID_POLICY");
        require(!(address(arg7)), "INVALID_POLICY");
        if (!(address(arg6)) < 0x0f4240) {
        }
        if (uint16(arg5)) {
            if (uint16(arg5)) {
            }
        }
        if (block.timestamp > (block.timestamp + 0x01e28500)) {
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            if (uint48(arg4) > block.timestamp) {
                if (uint48(arg4) > block.timestamp) {
                }
            }
            if (!(uint32(arg3)) < 0x0384) {
                require(block.timestamp > (block.timestamp + 0x01e28500));
            }
        }
        uint256 var_j = arg1;
        (bool success, bytes memory ret0) = address(arg0).ownerOf(var_j); // staticcall
        if (0x20 > ret0.length) {
        }
        require(!(!bytes1(storage_map_b[var_a])), "NOT_OWNER");
        require(!(bytes1(storage_map_b[var_a])), "NOT_OWNER");
    }
    
    /// @custom:selector    0x14854c97
    /// @custom:signature   Unresolved_14854c97(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint64 arg4, address arg5, address arg6, address arg7, address arg8, address arg9, uint48 arg10, uint16 arg11, uint256 arg12) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint64", "bytes8", "int64"]
    /// @param              arg5 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg6 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg7 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg8 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg9 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg10 ["uint48", "bytes6", "int48"]
    /// @param              arg11 ["uint16", "bytes2", "int16"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    function Unresolved_14854c97(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint64 arg4, address arg5, address arg6, address arg7, address arg8, address arg9, uint48 arg10, uint16 arg11, uint256 arg12) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x01a0);
        require(0x0180 > (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length));
        require(arg12 > 0xffffffffffffffff);
        require(!(arg12 + 0x23) < msg.data.length);
        require(arg12 > 0xffffffffffffffff);
        require(((arg12 + (arg12)) + 0x24) > msg.data.length);
        require(store_a == 0x02);
        store_a = 0x02;
        require(arg1 - (address(arg1)));
        require(((var_e + 0x60) > 0xffffffffffffffff) | ((var_e + 0x60) < var_e));
        uint256 var_e = var_e + 0x60;
        require(arg1 - (address(arg1)));
        require(((var_e + 0x80) > 0xffffffffffffffff) | ((var_e + 0x80) < var_e));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_e = var_e + 0x80;
        require(msg.sender == 0xdae373b222cf7ca4f3701f7961cf6342073228e6);
        require(bytes1(storage_map_e[var_a] >> 0x40));
        require(arg0 - (address(arg0)));
        require(address(arg0) == (address(storage_map_b[var_a])), "NOT_AUTHORIZED");
        require(address(arg0) == (address(storage_map_b[var_a])), "NOT_AUTHORIZED");
        require(address(arg0) == (address(storage_map_b[var_a])), "NOT_AUTHORIZED");
        require(address(arg0) == (address(storage_map_b[var_a])), "NOT_AUTHORIZED");
        require(address(arg0) == (address(storage_map_b[var_a])), "NOT_AUTHORIZED");
        require(address(arg0) == (address(storage_map_b[var_a])), "NOT_AUTHORIZED");
        require(address(arg0) == (address(storage_map_b[var_a])), "NOT_AUTHORIZED");
        require(!(address(arg0) == (address(storage_map_b[var_a]))), "NOT_AUTHORIZED");
        var_a = keccak256(var_g);
        require(storage_map_b[var_a] == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, "INVALID_JOB");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_b[var_a] = 0x01 + storage_map_b[var_a];
        require(arg3 == storage_map_b[var_a], "INVALID_JOB");
        require(arg3 == storage_map_b[var_a], "INVALID_JOB");
        require(arg3 == storage_map_b[var_a], "INVALID_JOB");
        require(arg3 == storage_map_b[var_a], "INVALID_JOB");
        require(arg3 == storage_map_b[var_a], "INVALID_JOB");
        require(arg3 == storage_map_b[var_a], "INVALID_JOB");
        require(arg3 == storage_map_b[var_a], "INVALID_JOB");
        require(arg3 == storage_map_b[var_a], "INVALID_JOB");
        require(!(arg3 == storage_map_b[var_a]), "INVALID_JOB");
        require(arg11 - (uint16(arg11)));
        require(uint16(arg11));
        require(arg11 - (uint16(arg11)));
        require(uint16(arg11) == 0x01f4);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg4 - (uint64(arg4)));
        require(arg5 - (address(arg5)));
        require(arg6 - (address(arg6)));
        require(arg7 - (address(arg7)));
        require(arg8 - (address(arg8)));
        require(arg9 - (address(arg9)));
        require(arg10 - (uint48(arg10)));
        require(arg11 - (uint16(arg11)));
        if (((var_e + 0x01c0) > 0xffffffffffffffff) | ((var_e + 0x01c0) < var_e)) {
            var_e = var_e + 0x01c0;
            require(((var_e + 0x01c0) > 0xffffffffffffffff) | ((var_e + 0x01c0) < var_e));
            require(0xd1ad1336e4671f6d0f8fd20d6bf9d27eaa42b5c3 == address(this));
            require(!block.chainid == 0x01);
            var_e = var_e + 0xc0;
            require(((var_e + 0xc0) > 0xffffffffffffffff) | ((var_e + 0xc0) < var_e));
            require(arg12 > 0xffffffffffffffff);
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(arg12 > 0xffffffffffffffff);
        }
        require(!(uint16(arg11)) == 0x01f4);
        require(0 == (!uint48(storage_map_c[var_a] >> 0x30)));
        require((block.timestamp - (uint48(storage_map_c[var_a] >> 0x30))) > block.timestamp);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(arg5 - (address(arg5)));
        require(!(!uint48(storage_map_c[var_a] >> 0x30)), "NOT_DUE");
        require((block.timestamp - (uint48(storage_map_c[var_a] >> 0x30))) > block.timestamp, "NOT_DUE");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!((block.timestamp - (uint48(storage_map_c[var_a] >> 0x30))) < 0x0384), "NOT_DUE");
        require(!(!(block.timestamp - (uint48(storage_map_c[var_a] >> 0x30))) < 0x0384), "NOT_DUE");
        if (storage_map_b[var_a] >> 0xa0) {
            if ((storage_map_b[var_a] >> 0xa0) - 0x01) {
                require(bytes1(storage_map_b[var_a] >> 0xa0), "INVALID_ATTESTATION");
                require(bytes1(storage_map_b[var_a] >> 0xa0) - 0x01, "INVALID_ATTESTATION");
            }
            require(0x02 - (bytes1(storage_map_b[var_a] >> 0xa0)), "INVALID_ATTESTATION");
        }
        require(!(uint16(arg11)), "INVALID_ATTESTATION");
        require(!(!uint16(arg11)), "INVALID_ATTESTATION");
        var_a = block.timestamp / 0x015180;
        require(arg9 - (address(arg9)));
        require(storage_map_b[var_a] > (storage_map_b[var_a] + (address(arg9))));
        require(arg6 - (address(arg6)));
        require(!(!address(arg6)), "INVALID_JOB");
        require(!(!address(arg6)), "INVALID_JOB");
        require(!(!address(arg6)), "INVALID_JOB");
        require(!(!address(arg6)), "INVALID_JOB");
        require(!(!address(arg6)), "INVALID_JOB");
        require(!(address(arg6)), "INVALID_JOB");
        require(arg10 - (uint48(arg10)));
        require(block.timestamp > (block.timestamp + 0x78));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(arg10 - (uint48(arg10)));
        if (!(uint48(arg10)) < block.timestamp) {
            if (!(uint48(arg10)) < block.timestamp) {
            }
        }
        require(arg1 - (address(arg1)));
        uint256 var_n = arg2;
        (bool success, bytes memory ret0) = address(arg1).ownerOf(var_n); // staticcall
        if (0x20 > ret0.length) {
        }
        require(0x5520de38f8534d2257cf43eed4da40e4bce738918ef5441c3b72e1a4bfe76849 == address(0x28dd5db7ce6e7e0373102d977905f2e207647910).codehash, "NOT_AUTHORIZED");
        require(!(0x5520de38f8534d2257cf43eed4da40e4bce738918ef5441c3b72e1a4bfe76849 == address(0x28dd5db7ce6e7e0373102d977905f2e207647910).codehash), "NOT_AUTHORIZED");
        if (!0x03 == (var_e.length)) {
            if (0x03 == (var_e.length)) {
            }
            if (var_e.length) {
                require(!0x03 == (bytes1(var_e.length)));
            }
        }
        require(arg4 - (uint64(arg4)));
        if (!(uint48(storage_map_b[var_a] >> 0xc8)) < block.timestamp) {
            if (!(uint48(storage_map_b[var_a] >> 0xc8)) < block.timestamp) {
            }
        }
        if (storage_map_e[var_a] >> 0x40) {
        }
    }
    
    /// @custom:selector    0xddbfd8ef
    /// @custom:signature   policies(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function policies(bytes32 arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return abi.encodePacked(address(storage_map_b[var_a]), bytes1(storage_map_b[var_a] >> 0xa0), uint32(storage_map_b[var_a] >> 0xa8), uint48(storage_map_b[var_a] >> 0xc8), uint48(storage_map_c[var_a]), uint48(storage_map_c[var_a] >> 0x30), uint16(storage_map_c[var_a] >> 0x60), address(storage_map_c[var_a] >> 0x70), address(storage_map_d[var_a]), (storage_map_d[var_a]) >> 0x80, uint64(storage_map_e[var_a]), (bytes1(storage_map_e[var_a] >> 0x40)));
    }
    
    /// @custom:selector    0x82203684
    /// @custom:signature   pause(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function pause(address arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(store_a == 0x02, "NOT_OWNER");
        store_a = 0x02;
        require(((var_e + 0x60) > 0xffffffffffffffff) | ((var_e + 0x60) < var_e), "NOT_OWNER");
        var_a = keccak256(var_g);
        require(!(msg.sender == (address(storage_map_b[var_a]))), "NOT_OWNER");
        var_a = keccak256(var_g);
        storage_map_e[var_a] = uint248(storage_map_e[var_a]);
        var_a = keccak256(var_g);
        require(uint64(storage_map_e[var_a]) == 0xffffffffffffffff, CustomError_3ee5aeb5());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_e[var_a] = (uint192(storage_map_e[var_a])) | (uint64(storage_map_e[var_a] + 0x01));
        var_a = keccak256(var_g);
        require(storage_map_b[var_a] == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_3ee5aeb5());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_b[var_a] = 0x01 + storage_map_b[var_a];
        var_a = keccak256(var_g);
        emit Event_d31a5482(msg.sender, address(arg0), arg1, uint64(storage_map_e[var_a]), 0);
        store_a = 0x01;
        return ;
    }
    
    /// @custom:selector    0x894912ac
    /// @custom:signature   Unresolved_894912ac(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_894912ac(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_b[var_a];
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   eip712Domain() public view returns (uint256)
    function eip712Domain() public view returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(0x436f707957616c6c6574204175746f636f6d706f756e64000000000000000017 == 0xff, CustomError_b3512b0c());
        require(!(bytes1(store_g)), CustomError_b3512b0c());
        require(bytes1(store_g) == ((store_g >> 0x01) < 0x20), CustomError_b3512b0c());
        require(!(bytes1(store_g)), CustomError_b3512b0c());
        require(0x01 == (bytes1(store_g)), CustomError_b3512b0c());
        require(0 < (store_g >> 0x01), CustomError_b3512b0c());
        require(((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) < var_d), CustomError_b3512b0c());
        uint248 var_d = var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f));
        require(0x3100000000000000000000000000000000000000000000000000000000000001 == 0xff, CustomError_b3512b0c());
        require(!(bytes1(store_h)), CustomError_b3512b0c());
        require(bytes1(store_h) == ((store_h >> 0x01) < 0x20), CustomError_b3512b0c());
        require(!(bytes1(store_h)), CustomError_b3512b0c());
        require(0x01 == (bytes1(store_h)), CustomError_b3512b0c());
        require(0 < (store_h >> 0x01), CustomError_b3512b0c());
        require(((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) < var_d), CustomError_b3512b0c());
        var_d = var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f));
        require(((var_d + 0x20) > 0xffffffffffffffff) | ((var_d + 0x20) < var_d), CustomError_b3512b0c());
        var_d = var_d + 0x20;
        return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, (uint248(0x1f + var_d.length) + (var_d + 0xe0) + 0x20) - var_d, block.chainid, address(this), 0, (uint248(0x1f + var_d.length) + (uint248(0x1f + var_d.length) + (var_d + 0xe0) + 0x20) + 0x20) - var_d, var_d.length, var_d.length, var_d.length);
        require(0x01 > 0x1f, CustomError_b3512b0c());
        require(0x17 > 0x1f, CustomError_b3512b0c());
    }
    
    /// @custom:selector    0xe4c0b6fa
    /// @custom:signature   fundGas() public payable returns (uint256)
    function fundGas() public payable returns (uint256) {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(store_a == 0x02, "ZERO_AMOUNT");
        store_a = 0x02;
        require(!msg.value, "ZERO_AMOUNT");
        address var_a = msg.sender;
        require(storage_map_b[var_a] > (storage_map_b[var_a] + msg.value), "ZERO_AMOUNT");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_b[var_a] = storage_map_b[var_a] + msg.value;
        emit GasFunded(msg.sender, msg.value);
        store_a = 0x01;
        return ;
    }
}