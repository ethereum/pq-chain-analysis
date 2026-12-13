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
    uint256 public constant entrypoint = 150797238586684342137401109178576904242;
    
    uint256[] storage_map_b; // storage slot: 0x389a75e1
    address public unresolved_8da5cb5b; // storage slot: 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff74873927
    address store_d; // storage slot: 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff74873927
    
    mapping(address => bytes) storage_map_c; // storage slot: 0x00
    
    error CustomError_00000000();
    event Event_0f5554e2();
    event Event_8be0079c();
    event OwnershipHandoverCanceled(address);
    event OwnershipHandoverRequested(address);
    
    /// @custom:selector    0x0396cb60
    /// @custom:signature   addStake(uint32 arg0) public payable
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function addStake(uint32 arg0) public payable {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_82b42900());
        require(address(0x71727de22e5e9d8baf0edac6f37da032).code.length);
        (bool success, bytes memory ret0) = address(0x71727de22e5e9d8baf0edac6f37da032).Unresolved_0396cb60{ value: msg.value }(arg0); // call
        require(success);
    }
    
    /// @custom:selector    0x54d1f13d
    /// @custom:signature   cancelOwnershipHandover() public payable
    function cancelOwnershipHandover() public payable {
        storage_map_b[0] = 0;
        emit OwnershipHandoverCanceled(msg.sender);
    }
    
    /// @custom:selector    0xf04e283e
    /// @custom:signature   completeOwnershipHandover(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function completeOwnershipHandover(address arg0) public payable {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_82b42900());
        require(block.timestamp <= storage_map_b[0], CustomError_6f5e8818());
        storage_map_b[0] = 0;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
        unresolved_8da5cb5b = arg0;
    }
    
    /// @custom:selector    0xb0536a53
    /// @custom:signature   isIssuerActive(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isIssuerActive(address arg0) public view returns (bool) {
        require(true);
        if (storage_map_c[arg0].field_0) {
            return storage_map_c[arg0].field_0;
        } else {
            if (uint48(uint32(var_h)) + uint48(var_i) <= 0xffffffffffff) {
                return uint48(uint48(uint32(var_h)) + uint48(var_i)) > block.timestamp;
            }
        }
    }
    
    /// @custom:selector    0x38a7543e
    /// @custom:signature   issuers(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function issuers(address arg0) public view returns (bool) {
        require(true);
        return abi.encodePacked(storage_map_c[arg0].field_0, uint32(storage_map_c[arg0] / 0x0100), uint48(storage_map_c[arg0] / 0x010000000000));
    }
    
    /// @custom:selector    0xfee81cf4
    /// @custom:signature   ownershipHandoverExpiresAt(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function ownershipHandoverExpiresAt(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_b[0];
    }
    
    /// @custom:selector    0x47bc7093
    /// @custom:signature   removeIssuer(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function removeIssuer(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_82b42900());
        require(storage_map_c[arg0].field_0, "VoucherPaymaster: issuer not active");
        storage_map_c[arg0] = 0x010000000000 * uint48(block.timestamp) | 0xffffffffffffffffffffffffffffffffffffffffff000000000000ffffffff00 & storage_map_c[arg0];
        emit Event_0f5554e2(arg0, 0, uint32((0x010000000000 * uint48(block.timestamp) | 0xffffffffffffffffffffffffffffffffffffffffff000000000000ffffffff00 & storage_map_c[arg0]) / 0x0100), uint48((0x010000000000 * uint48(block.timestamp) | 0xffffffffffffffffffffffffffffffffffffffffff000000000000ffffffff00 & storage_map_c[arg0]) / 0x010000000000));
    }
    
    /// @custom:selector    0x25692962
    /// @custom:signature   requestOwnershipHandover() public payable
    function requestOwnershipHandover() public payable {
        storage_map_b[0] = block.timestamp + 0x02a300;
        emit OwnershipHandoverRequested(msg.sender);
    }
    
    /// @custom:selector    0xbb9fe6bf
    /// @custom:signature   unlockStake() public
    function unlockStake() public {
        require(msg.sender == unresolved_8da5cb5b, CustomError_82b42900());
        require(address(0x71727de22e5e9d8baf0edac6f37da032).code.length);
        (bool success, bytes memory ret0) = address(0x71727de22e5e9d8baf0edac6f37da032).unlockStake{ value: 0 }(); // call
        require(success);
    }
    
    /// @custom:selector    0x52b7512c
    /// @custom:signature   Unresolved_52b7512c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_52b7512c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public returns (bytes memory) {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0 + 0xe0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]]);
        uint256 var_b = var_b + 0x80;
        uint256 var_c = msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]) + 0x5a:0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]) + 0x5a + 0x41];
        if (arg2 <= msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]) + 0x34]) {
            require(0x04 + arg0 + 0x20 - (0x04 + arg0) >= 0x20);
            require(msg.data[0x04 + arg0] == address(msg.data[0x04 + arg0]));
            require(msg.data[0x04 + arg0 + 0x40] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]]);
            require(msg.data[0x04 + arg0 + 0x60] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]);
            uint256 var_d = msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]):0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]) + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]];
            uint256 var_b = var_b + 0x0120;
            uint256 var_b = 0x9a + var_b;
            if (var_d - 0x40) {
                (bool success, bytes memory ret0) = address(0).Unresolved_65f63cc0(var_u, var_v); // staticcall
                require(ret0.length, CustomError_8baa579f());
                uint256 var_b = var_b + 0x60;
            } else {
                require(ret0.length, CustomError_8baa579f());
            }
        } else {
            return abi.encodePacked(0x40, 0x01, var_d);
        }
    }
    
    /// @custom:selector    0x52fb3143
    /// @custom:signature   Unresolved_52fb3143(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_52fb3143(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public pure returns (uint256) {
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x20 - (0x04 + arg0) >= 0x20);
        require(msg.data[0x04 + arg0] == address(msg.data[0x04 + arg0]));
        require(msg.data[0x04 + arg0 + 0x40] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]]);
        require(msg.data[0x04 + arg0 + 0x60] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]);
        uint256 var_b = msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]):0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]) + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]];
        uint256 var_a = var_a + 0x0120;
        return keccak256(memory[var_a + 0x20:var_a + 0x20 + var_b]);
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable
    function Unresolved_715018a6() public payable {
        require(msg.sender == unresolved_8da5cb5b, CustomError_82b42900());
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
        unresolved_8da5cb5b = 0;
    }
    
    /// @custom:selector    0x7c627b21
    /// @custom:signature   Unresolved_7c627b21(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_7c627b21(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure {
        require(arg0 < 0x03);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x90faab7d
    /// @custom:signature   Unresolved_90faab7d(uint256 arg0, uint256 arg1, uint48 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint48", "bytes6", "int48"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_90faab7d(uint256 arg0, uint256 arg1, uint48 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public view returns (uint256) {
        require(arg0 <= 0xffffffffffffffff);
        require(true);
        require(0x04 + arg0 + 0x20 - (0x04 + arg0) >= 0x20);
        require(msg.data[0x04 + arg0] == address(msg.data[0x04 + arg0]));
        require(msg.data[0x04 + arg0 + 0x40] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]]);
        require(msg.data[0x04 + arg0 + 0x60] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]);
        uint256 var_b = msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]):0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]) + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]];
        uint256 var_a = var_a + 0x0120;
        uint256 var_a = 0x9a + var_a;
        return keccak256(memory[0x20 + var_a:0x20 + var_a + var_b]);
    }
    
    /// @custom:selector    0xd0e30db0
    /// @custom:signature   Unresolved_d0e30db0() public payable
    function Unresolved_d0e30db0() public payable {
        require(address(0x71727de22e5e9d8baf0edac6f37da032).code.length);
        (bool success, bytes memory ret0) = address(0x71727de22e5e9d8baf0edac6f37da032).Unresolved_b760faf9{ value: msg.value }(address(this)); // call
        require(success);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_82b42900());
        require(arg0 << 0x60, CustomError_7448fbae());
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
        unresolved_8da5cb5b = arg0;
    }
    
    /// @custom:selector    0xfb2a7e83
    /// @custom:signature   Unresolved_fb2a7e83(address arg0, uint32 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    function Unresolved_fb2a7e83(address arg0, uint32 arg1) public {
        require(true);
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_82b42900());
        require(!storage_map_c[arg0].field_0, "VoucherPaymaster: issuer already active");
        storage_map_c[arg0] = uint48(var_g) * 0x010000000000 | 0xffffffffffffffffffffffffffffffffffffffffff000000000000ffffffffff & (uint32(var_h) * 0x0100 | (0xffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000ff & var_i | storage_map_c[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000));
        emit Event_0f5554e2(arg0, 0x01, arg1, 0);
    }
    
    /// @custom:selector    0x7f07bfdc
    /// @custom:signature   withdrawDeposit(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function withdrawDeposit(address arg0, uint256 arg1) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_82b42900());
        require(address(0x71727de22e5e9d8baf0edac6f37da032).code.length);
        (bool success, bytes memory ret0) = address(0x71727de22e5e9d8baf0edac6f37da032).Unresolved_205c2878{ value: 0 }(arg0); // call
        require(success);
    }
    
    /// @custom:selector    0xc23a5cea
    /// @custom:signature   withdrawStake(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function withdrawStake(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_82b42900());
        require(address(0x71727de22e5e9d8baf0edac6f37da032).code.length);
        (bool success, bytes memory ret0) = address(0x71727de22e5e9d8baf0edac6f37da032).Unresolved_c23a5cea{ value: 0 }(arg0); // call
        require(success);
    }
}