// Decompiled with heimdall 0.9.2.
// One address that runs this code: 0x17e410df2f4c54785d05b18bb58a312047620bf9
// Runtime code read at Ethereum mainnet block 26,660,000.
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
    address public constant getDolaContract = 0xAddress(0x0000000000000000000000000000000000000000);
    uint256 public constant dolaChainId = 2;
    uint256 public constant wormhole = 873203266385920236502535739307761665026134648971;
    
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_d;
    address public unresolved_0a1cf062;
    mapping(bytes32 => bytes32) storage_map_e;
    bytes32 store_b;
    mapping(bytes32 => bytes32) storage_map_f;
    
    
    /// @custom:selector    0x9a48e7f9
    /// @custom:signature   relayers(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function relayers(uint256 arg0) public view returns (address) {
        require(arg0 < store_b);
        var_a = 0x04;
        return address(storage_map_c[var_a]);
    }
    
    /// @custom:selector    0x3e0b41b2
    /// @custom:signature   consumedVaas(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function consumedVaas(bytes32 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_d[var_b]));
    }
    
    /// @custom:selector    0xd087d288
    /// @custom:signature   getNonce() public returns (uint64)
    function getNonce() public returns (uint64) {
        (bool success, bytes memory ret0) = address(unresolved_0a1cf062 / 0x01).{ value: 0 ether }getNonce(); // call
        uint256 var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!((var_b + ret0.length) - var_b) < 0x20);
        require(var_b.length == (uint64(var_b.length)));
        return uint64(var_b.length);
    }
    
    /// @custom:selector    0x9ca54763
    /// @custom:signature   Unresolved_9ca54763(address arg0, uint256 arg1, uint16 arg2, uint256 arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint16", "bytes2", "int16"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_9ca54763(address arg0, uint256 arg1, uint16 arg2, uint256 arg3) public payable {
        require(arg0 == (address(arg0)));
        require(arg2 == (uint16(arg2)));
        require(!arg3 > 0xffffffffffffffff);
        require(!(arg3) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (0x1f + (arg3))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg3))) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_d = (arg3);
        var_e = msg.data[36:36];
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).messageFee(); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(!msg.value < var_c.length);
        require(0 - arg1);
        require(address(arg0));
        require(!address(arg0));
        address var_h = address(this);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(var_h); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), "Address: insufficient balance for call");
        require(address(arg0), "Address: insufficient balance for call");
        require(address(this), "Address: insufficient balance for call");
        var_c = 0x40 + var_c;
        require(!(address(this).balance < 0), "Address: insufficient balance for call");
        require(address(arg0).code.length, "Address: call to non-contract");
        var_q = 0x20;
        uint256 var_t = 0;
        (bool success, bytes memory ret0) = address(arg0).{ value: var_t ether }Unresolved_08c379a0(var_q); // call
        require(ret0.length == 0);
        require(!var_u);
        require(!var_u);
        require(!((0x80 + var_u) - 0x80) < 0x20);
        require(var_d == var_d);
        require(var_d);
        require(!address(arg0));
        address var_q = address(this);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(var_q); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), "InvalidAmount");
        require(!((var_c.length - var_c.length) > var_c.length), "InvalidAmount");
        require((var_c.length - var_c.length) == arg1, "InvalidAmount");
        require(!address(arg0));
        require(address(arg0));
        require(address(unresolved_0a1cf062));
        var_r = address(this);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_dd62ed3e(var_r); // staticcall
        require(!((address(this).balance - var_c.length) > address(this).balance), "InvalidAmount");
        require((address(this).balance - var_c.length) == arg1, "InvalidAmount");
        var_c = var_c + (uint248(ret0.length + 0x3f));
        require(!var_c.length);
        if (!var_c.length) {
        }
        require(address(arg0), "NoTransferToNullAddress");
        require(address(this), "NoTransferToNullAddress");
        require(!(msg.value < arg1), "InvalidAmount");
    }
    
    /// @custom:selector    0x815d2b15
    /// @custom:signature   Unresolved_815d2b15(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_815d2b15(uint256 arg0) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff));
        address var_a = msg.sender;
        require(bytes1(storage_map_e[var_a]));
        var_c = var_c + 0x0160;
        address var_ad = 0x20;
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).Unresolved_c0fd8bde(var_ad); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x60);
        require(!var_c.length > 0xffffffffffffffff);
        require(!((var_c + ret0.length) - (var_c + var_c.length)) < 0x0160);
        require(!((var_c + 0x0160) < var_c) | ((var_c + 0x0160) > 0xffffffffffffffff));
        require(var_ag == (bytes1(var_ag)));
        require(var_ai == (uint32(var_ai)));
    }
    
    /// @custom:selector    0xa323e543
    /// @custom:signature   Unresolved_a323e543(uint16 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a323e543(uint16 arg0, uint256 arg1) public payable {
        require(arg0 == (uint16(arg0)));
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).messageFee(); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(!msg.value < var_c.length);
        uint16 var_h = uint16(arg0);
        (bool success, bytes memory ret0) = address(unresolved_0a1cf062).Unresolved_a323e543(var_h); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(!var_c.length > 0xffffffffffffffff);
        require(((var_c + var_c.length) + 0x1f) < (var_c + ret0.length));
        require(!(var_l) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (0x1f + (var_m))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (var_m))) + 0x1f))) > 0xffffffffffffffff));
        var_c = var_c + (uint248((0x20 + (0x1f + (var_m))) + 0x1f));
        require(!((var_c + var_c.length) + (var_m) + 0x20) > (var_c + ret0.length));
    }
    
    /// @custom:selector    0x92273312
    /// @custom:signature   getOneRelayer(uint64 arg0) public view returns (address)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function getOneRelayer(uint64 arg0) public view returns (address) {
        require(arg0 == (uint64(arg0)));
        require(store_b);
        require((uint64(arg0) % store_b) < store_b);
        var_a = 0x04;
        return address(storage_map_f[var_a]);
    }
    
    /// @custom:selector    0x1952b73e
    /// @custom:signature   registeredEmitters(uint16 arg0) public view returns (uint256)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function registeredEmitters(uint16 arg0) public view returns (uint256) {
        require(arg0 == (uint16(arg0)));
        uint16 var_b = arg0;
        return storage_map_d[var_b];
    }
    
    /// @custom:selector    0x55f57d36
    /// @custom:signature   registeredRelayers(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function registeredRelayers(address arg0) public view returns (bool) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return !(!bytes1(storage_map_d[var_b]));
    }
    
    /// @custom:selector    0x19718f82
    /// @custom:signature   Unresolved_19718f82(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_19718f82(uint256 arg0) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff));
        var_c = var_c + 0x0160;
        var_ac = 0x20;
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).Unresolved_c0fd8bde(var_ac); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x60);
        require(!var_c.length > 0xffffffffffffffff);
        require(!((var_c + ret0.length) - (var_c + var_c.length)) < 0x0160);
        require(!((var_c + 0x0160) < var_c) | ((var_c + 0x0160) > 0xffffffffffffffff));
        require(var_af == (bytes1(var_af)));
        require(var_ah == (uint32(var_ah)));
    }
    
    /// @custom:selector    0xd45fd474
    /// @custom:signature   Unresolved_d45fd474(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d45fd474(uint256 arg0) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff));
        var_c = var_c + 0x0160;
        var_ac = 0x20;
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).Unresolved_c0fd8bde(var_ac); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x60);
        require(!var_c.length > 0xffffffffffffffff);
        require(!((var_c + ret0.length) - (var_c + var_c.length)) < 0x0160);
        require(!((var_c + 0x0160) < var_c) | ((var_c + 0x0160) > 0xffffffffffffffff));
        require(var_af == (bytes1(var_af)));
        require(var_ah == (uint32(var_ah)));
    }
    
    /// @custom:selector    0x7efad3df
    /// @custom:signature   Unresolved_7efad3df(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_7efad3df(uint256 arg0) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff));
        var_c = var_c + 0x0160;
        var_ac = 0x20;
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).Unresolved_c0fd8bde(var_ac); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x60);
        require(!var_c.length > 0xffffffffffffffff);
        require(!((var_c + ret0.length) - (var_c + var_c.length)) < 0x0160);
        require(!((var_c + 0x0160) < var_c) | ((var_c + 0x0160) > 0xffffffffffffffff));
        require(var_af == (bytes1(var_af)));
        require(var_ah == (uint32(var_ah)));
    }
    
    /// @custom:selector    0x02ddce8e
    /// @custom:signature   Unresolved_02ddce8e(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_02ddce8e(uint256 arg0) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff));
        var_c = var_c + 0x0160;
        var_ac = 0x20;
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).Unresolved_c0fd8bde(var_ac); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x60);
        require(!var_c.length > 0xffffffffffffffff);
        require(!((var_c + ret0.length) - (var_c + var_c.length)) < 0x0160);
        require(!((var_c + 0x0160) < var_c) | ((var_c + 0x0160) > 0xffffffffffffffff));
        require(var_af == (bytes1(var_af)));
        require(var_ah == (uint32(var_ah)));
    }
}