// heimdall 0.9.2 (decompile), runtime code of 0x5153ac0ca3034a167fa3b389a1c402673db44eac, read at block 26,660,000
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
    uint256 public constant verifier = 943441953613383543314094947479014707597479541827;
    uint256 public constant weth = 1097077688018008265106216665536940668749033598146;
    uint256 public constant entryPoint = 150797238586684342137401109178576904242;
    uint256 public constant usdc = 917551056842671309452305380979543736893630245704;
    
    address public owner;
    
    event GasSponsored(address, address, uint256);
    error NotEntryPoint();
    
    /// @custom:selector    0x84276d81
    /// @custom:signature   withdrawNative(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function withdrawNative(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, "not owner");
        require(!(address(owner) == msg.sender), "not owner");
        (bool success, bytes memory ret0) = address(owner).transfer(arg0);
        require(!ret0.length, "withdraw failed");
        require(ret0.length > 0xffffffffffffffff);
        require(((var_g + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_g) | ((var_g + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff));
    }
    
    /// @custom:selector    0x52b7512c
    /// @custom:signature   Unresolved_52b7512c(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_52b7512c(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public view returns (bytes memory) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120);
        require(msg.sender - 0x71727de22e5e9d8baf0edac6f37da032);
        require(arg0 + (arg0 + 0xe0) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0xe0) < 0xe9);
        require(0x48 > (arg0 + (arg0 + 0xe0)));
        require(0x14 < 0x14);
        require(0x68 > (arg0 + (arg0 + 0xe0)));
        require(0x20 < 0x20);
        require(0x88 > (arg0 + (arg0 + 0xe0)));
        require(0x20 < 0x20);
        require(0xa8 > (arg0 + (arg0 + 0xe0)));
        require(0x20 < 0x20);
        require(0xe9 > (arg0 + (arg0 + 0xe0)));
        require(0x41 > 0xffffffffffffffff);
        require(((var_c + 0x80) < var_c) | ((var_c + 0x80) > 0xffffffffffffffff));
        uint256 var_c = var_c + 0x80;
        require(uint256(0x68 + (0x20 + (arg0 + (arg0 + 0xe0)))));
        require(block.timestamp > (uint256(0x68 + (0x20 + (arg0 + (arg0 + 0xe0))))));
        require(address(arg0) - (arg0));
        require(arg0 + (arg0 + 0x40) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x40) > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x40)))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x40)))) + 0x1f))) > 0xffffffffffffffff));
        var_c = var_c + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x40)))) + 0x1f));
        require(arg0 + (arg0 + 0x60) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x60) > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x60)))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x60)))) + 0x1f))) > 0xffffffffffffffff));
        var_c = var_c + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x60)))) + 0x1f));
        if (((var_c + 0x20) < var_c) | ((var_c + 0x20) > 0xffffffffffffffff)) {
            var_c = var_c + 0x20;
            return abi.encodePacked(0x40, 0x01, var_c.length);
            require(((var_c + 0x20) < var_c) | ((var_c + 0x20) > 0xffffffffffffffff));
        }
        require(0xe9 > (arg0 + (arg0 + 0xe0)));
        require(0xa8 > (arg0 + (arg0 + 0xe0)));
        require(0x20 < 0x20);
        require(0xe9 > (arg0 + (arg0 + 0xe0)));
        require(0xe9 > (arg0 + (arg0 + 0xe0)));
        require(0x88 > (arg0 + (arg0 + 0xe0)));
        require(0x68 > (arg0 + (arg0 + 0xe0)));
    }
    
    /// @custom:selector    0x7c627b21
    /// @custom:signature   Unresolved_7c627b21(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_7c627b21(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(!arg0 < 0x03);
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1 > 0xffffffffffffffff);
        require(((arg1 + (arg1)) + 0x24) > msg.data.length);
        require(msg.sender - 0x71727de22e5e9d8baf0edac6f37da032);
        require((arg1 + 0x24) + (arg1) - (arg1 + 0x24) < 0x80);
        require(address(msg.data[arg1 + 0x24]) - (msg.data[arg1 + 0x24]));
        require(address(msg.data[(arg1 + 0x24) + 0x20]) - (msg.data[(arg1 + 0x24) + 0x20]));
        require(!(((arg2 * (msg.data[(arg1 + 0x24) + 0x60])) / arg2) == (msg.data[(arg1 + 0x24) + 0x60])) | !arg2);
        require(!((arg2 * (msg.data[(arg1 + 0x24) + 0x60])) / 0x0de0b6b3a7640000) < (msg.data[(arg1 + 0x24) + 0x40]));
        require((arg2 * (msg.data[(arg1 + 0x24) + 0x60])) / 0x0de0b6b3a7640000);
        require(!(address(msg.data[(arg1 + 0x24) + 0x20])) == 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2);
        require(address(msg.data[(arg1 + 0x24) + 0x20]) == 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2);
        uint256 var_d = address(msg.data[arg1 + 0x24]);
        (bool success, bytes memory ret0) = address(msg.data[(arg1 + 0x24) + 0x20]).Unresolved_23b872dd(var_d); // call
        emit GasSponsored(address(msg.data[arg1 + 0x24]), address(msg.data[(arg1 + 0x24) + 0x20]), (arg2 * (msg.data[(arg1 + 0x24) + 0x60])) / 0x0de0b6b3a7640000);
        require(0x20 > ret0.length);
        require(((var_h + 0x20) < var_h) | ((var_h + 0x20) > 0xffffffffffffffff));
        uint256 var_h = var_h + 0x20;
        require(((var_h + 0x20) - var_h) < 0x20);
        require(var_h.length - var_h.length);
        emit GasSponsored(address(msg.data[arg1 + 0x24]), address(msg.data[(arg1 + 0x24) + 0x20]), (arg2 * (msg.data[(arg1 + 0x24) + 0x60])) / 0x0de0b6b3a7640000);
    }
    
    /// @custom:selector    0x06b091f9
    /// @custom:signature   withdrawTokens(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function withdrawTokens(address arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(address(arg0) - arg0);
        require(!(address(owner) == msg.sender), "not owner");
        address var_b = address(owner);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(var_b); // call
        require(0x20 > ret0.length);
        require(((var_e + 0x20) < var_e) | ((var_e + 0x20) > 0xffffffffffffffff));
        uint256 var_e = var_e + 0x20;
        require(((var_e + 0x20) - var_e) < 0x20);
        require(var_e.length - var_e.length);
    }
}