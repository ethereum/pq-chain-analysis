// heimdall 0.9.2 (decompile), runtime code of 0xc9bee02a50a01e62ae1a17441638ac7bc7887137, read at block 26,660,000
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
    address store_j;
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_a;
    bytes32 store_e;
    bytes32 store_c;
    address store_b;
    mapping(bytes32 => bytes32) storage_map_h;
    uint256 public GasLimit;
    bytes32 store_k;
    address public NewContract;
    mapping(bytes32 => bytes32) storage_map_l;
    address store_d;
    
    event DepositEvent(address, uint256);
    event WithdrawEvent(address, uint256);
    event Event_3ee6a969();
    event Event_a4be57e0();
    event Event_ece12067();
    
    /// @custom:selector    0x98ff3084
    /// @custom:signature   Referrers(address arg0) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Referrers(address arg0) public view returns (address) {
        address var_b = address(arg0);
        return address(storage_map_a[var_b]);
    }
    
    /// @custom:selector    0x6bcd7fd7
    /// @custom:signature   Unresolved_6bcd7fd7() public
    function Unresolved_6bcd7fd7() public {
        require(address(store_b) == (address(msg.sender)));
        store_c = (address(store_b)) | (uint96(store_c));
        store_b = uint96(store_b);
    }
    
    /// @custom:selector    0xe7e65c1a
    /// @custom:signature   Unresolved_e7e65c1a() public
    function Unresolved_e7e65c1a() public {
        require(address(store_d) == (address(msg.sender)));
        store_e = (address(store_d)) | (uint96(store_e));
        store_d = uint96(store_d);
    }
    
    /// @custom:selector    0x0e62bbfb
    /// @custom:signature   Unresolved_0e62bbfb(address arg0, uint256 arg1, address arg2, uint256 arg3, uint96 arg4, address arg5, bool arg6, uint256 arg7, uint256 arg8, uint256 arg9) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint96", "bytes12", "int96"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_0e62bbfb(address arg0, uint256 arg1, address arg2, uint256 arg3, uint96 arg4, address arg5, bool arg6, uint256 arg7, uint256 arg8, uint256 arg9) public payable returns (uint256) {
        var_a = var_a + 0x80;
        require(!address(NewContract));
        return 0x01;
        require(!(uint32(block.number)) < (uint32(var_k)));
        return 0x02;
        require(!(uint32(block.number)) > (uint32(var_l)));
        require(address(msg.sender) == (address(tx.origin)));
        return 0x04;
        bytes var_r = sha256(0x01000000000000000000000000 * (address(this)));
        require(var_r);
        require(!ret0.length < 0x20);
        var_s = var_s;
        address var_y = ecrecover(keccak256(var_r), bytes1(arg6), arg7, arg8);
        require(var_y);
        require(address(var_z) == (address(arg5)));
        return 0x06;
        return 0x0a;
        return 0x03;
    }
    
    /// @custom:selector    0x1cb67443
    /// @custom:signature   EthBalances(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function EthBalances(address arg0) public view returns (uint256) {
        address var_b = address(arg0);
        return storage_map_a[var_b];
    }
    
    /// @custom:selector    0x2e1a7d4d
    /// @custom:signature   withdraw(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function withdraw(uint256 arg0) public {
        require(address(msg.sender) == (address(tx.origin)));
        address var_a = address(msg.sender);
        require(!arg0 > storage_map_g[var_a]);
        var_a = address(msg.sender);
        storage_map_g[var_a] = storage_map_g[var_a] - arg0;
        storage_map_g[var_a] = (uint32(0x01 + block.number)) | (uint224(storage_map_g[var_a]));
        (bool success, bytes memory ret0) = address(msg.sender).transfer(arg0);
        require(0x01 == success);
        emit WithdrawEvent(address(msg.sender), arg0);
    }
    
    /// @custom:selector    0x78bda285
    /// @custom:signature   Unresolved_78bda285(address arg0, uint256 arg1, address arg2, uint256 arg3, uint96 arg4, bool arg5, uint256 arg6, uint256 arg7) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint96", "bytes12", "int96"]
    /// @param              arg5 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_78bda285(address arg0, uint256 arg1, address arg2, uint256 arg3, uint96 arg4, bool arg5, uint256 arg6, uint256 arg7) public {
        bytes var_g = sha256(0x01000000000000000000000000 * (address(this)));
        require(var_g);
        require(!ret0.length < 0x20);
        var_h = var_h;
        uint256 var_j = 0x20 + var_j;
        address var_o = ecrecover(keccak256(var_g), bytes1(arg5), arg6, arg7);
        require(var_o);
        require(address(var_p) == (address(msg.sender)));
        var_h = var_j.length;
        storage_map_h[var_h] = arg1;
        emit Event_ece12067(var_j.length);
    }
    
    /// @custom:selector    0xf3182638
    /// @custom:signature   changeSignerAccount(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function changeSignerAccount(address arg0) public {
        require(address(store_e) == (address(msg.sender)));
        store_b = (address(arg0)) | (uint96(store_b));
    }
    
    /// @custom:selector    0xb9cc5231
    /// @custom:signature   Managers(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Managers(uint256 arg0) public view returns (address) {
        uint256 var_b = arg0;
        return address(storage_map_a[var_b]);
    }
    
    /// @custom:selector    0xfca7992c
    /// @custom:signature   Unresolved_fca7992c(uint24 arg0) public
    /// @param              arg0 ["uint24", "bytes3", "int24"]
    function Unresolved_fca7992c(uint24 arg0) public {
        require(address(NewContract));
        require(!address(NewContract));
        uint24 var_a = uint24(arg0);
        storage_map_g[var_a] = uint96(storage_map_g[var_a]);
        emit Event_a4be57e0(uint24(arg0), 0, address(msg.sender));
        if (address(store_e) == (address(msg.sender))) {
        }
    }
    
    /// @custom:selector    0xd0e30db0
    /// @custom:signature   deposit() public payable
    function deposit() public payable {
        require(address(NewContract));
        require(!address(NewContract));
        address var_a = address(msg.sender);
        if ((msg.value + storage_map_g[var_a]) < storage_map_g[var_a]) {
            if (!(msg.value + storage_map_g[var_a]) < storage_map_g[var_a]) {
                var_a = address(msg.sender);
                storage_map_g[var_a] = msg.value + storage_map_g[var_a];
                emit DepositEvent(address(msg.sender), msg.value);
            }
        }
    }
    
    /// @custom:selector    0xee7d72b4
    /// @custom:signature   setGasLimit(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setGasLimit(uint256 arg0) public {
        require(address(store_e) == (address(msg.sender)));
        GasLimit = arg0;
    }
    
    /// @custom:selector    0x0fc796bf
    /// @custom:signature   Unresolved_0fc796bf() public
    function Unresolved_0fc796bf() public {
        require(address(store_j) == (address(msg.sender)));
        var_a = address(store_j);
        storage_map_g[var_a] = storage_map_g[var_a];
        var_a = address(store_k);
        storage_map_g[var_a] = 0;
        store_k = (uint96(store_k)) | (address(store_j));
        store_j = uint96(store_j);
    }
    
    /// @custom:selector    0xa428dad8
    /// @custom:signature   Unresolved_a428dad8(bool arg0) public
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_a428dad8(bool arg0) public {
        require(!(address(store_e)) == (address(msg.sender)));
        require(!(address(store_e)) == (address(msg.sender)));
        require(address(store_e) == (address(msg.sender)));
        NewContract = (uint248(NewContract)) | (0x01000000000000000000000000000000000000000000 * (bytes1(arg0)));
        require(bytes1(arg0) < 0x05);
        require(!(bytes1(arg0)) < 0x05);
        NewContract = (uint248(NewContract)) | (0x01000000000000000000000000000000000000000000 * (bytes1(arg0)));
    }
    
    /// @custom:selector    0x31470f04
    /// @custom:signature   Unresolved_31470f04(address arg0) public view returns (uint32)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_31470f04(address arg0) public view returns (uint32) {
        address var_b = address(arg0);
        return uint32(storage_map_a[var_b]);
    }
    
    /// @custom:selector    0x12a676bf
    /// @custom:signature   Unresolved_12a676bf(uint200 arg0, address arg1, uint256 arg2, bool arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["uint200", "bytes25", "int200"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_12a676bf(uint200 arg0, address arg1, uint256 arg2, bool arg3, uint256 arg4, uint256 arg5) public {
        require(arg2 > block.number);
        require(arg2 > block.number);
        require(arg2 > block.number);
        require(!arg2 > block.number);
        uint200 var_a = uint24(uint200(uint200(arg0)) / 0x01000000000000000000000000000000000000000000);
        require(!(address(storage_map_g[var_a])) == (address(msg.sender)));
        require(address(store_e) == (address(msg.sender)));
        require(address(store_c) == (address(msg.sender)));
        var_a = address(arg1);
        storage_map_g[var_a] = uint200(arg0);
        emit Event_3ee6a969(uint200(arg0), address(arg1), address(msg.sender));
        bytes var_i = sha256(0x01000000000000000000000000 * (address(this)), address(arg1), address(msg.sender));
        require(var_i);
        require(!ret0.length < 0x20);
        var_a = var_a;
        address var_n = ecrecover(keccak256(var_i), bytes1(arg3), arg4, arg5);
        require(var_n);
        require(address(var_o) == (address(store_c)));
        var_a = address(arg1);
        storage_map_g[var_a] = uint200(arg0);
        emit Event_3ee6a969(uint200(arg0), address(arg1), address(msg.sender));
        require(uint24(uint200(uint200(arg0)) / 0x01000000000000000000000000000000000000000000));
        require(!uint24(uint200(uint200(arg0)) / 0x01000000000000000000000000000000000000000000));
        require(!(uint24(uint200(uint200(arg0)) / 0x01000000000000000000000000000000000000000000)) > 0);
        var_a = uint24(uint200(uint200(arg0)) / 0x01000000000000000000000000000000000000000000);
        require(address(storage_map_g[var_a]));
    }
    
    /// @custom:selector    0x71ffcb16
    /// @custom:signature   changeFeeAccount(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function changeFeeAccount(address arg0) public {
        require(address(store_e) == (address(msg.sender)));
        store_j = (address(arg0)) | (uint96(store_j));
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   balanceOf(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function balanceOf(address arg0) public view returns (uint256) {
        address var_a = address(arg0);
        return storage_map_g[var_a];
    }
    
    /// @custom:selector    0x2c470531
    /// @custom:signature   Unresolved_2c470531(address arg0, uint256 arg1, address arg2, uint256 arg3, uint96 arg4, address arg5, bool arg6, uint256 arg7, uint256 arg8, uint256 arg9) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint96", "bytes12", "int96"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_2c470531(address arg0, uint256 arg1, address arg2, uint256 arg3, uint96 arg4, address arg5, bool arg6, uint256 arg7, uint256 arg8, uint256 arg9) public payable {
        var_a = var_a + 0x80;
        require(address(NewContract));
        require(address(NewContract));
        require(address(NewContract));
        require(!address(NewContract));
        bytes var_p = sha256(0x01000000000000000000000000 * (address(this)));
        require(var_p);
        require(!ret0.length < 0x20);
        var_q = var_a.length;
        require((arg9 + storage_map_l[var_q]) < storage_map_l[var_q]);
        require(!(arg9 + storage_map_l[var_q]) < storage_map_l[var_q]);
        var_q = var_a.length;
        storage_map_l[var_q] = arg9 + storage_map_l[var_q];
        require(!arg1 < (arg9 + storage_map_l[var_q]));
        var_q = var_q;
        var_a = 0x20 + var_a;
        address var_x = ecrecover(keccak256(var_p), bytes1(arg6), arg7, arg8);
        require(var_x);
        require(address(var_y) == (address(arg5)));
        var_q = address(msg.sender);
        require(address(var_a.length) == (address(msg.sender)));
        require(address(var_z) == (address(arg5)));
        require(!address(var_a.length));
        require(address(storage_map_l[var_q]));
        require(address(arg2));
        require(address(arg0));
        require(!arg3);
        require(arg3);
        require(((arg9 * arg3) / arg3) == arg9);
        require(arg1);
        require(!arg3);
        var_q = address(arg5);
        require(!(uint32(storage_map_l[var_q])) > (uint32(var_aa)));
        var_q = address(msg.sender);
        storage_map_l[var_q] = (address(var_a.length)) | (uint96(storage_map_l[var_q]));
        require(address(arg2));
        require(address(arg0));
        if (!address(var_a.length)) {
        }
        require(uint32(block.number) > (uint32(var_ab)));
        require(!(uint32(block.number)) > (uint32(var_ab)));
    }
    
    /// @custom:selector    0xd40e72c0
    /// @custom:signature   Unresolved_d40e72c0(address arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_d40e72c0(address arg0, uint256 arg1) public view returns (uint256) {
        address var_b = address(arg0);
        var_b = arg1;
        return storage_map_a[var_b];
    }
    
    /// @custom:selector    0x8e9b7ab8
    /// @custom:signature   Partners(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Partners(address arg0) public view returns (uint256) {
        address var_b = address(arg0);
        return storage_map_a[var_b];
    }
    
    /// @custom:selector    0xd5d72e97
    /// @custom:signature   setNewContract(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setNewContract(address arg0) public {
        require(!(address(store_e)) == (address(msg.sender)));
        require(address(store_e) == (address(msg.sender)));
        NewContract = (address(arg0)) | (uint96(NewContract));
        require(address(arg0));
        NewContract = (address(arg0)) | (uint96(NewContract));
    }
    
    /// @custom:selector    0x0a625289
    /// @custom:signature   Unresolved_0a625289(uint24 arg0, address arg1, uint256 arg2, bool arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["uint24", "bytes3", "int24"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_0a625289(uint24 arg0, address arg1, uint256 arg2, bool arg3, uint256 arg4, uint256 arg5) public {
        require(!(address(msg.sender)) == (address(arg1)));
        require(address(NewContract));
        require(!address(NewContract));
        uint24 var_a = uint24(arg0);
        storage_map_g[var_a] = (address(arg1)) | (uint96(storage_map_g[var_a]));
        emit Event_a4be57e0(uint24(arg0), address(arg1), address(msg.sender));
        if (address(store_e) == (address(msg.sender))) {
        }
        require(address(NewContract));
        require(address(NewContract));
        require(address(NewContract));
        require(!address(NewContract));
        var_a = uint24(arg0);
        storage_map_g[var_a] = (address(arg1)) | (uint96(storage_map_g[var_a]));
        emit Event_a4be57e0(uint24(arg0), address(arg1), address(msg.sender));
        bytes var_i = sha256(0x01000000000000000000000000 * (address(this)), address(arg1), address(msg.sender));
        require(var_i);
        require(!ret0.length < 0x20);
        var_a = var_a;
        address var_n = ecrecover(keccak256(var_i), bytes1(arg3), arg4, arg5);
        require(var_n);
    }
    
    /// @custom:selector    0x5bb28ad8
    /// @custom:signature   Unresolved_5bb28ad8(bool arg0) public
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_5bb28ad8(bool arg0) public {
        require(!(address(store_e)) == (address(msg.sender)));
        require(address(store_e) == (address(msg.sender)));
        NewContract = (uint248(NewContract)) | (0x010000000000000000000000000000000000000000 * (bytes1(arg0)));
    }
    
    /// @custom:selector    0x6fedf9c0
    /// @custom:signature   changeAdminAccount(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function changeAdminAccount(address arg0) public {
        require(address(store_e) == (address(msg.sender)));
        store_d = (address(arg0)) | (uint96(store_d));
    }
}