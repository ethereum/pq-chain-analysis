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
    uint256 public constant genesisHash = 115344620229992361549318895583931970167763523649043705084662778450542930731084;
    uint256 public constant unresolved_ecd25e55 = 1000000;
    
    bytes32 store_d; // storage slot: 0x00
    bytes32 store_a; // storage slot: 0x01
    bytes32 store_c; // storage slot: 0x02
    bytes32[] store_e; // storage slot: 0x03
    
    mapping(uint256 => bytes32) storage_map_b; // storage slot: 0x04
    
    error WrongType();
    event Event_d868d48f();
    
    /// @custom:selector    0x15e5a1e5
    /// @custom:signature   epochStart() public view returns (uint256)
    function epochStart() public view returns (uint256) {
        return store_a;
    }
    
    /// @custom:selector    0x1f17825f
    /// @custom:signature   getReceiptsRoot(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getReceiptsRoot(uint256 arg0) public view returns (uint256) {
        require(storage_map_b[arg0], "receipts root not stored");
        return storage_map_b[arg0].field_1;
    }
    
    /// @custom:selector    0xc3801938
    /// @custom:signature   getStateRoot(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getStateRoot(uint256 arg0) public view returns (uint256) {
        require(storage_map_b[arg0], "state root not stored");
        return storage_map_b[arg0].field_2;
    }
    
    /// @custom:selector    0x0ffabdeb
    /// @custom:signature   hasReceiptsRoot(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function hasReceiptsRoot(uint256 arg0) public view returns (bool) {
        return storage_map_b[arg0];
    }
    
    /// @custom:selector    0x8744700d
    /// @custom:signature   setCommitment() public view returns (uint256)
    function setCommitment() public view returns (uint256) {
        return store_c;
    }
    
    /// @custom:selector    0x2755cd2d
    /// @custom:signature   tip() public view returns (uint256)
    function tip() public view returns (uint256) {
        return store_d;
    }
    
    /// @custom:selector    0x01aac968
    /// @custom:signature   Unresolved_01aac968(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_01aac968(uint256 arg0) public view returns (uint256) {
        return storage_map_b[arg0];
    }
    
    /// @custom:selector    0x04523e61
    /// @custom:signature   Unresolved_04523e61(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_04523e61(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x2a940fa0
    /// @custom:signature   Unresolved_2a940fa0(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_2a940fa0(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg0 + 0x1f);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        uint256 var_a = 0x40 + var_a;
        require(var_s >= 0xc0, CustomError_34ea3f6e());
        require(var_s >= 0xc0, CustomError_eab19d6b());
        require(0 - var_r, CustomError_deaee7b8());
        if (uint8(var_u) - 0xf7 <= 0xff) {
            require(0x01 > uint8(uint8(var_u) - 0xf7) + 0x01, CustomError_deaee7b8());
        }
    }
    
    /// @custom:selector    0x823570c5
    /// @custom:signature   Unresolved_823570c5() public view returns (uint256)
    function Unresolved_823570c5() public view returns (uint256) {
        return store_e;
    }
    
    /// @custom:selector    0xb433c091
    /// @custom:signature   Unresolved_b433c091(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b433c091(uint256 arg0) public view returns (uint256) {
        require(arg0 < store_e);
        return store_e[arg0];
    }
    
    /// @custom:selector    0xc24b389d
    /// @custom:signature   Unresolved_c24b389d(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_c24b389d(uint256 arg0, uint256 arg1) public payable {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(storage_map_b[arg0], CustomError_0c4ba7e5());
        require(0 - msg.data[0x04 + arg1], CustomError_6dcb6ea0());
        if (0 >= msg.data[0x04 + arg1]) {
            require(!storage_map_b[arg0], CustomError_a0094ce3());
            require(storage_map_b[arg0], CustomError_7368b08c());
            uint256 var_c = var_c + 0x60;
            storage_map_b[arg0] = var_g;
            storage_map_b[arg0].field_1 = var_h;
            storage_map_b[arg0].field_2 = var_i;
            emit Event_d868d48f(arg0, 0, 0);
        } else {
            if (0 < msg.data[0x04 + arg1]) {
                require(msg.data[0x04 + arg1 + 0x20] < msg.data.length - (0x04 + arg1 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] <= 0xffffffffffffffff);
                require(0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) <= msg.data.length - msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]]);
                uint256 var_g = msg.data[0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]):0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]]];
                require(keccak256(memory[var_c:var_c + (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] + var_c - var_c)]) == storage_map_b[arg0], CustomError_e779b90b());
                if (0 < msg.data[0x04 + arg1]) {
                    require(msg.data[0x04 + arg1 + 0x20] < msg.data.length - (0x04 + arg1 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                    require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] <= 0xffffffffffffffff);
                    require(0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) <= msg.data.length - msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]]);
                    uint256 var_c = 0x40 + var_c;
                    require(var_l >= 0xc0, CustomError_34ea3f6e());
                    require(var_l >= 0xc0, CustomError_eab19d6b());
                    require(0 - var_g, CustomError_deaee7b8());
                    if (uint8(var_m) - 0xf7 <= 0xff) {
                        require(0x01 > uint8(uint8(var_m) - 0xf7) + 0x01, CustomError_deaee7b8());
                    }
                }
            }
        }
    }
}