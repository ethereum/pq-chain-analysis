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
    uint256 public constant getMaximumInvariantRatio = 3000000000000000000;
    uint256 public constant getMaximumSwapFeePercentage = 100000000000000000;
    uint256 public constant getMinimumInvariantRatio = 700000000000000000;
    uint256 public constant getMinimumSwapFeePercentage = 10000000000000;
    bytes public constant getNormalizedWeights = 0xBytes([0, 0, 0, 0, 0, 0, 0, 0]);
    uint256 public constant getVault = 852474290506699608967898939614191569130595246209;
    uint256 public constant PERMIT_TYPEHASH = 49955707469362902507454157297736832118868343942642399513960811609542965143241;
    uint256 public constant unresolved_313ce567 = 18;
    
    bytes32 store_g; // storage slot: 0x00
    bytes32 store_h; // storage slot: 0x01
    string public unresolved_06fdde03; // storage slot: 0x03
    string public unresolved_95d89b41; // storage slot: 0x04
    bytes store_b; // storage slot: 0x05
    address public getHook; // storage slot: 0x06
    bytes32 store_d; // storage slot: 0x06
    bytes32 store_f; // storage slot: 0x036b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3db0
    
    mapping(address => uint256) public unresolved_7ecebe00; // storage slot: 0x02
    
    error CustomError_00000000();
    event Event_8c5be1e5();
    event HookSet(address);
    event Transfer(address, address, uint256);
    event VirtualBalancesUpdated(uint256[]);
    
    /// @custom:selector    0x16a0b3e0
    /// @custom:signature   computeBalance(uint256[] arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function computeBalance(uint256[] arg0, uint256 arg1, uint256 arg2) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && (!(var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c) && arg1 < var_e)) {
            require(!(arg1 - 0x01), CustomError_c1ab6dc1());
            if (0x03 == 0x02) {
                if (0 >= var_f) {
                    require(0x0de0b6b3a7640000, CustomError_26543689());
                } else {
                    if (0 < var_g && (0 < var_f && (var_h - 0x0de0b6b3a7640000 && (var_h - 0x1bc16d674ec80000 && (var_h - 0x3782dace9d900000 && var_i))))) {
                        require(!(var_i >> 0xff), CustomError_022701e0());
                        require(var_h < 0x0bce5086492111aea88f4bb1ca6bcf584181ea8059f76532, CustomError_d8317311());
                    }
                }
            } else {
                if (0x04 != 0x02 && 0x01 != 0x02) {
                    require(0x01bc16d674ec8000, CustomError_0a0c22c7());
                }
            }
        }
    }
    
    /// @custom:selector    0x5687f2b8
    /// @custom:signature   emitApproval(address arg0, address arg1, uint256 arg2) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function emitApproval(address arg0, address arg1, uint256 arg2) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(msg.sender - 0x955244edc797a1c1b04134b600f819ac23c76081), CustomError_089676d5());
        emit Event_8c5be1e5(arg0, arg1, arg2);
    }
    
    /// @custom:selector    0x23de6651
    /// @custom:signature   emitTransfer(address arg0, address arg1, uint256 arg2) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function emitTransfer(address arg0, address arg1, uint256 arg2) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(msg.sender - 0x955244edc797a1c1b04134b600f819ac23c76081), CustomError_089676d5());
        emit Transfer(arg0, arg1, arg2);
    }
    
    /// @custom:selector    0x81fa807c
    /// @custom:signature   getAggregateFeePercentages() public payable returns (bytes memory)
    function getAggregateFeePercentages() public payable returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        (bool success, bytes memory ret0) = address(0x955244edc797a1c1b04134b600f819ac23c76081).Unresolved_f29486a1(address(this)); // staticcall
        require(success);
        if (success) {
            if (!(var_c + 0x01a0 > 0xffffffffffffffff | var_c + 0x01a0 < var_c)) {
                uint256 var_c = var_c + 0x01a0;
                require(var_c + 0x01a0 - var_c >= 0x01a0);
                if (!(var_c + 0x0140 > 0xffffffffffffffff | var_c + 0x0140 < var_c)) {
                    uint256 var_c = var_c + 0x0140;
                    require(var_c + 0x01a0 - var_c >= 0x80);
                    if (!(var_c + 0x80 > 0xffffffffffffffff | var_c + 0x80 < var_c)) {
                        uint256 var_c = var_c + 0x80;
                        require(!(var_f - var_f));
                        require(var_h - var_h);
                    }
                }
            }
        } else {
            return abi.encodePacked(var_c, var_j);
        }
    }
    
    /// @custom:selector    0xb156aa0a
    /// @custom:signature   getCurrentLiveBalances() public payable returns (bytes memory)
    function getCurrentLiveBalances() public payable returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        (bool success, bytes memory ret0) = address(0x955244edc797a1c1b04134b600f819ac23c76081).Unresolved_535cfd8a(address(this)); // staticcall
        require(success);
        if (success) {
            if (!(var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_c + ret0.length - var_c >= 0x20);
                require(var_f <= 0xffffffffffffffff);
                require(var_c + var_f + 0x1f < var_c + ret0.length);
                if (var_g <= 0xffffffffffffffff && !(var_c + (0x20 + (var_g << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (var_g << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                    uint256 var_c = var_c + (0x20 + (var_g << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    require(var_c + var_f + (var_g << 0x05) + 0x20 <= var_c + ret0.length);
                }
            }
        } else {
            return abi.encodePacked(0x20, 0x4e487b7100000000000000000000000000000000000000000000000000000000);
        }
    }
    
    /// @custom:selector    0x378ae739
    /// @custom:signature   getPriceRange(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function getPriceRange(uint256 arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        if (!(var_a + 0x80 > 0xffffffffffffffff | var_a + 0x80 < var_a)) {
            uint256 var_a = var_a + 0x80;
            require(arg0 < 0x08, CustomError_ea589eeb());
            require(arg1 < 0x08, CustomError_ea589eeb());
            require(arg0 != arg1, CustomError_201b580a());
            (bool success, bytes memory ret0) = address(0x955244edc797a1c1b04134b600f819ac23c76081).Unresolved_535cfd8a(address(this)); // staticcall
            require(success);
            if (success && !(var_a + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
                uint256 var_a = var_a + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_a + ret0.length - var_a >= 0x20);
                require(var_k <= 0xffffffffffffffff);
                require(var_a + var_k + 0x1f < var_a + ret0.length);
                if (var_l <= 0xffffffffffffffff && !(var_a + (0x20 + (var_l << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (0x20 + (var_l << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
                    uint256 var_a = var_a + (0x20 + (var_l << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    require(var_a + var_k + (var_l << 0x05) + 0x20 <= var_a + ret0.length);
                }
            }
        }
    }
    
    /// @custom:selector    0x0a231225
    /// @custom:signature   getPriceRanges(uint256 arg0) public payable returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getPriceRanges(uint256 arg0) public payable returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 < 0x08, CustomError_ea589eeb());
        (bool success, bytes memory ret0) = address(0x955244edc797a1c1b04134b600f819ac23c76081).Unresolved_535cfd8a(address(this)); // staticcall
        require(success);
        if (success) {
            if (!(var_f + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_f + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_f)) {
                uint256 var_f = var_f + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_f + ret0.length - var_f >= 0x20);
                require(var_g <= 0xffffffffffffffff);
                require(var_f + var_g + 0x1f < var_f + ret0.length);
                if (var_h <= 0xffffffffffffffff && !(var_f + (0x20 + (var_h << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_f + (0x20 + (var_h << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_f)) {
                    uint256 var_f = var_f + (0x20 + (var_h << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    require(var_f + var_g + (var_h << 0x05) + 0x20 <= var_f + ret0.length);
                }
            }
        } else {
            if (0x08 <= 0xffffffffffffffff && !(var_f + 0x0120 > 0xffffffffffffffff | var_f + 0x0120 < var_f)) {
                uint256 var_f = var_f + 0x0120;
                if (0x08 <= 0xffffffffffffffff && 0 >= 0x08) {
                    return abi.encodePacked(0x20, var_g);
                }
            }
        }
    }
    
    /// @custom:selector    0x679aefce
    /// @custom:signature   getRate() public payable returns (uint256)
    function getRate() public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        (bool success, bytes memory ret0) = address(0x955244edc797a1c1b04134b600f819ac23c76081).Unresolved_4f037ee7(address(this)); // staticcall
        require(success);
        if (success) {
            if (!(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c)) {
                uint256 var_c = var_c + 0x20;
                require(var_c + 0x20 - var_c >= 0x20);
                return var_g;
            }
        } else {
            return 0;
        }
    }
    
    /// @custom:selector    0xd335b0cf
    /// @custom:signature   getStaticSwapFeePercentage() public payable returns (uint256)
    function getStaticSwapFeePercentage() public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        (bool success, bytes memory ret0) = address(0x955244edc797a1c1b04134b600f819ac23c76081).Unresolved_b45090f9(address(this)); // staticcall
        require(success);
        if (success) {
            if (!(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c)) {
                uint256 var_c = var_c + 0x20;
                require(var_c + 0x20 - var_c >= 0x20);
                return var_g;
            }
        } else {
            return 0;
        }
    }
    
    /// @custom:selector    0xabb1dc44
    /// @custom:signature   getTokenInfo() public payable
    function getTokenInfo() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        (bool success, bytes memory ret0) = address(0x955244edc797a1c1b04134b600f819ac23c76081).Unresolved_67e0e076(address(this)); // staticcall
        require(success);
        if (success && !(var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_c + ret0.length - var_c >= 0x80);
            require(var_f <= 0xffffffffffffffff);
            require(var_c + var_f + 0x1f < var_c + ret0.length);
            if (var_g <= 0xffffffffffffffff && !(var_c + (0x20 + (var_g << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (var_g << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                uint256 var_c = var_c + (0x20 + (var_g << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_c + var_f + (var_g << 0x05) + 0x20 <= var_c + ret0.length);
                if (0x20 + (var_c + var_f) < var_c + var_f + (var_g << 0x05) + 0x20) {
                    require(var_i - address(var_i));
                } else {
                    require(var_j <= 0xffffffffffffffff);
                    require(var_c + var_j + 0x1f >= var_c + ret0.length);
                }
            }
        }
    }
    
    /// @custom:selector    0xaa6ca808
    /// @custom:signature   getTokens() public payable returns (bytes memory)
    function getTokens() public payable returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        (bool success, bytes memory ret0) = address(0x955244edc797a1c1b04134b600f819ac23c76081).Unresolved_ca4f2803(address(this)); // staticcall
        require(success);
        if (success) {
            if (!(var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_c + ret0.length - var_c >= 0x20);
                require(var_f <= 0xffffffffffffffff);
                require(var_c + var_f + 0x1f < var_c + ret0.length);
                if (var_g <= 0xffffffffffffffff && !(var_c + (0x20 + (var_g << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (var_g << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                    uint256 var_c = var_c + (0x20 + (var_g << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    require(var_c + var_f + (var_g << 0x05) + 0x20 <= var_c + ret0.length);
                    if (0x20 + (var_c + var_f) >= var_c + var_f + (var_g << 0x05) + 0x20) {
                        require(var_i - address(var_i));
                    }
                }
            }
        } else {
            return abi.encodePacked(0x20, 0x4e487b7100000000000000000000000000000000000000000000000000000000);
        }
    }
    
    /// @custom:selector    0xda21e1d3
    /// @custom:signature   getVirtualBalances() public view returns (bytes memory)
    function getVirtualBalances() public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (!(var_c + (var_c + 0x20 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (var_c + 0x20 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            return abi.encodePacked(0x20, var_g);
        }
    }
    
    /// @custom:selector    0x627cdcb9
    /// @custom:signature   incrementNonce() public payable
    function incrementNonce() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        unresolved_7ecebe00[msg.sender] += 0x01;
    }
    
    /// @custom:selector    0x3dfd3873
    /// @custom:signature   setHook(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setHook(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(arg0, CustomError_d92e233d());
        require(!getHook, CustomError_bef9156a());
        store_d = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_d;
        emit HookSet(arg0);
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (uint32)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (uint32) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)));
        return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        (bool success, bytes memory ret0) = address(0x955244edc797a1c1b04134b600f819ac23c76081).Unresolved_e1f21c67(msg.sender); // call
        require(success);
        if (success) {
            if (!(var_e + 0x20 > 0xffffffffffffffff | var_e + 0x20 < var_e)) {
                uint256 var_e = var_e + 0x20;
                require(var_e + 0x20 - var_e >= 0x20);
                require(!(var_h - var_h));
                return 0x01;
            }
        } else {
            return 0x01;
        }
    }
    
    /// @custom:selector    0x18160ddd
    /// @custom:signature   Unresolved_18160ddd() public payable returns (uint256)
    function Unresolved_18160ddd() public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        (bool success, bytes memory ret0) = address(0x955244edc797a1c1b04134b600f819ac23c76081).Unresolved_e4dc2aa4(address(this)); // staticcall
        require(success);
        if (success) {
            if (!(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c)) {
                uint256 var_c = var_c + 0x20;
                require(var_c + 0x20 - var_c >= 0x20);
                return var_g;
            }
        } else {
            return 0;
        }
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0, address arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_23b872dd(address arg0, address arg1, uint256 arg2) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        (bool success, bytes memory ret0) = address(0x955244edc797a1c1b04134b600f819ac23c76081).Unresolved_15dacbea(msg.sender); // call
        require(success);
        if (success) {
            if (!(var_f + 0x20 > 0xffffffffffffffff | var_f + 0x20 < var_f)) {
                uint256 var_f = var_f + 0x20;
                require(var_f + 0x20 - var_f >= 0x20);
                require(!(var_i - var_i));
                return 0x01;
            }
        } else {
            return 0x01;
        }
    }
    
    /// @custom:selector    0x27531584
    /// @custom:signature   Unresolved_27531584(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_27531584(uint256 arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(msg.sender - getHook), CustomError_101824df());
        if (arg0 < store_b && store_b[arg0] <= store_b[arg0] + arg1) {
            store_b[arg0] = store_b[arg0] + arg1 | 0 & store_b[arg0];
        }
    }
    
    /// @custom:selector    0x3644e515
    /// @custom:signature   Unresolved_3644e515() public view returns (uint256)
    function Unresolved_3644e515() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (address(this) == 0x01b68cf962e06e3353a28e7923cd522b0b961cac) {
            if (block.chainid != 0x01) {
                if (!(var_g + 0xc0 > 0xffffffffffffffff | var_g + 0xc0 < var_g)) {
                    uint256 var_g = var_g + 0xc0;
                    return keccak256(memory[var_g + 0x20:var_g + 0x20 + var_k]);
                }
            } else {
                return 0xc9b302b7c9d7758f2679e8c17633d468fecb8674f126023e6e56d44fced5533a;
            }
        } else {
            return 0xc9b302b7c9d7758f2679e8c17633d468fecb8674f126023e6e56d44fced5533a;
        }
    }
    
    /// @custom:selector    0x4de4a6db
    /// @custom:signature   Unresolved_4de4a6db() public payable
    function Unresolved_4de4a6db() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (!(var_a + 0x60 > 0xffffffffffffffff | var_a + 0x60 < var_a)) {
            uint256 var_a = var_a + 0x60;
            (bool success, bytes memory ret0) = address(0x955244edc797a1c1b04134b600f819ac23c76081).Unresolved_ca4f2803(address(this)); // staticcall
            require(success);
            (bool success, bytes memory ret0) = address(0x955244edc797a1c1b04134b600f819ac23c76081).Unresolved_7e361bde(address(this)); // staticcall
            require(success);
            if (0x08 <= 0xffffffffffffffff && !(var_a + 0x0120 > 0xffffffffffffffff | var_a + 0x0120 < var_a)) {
                uint256 var_a = var_a + 0x0120;
            }
        }
    }
    
    /// @custom:selector    0x4e72141f
    /// @custom:signature   Unresolved_4e72141f() public payable returns (bytes memory)
    function Unresolved_4e72141f() public payable returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        (bool success, bytes memory ret0) = address(0x955244edc797a1c1b04134b600f819ac23c76081).Unresolved_535cfd8a(address(this)); // staticcall
        require(success);
        if (0x08 <= 0xffffffffffffffff && (!(var_e + 0x0120 > 0xffffffffffffffff | var_e + 0x0120 < var_e) && (0x08 <= 0xffffffffffffffff && 0 >= 0x08))) {
            return abi.encodePacked(0x20, var_i);
        }
    }
    
    /// @custom:selector    0x5977e23d
    /// @custom:signature   Unresolved_5977e23d(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5977e23d(uint256 arg0) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            require(!(msg.sender - getHook), CustomError_101824df());
            require(!(var_e - 0x08), CustomError_2bfa85c9());
            if (store_b) {
                require(!store_f, CustomError_5b42a6ee());
                if (0 >= 0x08) {
                    emit VirtualBalancesUpdated(0x20, var_e);
                }
            }
        }
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   Unresolved_70a08231(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_70a08231(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        (bool success, bytes memory ret0) = address(0x955244edc797a1c1b04134b600f819ac23c76081).Unresolved_f7888aec(address(this)); // staticcall
        require(success);
        if (success) {
            if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                uint256 var_d = var_d + 0x20;
                require(var_d + 0x20 - var_d >= 0x20);
                return var_h;
            }
        } else {
            return 0;
        }
    }
    
    /// @custom:selector    0x72c98186
    /// @custom:signature   Unresolved_72c98186(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_72c98186(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length - arg0 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0xe0);
        if (!(var_a + 0xe0 > 0xffffffffffffffff | var_a + 0xe0 < var_a)) {
            uint256 var_a = var_a + 0xe0;
            require(msg.data[0x04 + arg0] < 0x02);
            require(msg.data[arg0 + 0x44] <= 0xffffffffffffffff);
            require(arg0 + msg.data[arg0 + 0x44] + 0x04 + 0x1f < msg.data.length);
            if (msg.data[arg0 + msg.data[arg0 + 0x44] + 0x04] <= 0xffffffffffffffff && !(var_a + (0x20 + (msg.data[arg0 + msg.data[arg0 + 0x44] + 0x04] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (0x20 + (msg.data[arg0 + msg.data[arg0 + 0x44] + 0x04] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
                uint256 var_a = var_a + (0x20 + (var_f << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(arg0 + msg.data[arg0 + 0x44] + 0x04 + (msg.data[arg0 + msg.data[arg0 + 0x44] + 0x04] << 0x05) + 0x20 <= msg.data.length);
                require(!(msg.data[arg0 + 0xa4] - address(msg.data[arg0 + 0xa4])));
                require(msg.data[arg0 + 0xc4] <= 0xffffffffffffffff);
                require(arg0 + msg.data[arg0 + 0xc4] + 0x23 < msg.data.length);
            }
        }
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(0x5257412023300000000000000000000000000000000000000000000000000006 == 0xff, CustomError_b3512b0c());
        if (store_g >> 0x01 < 0x20 != (store_g & 0x01) && !(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
            uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            if (0x3100000000000000000000000000000000000000000000000000000000000001 == 0xff) {
                if (store_h >> 0x01 < 0x20 != (store_h & 0x01) && !(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                    uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                        uint256 var_d = var_d + 0x20;
                        return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_j) + (var_d + 0xe0) + 0x20 - var_d, block.chainid, address(this), 0, (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_j) + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_j) + (var_d + 0xe0) + 0x20) + 0x20 - var_d, var_j, var_j, var_j);
                    }
                }
            } else {
                require(0x01 <= 0x1f, CustomError_b3512b0c());
            }
        }
    }
    
    /// @custom:selector    0x984de9e8
    /// @custom:signature   Unresolved_984de9e8(uint256 arg0, uint256 arg1) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_984de9e8(uint256 arg0, uint256 arg1) public pure returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (var_d << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(arg1 < 0x02);
            if (0x02 > arg1 && (0x08 <= 0xffffffffffffffff && !(var_c + 0x0120 > 0xffffffffffffffff | var_c + 0x0120 < var_c))) {
                uint256 var_c = var_c + 0x0120;
                if (0x08 <= 0xffffffffffffffff) {
                    uint256 var_f = msg.data[msg.data.length:msg.data.length + 0x0100];
                    if (var_g && (0x01 < var_g && 0x08 <= 0x02)) {
                        if (0 < var_g && (0 < var_g && (var_f - 0x1bc16d674ec80000 && (var_f - 0x3782dace9d900000 && var_f)))) {
                            require(!(var_f >> 0xff), CustomError_022701e0());
                            require(var_f < 0x0bce5086492111aea88f4bb1ca6bcf584181ea8059f76532, CustomError_d8317311());
                        }
                        if (0x04 == 0x03) {
                            if (0 >= var_g) {
                                require(0x0de0b6b3a7640000, CustomError_26543689());
                                return 0x0de0b6b3a7640000;
                            } else {
                                if (0 < var_g && (0 < var_g && (var_f - 0x0de0b6b3a7640000 && (var_f - 0x1bc16d674ec80000 && (var_f - 0x3782dace9d900000 && var_f))))) {
                                    require(!(var_f >> 0xff), CustomError_022701e0());
                                    require(var_f < 0x0bce5086492111aea88f4bb1ca6bcf584181ea8059f76532, CustomError_d8317311());
                                }
                            }
                        } else {
                            if (0x01 == 0x03) {
                                if (!var_c | 0x0de0b6b3a7640000 == var_c * 0x0de0b6b3a7640000 / var_c && var_c) {
                                    return var_c * 0x0de0b6b3a7640000 / var_c;
                                }
                            } else {
                                if (0x02 == 0x03) {
                                    require(var_c, CustomError_0a0c22c7());
                                    if (!var_c | var_c * 0x0de0b6b3a7640000 / var_c == 0x0de0b6b3a7640000) {
                                        return var_c * 0x0de0b6b3a7640000 * ((var_c * 0x0de0b6b3a7640000 + type(uint256).max) / var_c + 0x01);
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        (bool success, bytes memory ret0) = address(0x955244edc797a1c1b04134b600f819ac23c76081).Unresolved_beabacc8(msg.sender); // call
        require(success);
        if (success) {
            if (!(var_e + 0x20 > 0xffffffffffffffff | var_e + 0x20 < var_e)) {
                uint256 var_e = var_e + 0x20;
                require(var_e + 0x20 - var_e >= 0x20);
                require(!(var_h - var_h));
                return 0x01;
            }
        } else {
            return 0x01;
        }
    }
    
    /// @custom:selector    0xd505accf
    /// @custom:signature   Unresolved_d505accf(address arg0, address arg1, uint256 arg2, uint256 arg3, bool arg4, uint256 arg5, uint256 arg6) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_d505accf(address arg0, address arg1, uint256 arg2, uint256 arg3, bool arg4, uint256 arg5, uint256 arg6) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xe0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg4 - uint8(arg4)));
        require(block.timestamp <= arg3, CustomError_62791302());
        unresolved_7ecebe00[var_e] += 0x01;
        if (!(var_k + 0xe0 > 0xffffffffffffffff | var_k + 0xe0 < var_k)) {
            uint256 var_k = var_k + 0xe0;
            if (address(this) == 0x01b68cf962e06e3353a28e7923cd522b0b961cac && (block.chainid != 0x01 && !(var_k + 0xc0 > 0xffffffffffffffff | var_k + 0xc0 < var_k))) {
                uint256 var_k = var_k + 0xc0;
                if (arg6 > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                    require(0x03 >= 0x04, CustomError_d78bce0c());
                } else {
                    var_r = keccak256(memory[var_k:var_k + 0x42]);
                    require(memory[0x20]);
                }
            }
        }
    }
    
    /// @custom:selector    0xdd62ed3e
    /// @custom:signature   Unresolved_dd62ed3e(address arg0, address arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dd62ed3e(address arg0, address arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        (bool success, bytes memory ret0) = address(0x955244edc797a1c1b04134b600f819ac23c76081).Unresolved_927da105(address(this)); // staticcall
        require(success);
        if (success) {
            if (!(var_e + 0x20 > 0xffffffffffffffff | var_e + 0x20 < var_e)) {
                uint256 var_e = var_e + 0x20;
                require(var_e + 0x20 - var_e >= 0x20);
                return var_i;
            }
        } else {
            return 0;
        }
    }
    
    /// @custom:selector    0xe903c7ef
    /// @custom:signature   Unresolved_e903c7ef(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_e903c7ef(uint256 arg0, uint256 arg1) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (var_d << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(arg1 <= 0xffffffffffffffff);
            if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_c + (0x20 + (msg.data[0x04 + arg1] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (msg.data[0x04 + arg1] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                require(0x04 + arg1 + (msg.data[0x04 + arg1] << 0x05) + 0x20 > msg.data.length, CustomError_101824df());
            }
        }
    }
    
    /// @custom:selector    0xf0067126
    /// @custom:signature   Unresolved_f0067126() public payable
    function Unresolved_f0067126() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (!(var_a + 0x01a0 > 0xffffffffffffffff | var_a + 0x01a0 < var_a)) {
            uint256 var_a = var_a + 0x01a0;
            (bool success, bytes memory ret0) = address(0x955244edc797a1c1b04134b600f819ac23c76081).Unresolved_67e0e076(address(this)); // staticcall
            require(success);
            (bool success, bytes memory ret0) = address(0x955244edc797a1c1b04134b600f819ac23c76081).Unresolved_535cfd8a(address(this)); // staticcall
            require(success);
            if (!(var_a + (var_a + 0x20 - var_a + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (var_a + 0x20 - var_a + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
                uint256 var_a = var_a + (var_a + 0x20 - var_a + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                uint256 var_f = var_a;
                (bool success, bytes memory ret0) = address(0x955244edc797a1c1b04134b600f819ac23c76081).Unresolved_7e361bde(address(this)); // staticcall
                require(success);
                (bool success, bytes memory ret0) = address(0x955244edc797a1c1b04134b600f819ac23c76081).Unresolved_b45090f9(address(this)); // staticcall
                require(success);
                if (!success) {
                    (bool success, bytes memory ret0) = address(0x955244edc797a1c1b04134b600f819ac23c76081).Unresolved_e4dc2aa4(address(this)); // staticcall
                    require(success);
                    if (!success && (0x08 <= 0xffffffffffffffff && !(var_a + 0x0120 > 0xffffffffffffffff | var_a + 0x0120 < var_a))) {
                        uint256 var_a = var_a + 0x0120;
                        if (0x08 <= 0xffffffffffffffff) {
                            uint256 var_u = msg.data[msg.data.length:msg.data.length + 0x0100];
                            uint256 var_g = var_a;
                            if (0 >= 0x08) {
                                (bool success, bytes memory ret0) = address(0x955244edc797a1c1b04134b600f819ac23c76081).Unresolved_f29486a1(address(this)); // staticcall
                                require(success);
                                if (success) {
                                    if (!(var_a + 0x01a0 > 0xffffffffffffffff | var_a + 0x01a0 < var_a)) {
                                        uint256 var_a = var_a + 0x01a0;
                                        require(var_a + 0x01a0 - var_a >= 0x01a0);
                                        if (!(var_a + 0x0140 > 0xffffffffffffffff | var_a + 0x0140 < var_a)) {
                                            uint256 var_a = var_a + 0x0140;
                                            require(var_a + 0x01a0 - var_a >= 0x80);
                                            if (!(var_a + 0x80 > 0xffffffffffffffff | var_a + 0x80 < var_a)) {
                                                require(!(var_y - var_y));
                                                require(var_u - var_u);
                                            }
                                        }
                                    }
                                } else {
                                    (bool success, bytes memory ret0) = address(0x955244edc797a1c1b04134b600f819ac23c76081).isVaultPaused(); // staticcall
                                    require(success);
                                    if (!success) {
                                        (bool success, bytes memory ret0) = address(getHook).stopped(); // staticcall
                                        require(success);
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}