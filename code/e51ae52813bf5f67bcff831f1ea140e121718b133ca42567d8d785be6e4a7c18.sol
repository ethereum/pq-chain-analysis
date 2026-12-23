// heimdall 0.9.2 (decompile), runtime code of 0xffff5ff5a1634da9359edc73a1332cbdcf5b0630, read at block 26,680,000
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
    uint256 public constant relayer = 1456098535379439895368999723956133145414811369437;
    uint256 public constant treasury = 161685600169340870981556644455583278064175799619;
    
    mapping(bytes32 => bytes32) storage_map_a;
    bytes32 store_c;
    bytes32 store_b;
    bytes32 store_d;
    
    
    /// @custom:selector    0xd47f6877
    /// @custom:signature   sweepETH() public payable returns (uint256)
    function sweepETH() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(!(0xff0db76e72a60686a5cc6e347fc58cedff9dbfdd == msg.sender), "empty");
        require(!address(this).balance, "empty");
        (bool success, bytes memory ret0) = address(0x1c523baa055b8d32374fe428046079cdddb5dd43).transfer(address(this).balance);
        require(!ret0.length, "eth sweep");
        return ;
        require(ret0.length > 0xffffffffffffffff, "not relayer");
        require(((var_g + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_g + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_g), "not relayer");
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
    
    /// @custom:selector    0x2d9fff01
    /// @custom:signature   brand() public view returns (bytes memory)
    function brand() public view returns (bytes memory) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        if (!store_b) {
            if (((store_b >> 0x01) < 0x20) == (store_b)) {
                if (0 == (store_b)) {
                    if (0x01 == (store_b)) {
                        if (0 < (store_b >> 0x01)) {
                            if (((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) < var_d)) {
                                uint248 var_d = var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f));
                                return abi.encodePacked(0x20, var_d.length);
                                if (((var_d + (uint248((0 - var_d) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0 - var_d) + 0x1f))) < var_d)) {
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x4f64b2be
    /// @custom:signature   tokens(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function tokens(uint256 arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!arg0 < store_c);
        require(!arg0 < store_c);
        return address(store_d >> 0);
    }
    
    /// @custom:selector    0x2ada8a32
    /// @custom:signature   Unresolved_2ada8a32(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_2ada8a32(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg0 - (address(arg0)));
        require(arg3 > 0xffffffffffffffff);
        require(!(arg3 + 0x23) < msg.data.length);
        require(arg3 > 0xffffffffffffffff);
        require(((arg3 + (arg3)) + 0x24) > msg.data.length);
        require(!0xff0db76e72a60686a5cc6e347fc58cedff9dbfdd == msg.sender);
        require(!address(arg0));
        require(arg3 - 0x41);
        require(block.timestamp > arg2);
        address var_a = address(arg0);
        require(storage_map_a[var_a] > (storage_map_a[var_a] + 0x01));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(arg1 - (storage_map_a[var_a] + 0x01));
        require(0x20 > (arg3));
        require(0x40 > (arg3));
        require(!0x40 < (arg3));
        require(!arg1);
        require(arg1);
        require(0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        require(0 > 0xffffffffffffffff);
        require(((var_d + 0x20) > 0xffffffffffffffff) | ((var_d + 0x20) < var_d));
        uint256 var_d = var_d + 0x20;
        require(0 > 0xffffffffffffffff);
        require(!arg1);
        require(!0);
        require(0x30 > (0x30 + (arg1 % 0x0a)));
        require(!0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff < var_d.length);
        require(((var_d + 0x40) > 0xffffffffffffffff) | ((var_d + 0x40) < var_d));
    }
    
    /// @custom:selector    0xb77dc868
    /// @custom:signature   Unresolved_b77dc868(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_b77dc868(uint256 arg0, uint256 arg1) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(!arg0);
        require(arg0);
        require(0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        require(0 > 0xffffffffffffffff);
        require(((var_c + 0x20) > 0xffffffffffffffff) | ((var_c + 0x20) < var_c));
        uint256 var_c = var_c + 0x20;
        require(0 > 0xffffffffffffffff);
        require(!arg0);
        require(!0);
        require(0x30 > (0x30 + (arg0 % 0x0a)));
        require(!0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff < var_c.length);
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c));
    }
}