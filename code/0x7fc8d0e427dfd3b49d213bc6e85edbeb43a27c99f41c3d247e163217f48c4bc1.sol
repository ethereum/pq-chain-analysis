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
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_m; // storage slot: 0x00
    address public unresolved_d4ee1d90; // storage slot: 0x01
    bytes32 store_n; // storage slot: 0x01
    string public unresolved_95d89b41; // storage slot: 0x03
    string public unresolved_06fdde03; // storage slot: 0x04
    uint8 store_i; // storage slot: 0x05
    bytes32 store_a; // storage slot: 0x06
    bytes32 store_e; // storage slot: 0x07
    uint8 store_j; // storage slot: 0x07
    
    mapping(address => bytes32) storage_map_c; // storage slot: 0x02
    mapping(address => uint256) public unresolved_70a08231; // storage slot: 0x08
    mapping(address => mapping(address => uint256)) storage_map_g; // storage slot: 0x09
    mapping(uint64 => mapping(address => bytes32)) storage_map_k; // storage slot: 0x0a
    mapping(uint64 => bytes32) storage_map_b; // storage slot: 0x0b
    
    event Event_8be0079c();
    event Event_8c5be1e5();
    event Transfer(address, address, uint256);
    
    /// @custom:selector    0x3eaaf86b
    /// @custom:signature   _totalSupply() public view returns (uint256)
    function _totalSupply() public view returns (uint256) {
        return store_a;
    }
    
    /// @custom:selector    0x9e8da543
    /// @custom:signature   claimed(uint64 arg0) public view returns (bool)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function claimed(uint64 arg0) public view returns (bool) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        return storage_map_b[arg0].field_0;
    }
    
    /// @custom:selector    0xaddd5099
    /// @custom:signature   oracles(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function oracles(address arg0) public view returns (bool) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        return storage_map_c[arg0].field_0;
    }
    
    /// @custom:selector    0x825540c7
    /// @custom:signature   regOracle(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function regOracle(address arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(msg.sender == unresolved_8da5cb5b);
        require(!storage_map_c[arg0].field_0, "Oracle is already registered");
        storage_map_c[arg0] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_c[arg0];
    }
    
    /// @custom:selector    0xe3d29c5d
    /// @custom:signature   thisChainId() public view returns (bool)
    function thisChainId() public view returns (bool) {
        return uint8(store_e / 0x0100);
    }
    
    /// @custom:selector    0xdc39d06d
    /// @custom:signature   transferAnyERC20Token(address arg0, uint256 arg1) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function transferAnyERC20Token(address arg0, uint256 arg1) public returns (bool) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
        require(msg.sender == unresolved_8da5cb5b);
        require(arg0.code.length);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb{ value: 0 }(unresolved_8da5cb5b); // call
        require(success);
        uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_d + ret0.length - var_d >= 0x20);
        return var_f;
    }
    
    /// @custom:selector    0x769c8d90
    /// @custom:signature   unregOracle(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function unregOracle(address arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(msg.sender == unresolved_8da5cb5b);
        require(storage_map_c[arg0].field_0 == 0x01, "Oracle is not registered");
        storage_map_c[arg0] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_c[arg0];
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public returns (bool) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
        storage_map_g[msg.sender][arg0] = arg1;
        emit Event_8c5be1e5(msg.sender, arg0, arg1);
        return true;
    }
    
    /// @custom:selector    0x18160ddd
    /// @custom:signature   Unresolved_18160ddd() public view returns (uint256)
    function Unresolved_18160ddd() public view returns (uint256) {
        return store_a - unresolved_70a08231[0];
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60);
        require(true);
    }
    
    /// @custom:selector    0x313ce567
    /// @custom:signature   Unresolved_313ce567() public view returns (bool)
    function Unresolved_313ce567() public view returns (bool) {
        return store_i;
    }
    
    /// @custom:selector    0x42cde4e8
    /// @custom:signature   Unresolved_42cde4e8() public view returns (bool)
    function Unresolved_42cde4e8() public view returns (bool) {
        return store_j;
    }
    
    /// @custom:selector    0x6426d53d
    /// @custom:signature   Unresolved_6426d53d(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_6426d53d(uint256 arg0, uint256 arg1) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(!(var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20) > 0xffffffffffffffff | var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20) < var_a));
        require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] <= 0x04 + (msg.data.length - 0x04));
        uint256 var_c = msg.data[0x04 + arg0 + 0x20:0x04 + arg0 + 0x20 + msg.data[0x04 + arg0]];
        require(arg1 <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] * 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(uint8(store_e / 0x0100) == uint8(var_af), "Invalid Chain ID");
        require(uint32(var_ag) + 0x278d00 >= uint32(var_ag));
        require(block.timestamp < uint32(var_ag) + 0x278d00, "Teleport has expired");
        require(!storage_map_b[uint64(var_ai)].field_0, "Already Claimed");
        storage_map_b[uint64(var_ai)] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_b[uint64(var_ai)];
        require(var_ai == 0x45, "Signature data is the wrong size");
        require(msg.data[0x04 + arg1] <= 0x0a, "Maximum of 10 signatures can be provided");
        if (0 < msg.data[0x04 + arg1]) {
            require(msg.data[0x04 + arg1 + 0x20] < msg.data.length - (0x04 + arg1 + 0x20) - 0x1f);
            require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] <= 0xffffffffffffffff);
            require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 <= msg.data.length - msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]]);
            require(var_ai == 0x41);
            if (uint8(var_am) >= 0x1b) {
                uint256 var_a = 0x20 + var_a;
                address var_as = ecrecover(keccak256(memory[0x20 + var_a:0x20 + var_a + var_ai]), uint8(var_am), var_c, var_ar);
                require(memory[0x20]);
                if (storage_map_c[address(var_as)].field_0) {
                    storage_map_k[uint64(var_ai)][address(var_as)] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_k[uint64(var_ai)][address(var_as)];
                    require(0x01 >= store_j, "Not enough valid signatures provided");
                    require(uint64(var_at) <= unresolved_70a08231[0]);
                }
            } else {
                uint256 var_a = 0x20 + var_a;
                revert();
            }
        }
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   Unresolved_79ba5097() public
    function Unresolved_79ba5097() public {
        require(msg.sender == unresolved_d4ee1d90);
        emit Event_8be0079c(unresolved_8da5cb5b, unresolved_d4ee1d90);
        store_m = unresolved_d4ee1d90 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_m;
        store_n = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_n;
    }
    
    /// @custom:selector    0x97aba7f9
    /// @custom:signature   Unresolved_97aba7f9(uint256 arg0, uint256 arg1) public returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_97aba7f9(uint256 arg0, uint256 arg1) public returns (address) {
        if (!msg.value && 0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40) {
            require(arg1 <= 0xffffffffffffffff);
            require(0x04 + arg1 + 0x1f < 0x04 + (msg.data.length - 0x04));
            require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
            require(!(var_a + ((msg.data[0x04 + arg1] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20) > 0xffffffffffffffff | var_a + ((msg.data[0x04 + arg1] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20) < var_a));
            require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] <= 0x04 + (msg.data.length - 0x04));
            uint256 var_c = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
            require(var_e == 0x41);
            if (uint8(var_f) >= 0x1b) {
                if (uint8(var_f) == 0x1b) {
                    address var_l = ecrecover(arg0, uint8(var_f), var_c, var_k);
                    require(memory[0x20]);
                    return address(var_l);
                } else {
                    return 0;
                }
            } else {
                if (uint8(var_f + 0x1b) == 0x1b) {
                    address var_l = ecrecover(arg0, uint8(var_f + 0x1b), var_c, var_k);
                    require(memory[0x20]);
                    return address(var_l);
                } else {
                    return 0;
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0x9ea8a71a
    /// @custom:signature   Unresolved_9ea8a71a(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_9ea8a71a(uint256 arg0, uint256 arg1) public pure {
        revert();
    }
    
    /// @custom:selector    0xa7bb5803
    /// @custom:signature   Unresolved_a7bb5803(uint256 arg0) public pure returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_a7bb5803(uint256 arg0) public pure returns (bytes memory) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(!(var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20) > 0xffffffffffffffff | var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20) < var_a));
        require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] <= 0x04 + (msg.data.length - 0x04));
        uint256 var_c = msg.data[0x04 + arg0 + 0x20:0x04 + arg0 + 0x20 + msg.data[0x04 + arg0]];
        require(var_e == 0x41);
        if (uint8(var_f) >= 0x1b) {
            return abi.encodePacked(uint8(var_f), var_c, var_i);
        } else {
            return abi.encodePacked(uint8(var_f + 0x1b), var_c, var_i);
        }
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   Unresolved_a9059cbb(address arg0, uint256 arg1) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a9059cbb(address arg0, uint256 arg1) public returns (bool) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
        require(arg1 <= unresolved_70a08231[msg.sender]);
        unresolved_70a08231[msg.sender] -= arg1;
        require(unresolved_70a08231[arg0] + arg1 >= unresolved_70a08231[arg0]);
        unresolved_70a08231[arg0] += arg1;
        emit Transfer(msg.sender, arg0, arg1);
        return true;
    }
    
    /// @custom:selector    0xcae9ca51
    /// @custom:signature   Unresolved_cae9ca51(address arg0, uint256 arg1, uint256 arg2) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_cae9ca51(address arg0, uint256 arg1, uint256 arg2) public returns (bool) {
        if (!msg.value && 0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60) {
            require(arg2 <= 0xffffffffffffffff);
            require(0x04 + arg2 + 0x1f < 0x04 + (msg.data.length - 0x04));
            require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
            require(!(var_a + ((msg.data[0x04 + arg2] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20) > 0xffffffffffffffff | var_a + ((msg.data[0x04 + arg2] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20) < var_a));
            uint256 var_a = var_a + ((msg.data[0x04 + arg2] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20);
            require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] <= 0x04 + (msg.data.length - 0x04));
            storage_map_g[msg.sender][arg0] = arg1;
            emit Event_8c5be1e5(msg.sender, arg0, arg1);
            require(arg0.code.length);
            (bool success, bytes memory ret0) = address(arg0).Unresolved_8f4ffcb1{ value: 0 }(msg.sender); // call
            require(success);
            return true;
        }
        revert();
    }
    
    /// @custom:selector    0xdd62ed3e
    /// @custom:signature   Unresolved_dd62ed3e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dd62ed3e(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(msg.sender == unresolved_8da5cb5b);
        store_n = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_n;
    }
    
    /// @custom:selector    0x7739acc7
    /// @custom:signature   updateChainId(uint8 arg0) public returns (bool)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function updateChainId(uint8 arg0) public returns (bool) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 == uint8(arg0));
        require(msg.sender == unresolved_8da5cb5b);
        if (uint8(arg0) <= 0) {
            return false;
        } else {
            require(uint8(arg0) <= 0x64, "ChainID is too big");
            store_e = uint8(arg0) * 0x0100 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_e;
            return true;
        }
    }
    
    /// @custom:selector    0xf3df5b69
    /// @custom:signature   updateThreshold(uint8 arg0) public returns (bool)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function updateThreshold(uint8 arg0) public returns (bool) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 == uint8(arg0));
        require(msg.sender == unresolved_8da5cb5b);
        if (uint8(arg0) <= 0) {
            return false;
        } else {
            require(uint8(arg0) <= 0x0a, "Threshold has maximum of 10");
            store_e = uint8(arg0) | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_e;
            return true;
        }
    }
}