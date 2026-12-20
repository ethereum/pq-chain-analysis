// heimdall 0.9.2 (decompile), runtime code of 0x2f5bfce93049252b91c72e25ed76f5aadd58dd83, read at block 26,660,000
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
    bytes public constant unresolved_b32c65c8 = 0xBytes([48, 46, 49, 46, 95]);
    
    bytes32 store_j;
    bytes32 store_k;
    address public unresolved_53af5d10;
    uint256 public unresolved_597e1fb5;
    bool public unresolved_73d4a13a;
    uint256 public unresolved_5f88eade;
    bytes32 store_i;
    bytes32 store_g;
    address public unresolved_9d76ea58;
    bytes public unresolved_6d2381b3;
    uint256 public unresolved_8f775839;
    
    event Event_fe501c6f();
    event Event_606ec65d();
    event Event_770342ee();
    event Event_a2e2842e();
    event Event_fdbb5aee();
    
    /// @custom:selector    0x5e1fc56e
    /// @custom:signature   Unresolved_5e1fc56e(uint64 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_5e1fc56e(uint64 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public {
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg4)) / 0x20) * 0x20));
        uint256 var_e = 0;
        uint64 var_f = uint64(arg0);
        require(!bytes1(var_a.length));
        require(address(0x7ce1cef50c3c72952e851af7e6787d7d19a740e9).code.length);
        (bool success, bytes memory ret0) = address(0x7ce1cef50c3c72952e851af7e6787d7d19a740e9).{ gas: gasleft() - 0x02c6 }Unresolved_c800b002(var_e); // delegatecall
        emit Event_770342ee(address(msg.sender), unresolved_597e1fb5);
        require(address(0x7ce1cef50c3c72952e851af7e6787d7d19a740e9).code.length);
        (bool success, bytes memory ret0) = address(0x7ce1cef50c3c72952e851af7e6787d7d19a740e9).{ gas: gasleft() - 0x02c6 }Unresolved_00000000(var_e, var_f); // delegatecall
        emit Event_770342ee(address(msg.sender), unresolved_597e1fb5);
    }
    
    /// @custom:selector    0x11da60b4
    /// @custom:signature   Unresolved_11da60b4() public
    function Unresolved_11da60b4() public {
        uint256 var_b = 0;
        require(address(0x7ce1cef50c3c72952e851af7e6787d7d19a740e9).code.length);
        (bool success, bytes memory ret0) = address(0x7ce1cef50c3c72952e851af7e6787d7d19a740e9).{ gas: gasleft() - 0x02c6 }Unresolved_de394e0d(var_b); // delegatecall
        emit Event_fe501c6f(unresolved_8f775839);
    }
    
    /// @custom:selector    0x27d120fe
    /// @custom:signature   Unresolved_27d120fe(uint64 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_27d120fe(uint64 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public {
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg4)) / 0x20) * 0x20));
        uint256 var_e = 0;
        uint64 var_f = uint64(arg0);
        require(!bytes1(var_a.length));
        require(address(0x7ce1cef50c3c72952e851af7e6787d7d19a740e9).code.length);
        (bool success, bytes memory ret0) = address(0x7ce1cef50c3c72952e851af7e6787d7d19a740e9).{ gas: gasleft() - 0x02c6 }Unresolved_f565eb36(var_e); // delegatecall
        emit Event_606ec65d(address(msg.sender), block.number);
        require(address(0x7ce1cef50c3c72952e851af7e6787d7d19a740e9).code.length);
        (bool success, bytes memory ret0) = address(0x7ce1cef50c3c72952e851af7e6787d7d19a740e9).{ gas: gasleft() - 0x02c6 }Unresolved_00000000(var_e, var_f); // delegatecall
        emit Event_606ec65d(address(msg.sender), block.number);
    }
    
    /// @custom:selector    0x202ac3bc
    /// @custom:signature   Unresolved_202ac3bc(uint256 arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_202ac3bc(uint256 arg0, uint256 arg1, uint256 arg2) public {
        var_a = var_a + (0x20 + (((0x1f + (arg1)) / 0x20) * 0x20));
        uint256 var_f = 0;
        uint256 var_h = (0x20 + (0x20 + (0x20 + (0x20 + (0x04 + var_a))))) - (0x04 + var_a);
        require(!bytes1(var_a.length));
        require(!bytes1(var_a.length));
        require(address(0x7ce1cef50c3c72952e851af7e6787d7d19a740e9).code.length);
        (bool success, bytes memory ret0) = address(0x7ce1cef50c3c72952e851af7e6787d7d19a740e9).{ gas: gasleft() - 0x02c6 }Unresolved_c2522462(var_f); // delegatecall
        emit Event_a2e2842e(uint256(arg2), address(msg.sender));
        require(address(0x7ce1cef50c3c72952e851af7e6787d7d19a740e9).code.length);
        (bool success, bytes memory ret0) = address(0x7ce1cef50c3c72952e851af7e6787d7d19a740e9).{ gas: gasleft() - 0x02c6 }Unresolved_00000000(var_f, var_h); // delegatecall
        emit Event_a2e2842e(uint256(arg2), address(msg.sender));
    }
    
    /// @custom:selector    0xb6b55f25
    /// @custom:signature   Unresolved_b6b55f25(uint256 arg0) public returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b6b55f25(uint256 arg0) public returns (bool) {
        uint256 var_c = 0;
        uint256 var_d = arg0;
        require(address(0x7ce1cef50c3c72952e851af7e6787d7d19a740e9).code.length);
        (bool success, bytes memory ret0) = address(0x7ce1cef50c3c72952e851af7e6787d7d19a740e9).{ gas: gasleft() - 0x02c6 }Unresolved_3268a05a(var_c, var_d); // delegatecall
        if (!var_e.length == 0x01) {
            return var_e.length;
            emit Event_fdbb5aee(address(unresolved_9d76ea58 / 0x01), address(msg.sender), var_g, block.number);
            return var_e.length;
        }
    }
}