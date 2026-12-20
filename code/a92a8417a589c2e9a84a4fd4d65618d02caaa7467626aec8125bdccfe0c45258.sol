// heimdall 0.9.2 (decompile), runtime code of 0x7b6c58500f94e74af7e70bdbfb4aa4e1e29cde8b, read at block 26,660,000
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
    uint256 public constant unresolved_254bf3d7 = 1071858940950066435376502451883423430928814914968;
    uint256 public constant unresolved_94430fa5 = 150797238586684342137401109178576904242;
    
    address public unresolved_8da5cb5b;
    bytes32 store_c;
    mapping(bytes32 => bytes32) storage_map_b;
    
    
    /// @custom:selector    0xfa81d95a
    /// @custom:signature   Unresolved_fa81d95a(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_fa81d95a(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(!(msg.sender == 0x71727de22e5e9d8baf0edac6f37da032), "arity");
        require(!(msg.sender == 0x71727de22e5e9d8baf0edac6f37da032), "arity");
        require(arg0 == (arg1), "arity");
        require(!(arg0 == (arg1)), "arity");
        require(0 < (arg0));
        require(!0 < (arg0));
        require((0 + (arg0 + 0x20)) - (address(0 + (arg0 + 0x20))));
        require(!0 < (arg1));
        require(!0 < (arg2));
        require((arg2 + 0x20) + ((arg2 + 0x20) + 0) > 0xffffffffffffffff);
        (bool success, bytes memory ret0) = address(0 + (arg0 + 0x20)).transfer(0 + (arg1 + 0x20));
        require(!ret0.length, "exec reverted");
        var_a = 0x08c379a000000000000000000000000000000000000000000000000000000000;
        require(!var_f < 0x20);
        require(((0x60 + var_f) - 0x60) < 0x20);
        require(var_a - var_a);
        require(!var_a, "exec returned false");
        require(ret0.length > 0xffffffffffffffff, "exec reverted");
        require(((var_i + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_i) | ((var_i + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff), "exec reverted");
        require(!(msg.sender == (address(unresolved_8da5cb5b))), "unauthorized");
    }
    
    /// @custom:selector    0x8799fca0
    /// @custom:signature   Unresolved_8799fca0(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8799fca0(uint256 arg0, address arg1) public payable {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (address(arg1)));
        require(arg0);
        require(address(arg1));
        address var_a = address(arg1);
        storage_map_b[var_a] = arg0;
        store_c = 0x01 + store_c;
        store_c = 0x01 + store_c;
    }
    
    /// @custom:selector    0x55c52f60
    /// @custom:signature   Unresolved_55c52f60(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_55c52f60(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg0 - (address(arg0)));
        require(arg1 > 0xffffffffffffffff);
        require(((msg.data.length - arg1) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(!(arg3 + 0x23) < msg.data.length);
        require(arg3  > 0xffffffffffffffff);
        require(((arg3 + (arg3 )) + 0x24) > msg.data.length);
        require(!msg.sender == 0x71727de22e5e9d8baf0edac6f37da032);
        require(!msg.sender == 0x71727de22e5e9d8baf0edac6f37da032);
        address var_b = address(arg0);
        require(!(arg1 ) < (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdd + (msg.data.length - arg1)));
        require((arg1 + (arg1 ))  > 0xffffffffffffffff);
        require(((arg1 + (arg1 )) + 0x24) > (msg.data.length - ((arg1 + (arg1 ))  << 0x06)));
        require(0 < ((arg1 + (arg1 )) ));
        require(msg.data[(arg1 + (arg1 )) + 0x24] - (address(msg.data[(arg1 + (arg1 )) + 0x24])));
        require(0 < (arg2));
        (bool success, bytes memory ret0) = address(0xbbbfd134e9b44bfb5123898ba36b01de7ab93d98).Unresolved_33739082(var_b); // call
        require(0 < var_r);
        return abi.encodePacked(0x20, var_r);
        require(((var_i + (uint248(ret0.length + 0x1f))) < var_i) | ((var_i + (uint248(ret0.length + 0x1f))) > 0xffffffffffffffff));
        uint256 var_i = var_i + (uint248(ret0.length + 0x1f));
        require(((var_i + ret0.length) - var_i) < 0x20);
        require(var_i.length > 0xffffffffffffffff);
        require(!((var_i + var_i.length) + 0x1f) < (var_i + ret0.length));
        require(var_t > 0xffffffffffffffff);
        require(((var_i + (uint248(((var_u << 0x05) + 0x20) + 0x1f))) < var_i) | ((var_i + (uint248(((var_u << 0x05) + 0x20) + 0x1f))) > 0xffffffffffffffff));
        var_i = var_i + (uint248(((var_u << 0x05) + 0x20) + 0x1f));
        require(((var_i + var_i.length) + (var_u << 0x05) + 0x20) > (var_i + ret0.length));
        require(((var_i + var_i.length) + 0x20) < ((var_i + var_i.length) + (var_u << 0x05) + 0x20));
        require(var_v > 0xffffffffffffffff);
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 + ((var_i + ret0.length) - ((var_i + var_i.length) + (var_w)))) < 0x40);
        require(((var_i + 0x40) < var_i) | ((var_i + 0x40) > 0xffffffffffffffff));
        var_i = var_i + 0x40;
        require(var_x - (var_x));
        require(var_z > 0xffffffffffffffff);
        require(!(((var_i + var_i.length) + (var_w) + (var_aa) + 0x20) + 0x1f) < (var_i + ret0.length));
        require(var_ab > 0xffffffffffffffff);
        require(!(msg.sender == (address(unresolved_8da5cb5b))), "unauthorized");
    }
    
    /// @custom:selector    0x1424c182
    /// @custom:signature   Unresolved_1424c182() public payable
    function Unresolved_1424c182() public payable {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        store_c = 0x01 + store_c;
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   Unresolved_70a08231(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_70a08231(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_b[var_a];
    }
    
    /// @custom:selector    0x19822f7c
    /// @custom:signature   Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120);
        require(msg.sender - 0x71727de22e5e9d8baf0edac6f37da032);
        require(((var_d + 0x60) < var_d) | ((var_d + 0x60) > 0xffffffffffffffff));
        require(arg0 + (msg.data[arg0 + 0x0104]) > 0xffffffffffffffff);
        require(arg0 + (msg.data[arg0 + 0x0104]) - 0x41);
        require(!0x40 < (arg0 + (msg.data[arg0 + 0x0104])));
        require(0x20 > (arg0 + (msg.data[arg0 + 0x0104])));
        require(0x40 > (arg0 + (msg.data[arg0 + 0x0104])));
        require((((0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) + 0x40) >> 0xf8) < 0x1b);
        require((0x20 + (0x20 + (arg0 + (msg.data[arg0 + 0x0104])))) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4502fdfe92f46681b20a0);
        require(address(unresolved_8da5cb5b) - 0);
        require(arg2);
        (bool success, bytes memory ret0) = address(msg.sender).transfer(arg2);
        require(!ret0.length);
        return 0x01;
        require(ret0.length > 0xffffffffffffffff);
        return 0x01;
        require(arg2);
        return 0;
        require(!var_l);
        if ((0x1b + (((0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) + 0x40) >> 0xf8)) > 0xff) {
            require((0x1b + (((0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) + 0x40) >> 0xf8)) > 0xff);
        }
    }
}