// heimdall 0.9.2 (decompile), runtime code of 0x6e2fad195d01e8dd08c8bc2709b5a70c5dafbfd9, read at block 26,660,000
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
    uint256 public constant decimals = 18;
    uint256 public constant proxyAdmin = 1168453596239733334627908500169224737624598263116;
    
    bytes32 store_j;
    bytes32 store_a;
    bytes32 store_h;
    bool public getState;
    mapping(bytes32 => bytes32) storage_map_b;
    uint256 public totalSupply;
    bytes32 store_g;
    uint256 public unresolved_f7030932;
    bytes public getNft;
    uint256 public getTokenRate;
    
    event Transfer(address, address, uint256);
    event Approval(address, address, uint256);
    
    /// @custom:selector    0x150b7a02
    /// @custom:signature   Unresolved_150b7a02(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_150b7a02(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x06fdde03
    /// @custom:signature   name() public view returns (string memory)
    function name() public view returns (string memory) {
        if (store_a) {
            if (!(store_a) == ((store_a >> 0x01) < 0x20)) {
                uint256 var_c = var_c + (0x20 + (((0x1f + (store_a >> 0x01)) / 0x20) * 0x20));
                if (store_a) {
                    if (!(store_a) == ((store_a >> 0x01) < 0x20)) {
                        if (!store_a >> 0x01) {
                            if (0x1f < (store_a >> 0x01)) {
                                var_a = 0x36;
                                if ((0x20 + var_c) + (store_a >> 0x01) > (0x20 + (0x20 + var_c))) {
                                    if (!0 > var_c.length) {
                                        return abi.encodePacked(0x20, var_c.length);
                                        return abi.encodePacked(0x20, var_c.length);
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x39509351
    /// @custom:signature   increaseAllowance(address arg0, uint256 arg1) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function increaseAllowance(address arg0, uint256 arg1) public returns (bool) {
        require(arg0 == (address(arg0)));
        var_a = address(arg0);
        require(!(storage_map_b[var_a] > ~(arg1)), "ERC20: approve to the zero address");
        require(address(msg.sender), "ERC20: approve to the zero address");
        require(address(arg0), "ERC20: approve to the zero address");
        var_a = address(arg0);
        storage_map_b[var_a] = storage_map_b[var_a] + arg1;
        emit Approval(address(msg.sender), address(arg0), storage_map_b[var_a] + arg1);
        return 0x01;
    }
    
    /// @custom:selector    0x56de96db
    /// @custom:signature   Unresolved_56de96db(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_56de96db(uint256 arg0) public {
        require(arg0 < 0x05);
        require(0xccab4577f1c989228735a34eefc8c9f2df5c354c == msg.sender, "only admin is authorized to manually change state");
        require(!(arg0 > 0x04), "only admin is authorized to manually change state");
        getState = (arg0 * 0x01) | (uint248(getState));
    }
    
    /// @custom:selector    0x49fb1f1a
    /// @custom:signature   Unresolved_49fb1f1a(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_49fb1f1a(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure {
        require(arg0 == (address(arg0)));
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(!arg4 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xa457c2d7
    /// @custom:signature   decreaseAllowance(address arg0, uint256 arg1) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function decreaseAllowance(address arg0, uint256 arg1) public returns (bool) {
        require(arg0 == (address(arg0)));
        var_a = address(arg0);
        require(!(storage_map_b[var_a] < arg1), "ERC20: decreased allowance below zero");
        require(address(msg.sender), "ERC20: approve to the zero address");
        require(address(arg0), "ERC20: approve to the zero address");
        var_a = address(arg0);
        storage_map_b[var_a] = storage_map_b[var_a] - arg1;
        emit Approval(address(msg.sender), address(arg0), storage_map_b[var_a] - arg1);
        return 0x01;
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x61241c28
    /// @custom:signature   setTokenRate(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setTokenRate(uint256 arg0) public {
        require(0xccab4577f1c989228735a34eefc8c9f2df5c354c == msg.sender, "only admin is authorized to manually set the token rate");
        getTokenRate = arg0;
    }
    
    /// @custom:selector    0xbc197c81
    /// @custom:signature   Unresolved_bc197c81(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_bc197c81(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   approve(address arg0, uint256 arg1) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function approve(address arg0, uint256 arg1) public returns (bool) {
        require(arg0 == (address(arg0)));
        require(address(msg.sender), "ERC20: approve to the zero address");
        require(address(arg0), "ERC20: approve to the zero address");
        var_a = address(arg0);
        storage_map_b[var_a] = arg1;
        emit Approval(address(msg.sender), address(arg0), arg1);
        return 0x01;
    }
    
    /// @custom:selector    0xd0e30db0
    /// @custom:signature   deposit() public view
    function deposit() public view {
        require(!(bytes1(getState) > 0x04), "party was already funded");
        require(bytes1(getState) == 0, "party was already funded");
        require(!(address(this).balance < msg.value), "deposit rejected");
        require(!(unresolved_f7030932 < (address(this).balance - msg.value)), "deposit rejected");
        require((unresolved_f7030932 - (address(this).balance - msg.value)) > 0, "deposit rejected");
        require(!(msg.value > (unresolved_f7030932 - (address(this).balance - msg.value))), "ERC20: mint to the zero address");
        require(getTokenRate, "ERC20: mint to the zero address");
        require(address(msg.sender), "ERC20: mint to the zero address");
        require(!(totalSupply > (~(msg.value / getTokenRate))), "ERC20: mint to the zero address");
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   supportsInterface(bytes4 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function supportsInterface(bytes4 arg0) public pure returns (bool) {
        require(arg0 == (uint32(arg0)));
        return 0x01;
    }
    
    /// @custom:selector    0x42966c68
    /// @custom:signature   burn(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function burn(uint256 arg0) public {
        require(!(bytes1(store_g)) > 0x01);
        require(!(bytes1(store_g)) == 0);
        require(!(bytes1(store_g)) > 0x01);
        require(!(bytes1(store_g)) == 0x01);
        address var_d = address(this);
        require(address(getNft).code.length);
        (bool success, bytes memory ret0) = address(getNft).Unresolved_00fdd58e(var_d); // staticcall
        uint256 var_f = var_f + (uint248(ret0.length + 0x1f));
        require(!((var_f + ret0.length) - var_f) < 0x20);
        require(!var_f.length > 0);
        require(!(bytes1(getState)) > 0x04);
        require(!(bytes1(getState)) == 0x02);
        require(!(bytes1(store_g)) > 0x01);
        require(!(bytes1(store_g)) == 0);
        require(!(bytes1(store_g)) > 0x01);
        require(!(bytes1(store_g)) == 0x01);
        address var_e = address(this);
        require(address(getNft).code.length);
        (bool success, bytes memory ret0) = address(getNft).Unresolved_00fdd58e(var_e); // staticcall
        var_e = store_h;
        require(address(getNft).code.length);
        (bool success, bytes memory ret0) = address(getNft).Unresolved_6352211e(var_e); // staticcall
        var_f = var_f + (uint248(ret0.length + 0x1f));
        require(!((var_f + ret0.length) - var_f) < 0x20);
        require(var_f.length == (address(var_f.length)));
        require(address(var_f.length) == address(this));
        getState = 0x04 | (uint248(getState));
        require(totalSupply);
        getTokenRate = address(this).balance / totalSupply;
        address var_h = address(msg.sender);
        require(address(this).code.length);
        (bool success, bytes memory ret0) = address(this).Unresolved_70a08231(var_h); // staticcall
        var_d = store_h;
        require(address(getNft).code.length);
        (bool success, bytes memory ret0) = address(getNft).ownerOf(var_d); // staticcall
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   transfer(address arg0, uint256 arg1) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function transfer(address arg0, uint256 arg1) public returns (bool) {
        require(arg0 == (address(arg0)));
        require(address(msg.sender), "ERC20: transfer amount exceeds balance");
        require(address(arg0), "ERC20: transfer amount exceeds balance");
        address var_a = address(msg.sender);
        require(!(storage_map_b[var_a] < arg1), "ERC20: transfer amount exceeds balance");
        var_a = address(msg.sender);
        storage_map_b[var_a] = storage_map_b[var_a] - arg1;
        var_a = address(arg0);
        require(!(storage_map_b[var_a] > ~(arg1)), "ERC20: transfer to the zero address");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_b[var_a] = storage_map_b[var_a] + arg1;
        emit Transfer(address(msg.sender), address(arg0), arg1);
        return 0x01;
    }
    
    /// @custom:selector    0x79cc6790
    /// @custom:signature   burnFrom(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function burnFrom(address arg0, uint256 arg1) public {
        require(arg0 == (address(arg0)));
        var_a = address(msg.sender);
        require(!(storage_map_b[var_a] < arg1), "ERC20: burn amount exceeds allowance");
        require(address(arg0), "ERC20: burn amount exceeds balance");
        require(address(msg.sender), "ERC20: burn amount exceeds balance");
        var_a = address(msg.sender);
        storage_map_b[var_a] = storage_map_b[var_a] - arg1;
        emit Approval(address(arg0), address(msg.sender), storage_map_b[var_a] - arg1);
        require(address(arg0), "ERC20: burn amount exceeds balance");
        var_a = address(arg0);
        require(!(storage_map_b[var_a] < arg1), "ERC20: burn amount exceeds balance");
        var_a = address(arg0);
        storage_map_b[var_a] = storage_map_b[var_a] - arg1;
        require(!(totalSupply < arg1), "ERC20: burn from the zero address");
        totalSupply = totalSupply - arg1;
        emit Transfer(address(arg0), 0, arg1);
    }
    
    /// @custom:selector    0x4d5a5ddd
    /// @custom:signature   Unresolved_4d5a5ddd(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_4d5a5ddd(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure {
        require(arg0 == (address(arg0)));
        require(arg2 < 0x02);
        require(!arg4 > 0xffffffffffffffff);
        require(!(arg4) > 0xffffffffffffffff);
        require(!((var_c + (uint248(0x3f + (arg4 + 0x1f)))) < var_c) | ((var_c + (uint248(0x3f + (arg4 + 0x1f)))) > 0xffffffffffffffff));
        require(!arg5 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   balanceOf(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function balanceOf(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        return storage_map_b[var_a];
    }
    
    /// @custom:selector    0x7a41b571
    /// @custom:signature   Unresolved_7a41b571(address arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_7a41b571(address arg0, uint256 arg1, uint256 arg2) public {
        require(arg0 == (address(arg0)));
        require(!arg2 > 0xffffffffffffffff);
        require(!(arg2) > 0xffffffffffffffff);
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg2)) / 0x20) * 0x20));
        require(!0x41 == var_a.length);
        require(!(var_e) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0);
        require(!0x03 > 0x04);
        require(!0x03 == 0);
        require(0 == 0xccab4577f1c989228735a34eefc8c9f2df5c354c);
        require(!(bytes1(store_g)) > 0x01);
        require(!(bytes1(store_g)) == 0);
        require(!(bytes1(store_g)) > 0x01);
        require(!(bytes1(store_g)) == 0x01);
        address var_h = address(arg0);
        require(address(getNft).code.length);
        (bool success, bytes memory ret0) = address(getNft).{ value: 0 ether }Unresolved_a22cb465(var_h); // call
        var_h = address(arg0);
        require(address(getNft).code.length);
        (bool success, bytes memory ret0) = address(getNft).{ value: 0 ether }Unresolved_a22cb465(var_h); // call
        require(!(0x03 > 0x04), "ECDSA: invalid signature");
        require(!(0x03 == 0x01), "ECDSA: invalid signature");
        require(!(0x03 > 0x04), "ECDSA: invalid signature length");
        require(!(0x03 == 0x02), "ECDSA: invalid signature length");
        require(!(0x03 > 0x04), "ECDSA: invalid signature 'v' value");
        require(!(0x03 == 0x03), "ECDSA: invalid signature 'v' value");
        require(!(0x03 > 0x04), "ECDSA: invalid signature 'v' value");
        require(!(0x03 == 0x04), "ECDSA: invalid signature 'v' value");
        require(0x1b == (bytes1(var_l)));
        require(0x1b == (bytes1(var_l)));
        var_a = var_a + 0x20;
        require(var_s);
        if (address(var_t)) {
        }
        require(!0x40 == var_a.length);
        require(!(uint256(var_e)) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0);
        require(0x1b == (bytes1(0x1b + (var_e >> 0xff))));
        require(0x1c == (bytes1(0x1b + (var_e >> 0xff))));
        require(var_s);
        if (address(var_t)) {
        }
        if (0x1b == (0x1b + (var_e >> 0xff))) {
        }
    }
    
    /// @custom:selector    0x95d89b41
    /// @custom:signature   symbol() public view returns (string memory)
    function symbol() public view returns (string memory) {
        if (store_j) {
            if (!(store_j) == ((store_j >> 0x01) < 0x20)) {
                uint256 var_c = var_c + (0x20 + (((0x1f + (store_j >> 0x01)) / 0x20) * 0x20));
                if (store_j) {
                    if (!(store_j) == ((store_j >> 0x01) < 0x20)) {
                        if (!store_j >> 0x01) {
                            if (0x1f < (store_j >> 0x01)) {
                                var_a = 0x37;
                                if ((0x20 + var_c) + (store_j >> 0x01) > (0x20 + (0x20 + var_c))) {
                                    if (!0 > var_c.length) {
                                        return abi.encodePacked(0x20, var_c.length);
                                        return abi.encodePacked(0x20, var_c.length);
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x493380ee
    /// @custom:signature   Unresolved_493380ee() public returns (bool)
    function Unresolved_493380ee() public returns (bool) {
        require(!(bytes1(store_g)) > 0x01);
        require(!(bytes1(store_g)) == 0);
        require(!(bytes1(store_g)) > 0x01);
        require(!(bytes1(store_g)) == 0x01);
        address var_d = address(this);
        require(address(getNft).code.length);
        (bool success, bytes memory ret0) = address(getNft).Unresolved_00fdd58e(var_d); // staticcall
        uint256 var_f = var_f + (uint248(ret0.length + 0x1f));
        require(!((var_f + ret0.length) - var_f) < 0x20);
        return !(!var_f.length > 0);
        var_d = store_h;
        require(address(getNft).code.length);
        (bool success, bytes memory ret0) = address(getNft).ownerOf(var_d); // staticcall
        var_f = var_f + (uint248(ret0.length + 0x1f));
        require(!((var_f + ret0.length) - var_f) < 0x20);
        require(var_f.length == (address(var_f.length)));
        return !(!(address(var_f.length)) == address(this));
    }
    
    /// @custom:selector    0xdd62ed3e
    /// @custom:signature   Unresolved_dd62ed3e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dd62ed3e(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xf23a6e61
    /// @custom:signature   Unresolved_f23a6e61(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f23a6e61(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
}