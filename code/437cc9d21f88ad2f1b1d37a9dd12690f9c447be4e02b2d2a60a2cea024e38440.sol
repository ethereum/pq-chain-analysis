// heimdall 0.9.2 (decompile), runtime code of 0x1cf734dd924b6ba1933421cec5a5f1f0eca5fed4, read at block 26,660,000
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
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_h;
    uint256 public feesAvailableForWithdraw;
    address public arbitrator;
    address public owner;
    bytes32 store_i;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_f;
    uint32 public requestCancellationMinimumTime;
    
    event SellerRequestedCancel(bytes32);
    event Created(bytes32);
    event CancelledByBuyer(bytes32);
    event SellerCancelDisabled(bytes32);
    event CancelledBySeller(bytes32);
    event Released(bytes32);
    event DisputeResolved(bytes32);
    
    /// @custom:selector    0xad3b1b47
    /// @custom:signature   withdrawFees(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function withdrawFees(address arg0, uint256 arg1) public {
        require(msg.sender == (address(owner)), "Must be owner");
        var_d = var_d;
        require(!(arg1 > feesAvailableForWithdraw), "Amount is higher than amount available");
        feesAvailableForWithdraw = feesAvailableForWithdraw - arg1;
        (bool success, bytes memory ret0) = address(arg0).transfer(arg1);
    }
    
    /// @custom:selector    0xe9600f12
    /// @custom:signature   release(bytes16 arg0, address arg1, address arg2, uint256 arg3, uint16 arg4) public returns (bool)
    /// @param              arg0 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint16", "bytes2", "int16"]
    function release(bytes16 arg0, address arg1, address arg2, uint256 arg3, uint16 arg4) public returns (bool) {
        require(address(arg1) == msg.sender, "Must be seller");
        uint256 var_e = var_e + 0x60;
        var_n = keccak256(var_o);
        require(bytes1(storage_map_c[var_n]));
        require(msg.sender == (address(requestCancellationMinimumTime)));
        var_n = keccak256(var_o);
        storage_map_c[var_n] = uint88(storage_map_c[var_n]);
        emit Released(keccak256(var_o));
        require(!arg3 < (arg3 - (address(0 + (var_t)) + ((arg3 * (uint16(arg4))) / 0x2710))));
        return 0x01;
        feesAvailableForWithdraw = (address(0 + (var_t)) + ((arg3 * (uint16(arg4))) / 0x2710)) + feesAvailableForWithdraw;
        (bool success, bytes memory ret0) = address(arg2).transfer(arg3 - (address(0 + (var_t)) + ((arg3 * (uint16(arg4))) / 0x2710)));
        return 0x01;
        var_n = keccak256(var_o);
        storage_map_c[var_n] = uint88(storage_map_c[var_n]);
        emit Released(keccak256(var_o));
        require(!arg3 < (arg3 - (address((tx.gasprice * 0xb5fc) + (var_t)) + ((arg3 * (uint16(arg4))) / 0x2710))));
        return 0x01;
        return 0;
    }
    
    /// @custom:selector    0xb0eefabe
    /// @custom:signature   setArbitrator(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setArbitrator(address arg0) public {
        require(msg.sender == (address(owner)), "Must be owner");
        var_d = var_d;
        arbitrator = (address(arg0)) | (uint96(arbitrator));
    }
    
    /// @custom:selector    0xf1e03d67
    /// @custom:signature   createEscrow(bytes16 arg0, address arg1, address arg2, uint256 arg3, uint16 arg4, uint32 arg5, uint32 arg6, uint8 arg7, bytes32 arg8, bytes32 arg9) public payable
    /// @param              arg0 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint16", "bytes2", "int16"]
    /// @param              arg5 ["uint32", "bytes4", "int32"]
    /// @param              arg6 ["uint32", "bytes4", "int32"]
    /// @param              arg7 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function createEscrow(bytes16 arg0, address arg1, address arg2, uint256 arg3, uint16 arg4, uint32 arg5, uint32 arg6, uint8 arg7, bytes32 arg8, bytes32 arg9) public payable {
        uint256 var_g = var_g + 0x7a;
        var_h = keccak256(var_i);
        var_j = 0x37;
        require(!(bytes1(storage_map_f[var_h])), "Trade already exists");
        var_l = 0x20;
        var_g = 0x40 + var_g;
        require(0x1c < 0x20);
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc < 0x20);
        require(var_j);
        require(address(var_af) == (address(requestCancellationMinimumTime)), "Must be relayer");
        require(block.timestamp < (uint32(arg6)), "Incorrect ether sent");
        require(!(msg.value == arg3), "Incorrect ether sent");
        require(!(!msg.value == arg3), "Incorrect ether sent");
        require(!(uint32(arg5)), "Incorrect ether sent");
        var_g = var_g + 0x60;
        var_h = keccak256(var_i);
        storage_map_f[var_h] = (address(uint224(uint248(storage_map_f[var_h]) | var_g.length) | (0x0100 * (uint32(var_aj))))) | (0x010000000000 * (address(var_ak)));
        emit Created(keccak256(var_i));
        var_g = var_g + 0x60;
        var_h = keccak256(var_i);
        storage_map_f[var_h] = (address(uint224(uint248(storage_map_f[var_h]) | var_g.length) | (0x0100 * (uint32(var_aj))))) | (0x010000000000 * (address(var_ak)));
        emit Created(keccak256(var_i));
        require(!(!msg.value > 0), "Incorrect ether sent");
    }
    
    /// @custom:selector    0x5c810f09
    /// @custom:signature   disableSellerCancel(bytes16 arg0, address arg1, address arg2, uint256 arg3, uint16 arg4) public returns (bool)
    /// @param              arg0 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint16", "bytes2", "int16"]
    function disableSellerCancel(bytes16 arg0, address arg1, address arg2, uint256 arg3, uint16 arg4) public returns (bool) {
        require(address(arg2) == msg.sender, "Must be buyer");
        uint256 var_e = var_e + 0x60;
        var_n = keccak256(var_o);
        require(bytes1(storage_map_c[var_n]));
        require(uint32(var_t));
        var_n = keccak256(var_o);
        storage_map_c[var_n] = uint224(storage_map_c[var_n]);
        emit SellerCancelDisabled(keccak256(var_o));
        require(!msg.sender == (address(requestCancellationMinimumTime)));
        return 0x01;
        var_n = keccak256(var_o);
        storage_map_c[var_n] = (address((storage_map_c[var_n] / 0x010000000000) + (0x7110 * tx.gasprice)) * 0x010000000000) | (address(storage_map_c[var_n]));
        return 0x01;
        return 0;
        return 0;
    }
    
    /// @custom:selector    0x24943c7d
    /// @custom:signature   resolveDispute(bytes16 arg0, address arg1, address arg2, uint256 arg3, uint16 arg4, uint8 arg5, bytes32 arg6, bytes32 arg7, uint8 arg8) public
    /// @param              arg0 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint16", "bytes2", "int16"]
    /// @param              arg5 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["bool", "uint8", "bytes1", "int8"]
    function resolveDispute(bytes16 arg0, address arg1, address arg2, uint256 arg3, uint16 arg4, uint8 arg5, bytes32 arg6, bytes32 arg7, uint8 arg8) public {
        require(msg.sender == (address(arbitrator)), "Must be arbitrator");
        var_b = 0x20;
        var_g = 0x40 + var_g;
        require(0x1c < 0x20);
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc < 0x20);
        require(var_x);
        require(address(var_y) == (address(arg2)), "Must be buyer or seller");
        require(!(!(address(var_y)) == (address(arg1))), "Must be buyer or seller");
        var_g = var_g + 0x60;
        uint256 var_ah = keccak256(var_p);
        var_g = var_g + 0x60;
        require(!(!bytes1(storage_map_g[var_ah])), "_buyerPercent must be 100 or lower");
        require(!(bytes1(arg8) > 0x64), "_buyerPercent must be 100 or lower");
        require(!arg3 < (arg3 - (address((0x8d04 * tx.gasprice) + (var_ap)))));
        feesAvailableForWithdraw = (address((0x8d04 * tx.gasprice) + (var_ap))) + feesAvailableForWithdraw;
        var_ah = keccak256(var_p);
        storage_map_g[var_ah] = uint88(storage_map_g[var_ah]);
        emit DisputeResolved(keccak256(var_p));
        require(!(bytes1(arg8)) > 0);
        require(!(((arg3 * (bytes1(arg8))) / 0x64) - (address((0x8d04 * tx.gasprice) + (var_ap))) - ((arg3 * (uint16(arg4))) / 0x2710)) > arg3);
        feesAvailableForWithdraw = ((arg3 * (uint16(arg4))) / 0x2710) + feesAvailableForWithdraw;
        (bool success, bytes memory ret0) = address(arg2).transfer(((arg3 * (bytes1(arg8))) / 0x64) - (address((0x8d04 * tx.gasprice) + (var_ap))) - ((arg3 * (uint16(arg4))) / 0x2710));
        require(!(bytes1(arg8)) < 0x64);
        (bool success, bytes memory ret0) = address(arg1).transfer((arg3 - (address((0x8d04 * tx.gasprice) + (var_ap)))) * (bytes1(0x64 - (arg8))) / 0x64);
    }
    
    /// @custom:selector    0x05b64993
    /// @custom:signature   setRequestCancellationMinimumTime(uint32 arg0) public
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function setRequestCancellationMinimumTime(uint32 arg0) public {
        require(msg.sender == (address(owner)), "Must be owner");
        var_d = var_d;
        requestCancellationMinimumTime = (uint224(requestCancellationMinimumTime)) | (0x010000000000000000000000000000000000000000 * (uint32(arg0)));
    }
    
    /// @custom:selector    0x6b407837
    /// @custom:signature   sellerRequestCancel(bytes16 arg0, address arg1, address arg2, uint256 arg3, uint16 arg4) public returns (bool)
    /// @param              arg0 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint16", "bytes2", "int16"]
    function sellerRequestCancel(bytes16 arg0, address arg1, address arg2, uint256 arg3, uint16 arg4) public returns (bool) {
        require(address(arg1) == msg.sender, "Must be seller");
        uint256 var_e = var_e + 0x60;
        var_n = keccak256(var_o);
        require(bytes1(storage_map_c[var_n]));
        require(0x01 == (uint32(var_o)));
        var_n = keccak256(var_o);
        storage_map_c[var_n] = (uint224(storage_map_c[var_n])) | (0x0100 * (uint32((requestCancellationMinimumTime / 0x010000000000000000000000000000000000000000) + block.timestamp)));
        emit SellerRequestedCancel(keccak256(var_o));
        require(!msg.sender == (address(requestCancellationMinimumTime)));
        return 0x01;
        var_n = keccak256(var_o);
        storage_map_c[var_n] = (address((storage_map_c[var_n] / 0x010000000000) + (0x7343 * tx.gasprice)) * 0x010000000000) | (address(storage_map_c[var_n]));
        return 0x01;
        return 0;
        return 0;
    }
    
    /// @custom:selector    0x2d83549c
    /// @custom:signature   escrows(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function escrows(bytes32 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return abi.encodePacked(!(!bytes1(storage_map_h[var_b])), uint32(storage_map_h[var_b] / 0x0100), address(storage_map_h[var_b] / 0x010000000000));
    }
    
    /// @custom:selector    0xda3e3397
    /// @custom:signature   approveToken(address arg0, address arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function approveToken(address arg0, address arg1, uint256 arg2) public {
        require(msg.sender == (address(owner)), "Must be owner");
        var_d = var_d;
        address var_b = address(arg1);
        require(address(arg0).code.length);
        (bool success, bytes memory ret0) = address(arg0).{ value: 0 ether }Unresolved_095ea7b3(var_b); // call
        require(!ret0.length < 0x20);
    }
    
    /// @custom:selector    0xe5994905
    /// @custom:signature   transferTokenFrom(address arg0, address arg1, address arg2, uint256 arg3) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function transferTokenFrom(address arg0, address arg1, address arg2, uint256 arg3) public {
        require(msg.sender == (address(owner)), "Must be owner");
        var_d = var_d;
        address var_b = address(arg1);
        require(address(arg0).code.length);
        (bool success, bytes memory ret0) = address(arg0).{ value: 0 ether }Unresolved_23b872dd(var_b); // call
        require(!ret0.length < 0x20);
    }
    
    /// @custom:selector    0xc4d66de8
    /// @custom:signature   initialize(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function initialize(address arg0) public {
        require(bytes1(store_i / 0x0100), "Contract instance has already been initialized");
        require(bytes1(store_i / 0x0100), "Contract instance has already been initialized");
        require(!(!bytes1(store_i / 0x0100)), "Contract instance has already been initialized");
        require(!(!bytes1(store_i / 0x0100)), "Contract instance has already been initialized");
        owner = (address(arg0)) | (uint96(owner));
        arbitrator = (address(arg0)) | (uint96(arbitrator));
        requestCancellationMinimumTime = 0x1c200000000000000000000000000000000000000000 | (uint224(address(address(arg0)) | (uint96(requestCancellationMinimumTime))));
        require(!(!bytes1(store_i / 0x0100)), "Contract instance has already been initialized");
        store_i = uint248(store_i);
        require(!(bytes1(store_i)), "Contract instance has already been initialized");
    }
    
    /// @custom:selector    0x6548e9bc
    /// @custom:signature   setRelayer(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setRelayer(address arg0) public {
        require(msg.sender == (address(owner)), "Must be owner");
        var_d = var_d;
        requestCancellationMinimumTime = (address(arg0)) | (uint96(requestCancellationMinimumTime));
    }
    
    /// @custom:selector    0x2cc9636c
    /// @custom:signature   buyerCancel(bytes16 arg0, address arg1, address arg2, uint256 arg3, uint16 arg4) public returns (bool)
    /// @param              arg0 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint16", "bytes2", "int16"]
    function buyerCancel(bytes16 arg0, address arg1, address arg2, uint256 arg3, uint16 arg4) public returns (bool) {
        require(address(arg2) == msg.sender, "Must be buyer");
        uint256 var_e = var_e + 0x60;
        var_n = keccak256(var_o);
        require(bytes1(storage_map_c[var_n]));
        require(msg.sender == (address(requestCancellationMinimumTime)));
        var_n = keccak256(var_o);
        storage_map_c[var_n] = uint88(storage_map_c[var_n]);
        emit CancelledByBuyer(keccak256(var_o));
        require(!arg3 < (arg3 - (address(0 + (var_t)) + ((arg3 * 0) / 0x2710))));
        return 0x01;
        feesAvailableForWithdraw = (address(0 + (var_t)) + ((arg3 * 0) / 0x2710)) + feesAvailableForWithdraw;
        (bool success, bytes memory ret0) = address(arg1).transfer(arg3 - (address(0 + (var_t)) + ((arg3 * 0) / 0x2710)));
        return 0x01;
        var_n = keccak256(var_o);
        storage_map_c[var_n] = uint88(storage_map_c[var_n]);
        emit CancelledByBuyer(keccak256(var_o));
        require(!arg3 < (arg3 - (address((tx.gasprice * 0xb4af) + (var_t)) + ((arg3 * 0) / 0x2710))));
        return 0x01;
        return 0;
    }
    
    /// @custom:selector    0x8eb4e0ad
    /// @custom:signature   batchRelay(bytes16[] arg0, address[] arg1, address[] arg2, uint256[] arg3, uint16[] arg4, uint128[] arg5, uint8[] arg6, bytes32[] arg7, bytes32[] arg8, uint8[] arg9) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function batchRelay(bytes16[] arg0, address[] arg1, address[] arg2, uint256[] arg3, uint16[] arg4, uint128[] arg5, uint8[] arg6, bytes32[] arg7, bytes32[] arg8, uint8[] arg9) public view returns (bytes memory) {
        require(!arg0 > 0x0100000000);
        require(!arg1 > 0x0100000000);
        require(!arg2 > 0x0100000000);
        require(!arg3 > 0x0100000000);
        require(!arg4 > 0x0100000000);
        require(!arg5 > 0x0100000000);
        require(!arg6 > 0x0100000000);
        require(!arg7 > 0x0100000000);
        require(!arg8 > 0x0100000000);
        require(!arg9 > 0x0100000000);
        var_a = var_a + (0x20 + (0x20 * (arg9)));
        var_a = var_a + (0x20 + (0x20 * var_a.length));
        require(!var_a.length);
        require(msg.sender == (address(requestCancellationMinimumTime)));
        require(!0 < (var_a.length * 0x20));
        return abi.encodePacked(0x20, var_a.length);
        require(var_a.length);
    }
    
    /// @custom:selector    0xf5537ede
    /// @custom:signature   transferToken(address arg0, address arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function transferToken(address arg0, address arg1, uint256 arg2) public {
        require(msg.sender == (address(owner)), "Must be owner");
        var_d = var_d;
        address var_b = address(arg1);
        require(address(arg0).code.length);
        (bool success, bytes memory ret0) = address(arg0).{ value: 0 ether }Unresolved_a9059cbb(var_b); // call
        require(!ret0.length < 0x20);
    }
    
    /// @custom:selector    0x35adc0c5
    /// @custom:signature   sellerCancel(bytes16 arg0, address arg1, address arg2, uint256 arg3, uint16 arg4) public returns (bool)
    /// @param              arg0 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint16", "bytes2", "int16"]
    function sellerCancel(bytes16 arg0, address arg1, address arg2, uint256 arg3, uint16 arg4) public returns (bool) {
        require(address(arg1) == msg.sender, "Must be seller");
        uint256 var_e = var_e + 0x60;
        var_n = keccak256(var_o);
        require(bytes1(storage_map_c[var_n]));
        require(!(uint32(var_o)) > 0x01);
        require(!(uint32(var_o)) > block.timestamp);
        return 0;
        require(msg.sender == (address(requestCancellationMinimumTime)));
        var_n = keccak256(var_o);
        storage_map_c[var_n] = uint88(storage_map_c[var_n]);
        emit CancelledBySeller(keccak256(var_o));
        require(!arg3 < (arg3 - (address(0 + (var_u)) + ((arg3 * 0) / 0x2710))));
        return 0x01;
        feesAvailableForWithdraw = (address(0 + (var_u)) + ((arg3 * 0) / 0x2710)) + feesAvailableForWithdraw;
        (bool success, bytes memory ret0) = address(arg1).transfer(arg3 - (address(0 + (var_u)) + ((arg3 * 0) / 0x2710)));
        return 0x01;
        var_n = keccak256(var_o);
        storage_map_c[var_n] = uint88(storage_map_c[var_n]);
        emit CancelledBySeller(keccak256(var_o));
        require(!arg3 < (arg3 - (address((tx.gasprice * 0xb6df) + (var_u)) + ((arg3 * 0) / 0x2710))));
        return 0x01;
        require(uint32(var_o) > 0x01);
        return 0;
        return 0;
    }
    
    /// @custom:selector    0x13af4035
    /// @custom:signature   setOwner(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setOwner(address arg0) public {
        require(msg.sender == (address(owner)), "Must be owner");
        var_d = var_d;
        owner = (address(arg0)) | (uint96(owner));
    }
}