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
    uint256 public constant REVISION = 1;
    
    uint256 store_r; // storage slot: 0x00
    uint256 store_a; // storage slot: 0x33
    address public quoter; // storage slot: 0x34
    bytes32 store_i; // storage slot: 0x34
    address public unresolved_8da5cb5b; // storage slot: 0x35
    bytes32 store_p; // storage slot: 0x35
    address public limitOrderVault; // storage slot: 0x36
    bytes32 store_h; // storage slot: 0x36
    address store_q; // storage slot: 0x39
    bytes32 store_j; // storage slot: 0x39
    address store_k; // storage slot: 0x3b
    bytes32 store_l; // storage slot: 0x3b
    address store_o; // storage slot: 0x3c
    bytes32 store_m; // storage slot: 0x3c
    uint256 store_n; // storage slot: 0x3d
    
    mapping(bytes32 => uint256) public ethDeposits; // storage slot: 0x37
    mapping(bytes32 => uint256) public orderStatus; // storage slot: 0x38
    mapping(address => bytes32) storage_map_e; // storage slot: 0x3e
    
    event Deposit(bytes32, address, uint256, address, uint256, address, uint256);
    event FulfillerChanged(address, bool);
    event OrderCancelled(bytes32);
    
    /// @custom:selector    0x7879de90
    /// @custom:signature   cancelOrder(address arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function cancelOrder(address arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(!(arg0 - arg0));
        require(!(arg2 - arg2));
        require(store_a != 0x02, "ReentrancyGuard: reentrant call");
        store_a = 0x02;
        if (!(var_k + 0xe0 > 0xffffffffffffffff | var_k + 0xe0 < var_k)) {
            uint256 var_k = var_k + 0xe0;
            require(!orderStatus[keccak256(memory[var_k + 0x20:var_k + 0x20 + var_n])], "AlreadyFilled");
            orderStatus[0x08c379a000000000000000000000000000000000000000000000000000000000] = 0x02;
            if (arg0 == 0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee) {
                ethDeposits[0x08c379a000000000000000000000000000000000000000000000000000000000] = 0;
                if (ethDeposits[keccak256(memory[var_k + 0x20:var_k + 0x20 + var_n])]) {
                    require(limitOrderVault.code.length);
                    (bool success, bytes memory ret0) = address(limitOrderVault).Unresolved_f3fef3a3{ value: 0 }(msg.sender); // call
                    require(success);
                }
            }
            var_p = keccak256(memory[var_k + 0x20:var_k + 0x20 + var_n]);
            emit OrderCancelled(var_p);
            store_a = 0;
        }
    }
    
    /// @custom:selector    0x34540829
    /// @custom:signature   depositEth(address arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function depositEth(address arg0, uint256 arg1, uint256 arg2) public {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(store_a != 0x02, "ReentrancyGuard: reentrant call");
        store_a = 0x02;
        require(msg.value, "depositEth: VALUE_IS_0");
        if (!(var_k + 0xe0 > 0xffffffffffffffff | var_k + 0xe0 < var_k)) {
            uint256 var_k = var_k + 0xe0;
            require(!ethDeposits[keccak256(memory[var_k + 0x20:var_k + 0x20 + var_n])], "AlreadyExisted");
            require(limitOrderVault, "TransferHelper: transfer to zero address");
            require(address(this).balance >= msg.value, "TransferHelper: insufficient balance");
            payable(address(limitOrderVault)).transfer(msg.value);
            if (!success) {
                if (!(var_k + 0x60 > 0xffffffffffffffff | var_k + 0x60 < var_k)) {
                    uint256 var_k = var_k + 0x60;
                    if (0x44 <= var_w) {
                        require(0x60 + var_x + 0x24 - 0x84 >= 0x20);
                        require(0x20 <= 0xffffffffffffffff);
                        require(0x84 + 0x20 + 0x1f < 0x60 + var_x + 0x24);
                        if (var_y <= 0xffffffffffffffff && !(var_k + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_y) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_k + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_y) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_k)) {
                            uint256 var_k = var_k + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_y) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                            require(0x20 + (0x84 + 0x20) + var_y <= 0x60 + var_x + 0x24);
                        }
                    }
                }
            } else {
                ethDeposits[0x23] = msg.value;
                var_p = keccak256(memory[var_k + 0x20:var_k + 0x20 + var_n]);
                emit Deposit(var_p, 0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee, msg.value, arg0, arg1, msg.sender, arg2);
                store_a = 0;
            }
        }
    }
    
    /// @custom:selector    0xae022496
    /// @custom:signature   fulfillers(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function fulfillers(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_e[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x814cdef6
    /// @custom:signature   keyOf(address arg0, address arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function keyOf(address arg0, address arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5) public pure returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xc0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg3 - arg3));
        if (!(var_h + 0xe0 > 0xffffffffffffffff | var_h + 0xe0 < var_h)) {
            uint256 var_h = var_h + 0xe0;
            var_k = keccak256(memory[var_h + 0x20:var_h + 0x20 + var_l]);
            return var_k;
        }
    }
    
    /// @custom:selector    0x2b644fc9
    /// @custom:signature   setLimitOrderVault(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setLimitOrderVault(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        if (msg.sender != unresolved_8da5cb5b) {
            require(0x31781b4e7fb61756bd0a0ef7850d5e7bf6270fc4 == msg.sender, "!owner");
        } else {
            require(msg.sender == unresolved_8da5cb5b, "!owner");
        }
        store_h = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
    }
    
    /// @custom:selector    0xf912c64b
    /// @custom:signature   setQuoter(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setQuoter(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        if (msg.sender != unresolved_8da5cb5b) {
            require(0x31781b4e7fb61756bd0a0ef7850d5e7bf6270fc4 == msg.sender, "!owner");
        } else {
            require(msg.sender == unresolved_8da5cb5b, "!owner");
        }
        store_i = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
    }
    
    /// @custom:selector    0x5b769f3c
    /// @custom:signature   setWETH(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setWETH(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        if (msg.sender != unresolved_8da5cb5b) {
            require(0x31781b4e7fb61756bd0a0ef7850d5e7bf6270fc4 == msg.sender, "!owner");
        } else {
            require(msg.sender == unresolved_8da5cb5b, "!owner");
        }
        store_j = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_j;
    }
    
    /// @custom:selector    0x05c8011e
    /// @custom:signature   Unresolved_05c8011e(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_05c8011e(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(msg.sender == store_k, "!expectedV3Pool");
        store_l = store_l & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        store_m = store_m & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        store_n = 0;
        require(address(0x16f42f82c9bab312eb254185698e23f839ef537c).code.length);
        uint256 var_e = msg.data[0x04 + arg2];
        (bool success, bytes memory ret0) = address(0x16f42f82c9bab312eb254185698e23f839ef537c).Unresolved_4150f34b(arg0); // delegatecall
        require(success);
        if (success && !(var_f > 0xffffffffffffffff | var_f < var_f)) {
            var_f = var_f;
            require(var_f - var_f >= 0);
        }
    }
    
    /// @custom:selector    0x13af4035
    /// @custom:signature   Unresolved_13af4035(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_13af4035(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        if (msg.sender != unresolved_8da5cb5b) {
            require(0x31781b4e7fb61756bd0a0ef7850d5e7bf6270fc4 == msg.sender, "!owner");
        } else {
            require(msg.sender == unresolved_8da5cb5b, "!owner");
        }
        store_p = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_p | arg0;
    }
    
    /// @custom:selector    0x23a69e75
    /// @custom:signature   Unresolved_23a69e75(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_23a69e75(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(msg.sender == store_k, "!expectedV3Pool");
        store_l = store_l & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        store_m = store_m & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        store_n = 0;
        require(address(0x16f42f82c9bab312eb254185698e23f839ef537c).code.length);
        uint256 var_e = msg.data[0x04 + arg2];
        (bool success, bytes memory ret0) = address(0x16f42f82c9bab312eb254185698e23f839ef537c).Unresolved_4150f34b(arg0); // delegatecall
        require(success);
        if (success && !(var_f > 0xffffffffffffffff | var_f < var_f)) {
            var_f = var_f;
            require(var_f - var_f >= 0);
        }
    }
    
    /// @custom:selector    0x240eed63
    /// @custom:signature   Unresolved_240eed63(address arg0, address arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_240eed63(address arg0, address arg1, uint256 arg2) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(msg.sender != unresolved_8da5cb5b, "!owner");
        require(0x31781b4e7fb61756bd0a0ef7850d5e7bf6270fc4 == msg.sender, "!owner");
        require(address(0x16f42f82c9bab312eb254185698e23f839ef537c).code.length);
        (bool success, bytes memory ret0) = address(0x16f42f82c9bab312eb254185698e23f839ef537c).Unresolved_d1660f99(arg1); // delegatecall
        require(success);
        if (success) {
            if (!(var_e > 0xffffffffffffffff | var_e < var_e)) {
                return ;
            }
        } else {
            return ;
        }
    }
    
    /// @custom:selector    0x2c8958f6
    /// @custom:signature   Unresolved_2c8958f6(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_2c8958f6(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(msg.sender == store_k, "!expectedV3Pool");
        store_l = store_l & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        store_m = store_m & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        store_n = 0;
        require(address(0x16f42f82c9bab312eb254185698e23f839ef537c).code.length);
        uint256 var_e = msg.data[0x04 + arg2];
        (bool success, bytes memory ret0) = address(0x16f42f82c9bab312eb254185698e23f839ef537c).Unresolved_4150f34b(arg0); // delegatecall
        require(success);
        if (success && !(var_f > 0xffffffffffffffff | var_f < var_f)) {
            var_f = var_f;
            require(var_f - var_f >= 0);
        }
    }
    
    /// @custom:selector    0x38048cbc
    /// @custom:signature   Unresolved_38048cbc(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_38048cbc(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        if (msg.sender != unresolved_8da5cb5b) {
            require(0x31781b4e7fb61756bd0a0ef7850d5e7bf6270fc4 == msg.sender, "!owner");
        } else {
            require(msg.sender == unresolved_8da5cb5b, "!owner");
        }
        storage_map_e[arg0] = uint8(arg1) | storage_map_e[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        emit FulfillerChanged(arg0, arg1);
    }
    
    /// @custom:selector    0x781dc70a
    /// @custom:signature   Unresolved_781dc70a(uint256 arg0, uint256 arg1, address arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_781dc70a(uint256 arg0, uint256 arg1, address arg2) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_d = msg.data[0x04 + arg0];
            require(arg2 - arg2);
        }
    }
    
    /// @custom:selector    0x873342af
    /// @custom:signature   Unresolved_873342af() public view returns (uint64)
    function Unresolved_873342af() public view returns (uint64) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (!(var_d + 0x60 > 0xffffffffffffffff | var_d + 0x60 < var_d)) {
            uint256 var_d = var_d + 0x60;
            uint64 var_g = uint64(keccak256(memory[var_d + 0x20:var_d + 0x20 + var_h]));
            return var_g;
        }
    }
    
    /// @custom:selector    0x91dd7346
    /// @custom:signature   Unresolved_91dd7346(uint256 arg0) public payable returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_91dd7346(uint256 arg0) public payable returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        uint256 var_c = msg.data[0x04 + arg0];
        (bool success, bytes memory ret0) = address(0x16f42f82c9bab312eb254185698e23f839ef537c).Unresolved_6d8d5b10(0x20); // delegatecall
        require(success);
        if (success) {
            if (!(var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_d + ret0.length - var_d >= 0x20);
                require(var_i <= 0xffffffffffffffff);
                require(var_d + var_i + 0x1f < var_d + ret0.length);
                if (var_j <= 0xffffffffffffffff && !(var_d + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_j) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_j) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                    uint256 var_d = var_d + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_j) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    require(var_d + var_i + 0x20 + var_j > var_d + ret0.length);
                }
            }
        } else {
            return abi.encodePacked(0x20, 0x4e487b7100000000000000000000000000000000000000000000000000000000);
        }
    }
    
    /// @custom:selector    0xa5fdd7f6
    /// @custom:signature   Unresolved_a5fdd7f6(address arg0, address arg1, uint256 arg2, address arg3, uint256 arg4, uint64 arg5, uint256 arg6, uint256 arg7) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint64", "bytes8", "int64"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_a5fdd7f6(address arg0, address arg1, uint256 arg2, address arg3, uint256 arg4, uint64 arg5, uint256 arg6, uint256 arg7) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0100);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg3 - arg3));
        require(arg6 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg6] <= 0xffffffffffffffff);
        require(arg7 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg7] <= 0xffffffffffffffff);
        require(store_a != 0x02, "ReentrancyGuard: reentrant call");
        store_a = 0x02;
        require(msg.sender != unresolved_8da5cb5b, "!fulfiller");
        require(msg.sender == 0x31781b4e7fb61756bd0a0ef7850d5e7bf6270fc4, "!fulfiller");
        if (!(var_k + 0xe0 > 0xffffffffffffffff | var_k + 0xe0 < var_k)) {
            uint256 var_k = var_k + 0xe0;
            if (arg5 / 0x03e8 <= arg5 / 0x03e8 + 0x278d00) {
                require(block.timestamp <= arg5 / 0x03e8 + 0x278d00, "OrderExpired");
                if (!(var_k + 0x60 > 0xffffffffffffffff | var_k + 0x60 < var_k)) {
                    uint256 var_k = var_k + 0x60;
                    require(uint64(keccak256(memory[var_k + 0x20:var_k + 0x20 + var_t])) == uint64(arg5 >> 0x40), "BadSaltDomain");
                    require(!orderStatus[keccak256(memory[var_k + 0x20:var_k + 0x20 + var_t])], "AlreadyFilled");
                    if (!(arg1 - 0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee)) {
                        require(ethDeposits[keccak256(memory[var_k + 0x20:var_k + 0x20 + var_t])] == arg2, "!balance");
                        ethDeposits[keccak256(memory[var_k + 0x20:var_k + 0x20 + var_t])] = 0;
                        require(limitOrderVault.code.length);
                        (bool success, bytes memory ret0) = address(limitOrderVault).Unresolved_f3fef3a3{ value: 0 }(address(this)); // call
                        require(success);
                        if (!success) {
                            orderStatus[keccak256(memory[var_k + 0x20:var_k + 0x20 + var_t])] = 0x01;
                            require(0x04 + arg7 + 0x20 + msg.data[0x04 + arg7] - (0x04 + arg7 + 0x20) >= 0x80);
                            require(!(address(msg.data[0x04 + arg7 + 0x20]) - msg.data[0x04 + arg7 + 0x20]));
                            require(msg.data[0x04 + arg7 + 0x20 + 0x40] <= 0xffffffffffffffff);
                            require(0x04 + arg7 + 0x20 + msg.data[0x04 + arg7] - (0x04 + arg7 + 0x20 + msg.data[0x04 + arg7 + 0x20 + 0x40]) < 0x0180);
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xad5c4648
    /// @custom:signature   Unresolved_ad5c4648() public view returns (address)
    function Unresolved_ad5c4648() public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_q;
    }
    
    /// @custom:selector    0xc0c53b8b
    /// @custom:signature   Unresolved_c0c53b8b(address arg0, address arg1, address arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c0c53b8b(address arg0, address arg1, address arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        require(0x01 > store_r, "Contract instance has already been initialized");
        store_r = 0x01;
        store_p = msg.sender | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_p;
        store_i = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
        store_j = arg1 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_j;
        store_h = arg2 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
    }
    
    /// @custom:selector    0xf9066e3d
    /// @custom:signature   Unresolved_f9066e3d(address arg0, address arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_f9066e3d(address arg0, address arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xc0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg3 - arg3));
        require(store_a != 0x02, "ReentrancyGuard: reentrant call");
        store_a = 0x02;
        require(msg.sender != unresolved_8da5cb5b, "!fulfiller");
        require(msg.sender == 0x31781b4e7fb61756bd0a0ef7850d5e7bf6270fc4, "!fulfiller");
        if (!(var_k + 0xe0 > 0xffffffffffffffff | var_k + 0xe0 < var_k)) {
            uint256 var_k = var_k + 0xe0;
            require(!orderStatus[keccak256(memory[var_k + 0x20:var_k + 0x20 + var_n])], "AlreadyFilled");
            orderStatus[0x08c379a000000000000000000000000000000000000000000000000000000000] = 0x02;
            if (arg1 == 0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee) {
                ethDeposits[0x08c379a000000000000000000000000000000000000000000000000000000000] = 0;
                if (msg.sender && !(0x01adb0 * tx.gasprice / 0x01adb0 - tx.gasprice)) {
                    if (0x01adb0 * tx.gasprice > ethDeposits[keccak256(memory[var_k + 0x20:var_k + 0x20 + var_n])]) {
                        require(limitOrderVault.code.length);
                        (bool success, bytes memory ret0) = address(limitOrderVault).Unresolved_f3fef3a3{ value: 0 }(msg.sender); // call
                        require(success);
                        if (success && !(var_k > 0xffffffffffffffff | var_k < var_k)) {
                            uint256 var_k = var_k;
                            require(var_k - var_k < 0);
                        }
                    } else {
                        if (0x01adb0 * tx.gasprice) {
                            require(limitOrderVault.code.length);
                            (bool success, bytes memory ret0) = address(limitOrderVault).Unresolved_f3fef3a3{ value: 0 }(msg.sender); // call
                            require(success);
                            if (success) {
                                if (!(var_k > 0xffffffffffffffff | var_k < var_k)) {
                                    uint256 var_k = var_k;
                                    require(var_k - var_k < 0);
                                }
                            } else {
                                if (ethDeposits[keccak256(memory[var_k + 0x20:var_k + 0x20 + var_n])] - 0x01adb0 * tx.gasprice <= ethDeposits[keccak256(memory[var_k + 0x20:var_k + 0x20 + var_n])]) {
                                    if (ethDeposits[keccak256(memory[var_k + 0x20:var_k + 0x20 + var_n])] - 0x01adb0 * tx.gasprice) {
                                        require(!limitOrderVault.code.length);
                                    } else {
                                        var_p = keccak256(memory[var_k + 0x20:var_k + 0x20 + var_n]);
                                        emit OrderCancelled(var_p);
                                        store_a = 0;
                                    }
                                }
                            }
                        } else {
                            if (ethDeposits[keccak256(memory[var_k + 0x20:var_k + 0x20 + var_n])]) {
                                require(limitOrderVault.code.length);
                                (bool success, bytes memory ret0) = address(limitOrderVault).Unresolved_f3fef3a3{ value: 0 }(arg0); // call
                                require(success);
                            }
                            var_p = keccak256(memory[var_k + 0x20:var_k + 0x20 + var_n]);
                            emit OrderCancelled(var_p);
                            store_a = 0;
                        }
                    }
                }
            } else {
                var_p = keccak256(memory[var_k + 0x20:var_k + 0x20 + var_n]);
                emit OrderCancelled(var_p);
                store_a = 0;
            }
        }
    }
    
    /// @custom:selector    0xfa461e33
    /// @custom:signature   Unresolved_fa461e33(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_fa461e33(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(msg.sender == store_k, "!expectedV3Pool");
        store_l = store_l & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        store_m = store_m & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        store_n = 0;
        require(address(0x16f42f82c9bab312eb254185698e23f839ef537c).code.length);
        uint256 var_e = msg.data[0x04 + arg2];
        (bool success, bytes memory ret0) = address(0x16f42f82c9bab312eb254185698e23f839ef537c).Unresolved_4150f34b(arg0); // delegatecall
        require(success);
        if (success && !(var_f > 0xffffffffffffffff | var_f < var_f)) {
            var_f = var_f;
            require(var_f - var_f >= 0);
        }
    }
}