// heimdall 0.9.2 (decompile), runtime code of 0x8407b5048824f2d80863857cce0ef47aa429077d, read at block 26,438,999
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
    uint256 store_j;
    mapping(bytes32 => bytes32) storage_map_l;
    address public data;
    uint256 public limit;
    address public unresolved_8da5cb5b;
    bytes32 store_e;
    bytes32 store_i;
    address public pair;
    bytes32 store_f;
    mapping(bytes32 => bytes32) storage_map_d;
    address public uniswapV2Router;
    mapping(bytes32 => bytes32) storage_map_k;
    
    event Claim(address, uint256, uint256, uint256);
    event WithdrawLp(address, uint256, uint256);
    event Withdraw(address, uint256);
    event Stake(address, uint256);
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0x27ea6f2b
    /// @custom:signature   setLimit(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setLimit(uint256 arg0) public payable {
        require(address(unresolved_8da5cb5b) == (address(msg.sender)), "Ownable: caller is not the owner");
        require(!(0x0f4240) & (arg0 > 0x10c6f7a0b5ed8d36b4c7f34938583621fafc8b0079a2834d26fa3fcc9ea9));
        limit = 0x0f4240 * arg0;
    }
    
    /// @custom:selector    0x3c041c15
    /// @custom:signature   userNonce(address arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function userNonce(address arg0, uint256 arg1) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        var_b = arg1;
        return storage_map_d[var_b];
    }
    
    /// @custom:selector    0xd77e89dc
    /// @custom:signature   Unresolved_d77e89dc(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_d77e89dc(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(!arg2 > 0xffffffffffffffff);
        require(!(arg2) > 0xffffffffffffffff);
        require(!(store_e == 0x02), "ReentrancyGuard: reentrant call");
        store_e = 0x02;
        require(!(arg0 < limit), "UDEX: INVALID_AMOUNT");
        var_b = 0x20;
        uint256 var_f = arg0;
        uint256 var_a = ((0x68 + (0x20 + var_i)) - var_i) - 0x20;
        uint256 var_i = 0x68 + (0x20 + var_i);
        var_i = var_b + (var_i + (0x20 * ((arg2 + 0x1f) / 0x20)));
        var_o = msg.data[36:36];
        require(!(0x41 == var_i.length), "UDEX:PROCEEDING");
        require(!(var_q > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0), "UDEX:PROCEEDING");
        require(!(0x03 > 0x04), "UDEX:PROCEEDING");
        require(!(0x03 == 0), "UDEX:PROCEEDING");
        require(0 == (address(store_f)), "UDEX:PROCEEDING");
        var_i = 0x60 + (0x24 + var_i);
        require(!(0 > var_i.length), "STF");
        (bool success, bytes memory ret0) = address(0xdac17f958d2ee523a2206206994597c13d831ec7).transfer(0);
        require(ret0.length == 0, "STF");
        var_aa = address(this);
        require(address(pair).code.length);
        (bool success, bytes memory ret0) = address(pair).Unresolved_70a08231(var_aa); // staticcall
        var_i = var_i + (uint248(ret0.length + 0x1f));
        require(!(((var_i + ret0.length) - var_i) < 0x20), "SA");
        require(0x02, "SA");
        var_i = 0x40 + (0x24 + var_i);
        require(!(0 > var_i.length), "SA");
        (bool success, bytes memory ret0) = address(0xdac17f958d2ee523a2206206994597c13d831ec7).transfer(0);
        require(ret0.length == 0, "SA");
        var_ah = address(this);
        require(address(store_i).code.length);
        (bool success, bytes memory ret0) = address(store_i).Unresolved_70a08231(var_ah); // staticcall
        var_i = var_i + (uint248(ret0.length + 0x1f));
        require(!((var_i + ret0.length) - var_i) < 0x20);
        var_i = var_i + 0x60;
        var_o = msg.data[4:68];
        uint256 var_an = var_f / 0x02;
        uint256 var_ao = 0;
        require(address(uniswapV2Router).code.length);
        (bool success, bytes memory ret0) = address(uniswapV2Router).{ value: var_ao ether }Unresolved_5c11d795(var_an); // call
        var_an = address(this);
        require(address(store_i).code.length);
        (bool success, bytes memory ret0) = address(store_i).Unresolved_70a08231(var_an); // staticcall
        var_i = var_i + (uint248(ret0.length + 0x1f));
        require(!((var_i + ret0.length) - var_i) < 0x20);
        require(!var_i.length < var_i.length);
        var_ao = address(uniswapV2Router);
        require(address(store_i).code.length);
        (bool success, bytes memory ret0) = address(store_i).{ value: 0 ether }Unresolved_095ea7b3(var_ao); // call
        var_i = var_i + (uint248(ret0.length + 0x1f));
        require(!((var_i + ret0.length) - var_i) < 0x20);
        require(var_i.length == var_i.length);
        var_ap = 0xdac17f958d2ee523a2206206994597c13d831ec7;
        uint256 var_aw = 0;
        require(address(uniswapV2Router).code.length);
        (bool success, bytes memory ret0) = address(uniswapV2Router).{ value: var_aw ether }Unresolved_e8e33700(var_ap); // call
        var_i = var_i + (uint248(ret0.length + 0x1f));
        require(!((var_i + ret0.length) - var_i) < 0x60);
        require(!var_az);
        require(!((0x80 + var_az) - 0x80) < 0x20);
        require(var_a == var_a);
        var_i = var_i + (uint248(ret0.length + 0x3f));
        var_ba = 0x02;
        var_af = address(this);
        require(address(store_i).code.length);
        (bool success, bytes memory ret0) = address(store_i).Unresolved_70a08231(var_af, var_ba); // staticcall
        require(!var_i.length, "SA");
        require(!var_i.length, "SA");
        var_af = 0x20;
        if (!var_az) {
        }
        var_i = var_i + (uint248(ret0.length + 0x3f));
        var_ac = address(this);
        require(address(pair).code.length);
        (bool success, bytes memory ret0) = address(pair).Unresolved_70a08231(var_ac); // staticcall
        require(!var_i.length, "STF");
        require(!var_i.length, "STF");
        require(!(0x03 > 0x04), "ECDSA: invalid signature");
        require(!(0x03 == 0x01), "ECDSA: invalid signature");
        require(!(0x03 > 0x04), "ECDSA: invalid signature length");
        require(!(0x03 == 0x02), "ECDSA: invalid signature length");
        require(!(0x03 > 0x04), "ECDSA: invalid signature 'v' value");
        require(!(0x03 == 0x03), "ECDSA: invalid signature 'v' value");
        require(!(0x03 > 0x04), "ECDSA: invalid signature 'v' value");
        require(!(0x03 == 0x04), "ECDSA: invalid signature 'v' value");
        require(0x1b == (bytes1(var_bb)));
        require(0x1b == (bytes1(var_bb)));
        var_i = var_af + var_i;
        require(var_bg);
        if (address(var_bh)) {
        }
        require(!0x40 == var_i.length);
        require(!(uint256(var_q)) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0);
        require(0x1b == (bytes1(0x1b + (var_q >> 0xff))));
        require(0x1c == (bytes1(0x1b + (var_q >> 0xff))));
        require(var_bg);
        if (address(var_bh)) {
        }
        if (0x1b == (0x1b + (var_q >> 0xff))) {
        }
    }
    
    /// @custom:selector    0xcfcf2b4e
    /// @custom:signature   Unresolved_cfcf2b4e(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_cfcf2b4e(uint256 arg0) public payable {
        address var_b = address(msg.sender);
        require(address(store_i).code.length);
        (bool success, bytes memory ret0) = address(store_i).{ value: 0 ether }Unresolved_23b872dd(var_b); // call
        uint256 var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!((var_e + ret0.length) - var_e) < 0x20);
        require(var_e.length == var_e.length);
        require(!store_j > ~(arg0));
        store_j = store_j + arg0;
    }
    
    /// @custom:selector    0x61dfdae6
    /// @custom:signature   setData(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setData(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(address(unresolved_8da5cb5b) == (address(msg.sender)), "Ownable: caller is not the owner");
        data = (address(arg0)) | (uint96(data));
    }
    
    /// @custom:selector    0x6548b7ae
    /// @custom:signature   Unresolved_6548b7ae(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_6548b7ae(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(!arg3 > 0xffffffffffffffff);
        require(!(arg3) > 0xffffffffffffffff);
        require(!(store_e == 0x02), "ReentrancyGuard: reentrant call");
        store_e = 0x02;
        require(store_j > arg1, "UDEX:HAS BEEN USDED");
        var_e = arg0;
        var_e = storage_map_k[var_e];
        require(!(bytes1(storage_map_k[var_e])), "UDEX:HAS BEEN USDED");
        var_b = 0x20;
        var_e = arg0;
        require(!(storage_map_k[var_e] > 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe), "UDEX:PROCEEDING");
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_k[var_e] = storage_map_k[var_e] + 0x01;
        var_e = storage_map_k[var_e];
        var_f = keccak256(var_e);
        storage_map_k[var_e] = 0x01 | (uint248(storage_map_k[var_e]));
        uint256 var_k = arg1;
        uint256 var_n = 0xa8 + (0x20 + var_n);
        var_n = var_b + (var_n + (0x20 * ((arg3 + 0x1f) / 0x20)));
        var_t = msg.data[36:36];
        require(!(0x41 == var_n.length), "UDEX:PROCEEDING");
        require(!(var_v > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0), "UDEX:PROCEEDING");
        require(!(0x03 > 0x04), "UDEX:PROCEEDING");
        require(!(0x03 == 0), "UDEX:PROCEEDING");
        require(0 == (address(store_f)), "UDEX:PROCEEDING");
        require(!store_j < arg1);
        store_j = store_j - arg1;
        require(!arg1 < arg2);
        address var_w = address(msg.sender);
        require(address(store_i).code.length);
        (bool success, bytes memory ret0) = address(store_i).{ value: 0 ether }Unresolved_a9059cbb(var_w); // call
        var_w = arg2;
        require(address(store_i).code.length);
        (bool success, bytes memory ret0) = address(store_i).{ value: 0 ether }Unresolved_42966c68(var_w); // call
        emit Claim(address(msg.sender), arg0, arg1, arg2);
        store_e = 0x01;
        require(!(0x03 > 0x04), "ECDSA: invalid signature");
        require(!(0x03 == 0x01), "ECDSA: invalid signature");
        require(!(0x03 > 0x04), "ECDSA: invalid signature length");
        require(!(0x03 == 0x02), "ECDSA: invalid signature length");
        require(!(0x03 > 0x04), "ECDSA: invalid signature 'v' value");
        require(!(0x03 == 0x03), "ECDSA: invalid signature 'v' value");
        require(!(0x03 > 0x04), "ECDSA: invalid signature 'v' value");
        require(!(0x03 == 0x04), "ECDSA: invalid signature 'v' value");
        require(0x1b == (bytes1(var_ad)));
        require(0x1b == (bytes1(var_ad)));
        var_n = var_b + var_n;
        require(var_f);
        if (address(var_ag)) {
        }
        require(!0x40 == var_n.length);
        require(!(uint256(var_v)) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0);
        require(0x1b == (bytes1(0x1b + (var_v >> 0xff))));
        require(0x1c == (bytes1(0x1b + (var_v >> 0xff))));
        require(var_f);
        if (address(var_ag)) {
        }
        if (0x1b == (0x1b + (var_v >> 0xff))) {
        }
    }
    
    /// @custom:selector    0x17ffc320
    /// @custom:signature   reclaimToken(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function reclaimToken(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(address(unresolved_8da5cb5b) == (address(msg.sender)), "Ownable: caller is not the owner");
        address var_b = address(this);
        require(address(arg0).code.length);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(var_b); // staticcall
        uint256 var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!((var_e + ret0.length) - var_e) < 0x20);
        var_c = 0xf41ff093bef6188a0e4d74c039f05b81ab62dbdd;
        require(address(arg0).code.length);
        (bool success, bytes memory ret0) = address(arg0).{ value: 0 ether }Unresolved_a9059cbb(var_c); // call
    }
    
    /// @custom:selector    0xebb4d0cb
    /// @custom:signature   Unresolved_ebb4d0cb(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ebb4d0cb(uint256 arg0) public view returns (uint256) {
        uint256 var_b = arg0;
        return storage_map_d[var_b];
    }
    
    /// @custom:selector    0x9f727c27
    /// @custom:signature   reclaimEther() public payable
    function reclaimEther() public payable {
        require(address(unresolved_8da5cb5b) == (address(msg.sender)), "Ownable: caller is not the owner");
        (bool success, bytes memory ret0) = address(0xf41ff093bef6188a0e4d74c039f05b81ab62dbdd).transfer(address(this).balance);
    }
    
    /// @custom:selector    0xa035b1fe
    /// @custom:signature   price() public payable returns (uint256)
    function price() public payable returns (uint256) {
        var_b = 0x0de0b6b3a7640000;
        require(address(pair).code.length);
        (bool success, bytes memory ret0) = address(pair).Unresolved_f140a35a(var_b); // staticcall
        uint256 var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!((var_d + ret0.length) - var_d) < 0x20);
        return var_d.length;
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public payable
    function renounceOwnership() public payable {
        require(address(unresolved_8da5cb5b) == (address(msg.sender)), "Ownable: caller is not the owner");
        unresolved_8da5cb5b = 0 | (uint96(unresolved_8da5cb5b));
        emit OwnershipTransferred(address(unresolved_8da5cb5b), 0);
    }
    
    /// @custom:selector    0x39e4b94d
    /// @custom:signature   Unresolved_39e4b94d(address arg0, uint256 arg1) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_39e4b94d(address arg0, uint256 arg1) public view returns (bool) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        var_b = arg1;
        return !(!bytes1(storage_map_d[var_b]));
    }
    
    /// @custom:selector    0x3ccfd60b
    /// @custom:signature   withdraw() public payable
    function withdraw() public payable {
        require(!(store_e == 0x02), "ReentrancyGuard: reentrant call");
        store_e = 0x02;
        address var_b = address(msg.sender);
        require(address(data).code.length);
        (bool success, bytes memory ret0) = address(data).{ value: 0 ether }Unresolved_b4909307(var_b); // call
        uint256 var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!(((var_e + ret0.length) - var_e) < 0x20), "UDEX:INSUFFICIENT_BALANCE");
        require(var_e.length > 0, "UDEX:INSUFFICIENT_BALANCE");
        var_c = address(msg.sender);
        require(address(data).code.length);
        (bool success, bytes memory ret0) = address(data).{ value: 0 ether }Unresolved_c4cba262(var_c); // call
        var_c = address(msg.sender);
        require(address(store_i).code.length);
        (bool success, bytes memory ret0) = address(store_i).{ value: 0 ether }Unresolved_a9059cbb(var_c); // call
        emit Withdraw(address(msg.sender), var_e.length);
        store_e = 0x01;
    }
    
    /// @custom:selector    0x60a0f837
    /// @custom:signature   Unresolved_60a0f837(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_60a0f837(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(!arg2 > 0xffffffffffffffff);
        require(!(arg2) > 0xffffffffffffffff);
        require(!(store_e == 0x02), "Cannot repeatedly release");
        store_e = 0x02;
        uint256 var_a = arg1;
        require(!storage_map_l[var_a], "Cannot repeatedly release");
        address var_d = address(msg.sender);
        require(address(pair).code.length);
        (bool success, bytes memory ret0) = address(pair).{ value: 0 ether }Unresolved_a9059cbb(var_d); // call
        var_a = arg1;
        var_b = 0x07;
        require(!(storage_map_l[var_a] > ~(arg0)), "UDEX:PROCEEDING");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_l[var_a] = storage_map_l[var_a] + arg0;
        uint256 var_l = 0x68 + (0x20 + var_l);
        var_l = 0x20 + (var_l + (0x20 * ((arg2 + 0x1f) / 0x20)));
        var_r = msg.data[36:36];
        require(!(0x41 == var_l.length), "UDEX:PROCEEDING");
        require(!(var_t > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0), "UDEX:PROCEEDING");
        require(!(0x03 > 0x04), "UDEX:PROCEEDING");
        require(!(0x03 == 0), "UDEX:PROCEEDING");
        require(0 == (address(store_f)), "UDEX:PROCEEDING");
        emit WithdrawLp(address(msg.sender), arg1, arg0);
        store_e = 0x01;
        require(!(0x03 > 0x04), "ECDSA: invalid signature");
        require(!(0x03 == 0x01), "ECDSA: invalid signature");
        require(!(0x03 > 0x04), "ECDSA: invalid signature length");
        require(!(0x03 == 0x02), "ECDSA: invalid signature length");
        require(!(0x03 > 0x04), "ECDSA: invalid signature 'v' value");
        require(!(0x03 == 0x03), "ECDSA: invalid signature 'v' value");
        require(!(0x03 > 0x04), "ECDSA: invalid signature 'v' value");
        require(!(0x03 == 0x04), "ECDSA: invalid signature 'v' value");
        var_u = 0x20;
        require(0x1b == (bytes1(var_aa)));
        require(0x1b == (bytes1(var_aa)));
        var_l = var_u + var_l;
        require(var_b);
        if (address(var_ae)) {
        }
        require(!0x40 == var_l.length);
        require(!(uint256(var_t)) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0);
        require(0x1b == (bytes1(0x1b + (var_t >> 0xff))));
        require(0x1c == (bytes1(0x1b + (var_t >> 0xff))));
        require(var_b);
        if (address(var_ae)) {
        }
        if (0x1b == (0x1b + (var_t >> 0xff))) {
        }
    }
    
    /// @custom:selector    0x0ff4c916
    /// @custom:signature   getValue(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getValue(uint256 arg0) public payable {
        require(address(pair / 0x01).code.length);
        (bool success, bytes memory ret0) = address(pair / 0x01).totalSupply(); // staticcall
        uint256 var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!((var_b + ret0.length) - var_b) < 0x20);
        address var_d = address(pair);
        require(address(0xdac17f958d2ee523a2206206994597c13d831ec7).code.length);
        (bool success, bytes memory ret0) = address(0xdac17f958d2ee523a2206206994597c13d831ec7).Unresolved_70a08231(var_d); // staticcall
        var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!((var_b + ret0.length) - var_b) < 0x20);
        require(!(arg0) & (var_b.length > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / arg0)));
    }
    
    /// @custom:selector    0xeb78fe00
    /// @custom:signature   Unresolved_eb78fe00(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_eb78fe00(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(!arg2 > 0xffffffffffffffff);
        require(!(arg2) > 0xffffffffffffffff);
        require(!store_e == 0x02);
        store_e = 0x02;
        require(address(pair / 0x01).code.length);
        (bool success, bytes memory ret0) = address(pair / 0x01).totalSupply(); // staticcall
        uint256 var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!((var_b + ret0.length) - var_b) < 0x20);
        address var_d = address(pair);
        require(address(0xdac17f958d2ee523a2206206994597c13d831ec7).code.length);
        (bool success, bytes memory ret0) = address(0xdac17f958d2ee523a2206206994597c13d831ec7).Unresolved_70a08231(var_d); // staticcall
        var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!((var_b + ret0.length) - var_b) < 0x20);
        require(!(arg0) & (var_b.length > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / arg0)));
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(address(unresolved_8da5cb5b) == (address(msg.sender)), "Ownable: caller is not the owner");
        require(address(arg0), "Ownable: new owner is the zero address");
        unresolved_8da5cb5b = (address(arg0)) | (uint96(unresolved_8da5cb5b));
        emit OwnershipTransferred(address(unresolved_8da5cb5b), address(arg0));
    }
    
    /// @custom:selector    0xa694fc3a
    /// @custom:signature   stake(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function stake(uint256 arg0) public payable {
        require(!store_e == 0x02);
        store_e = 0x02;
        require(arg0 > 0);
        address var_b = address(msg.sender);
        require(address(store_i).code.length);
        (bool success, bytes memory ret0) = address(store_i).{ value: 0 ether }Unresolved_23b872dd(var_b); // call
        uint256 var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!((var_e + ret0.length) - var_e) < 0x20);
        require(var_e.length == var_e.length);
        var_c = address(msg.sender);
        require(address(data).code.length);
        (bool success, bytes memory ret0) = address(data).{ value: 0 ether }Unresolved_72ee21de(var_c); // call
        emit Stake(address(msg.sender), arg0);
        store_e = 0x01;
    }
}