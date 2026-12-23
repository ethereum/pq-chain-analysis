// heimdall 0.9.2 (decompile), runtime code of 0x287de00b0f8514814a0577887485dab745de07be, read at block 26,660,000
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
    mapping(bytes32 => bytes32) storage_map_d;
    address store_a;
    address public getFeeCollector;
    mapping(bytes32 => bytes32) storage_map_b;
    
    event DelegateStatus(address, address, bool);
    event Deposit(address, address, uint256);
    
    /// @custom:selector    0x338b5dea
    /// @custom:signature   Unresolved_338b5dea(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_338b5dea(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x83197ef0
    /// @custom:signature   destroy() public
    function destroy() public {
        require(msg.sender == (address(store_a)));
        selfdestruct(address(store_a));
    }
    
    /// @custom:selector    0x94785a0c
    /// @custom:signature   Unresolved_94785a0c(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_94785a0c(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x4a0c3c3b
    /// @custom:signature   delegateAddress(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function delegateAddress(address arg0) public {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        require(!(address(storage_map_b[var_a])), "Address is already a delegate");
        var_a = address(arg0);
        storage_map_b[var_a] = msg.sender | (uint96(storage_map_b[var_a]));
        emit DelegateStatus(address(msg.sender), address(arg0), 0x01);
    }
    
    /// @custom:selector    0x2c580a1f
    /// @custom:signature   nominateFeeCollector(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function nominateFeeCollector(address arg0) public {
        require(arg0 == (address(arg0)));
        require(!msg.sender == (address(store_a)));
        require(msg.sender == (address(store_a)));
        getFeeCollector = (address(arg0)) | (uint96(getFeeCollector));
    }
    
    /// @custom:selector    0xbc2f79eb
    /// @custom:signature   Unresolved_bc2f79eb(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_bc2f79eb(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x72521dcd
    /// @custom:signature   lockFeeCollector() public
    function lockFeeCollector() public {
        require(msg.sender == (address(store_a)));
        getFeeCollector = 0x01000000000000000000000000000000000000000000 | (uint248(getFeeCollector));
    }
    
    /// @custom:selector    0x888d0e1d
    /// @custom:signature   Unresolved_888d0e1d(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_888d0e1d(uint256 arg0, uint256 arg1) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_a + ((0x20 * (arg0)) + 0x20)) < var_a) | ((var_a + ((0x20 * (arg0)) + 0x20)) > 0xffffffffffffffff));
        require(!0 < (arg0));
        require((arg0 + 0x20) == (arg0 + 0x20));
    }
    
    /// @custom:selector    0x0562b1a4
    /// @custom:signature   Unresolved_0562b1a4(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_0562b1a4(uint256 arg0) public {
        require(arg0 == arg0);
        require(msg.sender == (address(store_a)));
        getFeeCollector = (uint248(getFeeCollector)) | (0x010000000000000000000000000000000000000000 * arg0);
    }
    
    /// @custom:selector    0xd4fac45d
    /// @custom:signature   Unresolved_d4fac45d(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d4fac45d(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x13bfa30c
    /// @custom:signature   Unresolved_13bfa30c(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_13bfa30c(address arg0) public pure {
        require(!((var_a + 0x0100) < var_a) | ((var_a + 0x0100) > 0xffffffffffffffff));
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xa2c38a23
    /// @custom:signature   Unresolved_a2c38a23(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a2c38a23(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xf6188339
    /// @custom:signature   Unresolved_f6188339(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f6188339(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x862f9f5a
    /// @custom:signature   getLastBlockedTimestamp(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getLastBlockedTimestamp(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        return storage_map_b[var_a];
    }
    
    /// @custom:selector    0x98ea5fca
    /// @custom:signature   depositEther() public payable
    function depositEther() public payable {
        address var_a = msg.sender;
        storage_map_b[var_a] = msg.value + storage_map_b[var_a];
        emit Deposit(address(msg.sender), 0, msg.value);
    }
    
    /// @custom:selector    0x49c35605
    /// @custom:signature   Unresolved_49c35605(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_49c35605(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xebf26a42
    /// @custom:signature   Unresolved_ebf26a42(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_ebf26a42(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x5d7bdccd
    /// @custom:signature   Unresolved_5d7bdccd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_5d7bdccd(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x66da6e5b
    /// @custom:signature   Unresolved_66da6e5b(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_66da6e5b(uint256 arg0, uint256 arg1) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_a + ((0x20 * (arg0)) + 0x20)) < var_a) | ((var_a + ((0x20 * (arg0)) + 0x20)) > 0xffffffffffffffff));
        require(!0 < (arg0));
        require((arg0 + 0x20) == (arg0 + 0x20));
        address var_c = msg.sender;
        require(!bytes1(storage_map_d[var_c]));
        var_c = var_e;
        storage_map_d[var_c] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff;
    }
    
    /// @custom:selector    0x2e226329
    /// @custom:signature   Unresolved_2e226329(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2e226329(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x396e19e1
    /// @custom:signature   Unresolved_396e19e1(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_396e19e1(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x555a3bbf
    /// @custom:signature   Unresolved_555a3bbf(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_555a3bbf(uint256 arg0, address arg1) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_a + ((0x20 * (arg0)) + 0x20)) < var_a) | ((var_a + ((0x20 * (arg0)) + 0x20)) > 0xffffffffffffffff));
        require(!0 < (arg0));
        require((arg0 + 0x20) == (address(arg0 + 0x20)));
        require(!arg1 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x9e892372
    /// @custom:signature   Unresolved_9e892372(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9e892372(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x6849dbe5
    /// @custom:signature   Unresolved_6849dbe5(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6849dbe5(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xa6f9dae1
    /// @custom:signature   changeOwner(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function changeOwner(address arg0) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(store_a)));
        store_a = (address(arg0)) | (uint96(store_a));
    }
}