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
    bytes public constant getNormalizedWeights = 0xBytes([0, 0, 0]);
    bytes public constant getRate = 18e79a20;
    uint256 public constant getVault = 863935558831608050897737383652237508006798097108;
    uint256 public constant PERMIT_TYPEHASH = 49955707469362902507454157297736832118868343942642399513960811609542965143241;
    uint256 public constant unresolved_313ce567 = 18;
    
    bytes32 store_d; // storage slot: 0x00
    bytes32 store_e; // storage slot: 0x01
    string public unresolved_06fdde03; // storage slot: 0x03
    string public unresolved_95d89b41; // storage slot: 0x04
    bytes public unresolved_54fd4d50; // storage slot: 0x05
    
    mapping(address => uint256) public unresolved_7ecebe00; // storage slot: 0x02
    
    error CustomError_00000000();
    event Event_8c5be1e5();
    event Transfer(address, address, uint256);
    
    /// @custom:selector    0x16a0b3e0
    /// @custom:signature   computeBalance(uint256[] arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function computeBalance(uint256[] arg0, uint256 arg1, uint256 arg2) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && (!(var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c) && arg1 < var_e)) {
            if (arg1 - 0x01) {
                require(!(arg1 - 0x02), CustomError_c1ab6dc1());
            } else {
                if (0x03 == 0x02) {
                    if (0 >= var_f) {
                        require(0x0de0b6b3a7640000, CustomError_26543689());
                    } else {
                        if (0 < var_g && (0 < var_f && (0x0de0b6b3a7640000 - var_h && (var_h - 0x1bc16d674ec80000 && (var_h - 0x3782dace9d900000 && var_i))))) {
                            require(!(var_i >> 0xff), CustomError_022701e0());
                            require(var_h < 0x0bce5086492111aea88f4bb1ca6bcf584181ea8059f76532, CustomError_d8317311());
                        }
                    }
                } else {
                    require(0x04 != 0x02, CustomError_26543689());
                    require(0x01 == 0x02, CustomError_0a0c22c7());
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
        require(!(msg.sender - 0x975435d633df71340d44df31563911d26592fad4), CustomError_089676d5());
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
        require(!(msg.sender - 0x975435d633df71340d44df31563911d26592fad4), CustomError_089676d5());
        emit Transfer(arg0, arg1, arg2);
    }
    
    /// @custom:selector    0x81fa807c
    /// @custom:signature   getAggregateFeePercentages() public payable returns (bytes memory)
    function getAggregateFeePercentages() public payable returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        (bool success, bytes memory ret0) = address(0x975435d633df71340d44df31563911d26592fad4).Unresolved_f29486a1(address(this)); // staticcall
        require(success);
        if (success) {
            if (!(var_c + 0x01a0 > 0xffffffffffffffff | var_c + 0x01a0 < var_c)) {
                uint256 var_c = var_c + 0x01a0;
                require(var_c + 0x01a0 - var_c >= 0x01a0);
                if (!(var_c + 0x0140 > 0xffffffffffffffff | var_c + 0x0140 < var_c)) {
                    uint256 var_c = var_c + 0x0140;
                    require(var_c + 0x01a0 - var_c >= 0x80);
                    if (!(var_c + 0x0140 + 0x80 > 0xffffffffffffffff | var_c + 0x0140 + 0x80 < var_c + 0x0140)) {
                        uint256 var_c = var_c + 0x0140 + 0x80;
                        require(!(var_f - var_f));
                        require(!(var_h - var_h));
                        require(!(var_j - var_j));
                        require(!(var_l - var_l));
                        require(!(var_u - uint40(var_u)));
                        require(!(var_w - uint32(var_w)));
                        require(var_y - var_y);
                    }
                }
            }
        } else {
            return abi.encodePacked(var_c, var_aa);
        }
    }
    
    /// @custom:selector    0xb156aa0a
    /// @custom:signature   getCurrentLiveBalances() public payable returns (bytes memory)
    function getCurrentLiveBalances() public payable returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        (bool success, bytes memory ret0) = address(0x975435d633df71340d44df31563911d26592fad4).Unresolved_535cfd8a(address(this)); // staticcall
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
    
    /// @custom:selector    0xd67f280b
    /// @custom:signature   getMinTokenBalances() public payable returns (bytes memory)
    function getMinTokenBalances() public payable returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        (bool success, bytes memory ret0) = address(0x975435d633df71340d44df31563911d26592fad4).Unresolved_ca4f2803(address(this)); // staticcall
        require(success);
        if (var_c <= 0xffffffffffffffff && (!(var_e + (0x20 + (0x4e487b7100000000000000000000000000000000000000000000000000000000 << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_e + (0x20 + (0x4e487b7100000000000000000000000000000000000000000000000000000000 << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_e) && (0x4e487b7100000000000000000000000000000000000000000000000000000000 <= 0xffffffffffffffff && (var_g && (0x01 < var_g && (0x02 < var_g && (0x03 < var_g && (0x04 < var_g && (0x05 < var_g && (0x06 < var_g && 0x07 < var_g)))))))))) {
            return abi.encodePacked(0x20, var_g);
        }
    }
    
    /// @custom:selector    0xd335b0cf
    /// @custom:signature   getStaticSwapFeePercentage() public payable returns (uint256)
    function getStaticSwapFeePercentage() public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        (bool success, bytes memory ret0) = address(0x975435d633df71340d44df31563911d26592fad4).Unresolved_b45090f9(address(this)); // staticcall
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
        (bool success, bytes memory ret0) = address(0x975435d633df71340d44df31563911d26592fad4).Unresolved_67e0e076(address(this)); // staticcall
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
        (bool success, bytes memory ret0) = address(0x975435d633df71340d44df31563911d26592fad4).Unresolved_ca4f2803(address(this)); // staticcall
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
    
    /// @custom:selector    0xc0bc6f33
    /// @custom:signature   getWeightedPoolDynamicData() public payable
    function getWeightedPoolDynamicData() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (!(var_a + 0xe0 > 0xffffffffffffffff | var_a + 0xe0 < var_a)) {
            uint256 var_a = var_a + 0xe0;
            (bool success, bytes memory ret0) = address(0x975435d633df71340d44df31563911d26592fad4).Unresolved_535cfd8a(address(this)); // staticcall
            require(success);
            (bool success, bytes memory ret0) = address(0x975435d633df71340d44df31563911d26592fad4).Unresolved_7e361bde(address(this)); // staticcall
            require(success);
            (bool success, bytes memory ret0) = address(0x975435d633df71340d44df31563911d26592fad4).Unresolved_b45090f9(address(this)); // staticcall
            require(success);
            if (!success) {
                (bool success, bytes memory ret0) = address(0x975435d633df71340d44df31563911d26592fad4).Unresolved_e4dc2aa4(address(this)); // staticcall
                require(success);
                if (success) {
                    if (!(var_a + 0x20 > 0xffffffffffffffff | var_a + 0x20 < var_a)) {
                        uint256 var_a = var_a + 0x20;
                        require(var_a + 0x20 - var_a >= 0x20);
                        (bool success, bytes memory ret0) = address(0x975435d633df71340d44df31563911d26592fad4).Unresolved_f29486a1(address(this)); // staticcall
                        require(success);
                    }
                } else {
                    (bool success, bytes memory ret0) = address(0x975435d633df71340d44df31563911d26592fad4).getPoolConfig(address(this)); // staticcall
                    require(success);
                    if (success && !(var_a + 0x01a0 > 0xffffffffffffffff | var_a + 0x01a0 < var_a)) {
                        uint256 var_a = var_a + 0x01a0;
                        require(var_a + 0x01a0 - var_a >= 0x01a0);
                        if (!(var_a + 0x0140 > 0xffffffffffffffff | var_a + 0x0140 < var_a)) {
                            uint256 var_a = var_a + 0x0140;
                            require(var_a + 0x01a0 - var_a >= 0x80);
                            if (!(var_a + 0x0140 + 0x80 > 0xffffffffffffffff | var_a + 0x0140 + 0x80 < var_a + 0x0140)) {
                                uint256 var_a = var_a + 0x0140 + 0x80;
                                require(!(var_m - var_m));
                                require(!(var_q - var_q));
                                require(!(var_s - var_s));
                                require(!(var_u - var_u));
                                require(!(var_ad - uint40(var_ad)));
                                require(!(var_af - uint32(var_af)));
                                require(var_ah - var_ah);
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x53b79bd7
    /// @custom:signature   getWeightedPoolImmutableData() public payable
    function getWeightedPoolImmutableData() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (!(var_a + 0x80 > 0xffffffffffffffff | var_a + 0x80 < var_a)) {
            uint256 var_a = var_a + 0x80;
            (bool success, bytes memory ret0) = address(0x975435d633df71340d44df31563911d26592fad4).Unresolved_ca4f2803(address(this)); // staticcall
            require(success);
            if (success) {
                if (!(var_a + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
                    uint256 var_a = var_a + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    require(var_a + ret0.length - var_a >= 0x20);
                    require(var_j <= 0xffffffffffffffff);
                    require(var_a + var_j + 0x1f < var_a + ret0.length);
                    if (var_k <= 0xffffffffffffffff && !(var_a + (0x20 + (var_k << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (0x20 + (var_k << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
                        uint256 var_a = var_a + (0x20 + (var_k << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        require(var_a + var_j + (var_k << 0x05) + 0x20 <= var_a + ret0.length);
                        if (0x20 + (var_a + var_j) < var_a + var_j + (var_k << 0x05) + 0x20) {
                            require(var_m - address(var_m));
                        } else {
                            (bool success, bytes memory ret0) = address(0x975435d633df71340d44df31563911d26592fad4).Unresolved_7e361bde(address(this)); // staticcall
                            require(success);
                        }
                    }
                }
            } else {
                (bool success, bytes memory ret0) = address(0x975435d633df71340d44df31563911d26592fad4).getPoolTokenRates(address(this)); // staticcall
                require(success);
                if (0x03 <= 0xffffffffffffffff && !(var_a + 0x80 > 0xffffffffffffffff | var_a + 0x80 < var_a)) {
                    uint256 var_a = var_a + 0x80;
                    if (0x03 <= 0xffffffffffffffff && (var_j && (0x01 < var_j && 0x03 <= 0x02))) {
                        (bool success, bytes memory ret0) = address(0x975435d633df71340d44df31563911d26592fad4).Unresolved_ca4f2803(address(this)); // staticcall
                        require(success);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x627cdcb9
    /// @custom:signature   incrementNonce() public payable
    function incrementNonce() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        unresolved_7ecebe00[msg.sender] += 0x01;
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (uint32)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (uint32) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)));
        return 0x01ffc9a700000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - arg0));
        (bool success, bytes memory ret0) = address(0x975435d633df71340d44df31563911d26592fad4).Unresolved_e1f21c67(msg.sender); // call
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
        (bool success, bytes memory ret0) = address(0x975435d633df71340d44df31563911d26592fad4).Unresolved_e4dc2aa4(address(this)); // staticcall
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
        (bool success, bytes memory ret0) = address(0x975435d633df71340d44df31563911d26592fad4).Unresolved_15dacbea(msg.sender); // call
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
    
    /// @custom:selector    0x3644e515
    /// @custom:signature   Unresolved_3644e515() public view returns (uint256)
    function Unresolved_3644e515() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (0xe490a7247f125c21a7d09dccb4e0dc23f72a7644 == address(this)) {
            if (block.chainid != 0x01) {
                if (!(var_g + 0xc0 > 0xffffffffffffffff | var_g + 0xc0 < var_g)) {
                    uint256 var_g = var_g + 0xc0;
                    return keccak256(memory[var_g + 0x20:var_g + 0x20 + var_k]);
                }
            } else {
                return 0xdfc22780ca198a7c739ac6fc6810ddbc6ad30e1d26005e29d49bb5899c01daae;
            }
        } else {
            return 0xdfc22780ca198a7c739ac6fc6810ddbc6ad30e1d26005e29d49bb5899c01daae;
        }
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   Unresolved_70a08231(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_70a08231(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        (bool success, bytes memory ret0) = address(0x975435d633df71340d44df31563911d26592fad4).Unresolved_f7888aec(address(this)); // staticcall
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
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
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
        require(0x426c756563686970730000000000000000000000000000000000000000000009 == 0xff, CustomError_b3512b0c());
        if (store_d >> 0x01 < 0x20 != (store_d & 0x01) && !(var_d + (0x20 + var_d - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0x20 + var_d - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
            uint256 var_d = var_d + (0x20 + var_d - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            if (0x3100000000000000000000000000000000000000000000000000000000000001 == 0xff) {
                if (store_e >> 0x01 < 0x20 != (store_e & 0x01) && (0x01 == (store_e & 0x01) && !(var_d + (0x20 + var_d - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0x20 + var_d - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d))) {
                    uint256 var_d = var_d + (0x20 + var_d - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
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
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (var_d << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(arg1 < 0x02);
            if (var_e) {
                if (var_f < 0x02540be400) {
                    require(!var_e, CustomError_d63c0233());
                } else {
                    if (0x01 < var_e) {
                        if (var_i < 0xe8d4a51000) {
                            require(0x01 >= var_e, CustomError_d63c0233());
                        } else {
                            if (0x02 < var_e) {
                                if (var_j < 0x0f4240) {
                                    require(0x02 >= var_e, CustomError_d63c0233());
                                } else {
                                    if (0x03 < var_e) {
                                        if (var_k < 0) {
                                            require(0x03 >= var_e, CustomError_d63c0233());
                                        } else {
                                            if (0x04 < var_e) {
                                                if (var_l < 0) {
                                                    require(0x04 >= var_e, CustomError_d63c0233());
                                                } else {
                                                    if (0x05 < var_e) {
                                                        if (var_m < 0) {
                                                            require(0x05 >= var_e, CustomError_d63c0233());
                                                        } else {
                                                            if (0x06 < var_e) {
                                                                if (var_n < 0) {
                                                                    require(0x06 >= var_e, CustomError_d63c0233());
                                                                } else {
                                                                    if (0x07 < var_e) {
                                                                        if (var_o < 0) {
                                                                            require(0x07 >= var_e, CustomError_d63c0233());
                                                                        } else {
                                                                            if (0x02 > arg1 && (0x03 <= 0xffffffffffffffff && !(var_c + 0x80 > 0xffffffffffffffff | var_c + 0x80 < var_c))) {
                                                                                uint256 var_c = var_c + 0x80;
                                                                                if (0x03 <= 0xffffffffffffffff) {
                                                                                    uint256 var_q = msg.data[msg.data.length:msg.data.length + 0x60];
                                                                                    if (var_e && (0x01 < var_e && 0x03 <= 0x02)) {
                                                                                        if (0 < var_e && (0 < var_e && (var_q - 0x1bc16d674ec80000 && var_q - 0x3782dace9d900000))) {
                                                                                            require(!(var_q >> 0xff), CustomError_022701e0());
                                                                                            require(var_q < 0x0bce5086492111aea88f4bb1ca6bcf584181ea8059f76532, CustomError_d8317311());
                                                                                        }
                                                                                        if (0x04 == 0x03) {
                                                                                            if (0 >= var_e) {
                                                                                                require(0x0de0b6b3a7640000, CustomError_26543689());
                                                                                                return 0x0de0b6b3a7640000;
                                                                                            } else {
                                                                                                if (0 < var_e && (0 < var_e && (var_q - 0x0de0b6b3a7640000 && (var_q - 0x1bc16d674ec80000 && (var_q - 0x3782dace9d900000 && var_q))))) {
                                                                                                    require(!(var_q >> 0xff), CustomError_022701e0());
                                                                                                    require(var_q < 0x0bce5086492111aea88f4bb1ca6bcf584181ea8059f76532, CustomError_d8317311());
                                                                                                }
                                                                                            }
                                                                                        } else {
                                                                                            if (0x01 == 0x03) {
                                                                                                if (!var_c | var_c * 0x0de0b6b3a7640000 / var_c == 0x0de0b6b3a7640000 && var_c) {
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
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - arg0));
        (bool success, bytes memory ret0) = address(0x975435d633df71340d44df31563911d26592fad4).Unresolved_beabacc8(msg.sender); // call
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
            if (0xe490a7247f125c21a7d09dccb4e0dc23f72a7644 == address(this) && (block.chainid != 0x01 && !(var_k + 0xc0 > 0xffffffffffffffff | var_k + 0xc0 < var_k))) {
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
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        (bool success, bytes memory ret0) = address(0x975435d633df71340d44df31563911d26592fad4).Unresolved_927da105(address(this)); // staticcall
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
}