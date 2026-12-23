// heimdall 0.9.2 (decompile), runtime code of 0xf1492059db9a9dd226a8a41a90a671af4a87e609, read at block 26,680,000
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
    uint256 public constant unresolved_480411e1 = 120000;
    uint256 public constant SETTLE_GRACE = 21600;
    uint256 public constant ORACLE_STALE_AFTER = 86400;
    uint256 public constant ETH_USD = 544110644340816939372220746866710871299132720153;
    uint256 public constant CLOSE_DELAY = 3600;
    uint256 public constant AGENT = 476486781886693570008068853778542260848915750455;
    uint256 public constant TOKEN = 1248875146012964071876423320777688075155124985543;
    uint256 public constant unresolved_e1a8752a = 145000;
    uint256 public constant GAS_REFUND = 105000;
    uint256 public constant unresolved_75879cba = 20000;
    uint256 public constant MAX_PRIORITY_FEE = 1000000000;
    
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_e;
    bytes32 store_a;
    bytes32 store_b;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_f;
    
    error NotLocked();
    
    /// @custom:selector    0x705dfa63
    /// @custom:signature   Unresolved_705dfa63(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_705dfa63(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x5a960216
    /// @custom:signature   ethUsd() public payable returns (bool)
    function ethUsd() public payable returns (bool) {
        (bool success, bytes memory ret0) = address(0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419).latestRoundData(); // staticcall
        return abi.encodePacked(0, 0, 0);
        if (0x033c > 0) {
            if (!0 > 0) {
                require(0x033c > 0);
                require(0 > block.timestamp);
                require(!0 > 0x015180);
            }
        }
        uint256 var_f = var_f + (uint248(ret0.length + 0x1f));
        require(!((var_f + ret0.length) - var_f) < 0xa0);
        require(var_f.length == (uint80(var_f.length)));
        require(var_g == (uint80(var_g)));
        require(!0x01);
        require(var_h > 0);
        require(!(var_h) > 0);
        require(var_i > block.timestamp);
        return abi.encodePacked(var_h, var_i, (!(var_i) > block.timestamp));
        require(!(var_i) > (0x015180 + (var_i)));
        return abi.encodePacked(var_h, var_i, (!(0x015180 + (var_i)) < block.timestamp));
        require(!(var_h) > 0);
        return abi.encodePacked(var_h, var_i, (var_h > 0));
    }
    
    /// @custom:selector    0xd40f71ef
    /// @custom:signature   Unresolved_d40f71ef(address arg0, address arg1, uint256 arg2, uint256 arg3, uint64 arg4, uint64 arg5) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint64", "bytes8", "int64"]
    /// @param              arg5 ["uint64", "bytes8", "int64"]
    function Unresolved_d40f71ef(address arg0, address arg1, uint256 arg2, uint256 arg3, uint64 arg4, uint64 arg5) public view returns (uint256) {
        require(!0x20 < 0x20);
        require(arg0 == (address(arg0)));
        require(!0x20 < 0x20);
        require(arg1 == (address(arg1)));
        require(!0x20 < 0x20);
        require(arg4 == (uint64(arg4)));
        require(!0x20 < 0x20);
        require(arg5 == (uint64(arg5)));
        uint256 var_i = 0x0100 + var_i;
        require(!0xf1492059db9a9dd226a8a41a90a671af4a87e609 == address(this));
        require(!block.chainid == 0x01);
        var_i = 0xc0 + var_i;
        return keccak256(var_t);
        return keccak256(var_t);
        require(!0xf1492059db9a9dd226a8a41a90a671af4a87e609 == address(this));
        return keccak256(var_t);
        return keccak256(var_t);
    }
    
    /// @custom:selector    0x6665a075
    /// @custom:signature   Unresolved_6665a075(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_6665a075(uint256 arg0, uint256 arg1) public payable {
        require(!arg6 > 0xffffffffffffffff);
        require(!(arg6) > 0xffffffffffffffff);
        require(store_a - 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(!0x20 < 0x20);
        require(arg0 == (address(arg0)));
        require(!0x20 < 0x20);
    }
    
    /// @custom:selector    0x5e30b8a6
    /// @custom:signature   Unresolved_5e30b8a6(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_5e30b8a6(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xb8dc491b
    /// @custom:signature   Unresolved_b8dc491b(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b8dc491b(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x3d0c45c6
    /// @custom:signature   quoteFee(uint256 arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function quoteFee(uint256 arg0, uint256 arg1) public payable returns (uint256) {
        require((arg1 == ((arg1 * arg0) / arg0)) | !arg0);
        require(0 - (arg1 * arg0));
        (bool success, bytes memory ret0) = address(0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419).latestRoundData(); // staticcall
        return 0;
        require(!0x0752 > 0);
        require(!0x0752 > 0);
        require(0x0752 > 0);
        require(!0 > 0x015180);
        require(!0x015180 < block.timestamp);
        uint256 var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!((var_d + ret0.length) - var_d) < 0xa0);
        require(var_d.length == (uint80(var_d.length)));
        require(var_e == (uint80(var_e)));
        if (0x01) {
            if (!(var_f) > 0) {
                require(0x01);
                require(var_g > block.timestamp);
                return 0;
                require(!(var_g) > block.timestamp);
                require(var_f == (var_f * (arg1 * arg0) / (arg1 * arg0)) | (!arg1 * arg0));
                require(!(var_g) > (0x015180 + (var_g)));
                return 0;
                require(!(0x015180 + (var_g)) < block.timestamp);
            }
        }
        return 0;
    }
    
    /// @custom:selector    0x5f87d25a
    /// @custom:signature   Unresolved_5f87d25a(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_5f87d25a(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(arg2 == arg2);
        require(store_a - 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(arg0 == (arg1), CustomError_ff633a38());
        require(0x53766800df8d45d038b9707aa6931e3280419e37 == msg.sender);
        require(!block.basefee > (0x3b9aca00 + block.basefee));
        require(tx.gasprice < (0x3b9aca00 + block.basefee));
        require((0x3b9aca00 + block.basefee) == (((0x3b9aca00 + block.basefee) * 0x01d4c0) / 0x01d4c0) | !0x01d4c0);
        require(0 - ((0x3b9aca00 + block.basefee) * 0x01d4c0));
        require(0x53766800df8d45d038b9707aa6931e3280419e37 == msg.sender);
        require(!0 < (arg0));
        require(0 < (arg0));
        require(!arg2);
        require(!(((0 + (0x20 + (0x04 + arg0))) + 0x40) - ((0 + (0x20 + (0x04 + arg0))) + 0x20)) < 0x20);
        require(((0 + (0x20 + (arg0))) + 0x20) == (address((0 + (0x20 + (arg0))) + 0x20)));
        require(address(msg.sender) == (address((0 + (0x20 + (arg0))) + 0x20)));
        require(0x53766800df8d45d038b9707aa6931e3280419e37 == msg.sender);
        require(0 < (arg1));
        require(!((arg1 + 0x20) + ((arg1 + 0x20) + 0)) > 0xffffffffffffffff);
        require(!(((0 + (0x20 + (0x04 + arg0))) + 0x20) - (0 + (0x20 + (0x04 + arg0)))) < 0x20);
        require((0 + (0x20 + (arg0))) == (address(0 + (0x20 + (arg0)))));
        require(!(!(address(msg.sender)) == (address((0 + (0x20 + (arg0))) + 0x20))), CustomError_ea8e4eb5());
        store_a = 0x01;
        (bool success, bytes memory ret0) = address(0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419).latestRoundData(); // staticcall
        require(!0x07da > 0);
        require(!0x07da > 0);
        require(0x07da > 0);
        require(!0 > 0x015180);
        require(!0x015180 < block.timestamp);
        uint256 var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!((var_d + ret0.length) - var_d) < 0xa0);
        require(var_d.length == (uint80(var_d.length)));
        require(var_e == (uint80(var_e)));
        if (0x01) {
            if (!(var_f) > 0) {
                if (var_g > block.timestamp) {
                    require(0x01);
                    require(var_g > block.timestamp);
                    require(!(var_g) > block.timestamp);
                    require(var_f == (var_f * ((0x3b9aca00 + block.basefee) * 0x01d4c0) / ((0x3b9aca00 + block.basefee) * 0x01d4c0)) | (!(0x3b9aca00 + block.basefee) * 0x01d4c0));
                }
                require(!(var_g) > (0x015180 + (var_g)));
            }
        }
    }
    
    /// @custom:selector    0x19caf738
    /// @custom:signature   Unresolved_19caf738(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_19caf738(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   eip712Domain() public view returns (uint256)
    function eip712Domain() public view returns (uint256) {
        require(0x50616964537061636546616e457363726f77546f6b656e000000000000000017 == 0xff, CustomError_b3512b0c());
        require(bytes1(store_b), CustomError_b3512b0c());
        require(bytes1(store_b) - ((store_b >> 0x01) < 0x20), CustomError_b3512b0c());
        uint256 var_c = var_c + (0x20 + (((0x1f + (store_b >> 0x01)) / 0x20) * 0x20));
        require(bytes1(store_b), CustomError_b3512b0c());
        require(bytes1(store_b) - ((store_b >> 0x01) < 0x20), CustomError_b3512b0c());
        require(!(store_b >> 0x01), CustomError_b3512b0c());
        require(0x1f < (store_b >> 0x01), CustomError_b3512b0c());
        uint256 var_a = 0;
        require((0x20 + var_c) + (store_b >> 0x01) > (0x20 + (0x20 + var_c)), CustomError_b3512b0c());
        require(0x3100000000000000000000000000000000000000000000000000000000000001 == 0xff, CustomError_b3512b0c());
        require(!(0x01 > 0x1f), CustomError_b3512b0c());
        var_c = var_c + 0x20;
        return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, (0x20 + (uint248(0x1f + var_c.length) + (var_c + 0xe0))) - var_c, block.chainid, address(this), 0, (0x20 + (uint248(0x1f + var_c.length) + (0x20 + (uint248(0x1f + var_c.length) + (var_c + 0xe0))))) - var_c, var_c.length, var_c.length, var_c.length);
    }
    
    /// @custom:selector    0x9ed55403
    /// @custom:signature   Unresolved_9ed55403(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9ed55403(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x69328dec
    /// @custom:signature   Unresolved_69328dec(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_69328dec(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xa7136f33
    /// @custom:signature   Unresolved_a7136f33(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a7136f33(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x61fa0ea6
    /// @custom:signature   Unresolved_61fa0ea6(uint256 arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_61fa0ea6(uint256 arg0, address arg1, uint256 arg2) public payable {
        require(!arg6 > 0xffffffffffffffff);
        require(!(arg6) > 0xffffffffffffffff);
        require(store_a - 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(!0x20 < 0x20);
        require(arg1 == (address(arg1)));
        require(address(msg.sender) == (address(arg1)));
        require(0x53766800df8d45d038b9707aa6931e3280419e37 == msg.sender);
        require(!0x20 < 0x20);
        require(arg0 == (address(arg0)));
        require(!0x20 < 0x20);
        require(!(!(address(msg.sender)) == (address(arg1))), CustomError_ea8e4eb5());
    }
    
    /// @custom:selector    0x7a8f9a50
    /// @custom:signature   Unresolved_7a8f9a50(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7a8f9a50(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xf698da25
    /// @custom:signature   domainSeparator() public view returns (uint256)
    function domainSeparator() public view returns (uint256) {
        if (!0xf1492059db9a9dd226a8a41a90a671af4a87e609 == address(this)) {
            if (!block.chainid == 0x01) {
                uint256 var_g = 0xc0 + var_g;
                return keccak256(var_i);
                return 0x2f651a91845af6487e9a5c5d8c0b8833c0f46ed8aa698e3ac8b7e222c82e6371;
                if (!0xf1492059db9a9dd226a8a41a90a671af4a87e609 == address(this)) {
                    return 0x2f651a91845af6487e9a5c5d8c0b8833c0f46ed8aa698e3ac8b7e222c82e6371;
                    return keccak256(var_i);
                }
            }
        }
    }
    
    /// @custom:selector    0x28ce156b
    /// @custom:signature   Unresolved_28ce156b(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_28ce156b(uint256 arg0) public payable returns (uint256) {
        require(!block.basefee > (0x3b9aca00 + block.basefee));
        require((0x3b9aca00 + block.basefee) == (((0x3b9aca00 + block.basefee) * arg0) / arg0) | !arg0);
        require(0 - ((0x3b9aca00 + block.basefee) * arg0));
        (bool success, bytes memory ret0) = address(0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419).latestRoundData(); // staticcall
        return 0;
        require(!0x07da > 0);
        require(!0x07da > 0);
        require(0x07da > 0);
        require(!0 > 0x015180);
        require(!0x015180 < block.timestamp);
        uint256 var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!((var_d + ret0.length) - var_d) < 0xa0);
        require(var_d.length == (uint80(var_d.length)));
        require(var_e == (uint80(var_e)));
        if (0x01) {
            if (!(var_f) > 0) {
                require(0x01);
                require(var_g > block.timestamp);
                return 0;
                require(!(var_g) > block.timestamp);
                require(var_f == (var_f * ((0x3b9aca00 + block.basefee) * arg0) / ((0x3b9aca00 + block.basefee) * arg0)) | (!(0x3b9aca00 + block.basefee) * arg0));
                require(!(var_g) > (0x015180 + (var_g)));
                return 0;
                require(!(0x015180 + (var_g)) < block.timestamp);
            }
        }
        return 0;
    }
    
    /// @custom:selector    0x09cae2c8
    /// @custom:signature   Unresolved_09cae2c8(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_09cae2c8(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x0efe6a8b
    /// @custom:signature   Unresolved_0efe6a8b(address arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_0efe6a8b(address arg0, address arg1, uint256 arg2) public payable {
        require(arg0 == (address(arg0)));
        require(store_a - 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(!(address(arg0)), CustomError_2c5211c6());
        require(!(address(arg0) == (address(msg.sender))), CustomError_2c5211c6());
        require(!(arg1 > (arg2 + arg1)), CustomError_2c5211c6());
        require(!(arg2 + arg1), CustomError_2c5211c6());
        require(!((arg2 + arg1) > 0xffffffffffffffffffffffffffffffff), CustomError_2c5211c6());
        var_a = 0x70a0823100000000000000000000000000000000000000000000000000000000;
        address var_d = address(this);
        (bool success, bytes memory ret0) = address(0xdac17f958d2ee523a2206206994597c13d831ec7).Unresolved_70a08231(var_d); // staticcall
        uint256 var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!(((var_e + ret0.length) - var_e) < 0x20), CustomError_cd786059());
        require(!(address(this).balance < 0), CustomError_cd786059());
        address var_m = address(this);
        (bool success, bytes memory ret0) = address(0xdac17f958d2ee523a2206206994597c13d831ec7).Unresolved_cd786059(var_m); // call
        require(ret0.length == 0);
        require(!var_o);
        require(var_o, CustomError_5274afe7());
        require(var_o, CustomError_5274afe7());
        require(!(!0 == var_o), CustomError_5274afe7());
        require(!(((0x80 + var_o) - 0x80) < 0x20), CustomError_5274afe7());
        require(var_a == var_a, CustomError_5274afe7());
        require(var_a, CustomError_5274afe7());
        var_m = address(this);
        (bool success, bytes memory ret0) = address(0xdac17f958d2ee523a2206206994597c13d831ec7).Unresolved_70a08231(var_m); // staticcall
        var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!(((var_e + ret0.length) - var_e) < 0x20), CustomError_b0a6ea29());
        require(!((var_e.length - var_e.length) > var_e.length), CustomError_b0a6ea29());
        require((var_e.length - var_e.length) == (arg2 + arg1), CustomError_b0a6ea29());
        var_b = address(arg0);
        require(!(address(arg1) + (address(storage_map_d[var_b]))) > 0xffffffffffffffffffffffffffffffff);
        require(address(0xdac17f958d2ee523a2206206994597c13d831ec7).code.length, CustomError_9996b315());
        var_e = var_e + (uint248(ret0.length + 0x3f));
        require(!var_e.length, CustomError_1425ea42());
        require(var_e.length, CustomError_9996b315());
        require(address(0xdac17f958d2ee523a2206206994597c13d831ec7).code.length, CustomError_9996b315());
        require(0 == var_e.length);
        require(0 == var_e.length);
        address var_s = address(this);
        (bool success, bytes memory ret0) = address(0xdac17f958d2ee523a2206206994597c13d831ec7).Unresolved_70a08231(var_s); // staticcall
        require(!(!arg2 + arg1), CustomError_2c5211c6());
    }
    
    /// @custom:selector    0x01335792
    /// @custom:signature   Unresolved_01335792(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_01335792(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x47e96e1a
    /// @custom:signature   Unresolved_47e96e1a(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_47e96e1a(uint256 arg0, uint256 arg1) public payable {
        require(!arg6 > 0xffffffffffffffff);
        require(!(arg6) > 0xffffffffffffffff);
        require(store_a - 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(!0x20 < 0x20);
        require(arg0 == (address(arg0)));
        require(address(msg.sender) == (address(arg0)), CustomError_ea8e4eb5());
        require(!0x20 < 0x20);
        require(arg0 == (address(arg0)));
        require(!0x20 < 0x20);
    }
    
    /// @custom:selector    0x1d6508b1
    /// @custom:signature   requestClose(address arg0) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function requestClose(address arg0) public view {
        require(arg0 == (address(arg0)));
        require(!(address(arg0)), CustomError_1834e265());
        require(!(address(arg0) == (address(msg.sender))), CustomError_1834e265());
        var_a = address(arg0);
        require(0 - (uint64(storage_map_e[var_a] / 0x010000000000000000000000000000000000000000)), CustomError_1834e265());
        require(!((0x5460 + (uint64(storage_map_e[var_a] / 0x010000000000000000000000000000000000000000))) > 0xffffffffffffffff), CustomError_1834e265());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(uint64(storage_map_f[var_a] / 0x010000000000000000)), CustomError_1834e265());
        require(uint64(storage_map_f[var_a] / 0x010000000000000000) < (uint64(0x5460 + (storage_map_e[var_a] / 0x010000000000000000000000000000000000000000))), CustomError_1834e265());
        require(!(uint64(0x5460 + (storage_map_e[var_a] / 0x010000000000000000000000000000000000000000))), CustomError_1834e265());
        require(!(!uint64(0x5460 + (storage_map_e[var_a] / 0x010000000000000000000000000000000000000000))), CustomError_1834e265());
        require(!(uint64(storage_map_f[var_a] / 0x010000000000000000)), CustomError_b0d31132());
        require(!(block.timestamp > (uint64(0x5460 + (storage_map_e[var_a] / 0x010000000000000000000000000000000000000000)))), CustomError_1834e265());
        if (!uint64(storage_map_g[var_a] / 0x010000000000000000)) {
        }
        if (uint64(storage_map_f[var_a] / 0x010000000000000000)) {
        }
    }
}