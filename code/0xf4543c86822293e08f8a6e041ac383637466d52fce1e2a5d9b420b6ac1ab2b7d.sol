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
    uint256 public constant SHIDO_CHAIN_ID = 1073741856;
    
    address store_q; // storage slot: 0x00
    bytes32 store_b; // storage slot: 0x00
    bytes32 store_u; // storage slot: 0x02
    uint8 store_m; // storage slot: 0x02
    address public feeTo; // storage slot: 0x0a
    bytes32 store_s; // storage slot: 0x0a
    address public feeOracle; // storage slot: 0x0b
    bytes32 store_t; // storage slot: 0x0b
    bytes32 store_g; // storage slot: 0x0c
    address store_a; // storage slot: var_a
    bytes32 store_l; // storage slot: var_a
    uint256 store_r; // storage slot: var_f
    uint64 store_o; // storage slot: var_a
    uint8 store_p; // storage slot: var_a
    
    mapping(uint256 => address) public trustedRemotes; // storage slot: 0x01
    mapping(address => bytes32) storage_map_n; // storage slot: 0x03
    mapping(address => uint8) storage_map_f; // storage slot: 0x04
    mapping(uint256 => mapping(address => address)) public remoteTokenMappings; // storage slot: 0x05
    mapping(uint256 => address) storage_map_v; // storage slot: 0x06
    mapping(address => bytes32) storage_map_j; // storage slot: 0x07
    mapping(uint256 => mapping(address => bytes32)) storage_map_h; // storage slot: 0x08
    mapping(address => uint8) storage_map_c; // storage slot: 0x09
    
    error CustomError_00000000();
    event Event_0ece17eb();
    event Event_8be0079c();
    event Event_d064f302();
    event Event_fb9c4e6a();
    event GatewayChanged(address, address);
    event TokensRescued(address, address, uint256);
    
    /// @custom:selector    0x370e8de7
    /// @custom:signature   changeGateway(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function changeGateway(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_a), CustomError_118cdaa7());
        require(arg0, "WmbApp: invalid gateway");
        store_b = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
        emit GatewayChanged(arg0, arg0);
        return ;
    }
    
    /// @custom:selector    0x13adf854
    /// @custom:signature   configWmbGateway(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function configWmbGateway(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_a), CustomError_118cdaa7());
        store_b = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
        emit Event_d064f302(arg0);
        return ;
    }
    
    /// @custom:selector    0x0ce49a23
    /// @custom:signature   decimalInfos(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function decimalInfos(address arg0) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_c[arg0].field_0;
        var_d = storage_map_c[arg0].field_8;
        return abi.encodePacked(var_c, var_d);
    }
    
    /// @custom:selector    0x64fb065b
    /// @custom:signature   isWrappedToken(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isWrappedToken(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_f[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x5b056da5
    /// @custom:signature   localChainId() public view returns (uint256)
    function localChainId() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_g;
    }
    
    /// @custom:selector    0x2a1c537c
    /// @custom:signature   remoteQuota(uint256 arg0, address arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function remoteQuota(uint256 arg0, address arg1) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        var_c = storage_map_h[arg0][arg1];
        return var_c;
    }
    
    /// @custom:selector    0xcea9d26f
    /// @custom:signature   rescueTokens(address arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function rescueTokens(address arg0, address arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(msg.sender - store_a), CustomError_118cdaa7());
        require(arg1, "WmbApp: Cannot rescue to zero address");
        require(arg0, "WmbApp: Use rescueNative for native tokens");
        address var_c = var_j;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb{ value: 0 }(var_c); // call
        require(success);
        if (success) {
            if (!(var_g + 0x20 > 0xffffffffffffffff | var_g + 0x20 < var_g)) {
                uint256 var_g = var_g + 0x20;
                require(var_g + 0x20 - var_g >= 0x20);
                require(!(var_i - var_i));
                emit TokensRescued(arg0, arg0, arg2);
            }
        } else {
            emit TokensRescued(arg0, arg1, arg2);
        }
    }
    
    /// @custom:selector    0x7f34071d
    /// @custom:signature   setTrustedRemotes(uint256[] arg0, address[] arg1, bool[] arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function setTrustedRemotes(uint256[] arg0, address[] arg1, bool[] arg2) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg0] << 0x05) + (0x04 + arg0) + 0x20 <= msg.data.length);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(!(msg.sender - store_a), CustomError_118cdaa7());
        require(msg.data[0x04 + arg0] == msg.data[0x04 + arg1], "WmbApp: invalid input");
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg2]) {
            require(!(msg.data[0x04 + arg2 + 0x20] - msg.data[0x04 + arg2 + 0x20]));
            if (0 < msg.data[0x04 + arg1]) {
                require(!(address(msg.data[0x04 + arg1 + 0x20]) - msg.data[0x04 + arg1 + 0x20]));
            }
        }
    }
    
    /// @custom:selector    0xba46ae72
    /// @custom:signature   tokenInfos(address arg0) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function tokenInfos(address arg0) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        if (storage_map_j[arg0] >> 0x01 < 0x20 != (storage_map_j[arg0] & 0x01) && !(var_e + (var_e + 0x20 - var_e + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_e + (var_e + 0x20 - var_e + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_e)) {
            uint256 var_e = var_e + (var_e + 0x20 - var_e + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        }
    }
    
    /// @custom:selector    0x1075d47f
    /// @custom:signature   Unresolved_1075d47f(address arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_1075d47f(address arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x0100);
        require(!(arg0 - arg0));
        require(!(arg2 - arg2));
        require(arg7 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg7] <= 0xffffffffffffffff);
        require(store_l != 0x02, CustomError_3ee5aeb5());
        store_l = 0x02;
        require(!store_m, "ShidoBridge: paused");
        require(storage_map_n[arg0].field_0, "ShidoBridge: token not allowed");
        require(arg2, "ShidoBridge: invalid recipient");
        require(arg3, "ShidoBridge: amount must be greater than 0");
        require(!arg0, "ShidoBridge: only native SHIDO");
        require(store_g == 0x40000020, "ShidoBridge: only Shido source");
        require(arg1 != 0x40000020, "ShidoBridge: invalid toChainId");
        require(block.timestamp <= arg6, "ShidoBridge: signature expired");
    }
    
    /// @custom:selector    0x1794bb3c
    /// @custom:signature   Unresolved_1794bb3c(address arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_1794bb3c(address arg0, address arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(store_o, CustomError_f92ee8a9());
        require(!address(this).code.length, CustomError_f92ee8a9());
        store_l = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 & store_l;
        if (!store_p) {
            store_l = 0x010000000000000000 | 0xffffffffffffffffffffffffffffffffffffffffffffff00ffffffffffffffff & store_l;
            store_b = store_b & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg1;
            revert CustomError_d7e6bcf8();
        } else {
            store_b = store_b & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg1;
            require(store_p, CustomError_d7e6bcf8());
            if (!store_p) {
                revert CustomError_d7e6bcf8();
            } else {
                revert CustomError_1e4fbdf7();
            }
        }
    }
    
    /// @custom:selector    0x3a1a5b76
    /// @custom:signature   Unresolved_3a1a5b76(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6, bool arg7) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_3a1a5b76(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6, bool arg7) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(!(arg3 - arg3));
        require(!(msg.sender - store_q), "WmbApp: Only WMB gateway can call this function");
        require(address(this) == arg3, "WmbApp: Remote is not trusted");
        require(store_r != 0x02, CustomError_3ee5aeb5());
        store_r = 0x02;
        require(!store_m, "ShidoBridge: paused");
        require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] - (0x04 + arg0 + 0x20) >= 0xe0);
        require(msg.data[0x04 + arg0 + 0x20] <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x1f < 0x04 + arg0 + 0x20 + msg.data[0x04 + arg0]);
        if (msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] <= 0xffffffffffffffff && !(var_i + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_i + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_i)) {
            uint256 var_i = var_i + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + 0x08c379a000000000000000000000000000000000000000000000000000000000) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_a = msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]];
            require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20 + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] <= 0x04 + arg0 + 0x20 + msg.data[0x04 + arg0]);
            require(!(address(msg.data[0x04 + arg0 + 0x20 + 0x20]) - msg.data[0x04 + arg0 + 0x20 + 0x20]));
            require(!(address(msg.data[0x04 + arg0 + 0x20 + 0x40]) - msg.data[0x04 + arg0 + 0x20 + 0x40]));
            require(msg.data[0x04 + arg0 + 0x20 + 0x80] <= 0xffffffffffffffff);
            require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0x80] + 0x1f < 0x04 + arg0 + 0x20 + msg.data[0x04 + arg0]);
            if (msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0x80]] <= 0xffffffffffffffff && !(var_i + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0x80]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_i + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0x80]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_i)) {
                uint256 var_i = var_i + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0x80]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                uint256 var_k = msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0x80]];
                require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0x80] + 0x20 + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0x80]] <= 0x04 + arg0 + 0x20 + msg.data[0x04 + arg0]);
                require(msg.data[0x04 + arg0 + 0x20 + 0xa0] <= 0xffffffffffffffff);
                require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0xa0] + 0x1f < 0x04 + arg0 + 0x20 + msg.data[0x04 + arg0]);
                if (msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0xa0]] <= 0xffffffffffffffff && !(var_i + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0xa0]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_i + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0xa0]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_i)) {
                    uint256 var_l = msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0xa0]];
                    require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0xa0] + 0x20 + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20 + 0xa0]] <= 0x04 + arg0 + 0x20 + msg.data[0x04 + arg0]);
                    require(!(uint8(msg.data[0x04 + arg0 + 0x20 + 0xc0]) - msg.data[0x04 + arg0 + 0x20 + 0xc0]));
                }
            }
        }
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_m;
    }
    
    /// @custom:selector    0x6b449506
    /// @custom:signature   Unresolved_6b449506(address arg0, address arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6b449506(address arg0, address arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(msg.sender - store_a), CustomError_118cdaa7());
        store_s = store_s & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
        store_t = store_t & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg1;
        emit Event_0ece17eb(arg0, arg1);
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable returns (uint256)
    function Unresolved_715018a6() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!(msg.sender - store_a), CustomError_118cdaa7());
        store_l = store_l & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(store_a, 0);
        return ;
    }
    
    /// @custom:selector    0x777609ff
    /// @custom:signature   Unresolved_777609ff(address arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_777609ff(address arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x0100);
        require(!(arg0 - arg0));
        require(!(arg2 - arg2));
        require(arg7 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg7] <= 0xffffffffffffffff);
        require(store_l != 0x02, CustomError_3ee5aeb5());
        store_l = 0x02;
        require(!store_m, "ShidoBridge: paused");
        require(block.timestamp <= arg6, "ShidoBridge: signature expired");
    }
    
    /// @custom:selector    0x8ccc73b7
    /// @custom:signature   Unresolved_8ccc73b7(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8ccc73b7(uint256 arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_a), CustomError_118cdaa7());
        store_u = uint8(arg0) | store_u & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        emit Event_fb9c4e6a(arg0);
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   Unresolved_8da5cb5b() public view returns (address)
    function Unresolved_8da5cb5b() public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_a;
    }
    
    /// @custom:selector    0xa23e3e89
    /// @custom:signature   Unresolved_a23e3e89(address arg0, uint256 arg1) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a23e3e89(address arg0, uint256 arg1) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_a), CustomError_118cdaa7());
    }
    
    /// @custom:selector    0xeb1e6237
    /// @custom:signature   Unresolved_eb1e6237(address arg0, uint256 arg1, bool arg2, bool arg3, uint256 arg4) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_eb1e6237(address arg0, uint256 arg1, bool arg2, bool arg3, uint256 arg4) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(!(uint8(arg2) - arg2));
        require(!(uint8(arg3) - arg3));
        require(!(arg4 - arg4));
        require(!(msg.sender - store_a), CustomError_118cdaa7());
        storage_map_n[arg0] = uint8(arg4) | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_n[arg0];
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_f + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_f + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_f)) {
            uint256 var_f = var_f + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + 0x118cdaa700000000000000000000000000000000000000000000000000000000) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_b = msg.data[0x04 + arg1];
        }
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_a), CustomError_118cdaa7());
        require(arg0, CustomError_1e4fbdf7());
        store_l = arg0 | store_l & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(store_a, arg0);
    }
    
    /// @custom:selector    0xf9eaee0d
    /// @custom:signature   Unresolved_f9eaee0d(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f9eaee0d(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_n[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0xff74927b
    /// @custom:signature   Unresolved_ff74927b(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ff74927b(uint256 arg0, uint256 arg1) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_d) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_d = msg.data[0x04 + arg0];
            require(arg1 <= 0xffffffffffffffff);
            if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                uint256 var_f = msg.data[0x04 + arg1];
            }
        }
    }
    
    /// @custom:selector    0x3088a5f9
    /// @custom:signature   wmbGateway() public view returns (address)
    function wmbGateway() public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_q;
    }
    
    /// @custom:selector    0x633662ec
    /// @custom:signature   wrappedTokens(bytes32 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function wrappedTokens(bytes32 arg0) public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_v[arg0].field_0;
        return var_c;
    }
}