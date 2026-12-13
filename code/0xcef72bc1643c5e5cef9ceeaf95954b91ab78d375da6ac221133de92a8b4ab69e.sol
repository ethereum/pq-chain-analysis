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
    uint256 public constant tokenMessenger = 232410083228790048339504449763962118892241342301;
    uint256 public constant unresolved_3e413bee = 917551056842671309452305380979543736893630245704;
    uint256 public constant unresolved_4a636daf = 100000000;
    uint256 public constant unresolved_f7c3415d = 10000000;
    
    address public unresolved_46904840; // storage slot: 0x00
    address public unresolved_8da5cb5b; // storage slot: 0x01
    bytes store_a; // storage slot: 0x02
    
    mapping(address => bytes32) storage_map_d; // storage slot: 0x03
    
    event DestinationCallerUpdated(bytes32, bytes32);
    event FeeRecipientUpdated(address, address);
    
    /// @custom:selector    0xb04b4f98
    /// @custom:signature   destinationCaller() public view returns (uint256)
    function destinationCaller() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_a;
    }
    
    /// @custom:selector    0x5a9b0b89
    /// @custom:signature   getInfo() public view returns (bytes memory)
    function getInfo() public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return abi.encodePacked(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48, 0x28b5a0e9c621a5badaa536219b3a228c8168cf5d, unresolved_46904840, store_a);
    }
    
    /// @custom:selector    0x6885e238
    /// @custom:signature   setDestinationCaller(bytes32 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setDestinationCaller(bytes32 arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(msg.sender == unresolved_8da5cb5b, "Not owner");
        store_a = arg0;
        emit DestinationCallerUpdated(store_a, arg0);
    }
    
    /// @custom:selector    0x7ecebe00
    /// @custom:signature   Unresolved_7ecebe00(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7ecebe00(address arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_d[arg0];
        return var_c;
    }
    
    /// @custom:selector    0xb1f5b084
    /// @custom:signature   Unresolved_b1f5b084(address arg0, uint256 arg1, uint256 arg2, uint32 arg3, uint256 arg4, uint32 arg5, bool arg6, uint256 arg7, uint256 arg8, uint256 arg9) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint32", "bytes4", "int32"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint32", "bytes4", "int32"]
    /// @param              arg7 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    function Unresolved_b1f5b084(address arg0, uint256 arg1, uint256 arg2, uint32 arg3, uint256 arg4, uint32 arg5, bool arg6, uint256 arg7, uint256 arg8, uint256 arg9) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x01a0);
        require(!(arg0 - arg0));
        require(!(arg3 - arg3));
        require(!(arg5 - arg5));
        require(!(arg7 - uint8(arg7)));
        require(arg12 <= 0xffffffffffffffff);
        require(arg12 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg12] <= 0xffffffffffffffff);
        require(arg12 + msg.data[0x04 + arg12] + 0x24 <= msg.data.length);
        require(arg1 >= arg2, "Permit amount < bridge amount");
        require(arg2, "Bridge amount is zero");
        if (arg1 - arg2 <= arg1) {
            require(arg1 - arg2 <= 0x989680, "Wrapper fee exceeds max");
            require(block.timestamp <= arg11, "Intent expired");
            require(!(arg10 - storage_map_d[arg0]), "Invalid nonce");
        }
    }
    
    /// @custom:selector    0xe74b981b
    /// @custom:signature   Unresolved_e74b981b(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e74b981b(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(msg.sender == unresolved_8da5cb5b, "Not owner");
        require(arg0, "Invalid fee recipient");
        unresolved_46904840 = arg0 | unresolved_46904840 & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit FeeRecipientUpdated(unresolved_46904840, arg0);
        return ;
    }
    
    /// @custom:selector    0xf698da25
    /// @custom:signature   Unresolved_f698da25() public view returns (uint256)
    function Unresolved_f698da25() public view returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        if (!(var_g + 0xc0 > 0xffffffffffffffff | var_g + 0xc0 < var_g)) {
            uint256 var_g = var_g + 0xc0;
            var_j = keccak256(memory[var_g + 0x20:var_g + 0x20 + var_k]);
            return var_j;
        }
    }
}