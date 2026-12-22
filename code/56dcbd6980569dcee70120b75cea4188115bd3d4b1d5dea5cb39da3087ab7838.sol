// heimdall 0.9.2 (decompile), runtime code of 0x38a94debfa939d46d68b154397ad215d941211a3, read at block 26,660,000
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
    uint256 public constant unresolved_23d9ac9b = 495757905497274745292436160118182507553114008334;
    uint256 public constant unresolved_8da5cb5b = 288990708797201559663827427994358001335785877254;
    uint256 public constant unresolved_b0d691fe = 547733466371960611141041528242004465362790066057;
    uint256 public constant unresolved_ffa1ad74 = 2;
    
    address store_a;
    
    event Event_3d44829b();
    
    /// @custom:selector    0xa9a23409
    /// @custom:signature   Unresolved_a9a23409(uint256 arg0, uint256 arg1, uint256 arg2) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_a9a23409(uint256 arg0, uint256 arg1, uint256 arg2) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(!arg0 < 0x03);
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1  > 0xffffffffffffffff);
        require(((arg1 + (arg1 )) + 0x24) > msg.data.length);
        require(!msg.sender == 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789);
        require(((arg1 + (arg1 )) - arg1) < 0x40);
        emit Event_3d44829b(msg.data[arg1 + 0x44], 0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee, msg.data[arg1 + 0x24], 0, arg2);
        return ;
    }
    
    /// @custom:selector    0xea1651b3
    /// @custom:signature   Unresolved_ea1651b3(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ea1651b3(address arg0, uint256 arg1) public payable returns (uint256) {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) < var_c));
        uint256 var_d = (arg1);
        require((arg1 + 0x24) + var_d > msg.data.length);
        require(!msg.sender == 0x329ecaa413fe3a21f4f40499f457647b6ac9ef06);
        (bool success, bytes memory ret0) = address(arg0).transfer(msg.value);
        require(!ret0.length);
        return ;
    }
    
    /// @custom:selector    0x91df0c08
    /// @custom:signature   Unresolved_91df0c08() public payable returns (uint256)
    function Unresolved_91df0c08() public payable returns (uint256) {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        (bool success, bytes memory ret0) = address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).transfer(msg.value);
        require(!ret0.length);
        return ;
        if (ret0.length > 0xffffffffffffffff) {
            if (((var_c + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_c)) {
            }
        }
    }
    
    /// @custom:selector    0x51cff8d9
    /// @custom:signature   Unresolved_51cff8d9(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_51cff8d9(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 - (address(arg0)));
        require(!msg.sender == 0x329ecaa413fe3a21f4f40499f457647b6ac9ef06);
        address var_b = address(arg0);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(var_b); // staticcall
        var_b = msg.sender;
        uint256 var_c = 0;
        (bool success, bytes memory ret0) = address(arg0).{ value: var_c ether }Unresolved_a9059cbb(var_b); // call
        return ;
        require(ret0.length < 0x20);
        require(((var_d + 0x20) > 0xffffffffffffffff) | ((var_d + 0x20) < var_d));
        uint256 var_d = var_d + 0x20;
        require(((var_d + 0x20) - var_d) < 0x20);
        require(var_d.length - var_d.length);
        return ;
        require(0x20 > ret0.length);
        require(((var_d + 0x20) > 0xffffffffffffffff) | ((var_d + 0x20) < var_d));
        var_d = var_d + 0x20;
        require(((var_d + 0x20) - var_d) < 0x20);
        var_c = msg.sender;
        (bool success, bytes memory ret0) = address(arg0).{ value: 0 ether }Unresolved_a9059cbb(var_c); // call
        return ;
        if (ret0.length < 0x20) {
        }
    }
    
    /// @custom:selector    0xb214faa5
    /// @custom:signature   Unresolved_b214faa5(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b214faa5(uint256 arg0) public pure returns (uint256) {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        emit Event_3d44829b(arg0, 0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee, 0, msg.value, 0);
        return ;
    }
    
    /// @custom:selector    0x3659cfe6
    /// @custom:signature   Unresolved_3659cfe6(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3659cfe6(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(!(msg.sender == 0x329ecaa413fe3a21f4f40499f457647b6ac9ef06), "Sender not Owner");
        store_a = arg0;
        return ;
    }
    
    /// @custom:selector    0x3ccfd60b
    /// @custom:signature   Unresolved_3ccfd60b() public payable returns (uint256)
    function Unresolved_3ccfd60b() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(!msg.sender == 0x329ecaa413fe3a21f4f40499f457647b6ac9ef06);
        (bool success, bytes memory ret0) = address(msg.sender).transfer(address(this).balance);
        require(!ret0.length);
        return ;
        require(ret0.length > 0xffffffffffffffff, "Sender not Owner");
        require(((var_c + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_c), "Sender not Owner");
    }
    
    /// @custom:selector    0x48dd7355
    /// @custom:signature   Unresolved_48dd7355(uint256 arg0, uint256 arg1, uint48 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint48", "bytes6", "int48"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_48dd7355(uint256 arg0, uint256 arg1, uint48 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0160);
        require(arg2 - (uint48(arg2)));
        require(arg0 + (arg0 + 0x40) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x40) > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x40)))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x40)))) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x40)))) + 0x1f));
        require(arg0 + (arg0 + 0x60) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x60) > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x60)))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x60)))) + 0x1f))) < var_c));
        var_c = var_c + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x60)))) + 0x1f));
        var_e = msg.data[36:36];
        require(((var_c + 0x01c0) > 0xffffffffffffffff) | ((var_c + 0x01c0) < var_c));
        return keccak256(var_e);
    }
    
    /// @custom:selector    0xd954863c
    /// @custom:signature   Unresolved_d954863c(uint256 arg0, address arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_d954863c(uint256 arg0, address arg1, uint256 arg2) public payable returns (uint256) {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg1 - (address(arg1)));
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(arg1).Unresolved_70a08231(var_b); // staticcall
        address var_d = msg.sender;
        var_a = 0x64;
        require(((var_g + 0xa0) > 0xffffffffffffffff) | ((var_g + 0xa0) < var_g));
        uint256 var_g = var_g + 0xa0;
        require(((var_g + 0x40) > 0xffffffffffffffff) | ((var_g + 0x40) < var_g));
        var_g = var_g + 0x40;
        (bool success, bytes memory ret0) = address(arg1).{ value: 0 ether }Unresolved_23b872dd(var_d); // call
        require(!ret0.length);
        require(!var_l);
        require(!var_l, "SafeERC20: ERC20 operation did not succeed");
        require(var_l, "SafeERC20: ERC20 operation did not succeed");
        require((((0x60 + var_l) + 0x20) - 0x80) < 0x20, "SafeERC20: ERC20 operation did not succeed");
        require(var_a - var_a, "SafeERC20: ERC20 operation did not succeed");
        require(!var_a, "SafeERC20: ERC20 operation did not succeed");
        address var_n = address(this);
        (bool success, bytes memory ret0) = address(arg1).Unresolved_70a08231(var_n); // staticcall
        require(0 > 0);
        emit Event_3d44829b(arg0, address(arg1), 0, 0, 0);
        return ;
        require(0x20 > ret0.length);
        require(((var_g + 0x20) > 0xffffffffffffffff) | ((var_g + 0x20) < var_g));
        var_g = var_g + 0x20;
        require(((var_g + 0x20) - var_g) < 0x20);
        require(!(address(arg1).code.length), "Address: call to non-contract");
        require(ret0.length > 0xffffffffffffffff);
        require(((var_g + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_g + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_g));
        var_g = var_g + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f));
        require(!var_g.length);
        require(!var_g.length, "Address: call to non-contract");
        require(!(address(arg1).code.length), "Address: call to non-contract");
        require(var_g.length);
        address var_q = address(this);
        (bool success, bytes memory ret0) = address(arg1).Unresolved_70a08231(var_q); // staticcall
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0xf465c77e
    /// @custom:signature   Unresolved_f465c77e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_f465c77e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0160);
        require(!msg.sender == 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789);
        require(arg0 + (arg0 + 0x0120) > 0xffffffffffffffff);
        require(0x34 > (arg0 + (arg0 + 0x0120)));
        require(0x3a > (arg0 + (arg0 + 0x0120)));
        require(!(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc6 + (arg0 + (arg0 + 0x0120))) == 0x40);
        require(!(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc6 + (arg0 + (arg0 + 0x0120))) == 0x40);
        require(arg0 + (arg0 + 0x40) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x40) > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x40)))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x40)))) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x40)))) + 0x1f));
        require(arg0 + (arg0 + 0x60) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x60) > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x60)))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x60)))) + 0x1f))) < var_c));
        var_c = var_c + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x60)))) + 0x1f));
        var_e = msg.data[36:36];
        require(((var_c + 0x01c0) > 0xffffffffffffffff) | ((var_c + 0x01c0) < var_c));
        var_c = var_c + 0x01c0;
        require(((var_c + 0x60) > 0xffffffffffffffff) | ((var_c + 0x60) < var_c));
        var_c = var_c + 0x60;
        require(((var_c + 0xa0) > 0xffffffffffffffff) | ((var_c + 0xa0) < var_c));
    }
}