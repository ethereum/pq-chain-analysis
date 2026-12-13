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
    uint256 store_h; // storage slot: 0x00
    uint256 public unresolved_6b23d849; // storage slot: 0x01
    uint256 public PenaltyFee; // storage slot: 0x02
    uint128 store_b; // storage slot: 0x03
    address public unresolved_552e94a9; // storage slot: 0x04
    address public unresolved_117803e3; // storage slot: 0x05
    address public ORACLE; // storage slot: 0x06
    bytes32 store_j; // storage slot: 0x06
    
    mapping(uint256 => uint8) storage_map_p; // storage slot: 0x07
    mapping(uint256 => uint8) storage_map_f; // storage slot: 0x08
    mapping(uint256 => uint8) storage_map_o; // storage slot: 0x09
    mapping(address => bytes32) storage_map_m; // storage slot: 0x0a
    mapping(address => bytes32) storage_map_n; // storage slot: 0x0b
    mapping(address => mapping(uint256 => uint256)) storage_map_i; // storage slot: 0x0c
    mapping(address => mapping(uint256 => bytes32)) storage_map_c; // storage slot: 0x0d
    mapping(address => mapping(uint128 => mapping(uint256 => uint256))) storage_map_k; // storage slot: 0x0e
    mapping(address => mapping(uint256 => mapping(uint256 => address))) public unresolved_dae729f6; // storage slot: 0x0f
    
    event Event_3d0d944a();
    event Event_3fd22dd0();
    
    /// @custom:selector    0x2fb71a11
    /// @custom:signature   calculateTwoPercent(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function calculateTwoPercent(uint256 arg0) public view returns (uint256) {
        if (unresolved_6b23d849 == unresolved_6b23d849 * arg0 / arg0 | !arg0) {
            return unresolved_6b23d849 * arg0 / 0x2710;
        }
    }
    
    /// @custom:selector    0x27a2aee2
    /// @custom:signature   Commission() public view returns (address)
    function Commission() public view returns (address) {
        return store_b;
    }
    
    /// @custom:selector    0xccd474c4
    /// @custom:signature   incomes(address arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function incomes(address arg0, uint256 arg1) public view returns (uint256) {
        require(true);
        return storage_map_c[arg0][arg1];
    }
    
    /// @custom:selector    0x039c0f51
    /// @custom:signature   Unresolved_039c0f51(address arg0, address arg1) public pure
    /// @param              arg0 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_039c0f51(address arg0, address arg1) public pure {
        require(arg0 == uint128(arg0));
        require(true);
    }
    
    /// @custom:selector    0x04acaea6
    /// @custom:signature   Unresolved_04acaea6(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_04acaea6(uint256 arg0) public view returns (bool) {
        return storage_map_f[arg0].field_0;
    }
    
    /// @custom:selector    0x0b8ddc28
    /// @custom:signature   Unresolved_0b8ddc28(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_0b8ddc28(uint256 arg0, address arg1) public pure {
        require(true);
    }
    
    /// @custom:selector    0x0d04cf31
    /// @custom:signature   Unresolved_0d04cf31(uint256 arg0, address arg1, address arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint128", "bytes16", "int128"]
    function Unresolved_0d04cf31(uint256 arg0, address arg1, address arg2) public pure {
        require(true);
        require(arg2 == uint128(arg2));
    }
    
    /// @custom:selector    0x1c573c67
    /// @custom:signature   Unresolved_1c573c67(address arg0) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1c573c67(address arg0) public pure returns (uint256) {
        require(true);
        uint256 var_d = 0x3d + var_d;
        return keccak256(memory[0x20 + var_d:0x20 + var_d + var_f]);
    }
    
    /// @custom:selector    0x336d477f
    /// @custom:signature   Unresolved_336d477f(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_336d477f(address arg0, uint256 arg1) public payable {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) + 0x1f);
            uint256 var_c = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
            require(store_h - 0x02, "ReentrancyGuard: reentrant call");
            store_h = 0x02;
            require(!msg.sender.code.length, "No contract calls allowed");
            uint256 var_a = 0x3d + var_a;
            require(0x41 == var_i, "invalid length");
            uint256 var_a = var_a + 0x20;
            require(memory[0x20]);
            require(address(var_s) == msg.sender, "It is not valid rapid Cline! ");
            require(msg.value > 0, "Insufficient ETH sent");
            if (storage_map_i[msg.sender][0xdead] <= msg.value + storage_map_i[msg.sender][0xdead]) {
                storage_map_i[msg.sender][0xdead] += msg.value;
                emit Event_3d0d944a(0, block.timestamp);
                store_h = 0x01;
            }
        }
    }
    
    /// @custom:selector    0x38c6e29f
    /// @custom:signature   Unresolved_38c6e29f(uint256 arg0) public pure returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_38c6e29f(uint256 arg0) public pure returns (bytes memory) {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_c = msg.data[0x04 + arg0 + 0x20:0x04 + arg0 + 0x20 + msg.data[0x04 + arg0]];
            require(0x41 == var_e, "invalid length");
            return abi.encodePacked(var_c, var_g, uint8(var_i));
        }
    }
    
    /// @custom:selector    0x3e647906
    /// @custom:signature   Unresolved_3e647906(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3e647906(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x4199c94e
    /// @custom:signature   Unresolved_4199c94e(address arg0, address arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_4199c94e(address arg0, address arg1, uint256 arg2) public {
        require(arg0 == uint128(arg0));
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg2] + 0x1f) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg2] + 0x1f) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg2] + 0x1f) + 0x1f);
            uint256 var_c = msg.data[0x04 + arg2 + 0x20:0x04 + arg2 + 0x20 + msg.data[0x04 + arg2]];
            require(store_h - 0x02, "ReentrancyGuard: reentrant call");
            store_h = 0x02;
            require(!msg.sender.code.length, "No contract calls allowed");
            uint256 var_a = 0x3d + var_a;
            require(0x41 == var_i, "invalid length");
            uint256 var_a = var_a + 0x20;
            require(memory[0x20]);
            require(address(var_s) == msg.sender, "It is not valid rapid Cline! ");
            require(!uint8(store_j / 0x010000000000000000000000000000000000000000), "Withdrawals are paused");
            if (unresolved_6b23d849 == unresolved_6b23d849 * storage_map_k[msg.sender][uint128(arg0)][0x01] / storage_map_k[msg.sender][uint128(arg0)][0x01] | !storage_map_k[msg.sender][uint128(arg0)][0x01] && storage_map_k[msg.sender][uint128(arg0)][0x01] - unresolved_6b23d849 * storage_map_k[msg.sender][uint128(arg0)][0x01] / 0x2710 <= storage_map_k[msg.sender][uint128(arg0)][0x01]) {
                storage_map_k[msg.sender][uint128(arg0)][0x01] = 0;
                payable(address(msg.sender)).transfer(storage_map_k[msg.sender][uint128(arg0)][0x01] - unresolved_6b23d849 * storage_map_k[msg.sender][uint128(arg0)][0x01] / 0x2710);
                require(success, "ETH transfer failed");
                payable(address(unresolved_552e94a9)).transfer(unresolved_6b23d849 * storage_map_k[msg.sender][uint128(arg0)][0x01] / 0x2710);
                require(success, "Fee transfer failed");
                emit Event_3fd22dd0(uint128(arg0), block.timestamp);
                store_h = 0x01;
            }
        }
    }
    
    /// @custom:selector    0x4a8ec799
    /// @custom:signature   Unresolved_4a8ec799(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4a8ec799(uint256 arg0) public pure returns (uint256) {
        uint256 var_d = 0x5c + var_d;
        return keccak256(memory[0x20 + var_d:0x20 + var_d + var_f]);
    }
    
    /// @custom:selector    0x51ceceb9
    /// @custom:signature   Unresolved_51ceceb9(uint256 arg0, uint256 arg1, address arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_51ceceb9(uint256 arg0, uint256 arg1, address arg2) public {
        require(true);
        require(store_h - 0x02, "ReentrancyGuard: reentrant call");
        store_h = 0x02;
        require(!uint8(store_j / 0x010000000000000000000000000000000000000000), "Withdrawals are paused");
        require(msg.sender == 0xe1e7913e08cd1b7dea896fff676f83dbb773b8fd);
        (bool success, bytes memory ret0) = address(arg2).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_c + ret0.length - var_c >= 0x20);
        require(address(this).balance >= 0, "Address: insufficient balance for call");
        payable(address(arg2)).transfer(0);
        if (ret0.length == 0) {
            if (!success) {
                require(!var_l);
                if (0 >= var_p) {
                    revert("\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                } else {
                    revert("SafeERC20: low-level call failed");
                }
            } else {
                require(0 - var_l, "Address: call to non-contract");
                require(0x80 + var_l - 0x80 >= 0x20);
                require(0x70a0823100000000000000000000000000000000000000000000000000000000, "SafeERC20: ERC20 operation did not succeed");
                payable(address(0xe1e7913e08cd1b7dea896fff676f83dbb773b8fd)).transfer(address(this).balance);
                store_h = 0x01;
            }
        } else {
            require(success);
            if (arg2.code.length) {
                revert("SafeERC20: ERC20 operation did not succeed");
            } else {
                revert("Address: call to non-contract");
            }
        }
    }
    
    /// @custom:selector    0x69bb1eb7
    /// @custom:signature   Unresolved_69bb1eb7(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_69bb1eb7(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_m[arg0];
    }
    
    /// @custom:selector    0x75256893
    /// @custom:signature   Unresolved_75256893(address arg0, uint256 arg1, uint256 arg2) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_75256893(address arg0, uint256 arg1, uint256 arg2) public view returns (uint256) {
        require(true);
        return storage_map_k[arg0][arg1][arg2];
    }
    
    /// @custom:selector    0x7f3e1726
    /// @custom:signature   Unresolved_7f3e1726(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7f3e1726(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_n[arg0];
    }
    
    /// @custom:selector    0x85d7e9fc
    /// @custom:signature   Unresolved_85d7e9fc(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_85d7e9fc(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x8e4241ed
    /// @custom:signature   Unresolved_8e4241ed(uint256 arg0, uint256 arg1) public returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_8e4241ed(uint256 arg0, uint256 arg1) public returns (address) {
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_c = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
            require(0x41 == var_e, "invalid length");
            require(memory[0x20]);
            return address(var_m);
        }
    }
    
    /// @custom:selector    0x903cdfdf
    /// @custom:signature   Unresolved_903cdfdf(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_903cdfdf(uint256 arg0) public view returns (bool) {
        return storage_map_o[arg0].field_0;
    }
    
    /// @custom:selector    0x973cbcd8
    /// @custom:signature   Unresolved_973cbcd8(uint256 arg0, address arg1, address arg2, uint256 arg3) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_973cbcd8(uint256 arg0, address arg1, address arg2, uint256 arg3) public {
        require(arg1 == uint128(arg1));
        require(true);
        require(arg3 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg3] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg3] + 0x1f) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg3] + 0x1f) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg3] + 0x1f) + 0x1f);
            uint256 var_c = msg.data[0x04 + arg3 + 0x20:0x04 + arg3 + 0x20 + msg.data[0x04 + arg3]];
            require(store_h - 0x02, "ReentrancyGuard: reentrant call");
            store_h = 0x02;
            require(!msg.sender.code.length, "No contract calls allowed");
            uint256 var_a = 0x3d + var_a;
            require(0x41 == var_i, "invalid length");
            uint256 var_a = var_a + 0x20;
            require(memory[0x20]);
            require(address(var_s) == msg.sender, "It is not valid rapid Cline! ");
            require(arg0 <= storage_map_i[msg.sender][0xdead], "incomes Commitment");
            require(!uint8(store_j / 0x010000000000000000000000000000000000000000), "Withdrawals are paused");
            require(!storage_map_k[msg.sender][uint128(arg1)][0x01], "incomes Commitment");
            if (storage_map_i[msg.sender][0xdead] - arg0 <= storage_map_i[msg.sender][0xdead]) {
                storage_map_i[msg.sender][0xdead] -= arg0;
                payable(address(msg.sender)).transfer(arg0);
                require(success, "ETH transfer failed");
                emit Event_3fd22dd0(0, block.timestamp);
                store_h = 0x01;
            }
        }
    }
    
    /// @custom:selector    0x9be5e3d4
    /// @custom:signature   Unresolved_9be5e3d4(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_9be5e3d4(uint256 arg0) public view returns (bool) {
        return storage_map_p[arg0].field_0;
    }
    
    /// @custom:selector    0xa4489362
    /// @custom:signature   Unresolved_a4489362(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a4489362(uint256 arg0, uint256 arg1) public {
        require(msg.sender == unresolved_117803e3, "Only the owner can call this");
        PenaltyFee = arg1;
        unresolved_6b23d849 = arg0;
    }
    
    /// @custom:selector    0xbc51c363
    /// @custom:signature   Unresolved_bc51c363(address arg0, uint256 arg1) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_bc51c363(address arg0, uint256 arg1) public returns (bool) {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) + 0x1f);
            uint256 var_c = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
            uint256 var_a = 0x3d + var_a;
            require(0x41 == var_i, "invalid length");
            uint256 var_a = var_a + 0x20;
            require(memory[0x20]);
            return address(var_s) == msg.sender;
        }
    }
    
    /// @custom:selector    0xc48028d3
    /// @custom:signature   Unresolved_c48028d3(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_c48028d3(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) > 0xffffffffffffffff)) {
            if (0x04 + arg0 + 0x20 >= 0x20 + (0x04 + arg0 + (msg.data[0x04 + arg0] << 0x05))) {
                require(arg1 <= 0xffffffffffffffff);
            } else {
                require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
            }
        }
    }
}