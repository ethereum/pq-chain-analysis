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
    uint256 public constant CALL_TYPEHASH = 41865831605811605484065649637897719420548801697199093971860379866989859266099;
    uint256 public constant PROPOSER_MULTICALL = 895156027917620341872145164378420018032426070676;
    uint256 public constant TARGET_ADDRESS = 741188885652535800488315185647004519499628432228;
    uint256 public constant unresolved_8da5cb5b = 878953460911945335390557028893070742212614831150;
    
    bytes32[] store_a; // storage slot: 0x38e43173794a5e57898b1f24f7c0ceda9a2f1736991fcd9a74d57704490bbb00
    
    error CustomError_00000000();
    
    /// @custom:selector    0x20a35daa
    /// @custom:signature   Unresolved_20a35daa(uint256 arg0, uint256 arg1) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_20a35daa(uint256 arg0, uint256 arg1) public returns (uint256) {
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + ((msg.data[0x04 + arg1] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + ((msg.data[0x04 + arg1] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            require(msg.data.length >= 0x20 + (msg.data[0x04 + arg1] + (0x04 + arg1)));
            uint256 var_c = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
            if (var_e <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                require(memory[0x20]);
            } else {
                if (0x03 <= 0x03) {
                    require(0x03 == 0, CustomError_37e8456b());
                    return 0;
                }
            }
        }
    }
    
    /// @custom:selector    0x3055f0ac
    /// @custom:signature   Unresolved_3055f0ac(uint256 arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_3055f0ac(uint256 arg0, uint256 arg1) public view returns (uint256) {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            uint256 var_a = var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(msg.data.length >= 0x20 + (msg.data[0x04 + arg0] + (0x04 + arg0)));
            uint256 var_a = 0x60 + (0x20 + var_a);
            if (0x36138d8270dc3e22b107a60d134d449a2535a4f7 != address(this)) {
                if (0x36138d8270dc3e22b107a60d134d449a2535a4f7 != address(this)) {
                    uint256 var_a = 0xc0 + var_a;
                }
            } else {
                if (block.chainid != 0x01) {
                    uint256 var_a = 0xc0 + var_a;
                }
            }
            return keccak256(memory[var_a:var_a + 0x42]);
        }
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        if ((store_a & 0x01) - (store_a >> 0x01 < 0x20) && (store_a & 0x01) - (store_a >> 0x01 < 0x20)) {
            require(0x01 <= 0x1f, CustomError_b3512b0c());
            uint256 var_a = var_a + 0x20;
            return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, var_a + 0xe0 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, block.chainid, address(this), 0, var_a + 0xe0 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, var_k, var_k, var_k);
        }
    }
    
    /// @custom:selector    0x9e281a98
    /// @custom:signature   Unresolved_9e281a98(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_9e281a98(address arg0, uint256 arg1) public {
        require(true);
        require(0x99f5a2e5d81f22ddb130f4a194584532a3dc3c2e == msg.sender, CustomError_82b42900());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(0x99f5a2e5d81f22ddb130f4a194584532a3dc3c2e); // call
        if (success & 0xa9059cbb00000000000000000000000000000000000000000000000000000000 == 0x01) {
            require(success, CustomError_5274afe7());
        } else {
            require(!(!success & 0x01));
            require(success & (!ret0.length & arg0.code.length > 0), CustomError_5274afe7());
        }
    }
    
    /// @custom:selector    0xab98c5f8
    /// @custom:signature   Unresolved_ab98c5f8(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_ab98c5f8(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (bool) {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg1 + 0x1f);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(0x9ccc2f3ecde026230e11a5c8799ac7524f2bb294 == msg.sender, CustomError_82b42900());
        require(0x9ccc2f3ecde026230e11a5c8799ac7524f2bb294 == msg.sender, CustomError_82b42900());
        uint256 var_a = 0x20 + (var_a + 0x20 * ((msg.data[0x20 + (0x04 + arg1) + msg.data[0x20 + (0x04 + arg1) + 0x20]] + 0x1f) / 0x20));
        uint256 var_c = msg.data[0x20 + (0x20 + (0x04 + arg1) + msg.data[0x20 + (0x04 + arg1) + 0x20]):0x20 + (0x20 + (0x04 + arg1) + msg.data[0x20 + (0x04 + arg1) + 0x20]) + msg.data[0x20 + (0x04 + arg1) + msg.data[0x20 + (0x04 + arg1) + 0x20]]];
        uint256 var_a = 0x60 + (0x20 + var_a);
        if (0x36138d8270dc3e22b107a60d134d449a2535a4f7 == address(this)) {
            uint256 var_a = 0xc0 + var_a;
            if (var_t <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                uint256 var_a = var_a + 0x20;
                require(memory[0x20]);
            } else {
                if (0x03 <= 0x03) {
                    require(0x03 == 0, CustomError_37e8456b());
                    require(0 == address(this), CustomError_37e8456b());
                    payable(address(0x81d40f21f12a8f0e3252bccb954d722d4c464b64)).transfer(0);
                    require(success, CustomError_93cfa3ee());
                    return true;
                }
            }
        }
    }
    
    /// @custom:selector    0x91657544
    /// @custom:signature   withdrawGas(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function withdrawGas(uint256 arg0) public {
        require(0x99f5a2e5d81f22ddb130f4a194584532a3dc3c2e == msg.sender, CustomError_82b42900());
        payable(address(0x99f5a2e5d81f22ddb130f4a194584532a3dc3c2e)).transfer(arg0);
        require(success, "withdrawGas failed.");
    }
}