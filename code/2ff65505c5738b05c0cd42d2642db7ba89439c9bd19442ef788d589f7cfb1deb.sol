// heimdall 0.9.2 (decompile), runtime code of 0x0a8318bc610b15b07be6ae6f306cfd5a3fe69bba, read at block 26,660,000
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
    bytes public constant unresolved_a3f4df7e = 0xBytes([76, 101, 100, 103, 101, 114, 32, 67, 104, 97, 110, 110, 101, 108]);
    bytes public constant unresolved_ffa1ad74 = 0xBytes([48, 46, 48, 46, 49]);
    
    mapping(bytes32 => bytes32) storage_map_u;
    mapping(bytes32 => bytes32) storage_map_bd;
    mapping(bytes32 => bytes32) storage_map_p;
    mapping(bytes32 => bytes32) storage_map_am;
    mapping(bytes32 => bytes32) storage_map_aj;
    mapping(bytes32 => bytes32) storage_map_ao;
    mapping(bytes32 => bytes32) storage_map_as;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_bl;
    mapping(bytes32 => bytes32) storage_map_ap;
    mapping(bytes32 => bytes32) storage_map_au;
    mapping(bytes32 => bytes32) storage_map_e;
    mapping(bytes32 => bytes32) storage_map_ak;
    mapping(bytes32 => bytes32) storage_map_t;
    mapping(bytes32 => bytes32) storage_map_at;
    mapping(bytes32 => bytes32) storage_map_ba;
    mapping(bytes32 => bytes32) storage_map_x;
    mapping(bytes32 => bytes32) storage_map_bj;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_k;
    mapping(bytes32 => bytes32) storage_map_bc;
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_bb;
    mapping(bytes32 => bytes32) storage_map_bh;
    mapping(bytes32 => bytes32) storage_map_az;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    mapping(bytes32 => bytes32) storage_map_be;
    mapping(bytes32 => bytes32) storage_map_aa;
    mapping(bytes32 => bytes32) storage_map_av;
    mapping(bytes32 => bytes32) storage_map_n;
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_b;
    mapping(bytes32 => bytes32) storage_map_ar;
    mapping(bytes32 => bytes32) storage_map_ai;
    mapping(bytes32 => bytes32) storage_map_bn;
    mapping(bytes32 => bytes32) storage_map_ah;
    mapping(bytes32 => bytes32) storage_map_bm;
    mapping(bytes32 => bytes32) storage_map_z;
    mapping(bytes32 => bytes32) storage_map_w;
    mapping(bytes32 => bytes32) storage_map_s;
    mapping(bytes32 => bytes32) storage_map_ay;
    mapping(bytes32 => bytes32) storage_map_ac;
    mapping(bytes32 => bytes32) storage_map_ax;
    mapping(bytes32 => bytes32) storage_map_y;
    mapping(bytes32 => bytes32) storage_map_q;
    mapping(bytes32 => bytes32) storage_map_ae;
    mapping(bytes32 => bytes32) storage_map_bi;
    mapping(bytes32 => bytes32) storage_map_bk;
    mapping(bytes32 => bytes32) storage_map_v;
    mapping(bytes32 => bytes32) storage_map_an;
    mapping(bytes32 => bytes32) storage_map_l;
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_r;
    mapping(bytes32 => bytes32) storage_map_ab;
    mapping(bytes32 => bytes32) storage_map_af;
    mapping(bytes32 => bytes32) storage_map_al;
    uint256 public unresolved_65dd43eb;
    mapping(bytes32 => bytes32) storage_map_bf;
    mapping(bytes32 => bytes32) storage_map_ag;
    mapping(bytes32 => bytes32) storage_map_aw;
    mapping(bytes32 => bytes32) storage_map_o;
    mapping(bytes32 => bytes32) storage_map_aq;
    mapping(bytes32 => bytes32) storage_map_bg;
    mapping(bytes32 => bytes32) storage_map_ad;
    
    event Event_58276922();
    event Event_1bfe1ed9();
    event Event_8c723467();
    event Event_7c1f5b56();
    event Event_196bcc18();
    event Event_cffb5a92();
    event Event_68126d20();
    event Event_6ffd15c8();
    
    /// @custom:selector    0xce329570
    /// @custom:signature   Unresolved_ce329570(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ce329570(uint256 arg0) public {
        uint256 var_a = arg0;
        require(0x01 == (bytes1(storage_map_a[var_a] / 0x0100)));
        var_a = arg0;
        require(!storage_map_b[var_a]);
        var_a = arg0;
        require(block.timestamp > (storage_map_c[var_a]), "LC timeout over.");
        var_a = arg0;
        require(!(storage_map_d[var_a] + (storage_map_e[var_a])) < (storage_map_f[var_a] + (storage_map_g[var_a]) + (storage_map_h[var_a])));
        var_a = arg0;
        storage_map_i[var_a] = (storage_map_g[var_a]) + (storage_map_i[var_a]);
        storage_map_d[var_a] = (storage_map_h[var_a]) + (storage_map_d[var_a]);
        var_a = arg0;
        storage_map_i[var_a] = 0;
        storage_map_d[var_a] = 0;
        (bool success, bytes memory ret0) = address(storage_map_j[var_a]).transfer(storage_map_i[var_a]);
        var_a = arg0;
        (bool success, bytes memory ret0) = address(storage_map_k[var_a]).transfer(storage_map_d[var_a]);
        var_a = arg0;
        storage_map_l[var_a] = uint248(storage_map_l[var_a]);
        unresolved_65dd43eb = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + unresolved_65dd43eb;
        emit Event_7c1f5b56(arg0, storage_map_n[var_a], storage_map_i[var_a], storage_map_d[var_a]);
        require(storage_map_f[var_a] + (storage_map_g[var_a]) + (storage_map_h[var_a]) == (storage_map_d[var_a] + (storage_map_e[var_a])));
    }
    
    /// @custom:selector    0xcec4c855
    /// @custom:signature   Unresolved_cec4c855(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_cec4c855(uint256 arg0, address arg1) public payable {
        uint256 var_a = arg0;
        require(0x01 == (bytes1(storage_map_a[var_a])));
        var_a = arg0;
        require(address(storage_map_j[var_a]) == (address(arg1)));
        var_a = arg0;
        require(address(storage_map_k[var_a]) == (address(arg1)));
        var_a = arg0;
        require(!(address(storage_map_j[var_a]) == (address(arg1))), "Tried adding funds to a closed channel");
        var_a = arg0;
        require(!(address(storage_map_k[var_a]) == (address(arg1))), "Tried adding funds to a closed channel");
        uint256 var_c = msg.value;
        emit Event_8c723467(arg0, address(arg1), msg.value);
        var_a = arg0;
        storage_map_o[var_a] = var_c + (storage_map_o[var_a]);
        emit Event_8c723467(arg0, address(arg1), msg.value);
    }
    
    /// @custom:selector    0x4e34c4ce
    /// @custom:signature   Unresolved_4e34c4ce(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, address arg4, address arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_4e34c4ce(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, address arg4, address arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9) public {
        var_a = 0x20 + (var_a + (0x20 * ((arg9 + 0x1f) / 0x20)));
        uint256 var_e = arg0;
        require(!(!bytes1(storage_map_p[var_e])), "VC is closed.");
        var_e = arg1;
        require(!(bytes1(storage_map_q[var_e])), "VC is closed.");
        var_e = arg1;
        require(!(storage_map_r[var_e]), "VC sequence is not 0");
        var_e = arg0;
        require(block.timestamp > (storage_map_s[var_e]), "LC timeout over.");
        var_e = arg1;
        require(!storage_map_t[var_e]);
        var_a = var_a + 0xe8;
        require(var_a.length < 0x20);
        var_u = keccak256(var_v);
        var_w = 0x40;
        require(!bytes1(var_a.length));
        require(address(0xf580ae27e854554f7b95c63487770efeb267bf86).code.length);
        (bool success, bytes memory ret0) = address(0xf580ae27e854554f7b95c63487770efeb267bf86).Unresolved_dca95419(var_u); // delegatecall
        if (!ret0.length < 0x20) {
            if (address(var_a.length) == (address(arg4))) {
                var_e = arg0;
                require(!ret0.length < 0x20);
                require(address(var_a.length) == (address(arg4)));
                var_a = var_a + 0x60;
                require(0x40 > var_a.length);
            }
            var_a = var_a + 0x60;
            require(!keccak256(var_v) < (var_ac));
        }
        require(0x01 == (keccak256(var_v) == (storage_map_u[var_e])));
        var_e = uint256(arg1);
        storage_map_v[var_e] = (address(arg4) * 0x01) | (uint96(storage_map_v[var_e]));
        var_e = uint256(arg1);
        storage_map_w[var_e] = (address(arg5) * 0x01) | (uint96(storage_map_w[var_e]));
        var_e = uint256(arg1);
        storage_map_x[var_e] = arg3;
        var_e = uint256(arg1);
        storage_map_y[var_e] = arg7;
        var_e = uint256(arg1);
        storage_map_z[var_e] = arg8;
        var_e = uint256(arg1);
        storage_map_u[var_e] = arg6;
        var_e = uint256(arg1);
        storage_map_t[var_e] = block.timestamp + (storage_map_z[var_e]);
        require(!bytes1(var_a.length));
        emit Event_cffb5a92(uint256(arg0), uint256(arg1), (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a)))))) - var_a, arg3, address(arg4), address(arg5), arg7, arg8, var_a.length, (~((0x0100 ** (0x20 - (bytes1(var_a.length)))) - 0x01)) & (var_ai));
        emit Event_cffb5a92(uint256(arg0), uint256(arg1), (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a)))))) - var_a, arg3, address(arg4), address(arg5), arg7, arg8, var_a.length);
        require(address(0xf580ae27e854554f7b95c63487770efeb267bf86).code.length);
    }
    
    /// @custom:selector    0xb6f5a746
    /// @custom:signature   Unresolved_b6f5a746(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b6f5a746(uint256 arg0) public payable {
        uint256 var_a = arg0;
        require(!bytes1(storage_map_a[var_a]));
        var_a = arg0;
        require(msg.sender == (address(storage_map_k[var_a])));
        var_a = arg0;
        storage_map_d[var_a] = msg.value;
        storage_map_f[var_a] = storage_map_d[var_a] + (storage_map_f[var_a]);
        storage_map_l[var_a] = 0x01 | (uint248(storage_map_l[var_a]));
        unresolved_65dd43eb = unresolved_65dd43eb + 0x01;
        emit Event_196bcc18(arg0, msg.value);
    }
    
    /// @custom:selector    0xd32fc05a
    /// @custom:signature   Unresolved_d32fc05a(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d32fc05a(uint256 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return abi.encodePacked(address(storage_map_aa[var_b]), address(storage_map_ab[var_b]), storage_map_ac[var_b], storage_map_ad[var_b], storage_map_ae[var_b], storage_map_af[var_b], storage_map_ag[var_b], storage_map_ah[var_b], storage_map_ai[var_b], storage_map_aj[var_b], !(!bytes1(storage_map_ak[var_b])), !(!bytes1(storage_map_ak[var_b] / 0x0100)), storage_map_al[var_b]);
    }
    
    /// @custom:selector    0x36a84fe7
    /// @custom:signature   Unresolved_36a84fe7(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_36a84fe7(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public {
        var_a = 0x20 + (var_a + (0x20 * ((arg5 + 0x1f) / 0x20)));
        uint256 var_e = arg0;
        require(0x01 == (bytes1(storage_map_p[var_e])));
        var_e = arg0;
        require(storage_map_am[var_e] + (storage_map_an[var_e]) + (storage_map_ao[var_e]) == (arg2 + arg3));
        var_e = arg0;
        var_a = var_a + 0xe9;
        require(var_a.length < 0x20);
        var_s = keccak256(var_t);
        require(!bytes1(var_a.length));
        require(address(0xf580ae27e854554f7b95c63487770efeb267bf86).code.length);
        (bool success, bytes memory ret0) = address(0xf580ae27e854554f7b95c63487770efeb267bf86).Unresolved_dca95419(var_s); // delegatecall
        require(!ret0.length < 0x20);
        var_e = arg0;
        require(address(var_a.length) == (address(storage_map_q[var_e])));
        var_s = keccak256(var_t);
        require(!bytes1(var_a.length));
        require(address(0xf580ae27e854554f7b95c63487770efeb267bf86).code.length);
        (bool success, bytes memory ret0) = address(0xf580ae27e854554f7b95c63487770efeb267bf86).Unresolved_dca95419(var_s); // delegatecall
        require(!ret0.length < 0x20);
        var_e = arg0;
        require(address(var_a.length) == (address(storage_map_x[var_e])));
        var_e = arg0;
        storage_map_ap[var_e] = uint248(storage_map_ap[var_e]);
        (bool success, bytes memory ret0) = address(storage_map_q[var_e]).transfer(arg2);
        var_e = arg0;
        (bool success, bytes memory ret0) = address(storage_map_x[var_e]).transfer(arg3);
        unresolved_65dd43eb = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + unresolved_65dd43eb;
        emit Event_7c1f5b56(arg0, arg1, arg2, arg3);
        require(address(0xf580ae27e854554f7b95c63487770efeb267bf86).code.length);
        require(address(0xf580ae27e854554f7b95c63487770efeb267bf86).code.length);
    }
    
    /// @custom:selector    0x16940125
    /// @custom:signature   Unresolved_16940125(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_16940125(uint256 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return abi.encodePacked(!(!bytes1(storage_map_aa[var_b])), !(!bytes1(storage_map_aa[var_b] / 0x0100)), storage_map_ab[var_b], address(storage_map_ac[var_b]), storage_map_ad[var_b], address(storage_map_aq[var_b]), address(storage_map_ar[var_b]), address(storage_map_ae[var_b]), storage_map_af[var_b], storage_map_ag[var_b], storage_map_ah[var_b]);
    }
    
    /// @custom:selector    0xfdb04023
    /// @custom:signature   Unresolved_fdb04023(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_fdb04023(uint256 arg0, uint256 arg1) public {
        uint256 var_a = arg0;
        require(!(!bytes1(storage_map_a[var_a])), "LC is closed.");
        var_a = arg1;
        require(!(!bytes1(storage_map_j[var_a] / 0x0100)), "Update vc timeout has not elapsed.");
        var_a = arg1;
        require(block.timestamp > (storage_map_as[var_a]), "Update vc timeout has not elapsed.");
        var_a = arg0;
        storage_map_at[var_a] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (storage_map_at[var_a]);
        var_a = arg1;
        var_b = 0x01;
        storage_map_j[var_a] = var_b | (uint248(storage_map_j[var_a]));
        require(!(address(storage_map_g[var_a]) == (address(storage_map_j[var_a]))), "VC is not in settlement state.");
        var_a = arg1;
        require(!(address(storage_map_j[var_a]) == (address(storage_map_o[var_a]))), "VC is not in settlement state.");
        var_a = arg1;
        emit Event_6ffd15c8(arg0, arg1, storage_map_n[var_a], storage_map_au[var_a]);
        var_a = arg0;
        storage_map_i[var_a] = (storage_map_au[var_a]) + (storage_map_i[var_a]);
        storage_map_d[var_a] = (storage_map_n[var_a]) + (storage_map_d[var_a]);
        var_a = arg1;
        emit Event_6ffd15c8(arg0, arg1, storage_map_n[var_a], storage_map_au[var_a]);
        var_a = arg0;
        storage_map_i[var_a] = (storage_map_n[var_a]) + (storage_map_i[var_a]);
        storage_map_d[var_a] = (storage_map_au[var_a]) + (storage_map_d[var_a]);
        var_a = arg1;
        emit Event_6ffd15c8(arg0, arg1, storage_map_n[var_a], storage_map_au[var_a]);
    }
    
    /// @custom:selector    0x659ee83e
    /// @custom:signature   Unresolved_659ee83e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_659ee83e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public {
        var_b = msg.data[36:164];
        var_a = 0x20 + (var_a + (0x20 * ((arg7 + 0x1f) / 0x20)));
        var_d = msg.data[36:36];
        uint256 var_f = arg0;
        require(bytes1(storage_map_av[var_f]));
        var_f = arg0;
        require(storage_map_aw[var_f] < var_a.length);
        var_f = arg0;
        require(!(storage_map_ax[var_f] + (storage_map_ay[var_f])) < (var_h + (var_i)));
        var_f = arg0;
        require(!0x01 == (bytes1(storage_map_av[var_f] / 0x0100)));
        var_f = arg0;
        require(block.timestamp < (storage_map_az[var_f]));
        var_f = arg0;
        var_a = 0xe9 + var_a;
        require(var_a.length < 0x20);
        var_v = keccak256(var_b);
        require(!bytes1(var_a.length));
        require(address(0xf580ae27e854554f7b95c63487770efeb267bf86).code.length);
        (bool success, bytes memory ret0) = address(0xf580ae27e854554f7b95c63487770efeb267bf86).Unresolved_dca95419(var_v); // delegatecall
        require(!ret0.length < 0x20);
        var_f = arg0;
        require(address(var_a.length) == (address(storage_map_ba[var_f])));
        var_v = keccak256(var_b);
        require(!bytes1(var_a.length));
        require(address(0xf580ae27e854554f7b95c63487770efeb267bf86).code.length);
        (bool success, bytes memory ret0) = address(0xf580ae27e854554f7b95c63487770efeb267bf86).Unresolved_dca95419(var_v); // delegatecall
        require(!ret0.length < 0x20);
        var_f = arg0;
        require(address(var_a.length) == (address(storage_map_bb[var_f])));
        var_f = arg0;
        storage_map_bc[var_f] = var_a.length;
        storage_map_bd[var_f] = var_d;
        storage_map_be[var_f] = var_i;
        storage_map_ay[var_f] = var_h;
        storage_map_bf[var_f] = arg5;
        storage_map_bg[var_f] = 0x0100 | (uint248(storage_map_bg[var_f]));
        storage_map_bh[var_f] = block.timestamp + (storage_map_bi[var_f]);
        emit Event_58276922(arg0, var_a.length, var_u, var_ag, var_ah, arg5, block.timestamp + (storage_map_bi[var_f]));
        require(address(0xf580ae27e854554f7b95c63487770efeb267bf86).code.length);
        require(address(0xf580ae27e854554f7b95c63487770efeb267bf86).code.length);
    }
    
    /// @custom:selector    0xaa03dfaa
    /// @custom:signature   Unresolved_aa03dfaa(uint256 arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_aa03dfaa(uint256 arg0, address arg1, uint256 arg2) public payable {
        uint256 var_a = arg0;
        require(!(address(storage_map_j[var_a])), "Channel has already been created.");
        require(!(!address(arg1)), "No partyI address provided to LC creation");
        var_a = arg0;
        storage_map_j[var_a] = msg.sender | (uint96(storage_map_j[var_a]));
        storage_map_bj[var_a] = (address(arg1)) | (uint96(storage_map_bj[var_a]));
        storage_map_i[var_a] = msg.value;
        storage_map_n[var_a] = 0;
        storage_map_au[var_a] = arg2;
        storage_map_bk[var_a] = storage_map_au[var_a] + block.timestamp;
        storage_map_f[var_a] = msg.value;
        emit Event_68126d20(arg0, msg.sender, address(arg1), msg.value);
    }
    
    /// @custom:selector    0xf6a72138
    /// @custom:signature   Unresolved_f6a72138(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, address arg4, uint256 arg5) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_f6a72138(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, address arg4, uint256 arg5) public {
        var_b = msg.data[164:228];
        var_a = 0x20 + (var_a + (0x20 * ((arg7 + 0x1f) / 0x20)));
        var_d = msg.data[36:36];
        uint256 var_e = arg0;
        require(!(!bytes1(storage_map_p[var_e])), "VC is closed.");
        var_e = arg1;
        require(!(bytes1(storage_map_q[var_e])), "VC is closed.");
        var_e = arg1;
        require(arg2 > (storage_map_r[var_e]), "Incorrect balances for bonded amount");
        var_e = arg1;
        require(storage_map_z[var_e] < (var_d), "Incorrect balances for bonded amount");
        var_e = arg1;
        require((var_a.length + (var_k)) == (storage_map_u[var_e]), "Incorrect balances for bonded amount");
        var_e = arg0;
        require(block.timestamp > (storage_map_s[var_e]));
        var_e = arg1;
        var_a = var_a + 0xe8;
        require(var_a.length < 0x20);
        var_w = keccak256(var_b);
        require(!bytes1(var_a.length));
        require(address(0xf580ae27e854554f7b95c63487770efeb267bf86).code.length);
        (bool success, bytes memory ret0) = address(0xf580ae27e854554f7b95c63487770efeb267bf86).Unresolved_dca95419(var_w); // delegatecall
        require(!ret0.length < 0x20);
        var_e = arg1;
        require(address(var_a.length) == (address(storage_map_v[var_e])));
        var_e = arg1;
        storage_map_bl[var_e] = msg.sender | (uint96(storage_map_bl[var_e]));
        storage_map_r[var_e] = arg2;
        var_e = arg1;
        storage_map_y[var_e] = var_ab;
        var_e = arg1;
        storage_map_bm[var_e] = var_t;
        var_e = arg1;
        storage_map_bn[var_e] = (storage_map_z[var_e]) + block.timestamp;
        storage_map_q[var_e] = 0x0100 | (uint248(storage_map_q[var_e]));
        var_e = arg1;
        emit Event_1bfe1ed9(arg0, arg1, arg2, var_ab, var_t, msg.sender, storage_map_t[var_e]);
        require(address(0xf580ae27e854554f7b95c63487770efeb267bf86).code.length);
    }
}