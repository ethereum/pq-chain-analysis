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
    uint256 public constant MAX_VALIDITY_WINDOW = 5400;
    uint256 public constant TOKEN_TRANSFER_TYPE_HASH = 81470152126206435163777845798730956189084368514167323761239070703254494856218;
    bytes public constant unresolved_715018a6 = 08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000165452463a2072656e6f756e63652064697361626c656400000000000000000000;
    
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_g; // storage slot: 0x00
    address public unresolved_e30c3978; // storage slot: 0x01
    bytes32 store_f; // storage slot: 0x01
    bytes32[] store_h; // storage slot: 0x03
    uint256 store_d; // storage slot: 0x05
    
    mapping(address => uint8) storage_map_b; // storage slot: 0x02
    mapping(address => uint256) public unresolved_2d0335ab; // storage slot: 0x06
    
    error CustomError_00000000();
    event Event_8be0079c();
    event NonceCancelled(address, uint256, uint256);
    event OwnershipTransferStarted(address, address);
    event WorkerAdded(address);
    event WorkerRemoved(address);
    
    /// @custom:selector    0x806ad57e
    /// @custom:signature   addWorker(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function addWorker(address arg0) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        require(arg0, "TRF: Invalid worker");
        if (!storage_map_b[arg0].field_0) {
            storage_map_b[arg0] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_b[arg0];
            emit WorkerAdded(arg0);
        }
    }
    
    /// @custom:selector    0x6a385ae9
    /// @custom:signature   getBalances(address arg0, address[] arg1) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function getBalances(address arg0, address[] arg1) public payable returns (bytes memory) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] * 0x20 <= 0x04 + (msg.data.length - 0x04));
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff) {
            uint256 var_b = var_b + (0x20 + 0x20 * msg.data[0x04 + arg1]);
            if (0 >= msg.data[0x04 + arg1]) {
                return abi.encodePacked(var_b + 0x20 - var_b, var_f);
            } else {
                if (0 < msg.data[0x04 + arg1]) {
                    if (0x04 + arg1 + 0x20 + 0x20 - (0x04 + arg1 + 0x20) >= 0x20 && msg.data[0x04 + arg1 + 0x20] == address(msg.data[0x04 + arg1 + 0x20])) {
                        (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg1 + 0x20])).Unresolved_70a08231(arg0, var_h); // staticcall
                        if (success) {
                            uint256 var_b = var_b + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        }
                    }
                    revert();
                }
            }
        }
    }
    
    /// @custom:selector    0xaa156645
    /// @custom:signature   isWorker(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isWorker(address arg0) public view returns (bool) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        return storage_map_b[arg0].field_0;
    }
    
    /// @custom:selector    0xc4f987a5
    /// @custom:signature   removeWorker(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function removeWorker(address arg0) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        if (storage_map_b[arg0].field_0) {
            storage_map_b[arg0] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_b[arg0];
            emit WorkerRemoved(arg0);
        }
    }
    
    /// @custom:selector    0x0111efb7
    /// @custom:signature   Unresolved_0111efb7(uint256 arg0, address arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_0111efb7(uint256 arg0, address arg1) public view {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] * 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
            require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
            require(address(msg.data[0x04 + arg0 + 0x20]), "TRF: Invalid worker");
        }
    }
    
    /// @custom:selector    0x0509a4c9
    /// @custom:signature   Unresolved_0509a4c9(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_0509a4c9(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure returns (bytes memory) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + (msg.data.length - 0x04) - (0x04 + arg0) >= 0xc0);
        require(msg.data[0x80 + (0x04 + arg0)] < msg.data.length - (0x04 + arg0) - 0x1f);
        require(msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]] <= 0xffffffffffffffff);
        require(0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]] * 0x20);
        if (msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]] <= 0xffffffffffffffff) {
            uint256 var_b = var_b + (0x20 + 0x20 * msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]]);
            if (0 >= msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]]) {
                require(0x04 + arg0 + 0x20 - (0x04 + arg0) >= 0x20);
                require(msg.data[0x04 + arg0] == address(msg.data[0x04 + arg0]));
                require(0x20 + (0x04 + arg0) + 0x20 - (0x20 + (0x04 + arg0)) >= 0x20);
                require(msg.data[0x20 + (0x04 + arg0)] == address(msg.data[0x20 + (0x04 + arg0)]));
                uint256 var_b = 0x20 + var_b + 0xe0;
                return abi.encodePacked(var_b + 0x20 - var_b, var_n);
            } else {
                require(msg.data[0x80 + (0x04 + arg0)] < msg.data.length - (0x04 + arg0) - 0x1f);
                require(msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]] <= 0xffffffffffffffff);
                require(0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]] * 0x20);
                if (0 < msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]]) {
                    require(msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20] < msg.data.length - (0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20) - 0x1f);
                    require(msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20]] <= 0xffffffffffffffff);
                    require(0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20]]);
                }
            }
        }
    }
    
    /// @custom:selector    0x18218f47
    /// @custom:signature   Unresolved_18218f47(uint256 arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_18218f47(uint256 arg0, uint256 arg1) public view returns (bytes memory) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] * 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(arg1 <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] * 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(storage_map_b[msg.sender].field_0, "TRF: Not a worker");
        require(msg.data[0x04 + arg0] == msg.data[0x04 + arg1], "Length mismatch");
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff) {
            uint256 var_d = var_d + (0x20 + 0x20 * msg.data[0x04 + arg0]);
            if (0 >= msg.data[0x04 + arg0]) {
                return abi.encodePacked(var_d + 0x20 - var_d, var_h);
            } else {
                if (0 < msg.data[0x04 + arg0]) {
                    require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) - 0xbf);
                    if (0 < msg.data[0x04 + arg1]) {
                        require(msg.data[0x04 + arg1 + 0x20] < msg.data.length - (0x04 + arg1 + 0x20) - 0x1f);
                        require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] <= 0xffffffffffffffff);
                        require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 <= msg.data.length - msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]]);
                        require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] == address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]));
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x1f911c10
    /// @custom:signature   Unresolved_1f911c10(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_1f911c10(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + (msg.data.length - 0x04) - (0x04 + arg0) >= 0xc0);
        require(arg1 <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] <= 0x04 + (msg.data.length - 0x04));
        require(block.timestamp <= msg.data[0xa0 + (0x04 + arg0)], "TFR: request expired");
        if (block.timestamp <= block.timestamp + 0x1518) {
            require(msg.data[0xa0 + (0x04 + arg0)] <= block.timestamp + 0x1518, "TFR: validity too long");
            require(msg.data[0x40 + (0x04 + arg0)] > 0, "TFR: value invalid");
            require(msg.data[0x80 + (0x04 + arg0)] < msg.data.length - (0x04 + arg0) - 0x1f);
            require(msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]] <= 0xffffffffffffffff);
            require(0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]] * 0x20);
            require(msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]] > 0, "TFR: empty data");
            require(msg.data[0x80 + (0x04 + arg0)] < msg.data.length - (0x04 + arg0) - 0x1f);
            require(msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]] <= 0xffffffffffffffff);
            require(0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]] * 0x20);
            if (0 >= msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]]) {
                require(0 == msg.data[0x40 + (0x04 + arg0)], "TFR: data invalid");
                require(0x04 + arg0 + 0x20 - (0x04 + arg0) >= 0x20);
                require(msg.data[0x04 + arg0] == address(msg.data[0x04 + arg0]));
                require(unresolved_2d0335ab[address(msg.data[0x04 + arg0])] == msg.data[0x60 + (0x04 + arg0)], "TFR: nonce mismatch");
                require(msg.data[0x80 + (0x04 + arg0)] < msg.data.length - (0x04 + arg0) - 0x1f);
                require(msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]] <= 0xffffffffffffffff);
                require(0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]] * 0x20);
                if (msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]] <= 0xffffffffffffffff) {
                    uint256 var_d = var_d + (0x20 + 0x20 * msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]]);
                    if (0 >= msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]]) {
                        require(0x04 + arg0 + 0x20 - (0x04 + arg0) >= 0x20);
                        require(msg.data[0x04 + arg0] == address(msg.data[0x04 + arg0]));
                        require(0x20 + (0x04 + arg0) + 0x20 - (0x20 + (0x04 + arg0)) >= 0x20);
                        require(msg.data[0x20 + (0x04 + arg0)] == address(msg.data[0x20 + (0x04 + arg0)]));
                        uint256 var_d = 0x20 + var_d + 0xe0;
                        if (address(this) == 0x3bd01fcbe46ab949e1f70a129831bc1c2937128a) {
                            uint256 var_d = 0x20 + var_d + 0xa0;
                            uint256 var_d = 0x20 + var_d;
                            require(memory[0x20]);
                            if (0 <= 0x03 && (0 <= 0x03 && (0x01 <= 0x03 && 0 <= 0x03))) {
                                if (0x02 <= 0x03 && 0 <= 0x03) {
                                    if (0x03 <= 0x03) {
                                        require(0 > 0x03, CustomError_d78bce0c());
                                    }
                                    revert CustomError_fce698f7();
                                }
                                revert CustomError_f645eedf();
                            }
                        }
                    } else {
                        require(msg.data[0x80 + (0x04 + arg0)] < msg.data.length - (0x04 + arg0) - 0x1f);
                        require(msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]] <= 0xffffffffffffffff);
                        require(0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]] * 0x20);
                        if (0 < msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]]) {
                            require(msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20] < msg.data.length - (0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20) - 0x1f);
                            require(msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20]] <= 0xffffffffffffffff);
                            require(0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20]]);
                        }
                    }
                }
            } else {
                require(msg.data[0x80 + (0x04 + arg0)] < msg.data.length - (0x04 + arg0) - 0x1f);
                require(msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]] <= 0xffffffffffffffff);
                require(0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]] * 0x20);
                if (0 < msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]]) {
                    if (msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20] < msg.data.length - (0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20) - 0x1f && (msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20]] <= 0xffffffffffffffff && (0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20]] && (0 <= 0x04 && 0x04 <= msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20]])))) {
                        require((0xffffffff00000000000000000000000000000000000000000000000000000000 & (msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20] + 0x20] & 0xffffffff00000000000000000000000000000000000000000000000000000000 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) == 0xa9059cbb00000000000000000000000000000000000000000000000000000000, "TFR: data invalid");
                        if (0x04 <= msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20]] && (msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20]] <= msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20]] && (0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20] + 0x20 + 0x04 + (msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20]] - 0x04) - (0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20] + 0x20 + 0x04) >= 0x40 && msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20] + 0x20 + 0x04] == address(msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20] + 0x20 + 0x04])))) {
                            require(msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20] + 0x20 + 0x04 + 0x20] > 0, "TFR: amount invalid");
                        }
                    }
                    revert();
                }
            }
        }
    }
    
    /// @custom:selector    0x3aefed20
    /// @custom:signature   Unresolved_3aefed20() public payable
    function Unresolved_3aefed20() public payable {
        if (unresolved_2d0335ab[msg.sender] <= unresolved_2d0335ab[msg.sender] + 0x01) {
            unresolved_2d0335ab[msg.sender] += 0x01;
            emit NonceCancelled(msg.sender, unresolved_2d0335ab[msg.sender], unresolved_2d0335ab[msg.sender] + 0x01);
        }
    }
    
    /// @custom:selector    0x7496dea5
    /// @custom:signature   Unresolved_7496dea5(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_7496dea5(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + (msg.data.length - 0x04) - (0x04 + arg0) >= 0xc0);
        require(arg1 <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] <= 0x04 + (msg.data.length - 0x04));
        require(storage_map_b[msg.sender].field_0, "TRF: Not a worker");
        require(store_d - 0x02, CustomError_3ee5aeb5());
        store_d = 0x02;
        require(block.timestamp <= msg.data[0xa0 + (0x04 + arg0)], "TFR: request expired");
        if (block.timestamp <= block.timestamp + 0x1518) {
            require(msg.data[0xa0 + (0x04 + arg0)] <= block.timestamp + 0x1518, "TFR: validity too long");
            require(msg.data[0x40 + (0x04 + arg0)] > 0, "TFR: value invalid");
            require(msg.data[0x80 + (0x04 + arg0)] < msg.data.length - (0x04 + arg0) - 0x1f);
            require(msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]] <= 0xffffffffffffffff);
            require(0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]] * 0x20);
            require(msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]] > 0, "TFR: empty data");
            require(msg.data[0x80 + (0x04 + arg0)] < msg.data.length - (0x04 + arg0) - 0x1f);
            require(msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]] <= 0xffffffffffffffff);
            require(0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]] * 0x20);
            if (0 >= msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]]) {
                require(0 == msg.data[0x40 + (0x04 + arg0)], "TFR: data invalid");
                require(0x04 + arg0 + 0x20 - (0x04 + arg0) >= 0x20);
                require(msg.data[0x04 + arg0] == address(msg.data[0x04 + arg0]));
                require(unresolved_2d0335ab[address(msg.data[0x04 + arg0])] == msg.data[0x60 + (0x04 + arg0)], "TFR: nonce mismatch");
                require(msg.data[0x80 + (0x04 + arg0)] < msg.data.length - (0x04 + arg0) - 0x1f);
                require(msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]] <= 0xffffffffffffffff);
                require(0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]] * 0x20);
                if (msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]] <= 0xffffffffffffffff) {
                    uint256 var_d = var_d + (0x20 + 0x20 * msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]]);
                    if (0 >= msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]]) {
                        require(0x04 + arg0 + 0x20 - (0x04 + arg0) >= 0x20);
                        require(msg.data[0x04 + arg0] == address(msg.data[0x04 + arg0]));
                        require(0x20 + (0x04 + arg0) + 0x20 - (0x20 + (0x04 + arg0)) >= 0x20);
                        require(msg.data[0x20 + (0x04 + arg0)] == address(msg.data[0x20 + (0x04 + arg0)]));
                        uint256 var_d = 0x20 + var_d + 0xe0;
                        if (address(this) == 0x3bd01fcbe46ab949e1f70a129831bc1c2937128a) {
                            uint256 var_d = 0x20 + var_d + 0xa0;
                            uint256 var_d = 0x20 + var_d;
                            require(memory[0x20]);
                            if (0 <= 0x03 && (0 <= 0x03 && (0x01 <= 0x03 && 0 <= 0x03))) {
                                if (0x02 <= 0x03 && 0 <= 0x03) {
                                    if (0x03 <= 0x03) {
                                        require(0 > 0x03, CustomError_d78bce0c());
                                    }
                                    revert CustomError_fce698f7();
                                }
                                revert CustomError_f645eedf();
                            }
                        }
                    } else {
                        require(msg.data[0x80 + (0x04 + arg0)] < msg.data.length - (0x04 + arg0) - 0x1f);
                        require(msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]] <= 0xffffffffffffffff);
                        require(0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]] * 0x20);
                        if (0 < msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]]) {
                            require(msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20] < msg.data.length - (0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20) - 0x1f);
                            require(msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20]] <= 0xffffffffffffffff);
                            require(0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20]]);
                        }
                    }
                }
            } else {
                require(msg.data[0x80 + (0x04 + arg0)] < msg.data.length - (0x04 + arg0) - 0x1f);
                require(msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]] <= 0xffffffffffffffff);
                require(0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]] * 0x20);
                if (0 < msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)]]) {
                    if (msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20] < msg.data.length - (0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20) - 0x1f && (msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20]] <= 0xffffffffffffffff && (0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20]] && (0 <= 0x04 && 0x04 <= msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20]])))) {
                        require((0xffffffff00000000000000000000000000000000000000000000000000000000 & (msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20] + 0x20] & 0xffffffff00000000000000000000000000000000000000000000000000000000 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) == 0xa9059cbb00000000000000000000000000000000000000000000000000000000, "TFR: data invalid");
                        if (0x04 <= msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20]] && (msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20]] <= msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20]] && (0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20] + 0x20 + 0x04 + (msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20]] - 0x04) - (0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20] + 0x20 + 0x04) >= 0x40 && msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20] + 0x20 + 0x04] == address(msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20] + 0x20 + 0x04])))) {
                            require(msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x80 + (0x04 + arg0)] + 0x20] + 0x20 + 0x04 + 0x20] > 0, "TFR: amount invalid");
                        }
                    }
                    revert();
                }
            }
        }
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   Unresolved_79ba5097() public payable
    function Unresolved_79ba5097() public payable {
        require(unresolved_e30c3978 == msg.sender, CustomError_118cdaa7());
        store_f = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
        store_g = var_b | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g;
        emit Event_8be0079c(unresolved_8da5cb5b, var_b);
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        if ((store_h & 0x01) - (store_h / 0x02 < 0x20) && (store_h & 0x01) - (store_h / 0x02 < 0x20)) {
            require(0x01 <= 0x1f, CustomError_b3512b0c());
            if (0x20 <= 0xffffffffffffffff && 0 <= 0xffffffffffffffff) {
                uint256 var_a = var_a + 0x20;
                return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, var_a + 0xe0 - var_a, var_a + 0xe0 + 0x20 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) - var_a, block.chainid, address(this), 0, var_a + 0xe0 + 0x20 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) - var_a, var_k, var_k, var_k);
            }
        }
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        store_f = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
        emit OwnershipTransferStarted(unresolved_8da5cb5b, arg0);
    }
}