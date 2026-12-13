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
    uint256 public constant unresolved_80c64deb = 49955707469362902507454157297736832118868343942642399513960811609542965143241;
    uint256 public constant unresolved_8ad682af = 72055753887376072323730298050544630865114875834293885295925516400768412768905;
    uint256 public constant unresolved_a217fddf = 0;
    uint256 public constant unresolved_b05b697a = 105916522785188513640362517802612480037966763957092682311465172263008277174987;
    
    bytes32[] store_h; // storage slot: 0x00
    bytes store_g; // storage slot: 0x04
    bytes store_a; // storage slot: 0x05
    bytes store_b; // storage slot: 0x06
    bytes32[] store_l; // storage slot: 0x07
    address public unresolved_c31c9c07; // storage slot: 0x09
    bytes32 store_e; // storage slot: 0x09
    address public unresolved_46904840; // storage slot: 0x0a
    bytes32 store_k; // storage slot: 0x0a
    bytes32 tstore_a; // storage slot: unknown
    
    mapping(bytes32 => bytes) storage_map_i; // storage slot: 0x02
    mapping(uint256 => mapping(address => bytes32)) storage_map_c; // storage slot: 0x08
    mapping(address => uint8) storage_map_j; // storage slot: 0x0c
    
    error CustomError_00000000();
    event Event_2f878811();
    event Event_f6391f5c();
    
    /// @custom:selector    0xa12fd941
    /// @custom:signature   getTokenDomain(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getTokenDomain(address arg0) public payable {
        require(true);
        if (0 >= store_a) {
            uint256 var_a = 0x20 + var_a;
            if (0 < var_j) {
                uint256 var_a = 0x20 + var_a + 0x04 + var_j;
                (bool success, bytes memory ret0) = address(arg0).Unresolved_00000000(0); // staticcall
                if (ret0.length == 0) {
                    require(0x80 + var_q - 0x80 >= 0x20);
                    require(0x60 <= 0xffffffffffffffff);
                    require(0x80 + var_q > 0x80 + 0x60 + 0x1f);
                    if (var_r <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_r) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_r) + 0x1f) > 0xffffffffffffffff)) {
                        uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_r) + 0x1f);
                        require(0x80 + 0x60 + var_r + 0x20 <= 0x80 + var_q);
                    }
                } else {
                    uint256 var_a = var_a + 0x20;
                }
            }
        }
    }
    
    /// @custom:selector    0xa78fae8e
    /// @custom:signature   getTokenVersion(address arg0) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getTokenVersion(address arg0) public payable returns (bytes memory) {
        require(true);
        if (0 >= store_b) {
            uint256 var_a = 0x20 + var_a;
            if (0 < var_d) {
                (bool success, bytes memory ret0) = address(arg0).Unresolved_00000000(0); // staticcall
                if (ret0.length == 0) {
                    if (!var_k) {
                        uint256 var_a = var_a + 0x20;
                        return abi.encodePacked(0x20, var_d);
                    } else {
                        require(0x80 + var_k - 0x80 >= 0x20);
                        require(store_b <= 0xffffffffffffffff);
                        require(0x80 + var_k > 0x80 + store_b + 0x1f);
                        if (var_o <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_o) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_o) + 0x1f) > 0xffffffffffffffff)) {
                            require(0x80 + store_b + var_o + 0x20 <= 0x80 + var_k);
                            return abi.encodePacked(0x20, var_d);
                        }
                    }
                } else {
                    return abi.encodePacked(0x20, var_d);
                }
            }
        }
    }
    
    /// @custom:selector    0x41273657
    /// @custom:signature   setSwapRouter(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setSwapRouter(address arg0) public payable {
        require(true);
        require(storage_map_c[msg.sender][msg.sender].field_0, "Only owner can call this");
        require(address(tstore_a) == 0, "This function cannot be called from multicall");
        require(!unresolved_c31c9c07, "Uniswap is already set");
        store_e = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if (0x7965db0b00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
            return 0x7965db0b00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        } else {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x248a9ca3
    /// @custom:signature   Unresolved_248a9ca3(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_248a9ca3(uint256 arg0) public view returns (uint256) {
        return storage_map_c[arg0].field_1;
    }
    
    /// @custom:selector    0x2f2ff15d
    /// @custom:signature   Unresolved_2f2ff15d(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f2ff15d(uint256 arg0, address arg1) public payable {
        require(true);
        require(storage_map_c[storage_map_c[arg0].field_1][msg.sender].field_0, CustomError_e2517d3f());
        if (!storage_map_c[arg0][arg1].field_0) {
            storage_map_c[arg0][arg1] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_c[arg0][arg1];
            emit Event_2f878811(arg0, arg1, msg.sender);
        }
    }
    
    /// @custom:selector    0x2f917b1c
    /// @custom:signature   Unresolved_2f917b1c(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2f917b1c(uint256 arg0) public pure {
        require(arg0 <= 0xffffffffffffffff);
        if (!(var_a + 0xa0 < var_a | var_a + 0xa0 > 0xffffffffffffffff)) {
            require(msg.data[0x04 + arg0] == address(msg.data[0x04 + arg0]));
        }
    }
    
    /// @custom:selector    0x36568abe
    /// @custom:signature   Unresolved_36568abe(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_36568abe(uint256 arg0, address arg1) public payable {
        require(true);
        require(msg.sender == arg1, CustomError_6697b232());
        if (storage_map_c[arg0][arg1].field_0) {
            storage_map_c[arg0][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_c[arg0][arg1];
            emit Event_f6391f5c(arg0, arg1, msg.sender);
        }
    }
    
    /// @custom:selector    0x56111eb2
    /// @custom:signature   Unresolved_56111eb2(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_56111eb2(uint256 arg0, address arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        if (!(var_a + 0x0120 < var_a | var_a + 0x0120 > 0xffffffffffffffff)) {
            require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
        }
    }
    
    /// @custom:selector    0x6f0fccab
    /// @custom:signature   Unresolved_6f0fccab(address arg0) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6f0fccab(address arg0) public payable returns (bytes memory) {
        require(true);
        if (0 >= store_a) {
            uint256 var_a = 0x20 + var_a;
            if (0 < var_d) {
                (bool success, bytes memory ret0) = address(arg0).Unresolved_00000000(0); // staticcall
                if (ret0.length == 0) {
                    if (!var_k) {
                        uint256 var_a = var_a + 0x20;
                        return abi.encodePacked(0x20, var_d);
                    } else {
                        require(0x80 + var_k - 0x80 >= 0x20);
                        require(store_a <= 0xffffffffffffffff);
                        require(0x80 + var_k > 0x80 + store_a + 0x1f);
                        if (var_o <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_o) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_o) + 0x1f) > 0xffffffffffffffff)) {
                            require(0x80 + store_a + var_o + 0x20 <= 0x80 + var_k);
                            return abi.encodePacked(0x20, var_d);
                        }
                    }
                } else {
                    return abi.encodePacked(0x20, var_d);
                }
            }
        }
    }
    
    /// @custom:selector    0x70e6dd4d
    /// @custom:signature   Unresolved_70e6dd4d(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_70e6dd4d(uint256 arg0, address arg1) public pure {
        if (!(var_a + 0xa0 < var_a | var_a + 0xa0 > 0xffffffffffffffff)) {
            require(true);
        }
    }
    
    /// @custom:selector    0x80b2edd8
    /// @custom:signature   Unresolved_80b2edd8(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_80b2edd8(address arg0) public payable {
        require(true);
        require(storage_map_c[msg.sender][msg.sender].field_0, "Only owner can call this");
        require(address(tstore_a) == 0, "This function cannot be called from multicall");
        (bool success, bytes memory ret0) = address(arg0).Unresolved_095ea7b3(unresolved_c31c9c07); // call
        require(success);
        uint256 var_f = var_f + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_f + ret0.length - var_f >= 0x20);
        require(var_g, "could not approve token");
    }
    
    /// @custom:selector    0x82a40bac
    /// @custom:signature   Unresolved_82a40bac(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_82a40bac(address arg0) public payable returns (uint256) {
        require(true);
        if (0 >= store_g) {
            uint256 var_a = 0x20 + var_a;
            if (0 < var_d) {
                (bool success, bytes memory ret0) = address(arg0).Unresolved_00000000(0); // staticcall
                if (ret0.length == 0) {
                    if (!var_k) {
                        return 0;
                    } else {
                        require(0x80 + var_k - 0x80 >= 0x20);
                        return store_g;
                    }
                } else {
                    return 0;
                }
            }
        }
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        if ((store_h & 0x01) - (store_h >> 0x01 < 0x20) && (store_h & 0x01) - (store_h >> 0x01 < 0x20)) {
            require(0x01 <= 0x1f, CustomError_b3512b0c());
            uint256 var_a = var_a + 0x20;
            return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, var_a + 0xe0 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, block.chainid, address(this), 0, var_a + 0xe0 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, var_k, var_k, var_k);
        }
    }
    
    /// @custom:selector    0x91d14854
    /// @custom:signature   Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool) {
        require(true);
        return storage_map_c[arg0][arg1].field_0;
    }
    
    /// @custom:selector    0xa3fe2848
    /// @custom:signature   Unresolved_a3fe2848(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a3fe2848(address arg0) public pure {
        if (!(var_a + 0xc0 < var_a | var_a + 0xc0 > 0xffffffffffffffff)) {
            require(true);
        }
    }
    
    /// @custom:selector    0xa7772c54
    /// @custom:signature   Unresolved_a7772c54(address arg0) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a7772c54(address arg0) public payable returns (bytes memory) {
        require(true);
        if (0 >= store_g) {
            uint256 var_a = 0x20 + var_a;
            if (0 < var_d) {
                (bool success, bytes memory ret0) = address(arg0).Unresolved_00000000(0); // staticcall
                if (ret0.length == 0) {
                    require(0x80 + var_k - 0x80 >= 0x20);
                    uint256 var_a = var_a + (0x20 + 0x20 * storage_map_i[store_g]);
                    return abi.encodePacked(0x20, var_d);
                }
            }
        }
    }
    
    /// @custom:selector    0xae8de258
    /// @custom:signature   Unresolved_ae8de258(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_ae8de258(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xb9b8bc50
    /// @custom:signature   Unresolved_b9b8bc50(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b9b8bc50(address arg0) public pure {
        if (!(var_a + 0x60 < var_a | var_a + 0x60 > 0xffffffffffffffff)) {
            require(true);
        }
    }
    
    /// @custom:selector    0xd1171c40
    /// @custom:signature   Unresolved_d1171c40(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d1171c40(address arg0) public view returns (bool) {
        require(true);
        return storage_map_j[arg0].field_0;
    }
    
    /// @custom:selector    0xd547741f
    /// @custom:signature   Unresolved_d547741f(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d547741f(uint256 arg0, address arg1) public payable {
        require(true);
        require(storage_map_c[storage_map_c[arg0].field_1][msg.sender].field_0, CustomError_e2517d3f());
        if (storage_map_c[arg0][arg1].field_0) {
            storage_map_c[arg0][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_c[arg0][arg1];
            emit Event_f6391f5c(arg0, arg1, msg.sender);
        }
    }
    
    /// @custom:selector    0xd828435d
    /// @custom:signature   Unresolved_d828435d(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d828435d(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xdef64da8
    /// @custom:signature   Unresolved_def64da8(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_def64da8(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xe74b981b
    /// @custom:signature   Unresolved_e74b981b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e74b981b(address arg0) public payable {
        require(true);
        require(storage_map_c[msg.sender][msg.sender].field_0, "Only owner can call this");
        require(address(tstore_a) == 0, "This function cannot be called from multicall");
        store_k = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_k;
    }
    
    /// @custom:selector    0xfa059aee
    /// @custom:signature   Unresolved_fa059aee(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_fa059aee(address arg0) public payable returns (uint256) {
        require(true);
        if (0 >= store_l) {
            uint256 var_a = 0x20 + var_a;
            if (0 < var_d) {
                (bool success, bytes memory ret0) = address(arg0).Unresolved_00000000(0); // staticcall
                if (ret0.length == 0) {
                    if (!var_k) {
                        return 0;
                    } else {
                        require(0x80 + var_k - 0x80 >= 0x20);
                        return store_l;
                    }
                } else {
                    return 0;
                }
            }
        }
    }
}