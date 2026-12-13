// heimdall 0.9.2 (decompile), runtime code of 0xe3b72ff4f16a20c881e6365524168f8fc137dea9, read at block 26,590,000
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
    uint256 public constant unresolved_18c99529 = 1;
    uint256 public constant vrf = 1143661650141973365734515954975192613923430537087;
    uint256 public constant unresolved_782a2ca3 = 4;
    uint256 public constant unresolved_69eb0477 = 2;
    uint256 public constant setup = 119670771168245253319333387033877753060164856714;
    uint256 public constant ROLE_CHECKER = 3;
    
    address public unresolved_daddb179;
    address public tickets;
    address public unresolved_47dd63f5;
    bool public unresolved_c4edcca3;
    
    event Wired(address, address, address, address);
    event SetupEnded();
    
    /// @custom:selector    0x10a38918
    /// @custom:signature   Unresolved_10a38918(uint64 arg0) public payable
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function Unresolved_10a38918(uint64 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint64(arg0)));
        require(((var_a + 0x0140) > 0xffffffffffffffff) | ((var_a + 0x0140) < var_a));
        uint256 var_a = var_a + 0x0140;
        require(((var_a + 0x0160) > 0xffffffffffffffff) | ((var_a + 0x0160) < var_a));
        var_a = var_a + 0x0160;
        require(((var_a + 0xe0) > 0xffffffffffffffff) | ((var_a + 0xe0) < var_a));
        var_a = var_a + 0xe0;
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        var_a = var_a + 0xc0;
        var_d = uint64(arg0);
        require(((var_a + 0xe0) > 0xffffffffffffffff) | ((var_a + 0xe0) < var_a));
        var_a = var_a + 0xe0;
        (bool success, bytes memory ret0) = address(unresolved_daddb179).plan(); // staticcall
        uint256 var_at = uint64(arg0);
        (bool success, bytes memory ret0) = address(0).Unresolved_8ad045f4(var_at); // staticcall
        require(((var_a + 0xe0) > 0xffffffffffffffff) | ((var_a + 0xe0) < var_a));
        var_a = var_a + 0xe0;
        require(0 > 0);
        (bool success, bytes memory ret0) = address(unresolved_daddb179).plan(); // staticcall
        uint64 var_bb = uint64(arg0);
        (bool success, bytes memory ret0) = address(0).Unresolved_67998b24(var_bb); // staticcall
        (bool success, bytes memory ret0) = address(0).Unresolved_8b9badbe(var_bb); // staticcall
        require(!0);
        require(0);
        require(var_bq > (var_bq + (var_bd)));
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        (bool success, bytes memory ret0) = address(unresolved_daddb179).runs(); // staticcall
        require(!ret0.length);
        (bool success, bytes memory ret0) = address(unresolved_47dd63f5).token(); // staticcall
        uint64 var_be = uint64(arg0);
        (bool success, bytes memory ret0) = address(0).Unresolved_91a414bc(var_be); // staticcall
        (bool success, bytes memory ret0) = address(unresolved_47dd63f5).CHECK_BPS(); // staticcall
        require(!(0 == 0) | !0);
        require(0 > 0);
        require(!0);
        (bool success, bytes memory ret0) = address(unresolved_47dd63f5).Unresolved_ced6a088(var_be); // staticcall
        require(uint64(arg0) < 0);
        require(0 > 0);
        (bool success, bytes memory ret0) = address(unresolved_47dd63f5).Unresolved_21783acf(var_be); // staticcall
        require(!(0 == 0) | !0);
        require(0x20 > ret0.length);
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a));
        var_a = var_a + 0x20;
        require(((var_a + 0x20) - var_a) < 0x20);
        require(0 | (0x07d0 == 0));
        require(0x20 > ret0.length);
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a));
        var_a = var_a + 0x20;
        require(((var_a + 0x20) - var_a) < 0x20);
        if (uint64(arg0) < var_a.length) {
        }
        var_be = uint64(arg0);
        (bool success, bytes memory ret0) = address(tickets).Unresolved_6ada21c1(var_be); // staticcall
        if (0xe0 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
        require(((0x60 + var_bt) - 0x60) < 0x20);
        require(var_d - (address(var_d)));
        var_be = uint64(arg0);
        (bool success, bytes memory ret0) = address(var_d).Unresolved_645606fd(var_be); // staticcall
        require(!0);
        (bool success, bytes memory ret0) = address(unresolved_47dd63f5).token(); // staticcall
        var_be = 0;
        (bool success, bytes memory ret0) = address(0).Unresolved_91a414bc(var_be); // staticcall
        (bool success, bytes memory ret0) = address(unresolved_47dd63f5).CHECK_BPS(); // staticcall
        if (0x40 > ret0.length) {
        }
        if (!var_bt == 0x20) {
        }
        if (ret0.length > 0xffffffffffffffff) {
            if (0x20 > ret0.length) {
            }
            if (0xc0 > ret0.length) {
            }
            if (0x20 > ret0.length) {
            }
            if (0x0120 > ret0.length) {
            }
            require(ret0.length > 0xffffffffffffffff);
        }
    }
    
    /// @custom:selector    0x1fa5efc5
    /// @custom:signature   Unresolved_1fa5efc5(uint64 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14, uint256 arg15, uint256 arg16, uint256 arg17, uint256 arg18, uint256 arg19, uint256 arg20, uint256 arg21, uint256 arg22, uint256 arg23, uint256 arg24, uint256 arg25, uint256 arg26, uint256 arg27, uint256 arg28, uint256 arg29, uint256 arg30, uint256 arg31, bool arg32, uint256 arg33) public payable returns (bool)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["uint256", "bytes32", "int256"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    /// @param              arg15 ["uint256", "bytes32", "int256"]
    /// @param              arg16 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    /// @param              arg18 ["uint256", "bytes32", "int256"]
    /// @param              arg19 ["uint256", "bytes32", "int256"]
    /// @param              arg20 ["uint256", "bytes32", "int256"]
    /// @param              arg21 ["uint256", "bytes32", "int256"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    /// @param              arg23 ["uint256", "bytes32", "int256"]
    /// @param              arg24 ["uint256", "bytes32", "int256"]
    /// @param              arg25 ["uint256", "bytes32", "int256"]
    /// @param              arg26 ["uint256", "bytes32", "int256"]
    /// @param              arg27 ["uint256", "bytes32", "int256"]
    /// @param              arg28 ["uint256", "bytes32", "int256"]
    /// @param              arg29 ["uint256", "bytes32", "int256"]
    /// @param              arg30 ["uint256", "bytes32", "int256"]
    /// @param              arg31 ["uint256", "bytes32", "int256"]
    /// @param              arg32 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg33 ["uint256", "bytes32", "int256"]
    function Unresolved_1fa5efc5(uint64 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14, uint256 arg15, uint256 arg16, uint256 arg17, uint256 arg18, uint256 arg19, uint256 arg20, uint256 arg21, uint256 arg22, uint256 arg23, uint256 arg24, uint256 arg25, uint256 arg26, uint256 arg27, uint256 arg28, uint256 arg29, uint256 arg30, uint256 arg31, bool arg32, uint256 arg33) public payable returns (bool) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x03e0);
        require(((var_a + 0x0140) > 0xffffffffffffffff) | ((var_a + 0x0140) < var_a));
        uint256 var_a = var_a + 0x0140;
        require(arg0 - (uint64(arg0)));
        require((msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc) < 0x0160);
        require(((var_a + 0x0160) > 0xffffffffffffffff) | ((var_a + 0x0160) < var_a));
        var_a = var_a + 0x0160;
        require(arg13 - arg13);
        require(arg16 - arg16);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffddc) < 0xe0);
        require(((var_a + 0xe0) > 0xffffffffffffffff) | ((var_a + 0xe0) < var_a));
        var_a = var_a + 0xe0;
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffcdc + msg.data.length) < 0xc0);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        var_a = var_a + 0xc0;
        require(arg32 - (bytes1(arg32)));
        require(!var_al);
        (bool success, bytes memory ret0) = address(unresolved_daddb179).plan(); // staticcall
        uint256 var_an = uint64(var_a.length);
        (bool success, bytes memory ret0) = address(0).Unresolved_307dc565(var_an); // staticcall
        require(bytes1(arg32) == 0x01, "Deal: shuffle cycle");
        require(!arg33, "Deal: shuffle cycle");
        require(arg33, "Deal: shuffle cycle");
        return abi.encodePacked(0, 0);
        require(!(0 < (var_be)), "Deal: shuffle cycle");
        require(!(0 < (var_be)), "Deal: shuffle cycle");
        require(var_be == 0x01, "Deal: shuffle cycle");
        require(0 < (var_bh), "Deal: shuffle cycle");
        require(!(var_bi), "Deal: shuffle cycle");
        var_b = var_b;
        require((0 - (var_bh)) > 0, "Deal: shuffle cycle");
        require(!(var_bi), "Deal: shuffle cycle");
        return abi.encodePacked(0, 0);
        require(0x01 < (var_be), "Deal: shuffle cycle");
        require(0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, "Deal: shuffle cycle");
        require(0x02 < (var_be), "Deal: shuffle cycle");
        require(0x01 > 0x02, "Deal: shuffle cycle");
        require(0 < 0x0400, "Deal: shuffle cycle");
        if (0x01 > 0x02) {
            require(0x01 > 0x02, "Deal: out of range");
            require(0 < 0x04, "Deal: out of range");
        }
        return abi.encodePacked(0, 0);
        require(bytes1(arg32) == 0x04);
        require(!0 == 0x03);
        require(!0 == 0x03);
        require(0 == 0x04);
        require(((var_a + (uint248((((var_a + 0x80) + 0x40) - var_a) + 0x1f))) > 0xffffffffffffffff) | ((var_a + (uint248((((var_a + 0x80) + 0x40) - var_a) + 0x1f))) < var_a));
        var_a = var_a + (uint248((((var_a + 0x80) + 0x40) - var_a) + 0x1f));
        require(!0x01);
        return abi.encodePacked(0, 0);
        require(!arg33 > 0x02);
        require(arg33 > 0x02);
        return abi.encodePacked(0, 0);
        require(!arg33 < (var_bq));
        return abi.encodePacked(0, 0);
        return abi.encodePacked(0, 0);
        require(!(bytes1(arg32)) == 0x03);
        require(bytes1(arg32) == 0x03);
        require(0);
        require(0x05 - (bytes1(arg32)));
        require(arg33 < 0x08);
        require(!arg33 < 0x08);
        return abi.encodePacked(0, 0);
        require(bytes1(arg32) == 0x03);
        require(var_bi);
        require(!0 < (var_be));
        var_b = var_b;
        var_bg = var_b;
        require(0 == (var_br));
        require(var_bs > (var_bs + (var_bt)));
        require(!var_br);
        require(((var_a + 0x80) > 0xffffffffffffffff) | ((var_a + 0x80) < var_a));
        return abi.encodePacked(0, 0);
        (bool success, bytes memory ret0) = address(unresolved_daddb179).plan(); // staticcall
        var_an = uint64(var_a.length);
        var_ao = var_ap;
        var_aq = var_ar;
        var_as = var_at;
        var_au = var_av;
        var_aw = var_ax;
        var_ay = var_az;
        var_ba = var_bb;
        (bool success, bytes memory ret0) = address(0).Unresolved_0d0017d9(var_an, var_ao, var_aq, var_as, var_au, var_aw, var_ay, var_ba); // staticcall
        require(0);
        require(0 > 0x3c);
        var_an = 0x3c;
        (bool success, bytes memory ret0) = address(unresolved_daddb179).roundAt(var_an); // staticcall
        var_an = 0;
        (bool success, bytes memory ret0) = address(unresolved_daddb179).beacon(var_an); // staticcall
        if (uint64(var_bg)) {
            if (0x3c > 0x0294) {
                if (uint64(var_bg) > 0x0294) {
                    if (!0) {
                        if (!var_bi) {
                            if (!var_br) {
                                require(uint64(var_bg));
                                require(0x3c > 0x0294);
                                return abi.encodePacked(0, 0);
                                return abi.encodePacked(0, 0);
                                require(uint64(var_bg) > 0x0294);
                                return abi.encodePacked(0, 0);
                                require(!0);
                                require(!var_bi);
                                require(!var_br);
                                return abi.encodePacked(0, 0);
                                require(var_bs > (var_bs + (var_bt)));
                            }
                            require(((var_a + 0x80) > 0xffffffffffffffff) | ((var_a + 0x80) < var_a));
                        }
                        require(!0x01);
                    }
                    require(!var_bi);
                }
                require(!var_br);
            }
            require(var_bs > (var_bs + (var_bt)));
        }
        require(0);
        require(!0);
        return abi.encodePacked(0, 0);
        require(0x06 == (bytes1(arg32)));
        require(arg33);
        require(!0);
        var_an = 0;
        (bool success, bytes memory ret0) = address(unresolved_daddb179).roundAt(var_an); // staticcall
        var_an = 0;
        (bool success, bytes memory ret0) = address(unresolved_daddb179).beacon(var_an); // staticcall
        require(!(uint64(var_bg)), "Dealing: draw round not posted");
        if (0x40 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
        return abi.encodePacked(0, 0);
        (bool success, bytes memory ret0) = address(unresolved_daddb179).plan(); // staticcall
        var_an = uint64(var_a.length);
        var_ao = var_ap;
        var_aq = var_ar;
        var_as = var_at;
        var_au = var_av;
        var_aw = var_ax;
        var_ay = var_az;
        var_ba = var_bb;
        (bool success, bytes memory ret0) = address(0).Unresolved_7401d614(var_an, var_ao, var_aq, var_as, var_au, var_aw, var_ay, var_ba); // staticcall
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
        return abi.encodePacked(0, 0);
        if (0x40 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x23fc7923
    /// @custom:signature   wire(address arg0, address arg1, address arg2, address arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    function wire(address arg0, address arg1, address arg2, address arg3) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg2 - (address(arg2)));
        require(arg3 - (address(arg3)));
        require(!(0x14f63914aac39eefc8184ecc62a2431cdc676b8a == msg.sender), "Dealing: already wired");
        require(!(bytes1(unresolved_c4edcca3 >> 0xa0)), "Dealing: already wired");
        require(!(!bytes1(unresolved_c4edcca3 >> 0xa0)), "Dealing: already wired");
        var_b = 0x20;
        require(address(arg0));
        require(address(arg1));
        require(address(arg2));
        require(!address(arg3));
        unresolved_daddb179 = (address(arg0)) | (uint96(unresolved_daddb179));
        tickets = (address(arg1)) | (uint96(tickets));
        unresolved_47dd63f5 = (address(arg2)) | (uint96(unresolved_47dd63f5));
        unresolved_c4edcca3 = (address(arg3)) | (uint96(unresolved_c4edcca3));
        (bool success, bytes memory ret0) = address(arg0).Unresolved_1afa06c2(var_b); // staticcall
        unresolved_c4edcca3 = (bytes1(address(0).code.length << 0xa8)) | (address(arg3) | (uint88(unresolved_c4edcca3)));
        emit Wired(address(arg0), address(arg1), address(arg2), address(arg3));
        require(0x20 > ret0.length);
        require(((var_h + 0x20) > 0xffffffffffffffff) | ((var_h + 0x20) < var_h));
        uint256 var_h = var_h + 0x20;
        require(((var_h + 0x20) - var_h) < 0x20);
        require(var_h.length - (address(var_h.length)));
        unresolved_c4edcca3 = (bytes1(address(var_h.length).code.length << 0xa8)) | (address(arg3) | (uint88(unresolved_c4edcca3)));
        emit Wired(address(arg0), address(arg1), address(arg2), address(arg3));
    }
    
    /// @custom:selector    0x2a095279
    /// @custom:signature   Unresolved_2a095279(uint64 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function Unresolved_2a095279(uint64 arg0) public pure returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (uint64(arg0)));
        return 0;
    }
    
    /// @custom:selector    0x8b9badbe
    /// @custom:signature   Unresolved_8b9badbe() public payable returns (uint256)
    function Unresolved_8b9badbe() public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        (bool success, bytes memory ret0) = address(unresolved_daddb179).plan(); // staticcall
        (bool success, bytes memory ret0) = address(0).Unresolved_8b9badbe(var_b); // staticcall
        return 0;
        require(0x20 > ret0.length);
        require(((var_c + 0x20) > 0xffffffffffffffff) | ((var_c + 0x20) < var_c));
        uint256 var_c = var_c + 0x20;
        require(((var_c + 0x20) - var_c) < 0x20);
        require(var_c.length - (address(var_c.length)));
        return address(var_c.length);
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x916b2e6a
    /// @custom:signature   Unresolved_916b2e6a(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_916b2e6a(uint256 arg0, uint256 arg1) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120);
        require(((var_a + 0x0120) > 0xffffffffffffffff) | ((var_a + 0x0120) < var_a));
    }
    
    /// @custom:selector    0xd06e4587
    /// @custom:signature   Unresolved_d06e4587(uint64 arg0, uint256 arg1) public payable returns (bytes memory)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_d06e4587(uint64 arg0, uint256 arg1) public payable returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (uint64(arg0)));
        (bool success, bytes memory ret0) = address(unresolved_daddb179).plan(); // staticcall
        (bool success, bytes memory ret0) = address(0).Unresolved_8b9badbe(var_b); // staticcall
        require(!0);
        require(((var_c + 0xe0) > 0xffffffffffffffff) | ((var_c + 0xe0) < var_c));
        uint256 var_c = var_c + 0xe0;
        (bool success, bytes memory ret0) = address(unresolved_daddb179).plan(); // staticcall
        uint64 var_m = uint64(arg0);
        (bool success, bytes memory ret0) = address(0).Unresolved_8ad045f4(var_m); // staticcall
        require(((var_c + 0xe0) > 0xffffffffffffffff) | ((var_c + 0xe0) < var_c));
        var_c = var_c + 0xe0;
        require(0 > 0);
        require(!arg1 < 0);
        require(arg1 < 0);
        return abi.encodePacked(0, 0);
        (bool success, bytes memory ret0) = address(0).program(); // staticcall
        return abi.encodePacked(0, 0);
        require(0x40 > ret0.length);
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c));
        var_c = var_c + 0x40;
        require(((var_c + 0x40) - var_c) < 0x40);
        return abi.encodePacked(var_c.length, var_y);
        require(0 > (0 + var_c.length));
        require(!(0 + var_c.length) > arg1);
        return abi.encodePacked(0, 0);
        require(0x0120 > ret0.length);
        require(((var_c + 0x0120) > 0xffffffffffffffff) | ((var_c + 0x0120) < var_c));
        var_c = var_c + 0x0120;
        require(((var_c + 0x0120) - var_c) < 0x0120);
        require(0x20 > ret0.length);
        require(((var_c + 0x20) > 0xffffffffffffffff) | ((var_c + 0x20) < var_c));
        var_c = var_c + 0x20;
        require(((var_c + 0x20) - var_c) < 0x20);
        require(var_c.length - (address(var_c.length)));
        return abi.encodePacked(0, 0);
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x8ad045f4
    /// @custom:signature   gridOf(uint256 arg0) public payable returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function gridOf(uint256 arg0) public payable returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(((var_a + 0xe0) > 0xffffffffffffffff) | ((var_a + 0xe0) < var_a));
        uint256 var_a = var_a + 0xe0;
        (bool success, bytes memory ret0) = address(unresolved_daddb179).plan(); // staticcall
        uint256 var_l = arg0;
        (bool success, bytes memory ret0) = address(0).Unresolved_8ad045f4(var_l); // staticcall
        require(((var_a + 0xe0) > 0xffffffffffffffff) | ((var_a + 0xe0) < var_a));
        var_a = var_a + 0xe0;
        require(0 > 0);
        return abi.encodePacked(var_a.length, var_ag, var_ah, var_ai, var_aj, var_ak, var_al, 0);
        require(0x0120 > ret0.length);
        require(((var_a + 0x0120) > 0xffffffffffffffff) | ((var_a + 0x0120) < var_a));
        var_a = var_a + 0x0120;
        require(((var_a + 0x0120) - var_a) < 0x0120);
        require(0x20 > ret0.length);
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a));
        var_a = var_a + 0x20;
        require(((var_a + 0x20) - var_a) < 0x20);
        require(var_a.length - (address(var_a.length)));
    }
    
    /// @custom:selector    0xc0aa0e8a
    /// @custom:signature   terms(uint256 arg0) public payable returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function terms(uint256 arg0) public payable returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(((var_a + 0xe0) > 0xffffffffffffffff) | ((var_a + 0xe0) < var_a));
        uint256 var_a = var_a + 0xe0;
        uint256 var_d = 0;
        require(((var_a + 0xe0) > 0xffffffffffffffff) | ((var_a + 0xe0) < var_a));
        var_a = var_a + 0xe0;
        (bool success, bytes memory ret0) = address(unresolved_daddb179).plan(); // staticcall
        uint256 var_s = arg0;
        (bool success, bytes memory ret0) = address(0).Unresolved_8ad045f4(var_s); // staticcall
        require(((var_a + 0xe0) > 0xffffffffffffffff) | ((var_a + 0xe0) < var_a));
        var_a = var_a + 0xe0;
        require(0 > 0);
        (bool success, bytes memory ret0) = address(unresolved_daddb179).plan(); // staticcall
        uint256 var_aa = arg0;
        uint256 var_ae = var_af;
        (bool success, bytes memory ret0) = address(0).Unresolved_67998b24(var_aa); // staticcall
        (bool success, bytes memory ret0) = address(unresolved_daddb179).plan(); // staticcall
        (bool success, bytes memory ret0) = address(0).Unresolved_8b9badbe(var_aa); // staticcall
        require(!0);
        require(0);
        require(0 > (0 + var_a.length));
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        (bool success, bytes memory ret0) = address(unresolved_daddb179).runs(); // staticcall
        require(!ret0.length);
        (bool success, bytes memory ret0) = address(unresolved_47dd63f5).token(); // staticcall
        var_ac = arg0;
        (bool success, bytes memory ret0) = address(0).Unresolved_91a414bc(var_ac); // staticcall
        (bool success, bytes memory ret0) = address(unresolved_47dd63f5).CHECK_BPS(); // staticcall
        require(!(0 == 0) | !0);
        require(0 > 0);
        require(!0);
        (bool success, bytes memory ret0) = address(unresolved_47dd63f5).Unresolved_ced6a088(var_ac); // staticcall
        require(arg0 < 0);
        require(0 > 0);
        (bool success, bytes memory ret0) = address(unresolved_47dd63f5).Unresolved_21783acf(var_ac); // staticcall
        require(!(0 == 0) | !0);
        require(0x20 > ret0.length);
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a));
        var_a = var_a + 0x20;
        require(((var_a + 0x20) - var_a) < 0x20);
        require(0 | (0x07d0 == 0));
        require(0x20 > ret0.length);
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a));
        var_a = var_a + 0x20;
        require(((var_a + 0x20) - var_a) < 0x20);
        return abi.encodePacked(0, 0, 0, 0);
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
        require(((0x60 + var_at) - 0x60) < 0x20);
        require(var_d - (address(var_d)));
        var_ac = arg0;
        (bool success, bytes memory ret0) = address(var_d).Unresolved_645606fd(var_ac, var_ae); // staticcall
        require(!0);
        (bool success, bytes memory ret0) = address(unresolved_47dd63f5).token(); // staticcall
        var_ac = 0;
        (bool success, bytes memory ret0) = address(0).Unresolved_91a414bc(var_ac, var_ae); // staticcall
        (bool success, bytes memory ret0) = address(unresolved_47dd63f5).CHECK_BPS(); // staticcall
        if (0x40 > ret0.length) {
        }
        if (!var_at == 0x20) {
        }
        if (ret0.length > 0xffffffffffffffff) {
            if (0x20 > ret0.length) {
            }
            if (0x20 > ret0.length) {
            }
            if (0xc0 > ret0.length) {
            }
            if (0x20 > ret0.length) {
            }
            if (0x0120 > ret0.length) {
            }
            require(ret0.length > 0xffffffffffffffff);
        }
    }
    
    /// @custom:selector    0x4e76561e
    /// @custom:signature   Unresolved_4e76561e(uint64 arg0, uint256 arg1) public payable returns (bytes memory)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4e76561e(uint64 arg0, uint256 arg1) public payable returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (uint64(arg0)));
        uint64 var_b = uint64(arg0);
        (bool success, bytes memory ret0) = address(this).Unresolved_d06e4587(var_b); // staticcall
        return abi.encodePacked(0, 0);
        return abi.encodePacked(0, 0);
        require(0x40 > ret0.length);
        require(((var_e + 0x40) > 0xffffffffffffffff) | ((var_e + 0x40) < var_e));
        uint256 var_e = var_e + 0x40;
        require(((var_e + 0x40) - var_e) < 0x40);
        return abi.encodePacked(0, 0);
        return abi.encodePacked(var_e.length, var_k);
    }
    
    /// @custom:selector    0x9dce077f
    /// @custom:signature   Unresolved_9dce077f(uint64 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14, uint256 arg15, uint256 arg16, uint256 arg17, uint256 arg18, uint256 arg19, uint256 arg20, uint256 arg21, uint256 arg22, uint256 arg23, uint256 arg24, uint256 arg25, uint256 arg26, uint256 arg27, uint256 arg28, uint256 arg29, uint256 arg30, uint256 arg31, uint256 arg32) public payable returns (bool)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["uint256", "bytes32", "int256"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    /// @param              arg15 ["uint256", "bytes32", "int256"]
    /// @param              arg16 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    /// @param              arg18 ["uint256", "bytes32", "int256"]
    /// @param              arg19 ["uint256", "bytes32", "int256"]
    /// @param              arg20 ["uint256", "bytes32", "int256"]
    /// @param              arg21 ["uint256", "bytes32", "int256"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    /// @param              arg23 ["uint256", "bytes32", "int256"]
    /// @param              arg24 ["uint256", "bytes32", "int256"]
    /// @param              arg25 ["uint256", "bytes32", "int256"]
    /// @param              arg26 ["uint256", "bytes32", "int256"]
    /// @param              arg27 ["uint256", "bytes32", "int256"]
    /// @param              arg28 ["uint256", "bytes32", "int256"]
    /// @param              arg29 ["uint256", "bytes32", "int256"]
    /// @param              arg30 ["uint256", "bytes32", "int256"]
    /// @param              arg31 ["uint256", "bytes32", "int256"]
    /// @param              arg32 ["uint256", "bytes32", "int256"]
    function Unresolved_9dce077f(uint64 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14, uint256 arg15, uint256 arg16, uint256 arg17, uint256 arg18, uint256 arg19, uint256 arg20, uint256 arg21, uint256 arg22, uint256 arg23, uint256 arg24, uint256 arg25, uint256 arg26, uint256 arg27, uint256 arg28, uint256 arg29, uint256 arg30, uint256 arg31, uint256 arg32) public payable returns (bool) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x03e0);
        require(((var_a + 0x0140) > 0xffffffffffffffff) | ((var_a + 0x0140) < var_a));
        uint256 var_a = var_a + 0x0140;
        require(arg0 - (uint64(arg0)));
        require((msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc) < 0x0160);
        require(((var_a + 0x0160) > 0xffffffffffffffff) | ((var_a + 0x0160) < var_a));
        var_a = var_a + 0x0160;
        require(arg13 - arg13);
        require(arg16 - arg16);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffddc) < 0xe0);
        require(((var_a + 0xe0) > 0xffffffffffffffff) | ((var_a + 0xe0) < var_a));
        var_a = var_a + 0xe0;
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffcdc + msg.data.length) < 0xc0);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + 0xc0;
        require(arg32);
        require(!0);
        uint256 var_am = 0;
        (bool success, bytes memory ret0) = address(unresolved_daddb179).Unresolved_0e5a4ff3(var_am); // staticcall
        var_am = 0;
        (bool success, bytes memory ret0) = address(unresolved_daddb179).Unresolved_989a3317(var_am); // staticcall
        require(!(uint64(var_an)), "Dealing: draw round not posted");
        require(((var_a + 0x80) > 0xffffffffffffffff) | ((var_a + 0x80) < var_a), "Dealing: draw round not posted");
        var_a = var_a + 0x80;
        require(var_ar - (var_as) > (var_ar), "Dealing: draw round not posted");
        require(!(var_at), "Dealing: draw round not posted");
        require(var_ar - (var_as) > (var_ar - (var_as) + (var_au)), "Dealing: draw round not posted");
        if (0x40 > ret0.length) {
        }
        require(0x20 > ret0.length);
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a));
        var_a = var_a + 0x20;
        require(((var_a + 0x20) - var_a) < 0x20);
        require(var_a.length - (uint64(var_a.length)));
        var_av = uint64(var_a.length);
        (bool success, bytes memory ret0) = address(unresolved_daddb179).beacon(var_av); // staticcall
        if (0x40 > ret0.length) {
        }
        return abi.encodePacked(0, 0);
        (bool success, bytes memory ret0) = address(unresolved_daddb179).plan(); // staticcall
        var_am = uint64(var_a.length);
        var_av = var_au;
        var_aw = var_ax;
        uint256 var_ay = var_az;
        (bool success, bytes memory ret0) = address(0).Unresolved_7401d614(var_am, var_av, var_aw, var_ay); // staticcall
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0xb8ce8ada
    /// @custom:signature   Unresolved_b8ce8ada(uint256 arg0, uint256 arg1, uint32 arg2, bool arg3, address arg4) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint32", "bytes4", "int32"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b8ce8ada(uint256 arg0, uint256 arg1, uint32 arg2, bool arg3, address arg4) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        uint256 var_a = var_a + 0xc0;
        require(((var_a + 0x0120) > 0xffffffffffffffff) | ((var_a + 0x0120) < var_a));
        var_a = var_a + 0x0120;
        require(((0x04 + arg0) + 0x20) + (arg0) - ((0x04 + arg0) + 0x20) < 0x20);
        require((arg0 + 0x20) > 0xffffffffffffffff);
        require(((0x04 + arg0) + 0x20) + (arg0) - (((0x04 + arg0) + 0x20) + (arg0 + 0x20)) < 0x0120);
        require(((var_a + 0x80) > 0xffffffffffffffff) | ((var_a + 0x80) < var_a));
        var_a = var_a + 0x80;
        require(((0x04 + arg0) + 0x20) + (arg0) - (((0x04 + arg0) + 0x20) + (arg0 + 0x20)) < 0xc0);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        require((arg0 + 0x20) + (arg0 + 0x20) - (uint64((arg0 + 0x20) + (arg0 + 0x20))));
        require(((arg0 + 0x20) + (arg0 + 0x20) + 0x20) - (uint32((arg0 + 0x20) + (arg0 + 0x20) + 0x20)));
        require(((arg0 + 0x20) + (arg0 + 0x20) + 0x40) - (bytes1((arg0 + 0x20) + (arg0 + 0x20) + 0x40)));
        require(((arg0 + 0x20) + (arg0 + 0x20) + 0x60) - (address((arg0 + 0x20) + (arg0 + 0x20) + 0x60)));
    }
    
    /// @custom:selector    0x6576d0b4
    /// @custom:signature   Unresolved_6576d0b4(uint64 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14, uint256 arg15, uint256 arg16, uint256 arg17, uint256 arg18, uint256 arg19, uint256 arg20, uint256 arg21, uint256 arg22, uint256 arg23, uint256 arg24, uint256 arg25, uint256 arg26, uint256 arg27, uint256 arg28, uint256 arg29, uint256 arg30, uint256 arg31, bool arg32) public payable returns (uint256)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["uint256", "bytes32", "int256"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    /// @param              arg15 ["uint256", "bytes32", "int256"]
    /// @param              arg16 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    /// @param              arg18 ["uint256", "bytes32", "int256"]
    /// @param              arg19 ["uint256", "bytes32", "int256"]
    /// @param              arg20 ["uint256", "bytes32", "int256"]
    /// @param              arg21 ["uint256", "bytes32", "int256"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    /// @param              arg23 ["uint256", "bytes32", "int256"]
    /// @param              arg24 ["uint256", "bytes32", "int256"]
    /// @param              arg25 ["uint256", "bytes32", "int256"]
    /// @param              arg26 ["uint256", "bytes32", "int256"]
    /// @param              arg27 ["uint256", "bytes32", "int256"]
    /// @param              arg28 ["uint256", "bytes32", "int256"]
    /// @param              arg29 ["uint256", "bytes32", "int256"]
    /// @param              arg30 ["uint256", "bytes32", "int256"]
    /// @param              arg31 ["uint256", "bytes32", "int256"]
    /// @param              arg32 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_6576d0b4(uint64 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14, uint256 arg15, uint256 arg16, uint256 arg17, uint256 arg18, uint256 arg19, uint256 arg20, uint256 arg21, uint256 arg22, uint256 arg23, uint256 arg24, uint256 arg25, uint256 arg26, uint256 arg27, uint256 arg28, uint256 arg29, uint256 arg30, uint256 arg31, bool arg32) public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x03e0);
        require(((var_a + 0x0140) > 0xffffffffffffffff) | ((var_a + 0x0140) < var_a));
        uint256 var_a = var_a + 0x0140;
        require(arg0 - (uint64(arg0)));
        require((msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc) < 0x0160);
        require(((var_a + 0x0160) > 0xffffffffffffffff) | ((var_a + 0x0160) < var_a));
        var_a = var_a + 0x0160;
        require(arg13 - arg13);
        require(arg16 - arg16);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffddc) < 0xe0);
        require(((var_a + 0xe0) > 0xffffffffffffffff) | ((var_a + 0xe0) < var_a));
        var_a = var_a + 0xe0;
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffcdc + msg.data.length) < 0xc0);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        var_a = var_a + 0xc0;
        require(arg32 - (bytes1(arg32)));
        (bool success, bytes memory ret0) = address(unresolved_daddb179).plan(); // staticcall
        uint256 var_am = uint64(var_a.length);
        (bool success, bytes memory ret0) = address(0).Unresolved_050926cc(var_am); // staticcall
        return 0;
        require(0x20 > ret0.length);
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a));
        var_a = var_a + 0x20;
        require(((var_a + 0x20) - var_a) < 0x20);
        return var_a.length;
        require(0x20 > ret0.length);
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a));
        var_a = var_a + 0x20;
        require(((var_a + 0x20) - var_a) < 0x20);
        require(var_a.length - (address(var_a.length)));
    }
    
    /// @custom:selector    0xa8dbb973
    /// @custom:signature   Unresolved_a8dbb973(uint64 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4) public payable returns (uint256)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_a8dbb973(uint64 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xa0);
        require(arg0 - (uint64(arg0)));
        require(arg2 - (address(arg2)));
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        if (!(arg4) < 0x20) {
            if ((arg4 + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > (arg4)) {
                require(!(arg4) < 0x20);
                require((arg4 + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > (arg4));
                require(0x20 < 0x20);
                require(0 == (uint256(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 + (arg4 + (arg4 + 0x20))) == 0xacbbcb67a63c5d6ea5e7ac511818d7a2d8a6a1fa550f6ce692f7894d20b03b28));
                var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg4))) + 0x1f));
                var_g = 0x20;
                (bool success, bytes memory ret0) = address(this).Unresolved_b8ce8ada(var_g); // staticcall
                return 0;
                require(arg4 > 0xffffffffffffffff);
                require(((var_c + (uint248((0x20 + (0x1f + (arg4))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg4))) + 0x1f))) < var_c));
                require(uint64(arg0) == (uint64(var_a)));
                require(uint64(arg0) == (uint64(var_a)));
                require(uint64(arg0) == (uint64(var_a)));
                require(uint64(arg0) == (uint64(var_a)));
                return 0;
                require(uint64(arg0) == (uint64(var_a)));
                return 0x02;
                require(!(uint64(arg0)) == (uint64(var_a)));
                return 0x03;
                require(bytes1(var_c) == 0x05);
                return 0x04;
                return 0x01;
                require(bytes1(var_c) == 0x06);
                require(0x04 == (bytes1(var_c)));
                return 0;
                require(var_j);
            }
            require(!var_j);
        }
    }
    
    /// @custom:selector    0xe8482d01
    /// @custom:signature   Unresolved_e8482d01(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_e8482d01(uint256 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(((var_a + 0xe0) > 0xffffffffffffffff) | ((var_a + 0xe0) < var_a));
        uint256 var_a = var_a + 0xe0;
        (bool success, bytes memory ret0) = address(unresolved_daddb179).plan(); // staticcall
        uint256 var_l = arg0;
        (bool success, bytes memory ret0) = address(0).Unresolved_8ad045f4(var_l); // staticcall
        require(((var_a + 0xe0) > 0xffffffffffffffff) | ((var_a + 0xe0) < var_a));
        var_a = var_a + 0xe0;
        require(0 > 0);
        (bool success, bytes memory ret0) = address(unresolved_daddb179).plan(); // staticcall
        uint256 var_t = arg0;
        (bool success, bytes memory ret0) = address(0).Unresolved_67998b24(var_t); // staticcall
        (bool success, bytes memory ret0) = address(unresolved_daddb179).plan(); // staticcall
        (bool success, bytes memory ret0) = address(0).Unresolved_8b9badbe(var_t); // staticcall
        require(!0);
        require(0);
        require(0 > (0 + var_a.length));
        return 0;
        require(0x20 > ret0.length);
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a));
        var_a = var_a + 0x20;
        require(((var_a + 0x20) - var_a) < 0x20);
        require(var_a.length - (address(var_a.length)));
        if (0x20 > ret0.length) {
        }
        if (0xc0 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
        if (0x0120 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x6e98b0ff
    /// @custom:signature   endSetup() public payable
    function endSetup() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(!(0x14f63914aac39eefc8184ecc62a2431cdc676b8a == msg.sender), "Dealing: setup ended");
        require(bytes1(unresolved_c4edcca3 >> 0xa0), "Dealing: setup ended");
        require(!(address(unresolved_daddb179)), "Dealing: not wired");
        unresolved_c4edcca3 = 0x010000000000000000000000000000000000000000 | (uint248(unresolved_c4edcca3));
        emit SetupEnded();
        require(((var_e + 0x40) > 0xffffffffffffffff) | ((var_e + 0x40) < var_e), "Dealing: not wired");
        uint256 var_e = var_e + 0x40;
        require(0 < 0x20, "Dealing: not wired");
        require(((var_e + 0x60) > 0xffffffffffffffff) | ((var_e + 0x60) < var_e), "Dealing: not wired");
        var_e = var_e + 0x60;
        require(!var_e.length, "Dealing: not wired");
        require(0x20 < 0x20, "Dealing: not wired");
        require(((var_e + 0x60) > 0xffffffffffffffff) | ((var_e + 0x60) < var_e), "Dealing: not wired");
        var_e = var_e + 0x60;
        require(!var_e.length, "Dealing: not wired");
    }
}