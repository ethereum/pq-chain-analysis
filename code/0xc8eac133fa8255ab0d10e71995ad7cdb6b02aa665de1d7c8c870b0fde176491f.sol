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
    uint256 public constant RELAYER_ROLE = 102547770735452218668329474129228402032596641604203437911260885007774093348292;
    uint256 public constant unresolved_a217fddf = 0;
    uint256 public constant WRAPPER_ROLE = 30939786779665658069566678671609942056438226464661421884242254958816841967441;
    
    bytes32 store_f; // storage slot: 0xcb
    string public unresolved_06fdde03; // storage slot: 0xcc
    string public unresolved_95d89b41; // storage slot: 0xcd
    address public unresolved_fc0c546a; // storage slot: 0xfb
    uint8 store_i; // storage slot: 0x0196
    
    mapping(uint256 => mapping(address => bytes32)) storage_map_g; // storage slot: 0x65
    mapping(uint256 => bytes32) storage_map_h; // storage slot: 0x97
    mapping(address => uint256) public unresolved_70a08231; // storage slot: 0xc9
    mapping(address => mapping(address => uint256)) storage_map_e; // storage slot: 0xca
    mapping(address => mapping(uint256 => bytes32)) storage_map_k; // storage slot: 0xfc
    mapping(address => mapping(uint256 => bytes32)) storage_map_a; // storage slot: 0x0162
    mapping(address => uint256) storage_map_b; // storage slot: 0x0163
    
    event Burnt(address, uint256);
    event Event_8c5be1e5();
    event Event_f6391f5c();
    event Mint(address, uint256);
    event Transfer(address, address, uint256);
    
    /// @custom:selector    0x3b89bb86
    /// @custom:signature   execute(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function execute(address arg0, uint256 arg1) public payable {
        require(true);
        require(storage_map_a[arg0][arg1].field_4, "ERC20Reservable: reservation does not exist");
        require(msg.sender == storage_map_a[arg0][arg1].field_3.field_0, "ERC20Reservable: this address is not authorized to execute this reservation");
        require(storage_map_a[arg0][arg1].field_4 > block.number, "ERC20Reservable: reservation has expired and cannot be executed");
        if (storage_map_a[arg0][arg1].field_5.field_0 <= 0x03) {
            require(storage_map_a[arg0][arg1].field_5.field_0 == 0x01, "ERC20Reservable: invalid reservation status to execute");
            if (storage_map_a[arg0][arg1] <= ~storage_map_a[arg0][arg1].field_1) {
                storage_map_a[arg0][arg1].field_5 = 0x03 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[arg0][arg1].field_5;
                if (storage_map_b[arg0] >= storage_map_b[arg0] + storage_map_b[arg0].field_1) {
                    storage_map_b[arg0] -= storage_map_b[arg0] + storage_map_b[arg0].field_1;
                    require(arg0, "ERC20: transfer from the zero address");
                    require(storage_map_b[arg0].field_3.field_0.field_0, "ERC20: transfer to the zero address");
                    if (unresolved_70a08231[arg0] >= unresolved_70a08231[arg0]) {
                        require(unresolved_70a08231[arg0] - unresolved_70a08231[arg0] >= unresolved_70a08231[arg0].field_1, "ERC20Reservable: transfer amount exceeds unreserved balance");
                        require(unresolved_70a08231[arg0] >= unresolved_70a08231[arg0].field_1, "ERC20: transfer amount exceeds balance");
                        unresolved_70a08231[arg0] -= unresolved_70a08231[arg0].field_1;
                        if (unresolved_70a08231[unresolved_70a08231[arg0].field_3.field_0.field_0] <= ~unresolved_70a08231[unresolved_70a08231[arg0].field_3.field_0.field_0].field_1) {
                            unresolved_70a08231[unresolved_70a08231[arg0].field_3.field_0.field_0] += unresolved_70a08231[unresolved_70a08231[arg0].field_3.field_0.field_0].field_1;
                            emit Transfer(arg0, unresolved_70a08231[unresolved_70a08231[arg0].field_3.field_0.field_0].field_3.field_0.field_0, unresolved_70a08231[unresolved_70a08231[arg0].field_3.field_0.field_0].field_1);
                            revert("ERC20: transfer from the zero address");
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xa22ac5a9
    /// @custom:signature   getReservation(address arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function getReservation(address arg0, uint256 arg1) public view returns (bytes memory) {
        require(true);
        if (storage_map_a[arg0][arg1].field_5.field_0 < 0x04) {
            return abi.encodePacked(storage_map_a[arg0][arg1], storage_map_a[arg0][arg1].field_1, storage_map_a[arg0][arg1].field_2.field_0.field_0, storage_map_a[arg0][arg1].field_3.field_0.field_0, storage_map_a[arg0][arg1].field_4, storage_map_a[arg0][arg1].field_5.field_0);
        }
    }
    
    /// @custom:selector    0x8bd317eb
    /// @custom:signature   reclaim(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function reclaim(address arg0, uint256 arg1) public payable {
        require(true);
        require(storage_map_a[arg0][arg1].field_4, "ERC20Reservable: reservation does not exist");
        require(msg.sender == storage_map_a[arg0][arg1].field_3.field_0, "ERC20Reservable: only the sender or the executor can reclaim the reservation back to the sender");
        require(msg.sender == storage_map_a[arg0][arg1].field_3.field_0, "ERC20Reservable: reservation has not expired or you are not the executor and cannot be reclaimed");
        if (storage_map_a[arg0][arg1].field_5.field_0 <= 0x03) {
            require(storage_map_a[arg0][arg1].field_5.field_0 == 0x01, "ERC20Reservable: invalid reservation status to reclaim");
            storage_map_a[arg0][arg1].field_5 = 0x02 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[arg0][arg1].field_5;
        }
    }
    
    /// @custom:selector    0x36bd063a
    /// @custom:signature   unreservedBalanceOf(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function unreservedBalanceOf(address arg0) public view returns (uint256) {
        require(true);
        if (unresolved_70a08231[arg0] >= unresolved_70a08231[arg0]) {
            return unresolved_70a08231[arg0] - unresolved_70a08231[arg0];
        }
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if (0x5a05180f00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
            return 0x5a05180f00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        } else {
            if (0x7965db0b00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
                return 0x7965db0b00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
            } else {
                return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
            }
        }
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (bool) {
        require(true);
        require(msg.sender, "ERC20: approve from the zero address");
        require(arg0, "ERC20: approve to the zero address");
        storage_map_e[msg.sender][arg0] = arg1;
        emit Event_8c5be1e5(msg.sender, arg0, arg1);
        return true;
    }
    
    /// @custom:selector    0x0982d5b0
    /// @custom:signature   Unresolved_0982d5b0(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_0982d5b0(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x18160ddd
    /// @custom:signature   Unresolved_18160ddd() public view returns (uint256)
    function Unresolved_18160ddd() public view returns (uint256) {
        return store_f;
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x248a9ca3
    /// @custom:signature   Unresolved_248a9ca3(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_248a9ca3(uint256 arg0) public view returns (uint256) {
        return storage_map_g[arg0].field_1;
    }
    
    /// @custom:selector    0x2f2ff15d
    /// @custom:signature   Unresolved_2f2ff15d(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f2ff15d(uint256 arg0, address arg1) public payable {
        require(true);
        if (storage_map_g[storage_map_g[arg0].field_1][msg.sender].field_0) {
            if (!storage_map_h[arg0].field_1[arg1]) {
                storage_map_h[arg0].field_1[arg1] += 0x01;
                storage_map_h[arg0].field_1[arg1][storage_map_h[arg0].field_1[arg1]] = arg1;
                storage_map_h[arg0].field_1[arg1].field_1[arg1] = storage_map_h[arg0].field_1[arg1].field_1[arg1];
            }
        } else {
            if (!(0x02 & 0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) && (0x02 <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7 && (0x2a <= 0xffffffffffffffff && (0 < var_e && (0x01 < var_e && (!(0x02 & 0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) && 0x01 <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0x313ce567
    /// @custom:signature   Unresolved_313ce567() public view returns (bool)
    function Unresolved_313ce567() public view returns (bool) {
        return store_i;
    }
    
    /// @custom:selector    0x36568abe
    /// @custom:signature   Unresolved_36568abe(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_36568abe(uint256 arg0, address arg1) public payable {
        require(true);
        require(msg.sender == arg1, "AccessControl: can only renounce roles for self");
        storage_map_g[arg0][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_g[arg0][arg1];
        emit Event_f6391f5c(arg0, arg1, msg.sender);
        if (storage_map_h[arg0].field_1[arg1] && (storage_map_h[arg0].field_1[arg1] >= 0x01 && (storage_map_h[arg0].field_1[arg1] >= 0x01 && (storage_map_h[arg0].field_1[arg1] - 0x01 < storage_map_h[arg0].field_1[arg1] && storage_map_h[arg0].field_1[arg1] - 0x01 < storage_map_h[arg0].field_1[arg1])))) {
            storage_map_h[arg0].field_1[arg1][storage_map_h[arg0].field_1[arg1] - 0x01] = storage_map_h[arg0].field_1[arg1][storage_map_h[arg0].field_1[arg1] - 0x01];
            storage_map_h[arg0].field_1[arg1].field_1[storage_map_h[arg0].field_1[arg1][storage_map_h[arg0].field_1[arg1] - 0x01]] = storage_map_h[arg0].field_1[arg1].field_1[storage_map_h[arg0].field_1[arg1][storage_map_h[arg0].field_1[arg1] - 0x01]];
            if (storage_map_h[arg0].field_1[arg1].field_1[storage_map_h[arg0].field_1[arg1][storage_map_h[arg0].field_1[arg1] - 0x01]]) {
                storage_map_h[arg0].field_1[arg1].field_1[storage_map_h[arg0].field_1[arg1][storage_map_h[arg0].field_1[arg1] - 0x01]][storage_map_h[arg0].field_1[arg1].field_1[storage_map_h[arg0].field_1[arg1][storage_map_h[arg0].field_1[arg1] - 0x01]] - 0x01] = 0;
                storage_map_h[arg0].field_1[arg1].field_1[storage_map_h[arg0].field_1[arg1][storage_map_h[arg0].field_1[arg1] - 0x01]] -= 0x01;
                storage_map_h[arg0].field_1[arg1].field_1[storage_map_h[arg0].field_1[arg1][storage_map_h[arg0].field_1[arg1] - 0x01]].field_1[arg1] = 0;
            }
        }
    }
    
    /// @custom:selector    0x39509351
    /// @custom:signature   Unresolved_39509351(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_39509351(address arg0, uint256 arg1) public payable returns (bool) {
        require(true);
        if (storage_map_e[msg.sender][arg0] <= ~arg1) {
            require(msg.sender, "ERC20: approve from the zero address");
            require(arg0, "ERC20: approve to the zero address");
            storage_map_e[msg.sender][arg0] += arg1;
            emit Event_8c5be1e5(msg.sender, arg0, storage_map_e[msg.sender][arg0] + arg1);
            return true;
        }
    }
    
    /// @custom:selector    0x42966c68
    /// @custom:signature   Unresolved_42966c68(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_42966c68(uint256 arg0) public payable {
        uint256 var_c = 0x64 + var_d - var_d + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0;
        require(address(this).balance >= 0, "Address: insufficient balance for call");
        require(unresolved_fc0c546a.code.length, "Address: call to non-contract");
        payable(address(unresolved_fc0c546a)).transfer(0);
        if (ret0.length == 0) {
            if (!success) {
                require(!var_j);
                require(0 < var_n, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
            } else {
                if (0x80 + var_j - 0x80 >= 0x20) {
                    require(var_c, "SafeERC20: ERC20 operation did not succeed");
                    emit Burnt(msg.sender, arg0);
                    require(msg.sender, "ERC20: burn from the zero address");
                    if (unresolved_70a08231[msg.sender] >= unresolved_70a08231[msg.sender]) {
                        if (unresolved_70a08231[msg.sender] - unresolved_70a08231[msg.sender] >= arg0) {
                            revert("ERC20: burn amount exceeds balance");
                        } else {
                            revert("ERC20Reservable: transfer amount exceeds unreserved balance");
                        }
                    }
                }
                revert();
            }
        } else {
            require(success);
        }
    }
    
    /// @custom:selector    0x69cd5d3b
    /// @custom:signature   Unresolved_69cd5d3b(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_69cd5d3b(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable {
        require(true);
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require(unresolved_70a08231[arg0] >= arg1, "ERC20Wrapper: burn amount exceed balance");
        require(!storage_map_k[arg0][arg3].field_0, "ERC20Wrapper: the nonce has already been used for this address");
        storage_map_k[arg0][arg3] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_k[arg0][arg3];
        if (0x01 < 0x05) {
            uint256 var_k = var_k + (0x20 + (0x1f + msg.data[0x04 + arg4]) / 0x20 * 0x20);
            if (0x41 != var_q) {
                require(0x40 == var_q, "ECDSA: invalid signature length");
                require((var_v & 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, "ECDSA: invalid signature 's' value");
                require(0x1b != uint8(0x1b + (var_v >> 0xff)), "ECDSA: invalid signature 'v' value");
                require(0x1c == uint8(0x1b + (var_v >> 0xff)), "ECDSA: invalid signature 'v' value");
                uint256 var_k = var_k + 0x20;
                require(!memory[0x20], "ECDSA: invalid signature");
            } else {
                require(var_v <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, "ECDSA: invalid signature 's' value");
                require(0x1b == uint8(var_ad), "ECDSA: invalid signature 'v' value");
                uint256 var_k = var_k + 0x20;
                require(memory[0x20]);
                require(address(var_ae), "ECDSA: invalid signature");
                require(address(var_ae) == arg0, "Validate: invalid signature");
                address var_a = var_a;
                if (0 < storage_map_h[var_a]) {
                    var_a = keccak256(var_a, 0x97);
                    require(arg0, "ERC20: transfer from the zero address");
                    require(storage_map_h[var_a][0].field_0, "ERC20: transfer to the zero address");
                    if (unresolved_70a08231[arg0] >= unresolved_70a08231[arg0]) {
                        require(unresolved_70a08231[arg0] - unresolved_70a08231[arg0] >= arg2, "ERC20Reservable: transfer amount exceeds unreserved balance");
                        require(unresolved_70a08231[arg0] >= arg2, "ERC20: transfer amount exceeds balance");
                        unresolved_70a08231[arg0] -= arg2;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x80c9dcf7
    /// @custom:signature   Unresolved_80c9dcf7(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_80c9dcf7(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x9010d07c
    /// @custom:signature   Unresolved_9010d07c(uint256 arg0, uint256 arg1) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_9010d07c(uint256 arg0, uint256 arg1) public view returns (address) {
        if (arg1 < storage_map_h[arg0]) {
            return storage_map_h[arg0][arg1].field_0;
        }
    }
    
    /// @custom:selector    0x91d14854
    /// @custom:signature   Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool) {
        require(true);
        return storage_map_g[arg0][arg1].field_0;
    }
    
    /// @custom:selector    0xa0712d68
    /// @custom:signature   Unresolved_a0712d68(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_a0712d68(uint256 arg0) public payable {
        uint256 var_d = 0x84 + var_e - var_e + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0;
        require(address(this).balance >= 0, "Address: insufficient balance for call");
        require(unresolved_fc0c546a.code.length, "Address: call to non-contract");
        payable(address(unresolved_fc0c546a)).transfer(0);
        if (ret0.length == 0) {
            if (!success) {
                require(!var_k);
                require(0 < var_o, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
            } else {
                if (0x80 + var_k - 0x80 >= 0x20) {
                    require(var_d, "SafeERC20: ERC20 operation did not succeed");
                    emit Mint(msg.sender, arg0);
                    require(msg.sender, "ERC20: mint to the zero address");
                    if (unresolved_70a08231[0] >= unresolved_70a08231[0]) {
                        require(unresolved_70a08231[0] - unresolved_70a08231[0] >= arg0, "ERC20Reservable: transfer amount exceeds unreserved balance");
                    }
                }
                revert();
            }
        } else {
            require(success);
        }
    }
    
    /// @custom:selector    0xa457c2d7
    /// @custom:signature   Unresolved_a457c2d7(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a457c2d7(address arg0, uint256 arg1) public payable returns (bool) {
        require(true);
        require(storage_map_e[msg.sender][arg0] >= arg1, "ERC20: decreased allowance below zero");
        require(msg.sender, "ERC20: approve from the zero address");
        require(arg0, "ERC20: approve to the zero address");
        storage_map_e[msg.sender][arg0] -= arg1;
        emit Event_8c5be1e5(msg.sender, arg0, storage_map_e[msg.sender][arg0] - arg1);
        return true;
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (bool) {
        require(true);
        require(msg.sender, "ERC20: transfer from the zero address");
        require(arg0, "ERC20: transfer to the zero address");
        if (unresolved_70a08231[msg.sender] >= unresolved_70a08231[msg.sender]) {
            require(unresolved_70a08231[msg.sender] - unresolved_70a08231[msg.sender] >= arg1, "ERC20Reservable: transfer amount exceeds unreserved balance");
            require(unresolved_70a08231[msg.sender] >= arg1, "ERC20: transfer amount exceeds balance");
            unresolved_70a08231[msg.sender] -= arg1;
            if (unresolved_70a08231[arg0] <= ~arg1) {
                unresolved_70a08231[arg0] += arg1;
                emit Transfer(msg.sender, arg0, arg1);
                return true;
            }
        }
    }
    
    /// @custom:selector    0xb49c99b8
    /// @custom:signature   Unresolved_b49c99b8(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_b49c99b8(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable {
        require(true);
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require(!storage_map_k[arg0][arg3].field_0, "ERC20Wrapper: the nonce has already been used for this address");
        storage_map_k[arg0][arg3] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_k[arg0][arg3];
        if (0x02 < 0x05) {
            uint256 var_j = 0xa9 + (0x20 + var_k) - var_k - 0x20;
            uint256 var_k = var_k + (0x20 + (0x1f + msg.data[0x04 + arg4]) / 0x20 * 0x20);
            if (0x41 != var_q) {
                require(0x40 == var_q, "ECDSA: invalid signature length");
                require((var_v & 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, "ECDSA: invalid signature 's' value");
                require(0x1b != uint8(0x1b + (var_v >> 0xff)), "ECDSA: invalid signature 'v' value");
                require(0x1c == uint8(0x1b + (var_v >> 0xff)), "ECDSA: invalid signature 'v' value");
                uint256 var_k = var_k + 0x20;
                require(!memory[0x20], "ECDSA: invalid signature");
            } else {
                require(var_v <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, "ECDSA: invalid signature 's' value");
                require(0x1b == uint8(var_ad), "ECDSA: invalid signature 'v' value");
                uint256 var_k = var_k + 0x20;
                require(memory[0x20]);
                require(address(var_ae), "ECDSA: invalid signature");
                require(address(var_ae) == arg0, "Validate: invalid signature");
                require(address(this).balance >= 0, "Address: insufficient balance for call");
                require(unresolved_fc0c546a.code.length, "Address: call to non-contract");
                payable(address(unresolved_fc0c546a)).transfer(0);
                if (ret0.length == 0) {
                    if (!success) {
                        require(!var_aj);
                        require(0 < var_q, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                    } else {
                        if (0x80 + var_aj - 0x80 >= 0x20) {
                            require(var_j, "SafeERC20: ERC20 operation did not succeed");
                            emit Mint(arg0, arg1);
                            require(arg0, "ERC20: mint to the zero address");
                            if (unresolved_70a08231[0] >= unresolved_70a08231[0]) {
                                require(unresolved_70a08231[0] - unresolved_70a08231[0] >= arg1, "ERC20Reservable: transfer amount exceeds unreserved balance");
                            }
                        }
                        revert();
                    }
                } else {
                    require(success);
                }
            }
        }
    }
    
    /// @custom:selector    0xc820f146
    /// @custom:signature   Unresolved_c820f146(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_c820f146(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            require(arg1 <= 0xffffffffffffffff);
        }
    }
    
    /// @custom:selector    0xca15c873
    /// @custom:signature   Unresolved_ca15c873(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ca15c873(uint256 arg0) public view returns (uint256) {
        return storage_map_h[arg0];
    }
    
    /// @custom:selector    0xd547741f
    /// @custom:signature   Unresolved_d547741f(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d547741f(uint256 arg0, address arg1) public payable {
        require(true);
        if (storage_map_g[storage_map_g[arg0].field_1][msg.sender].field_0) {
            storage_map_g[arg0][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_g[arg0][arg1];
            emit Event_f6391f5c(arg0, arg1, msg.sender);
            if (storage_map_h[arg0].field_1[arg1] && (storage_map_h[arg0].field_1[arg1] >= 0x01 && (storage_map_h[arg0].field_1[arg1] >= 0x01 && (storage_map_h[arg0].field_1[arg1] - 0x01 < storage_map_h[arg0].field_1[arg1] && storage_map_h[arg0].field_1[arg1] - 0x01 < storage_map_h[arg0].field_1[arg1])))) {
                storage_map_h[arg0].field_1[arg1][storage_map_h[arg0].field_1[arg1] - 0x01] = storage_map_h[arg0].field_1[arg1][storage_map_h[arg0].field_1[arg1] - 0x01];
                storage_map_h[arg0].field_1[arg1].field_1[storage_map_h[arg0].field_1[arg1][storage_map_h[arg0].field_1[arg1] - 0x01]] = storage_map_h[arg0].field_1[arg1].field_1[storage_map_h[arg0].field_1[arg1][storage_map_h[arg0].field_1[arg1] - 0x01]];
                if (storage_map_h[arg0].field_1[arg1].field_1[storage_map_h[arg0].field_1[arg1][storage_map_h[arg0].field_1[arg1] - 0x01]]) {
                    storage_map_h[arg0].field_1[arg1].field_1[storage_map_h[arg0].field_1[arg1][storage_map_h[arg0].field_1[arg1] - 0x01]][storage_map_h[arg0].field_1[arg1].field_1[storage_map_h[arg0].field_1[arg1][storage_map_h[arg0].field_1[arg1] - 0x01]] - 0x01] = 0;
                    storage_map_h[arg0].field_1[arg1].field_1[storage_map_h[arg0].field_1[arg1][storage_map_h[arg0].field_1[arg1] - 0x01]] -= 0x01;
                    storage_map_h[arg0].field_1[arg1].field_1[storage_map_h[arg0].field_1[arg1][storage_map_h[arg0].field_1[arg1] - 0x01]].field_1[arg1] = 0;
                }
            }
        } else {
            if (!(0x02 & 0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) && (0x02 <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7 && (0x2a <= 0xffffffffffffffff && (0 < var_f && (0x01 < var_f && (!(0x02 & 0x14 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) && 0x01 <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffd7)))))) {
                require(0x29 > 0x01, "Strings: hex length insufficient");
            }
        }
    }
    
    /// @custom:selector    0xdd62ed3e
    /// @custom:signature   Unresolved_dd62ed3e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dd62ed3e(address arg0) public pure {
        require(true);
    }
}