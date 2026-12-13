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
    uint256 public constant unresolved_313ce567 = 18;
    
    uint256 public unresolved_18160ddd; // storage slot: 0x02
    string public unresolved_06fdde03; // storage slot: 0x03
    string public unresolved_95d89b41; // storage slot: 0x04
    bytes32[] store_j; // storage slot: 0x05
    address store_c; // storage slot: 0x08
    bytes32 store_b; // storage slot: 0x08
    address store_a; // storage slot: 0x09
    bytes32 store_d; // storage slot: 0x09
    
    mapping(address => uint256) public unresolved_70a08231; // storage slot: 0x00
    mapping(address => mapping(address => uint256)) storage_map_f; // storage slot: 0x01
    mapping(address => bytes32) storage_map_i; // storage slot: 0x07
    
    error ERC20InvalidReceiver(address);
    event CCIPAdminChanged(address);
    event Event_8c5be1e5();
    event Transfer(address, address, uint256);
    
    /// @custom:selector    0xd760cc31
    /// @custom:signature   acceptCCIPAdmin() public payable
    function acceptCCIPAdmin() public payable {
        require(msg.sender == store_a, "NOT_PENDING_ADMIN");
        store_b = store_a | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
        emit CCIPAdminChanged(store_c);
    }
    
    /// @custom:selector    0x8fd6a6ac
    /// @custom:signature   getCCIPAdmin() public view returns (address)
    function getCCIPAdmin() public view returns (address) {
        return store_c;
    }
    
    /// @custom:selector    0x1dcfe4ed
    /// @custom:signature   transferCCIPAdmin(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferCCIPAdmin(address arg0) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(msg.sender == store_c, "NOT_CURRENT_ADMIN");
        store_d = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_d;
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (bool) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
        require(msg.sender, CustomError_e602df05());
        require(arg0, CustomError_94280d62());
        storage_map_f[msg.sender][arg0] = arg1;
        if (0x01) {
            emit Event_8c5be1e5(msg.sender, arg0, arg1);
        }
        return true;
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60);
        require(true);
    }
    
    /// @custom:selector    0x3644e515
    /// @custom:signature   Unresolved_3644e515() public view returns (uint256)
    function Unresolved_3644e515() public view returns (uint256) {
        if (address(this) != 0x0f90dc4471c2a329d17726aa0d2e76320c2c0efe) {
            if (address(this) != 0x0f90dc4471c2a329d17726aa0d2e76320c2c0efe) {
                uint256 var_g = 0x20 + var_g + 0xa0;
                return keccak256(memory[0x20 + var_g:0x20 + var_g + var_i]);
            } else {
                return 0x5b2e170f1b3df604064c69f4b0b1711781b8f38330e11d2fe65ea91800e548f4;
            }
        } else {
            if (block.chainid != 0x01) {
                uint256 var_g = 0x20 + var_g + 0xa0;
                return keccak256(memory[0x20 + var_g:0x20 + var_g + var_i]);
            } else {
                return 0x5b2e170f1b3df604064c69f4b0b1711781b8f38330e11d2fe65ea91800e548f4;
            }
        }
    }
    
    /// @custom:selector    0x7ecebe00
    /// @custom:signature   Unresolved_7ecebe00(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7ecebe00(address arg0) public view returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        return storage_map_i[arg0];
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        if ((store_j & 0x01) - (store_j / 0x02 < 0x20) && (store_j & 0x01) - (store_j / 0x02 < 0x20)) {
            require(0x01 <= 0x1f, CustomError_b3512b0c());
            if (0x20 <= 0xffffffffffffffff && 0 <= 0xffffffffffffffff) {
                uint256 var_a = var_a + 0x20;
                return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, var_a + 0xe0 - var_a, var_a + 0xe0 + 0x20 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) - var_a, block.chainid, address(this), 0, var_a + 0xe0 + 0x20 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) - var_a, var_k, var_k, var_k);
            }
        }
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (bool) {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40) {
            require(msg.sender, CustomError_96c6fd1e());
            require(arg0, CustomError_ec442f05());
            if (msg.sender) {
                require(unresolved_70a08231[msg.sender] >= arg1, CustomError_e450d38c());
                unresolved_70a08231[msg.sender] -= arg1;
                if (arg0) {
                    unresolved_70a08231[arg0] += arg1;
                } else {
                    unresolved_18160ddd -= arg1;
                }
                emit Transfer(msg.sender, arg0, arg1);
                return true;
            }
        }
        revert();
    }
    
    /// @custom:selector    0xd505accf
    /// @custom:signature   Unresolved_d505accf(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d505accf(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0xe0);
        require(true);
    }
    
    /// @custom:selector    0xdd62ed3e
    /// @custom:signature   Unresolved_dd62ed3e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dd62ed3e(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
    }
}