// heimdall 0.9.2 (decompile), runtime code of 0x6c32cc106de33bc97acdca72897d26eb30edada4, read at block 26,660,000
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
    uint256 public constant ORCHESTRATOR = 113710395291413350982450816955881976431572635766847360460369638789012702421278;
    uint256 public constant DISABLE_SESSION_KEY_TIME_BUFFER = 30;
    uint256 public constant MAX_SESSION_KEYS = 10;
    uint256 public constant SESSION_KEY_DISABLER = 80867257371427160495069729217009387725685198486712809748192662503211471122641;
    uint256 public constant MAX_LOCKED_TOKENS = 5;
    uint256 public constant DEFAULT_ADMIN_ROLE = 0;
    uint256 public constant hookMultiPlexer = 1313996984225549519285101341592117788893143139747;
    
    mapping(bytes32 => bytes32) storage_map_u;
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_a;
    uint256 storage_map_h[storage_map_f[var_a] - 0x01];
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_p;
    mapping(bytes32 => bytes32) storage_map_r;
    mapping(bytes32 => bytes32) storage_map_s;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_w;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    address public resourceLockValidator;
    uint256 storage_map_v[storage_map_f[var_a] + keccak256(var_a)];
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_e;
    mapping(bytes32 => bytes32) storage_map_n;
    mapping(bytes32 => bytes32) storage_map_t;
    mapping(bytes32 => bytes32) storage_map_b;
    address public invoiceManager;
    mapping(bytes32 => bytes32) storage_map_q;
    uint256 storage_map_b[storage_map_a[var_b] - 0x01];
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_o;
    mapping(bytes32 => bytes32) storage_map_v;
    mapping(bytes32 => bytes32) storage_map_k;
    
    event RoleRevoked(bytes32, address, address);
    event SessionKeyDisablerRoleRevoked(address, address);
    event CredibleAccountModule_ModuleUninstalled(address);
    event RoleGranted(bytes32, address, address);
    event CredibleAccountModule_InvoiceManagerUpdated(address, address);
    event CredibleAccountModule_ModuleInstalled(address);
    event CredibleAccountModule_SessionKeyDisabled(address, address);
    event SessionKeyDisablerRoleGranted(address, address);
    error CredibleAccountModule_InvalidInvoiceManager();
    
    /// @custom:selector    0x36568abe
    /// @custom:signature   renounceRole(bytes32 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function renounceRole(bytes32 arg0, address arg1) public payable {
        require(arg1 == (address(arg1)));
        require(msg.sender == (address(arg1)), CustomError_6697b232());
        var_b = address(arg1);
        if (!storage_map_a[var_b]) {
            var_b = address(arg1);
            storage_map_a[var_b] = uint248(storage_map_a[var_b]);
            emit RoleRevoked(arg0, address(arg1), msg.sender);
            if (!0x01) {
                require(!bytes1(storage_map_a[var_b]));
                require(!0x01);
                emit SessionKeyDisablerRoleRevoked(address(arg1), msg.sender);
                require(!0x01);
                emit SessionKeyDisablerRoleRevoked(address(arg1), msg.sender);
                var_b = address(arg1);
                require(!0x01);
                require(!arg0 == var_b);
                require(!storage_map_a[var_b]);
                require(!(storage_map_a[var_b] - 0x01) > storage_map_a[var_b]);
                require(!(storage_map_a[var_b] - 0x01) > storage_map_a[var_b]);
                var_b = 0 + keccak256(var_b);
                require((storage_map_a[var_b] - 0x01) == (storage_map_a[var_b] - 0x01));
                var_b = 0 + keccak256(var_b);
                storage_map_b[storage_map_a[var_b] - 0x01] = storage_map_c[var_b];
                var_b = storage_map_d[var_b];
                storage_map_a[var_b] = storage_map_a[var_b];
                require((storage_map_a[var_b] - 0x01) < (storage_map_e[var_b]));
                var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                require((storage_map_a[var_b] - 0x01) < (storage_map_e[var_b]));
                require(storage_map_a[var_b]);
            }
        }
    }
    
    /// @custom:selector    0x8b343e47
    /// @custom:signature   isSessionClaimed(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isSessionClaimed(address arg0) public view returns (bool) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        require(!0 < storage_map_f[var_a]);
        require(var_e == (var_f));
        return 0;
        return 0x01;
    }
    
    /// @custom:selector    0xd547741f
    /// @custom:signature   revokeRole(bytes32 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function revokeRole(bytes32 arg0, address arg1) public payable {
        require(arg1 == (address(arg1)));
        var_a = address(msg.sender);
        if (storage_map_f[var_a]) {
            var_a = address(arg1);
            if (!storage_map_f[var_a]) {
                var_a = address(arg1);
                storage_map_f[var_a] = uint248(storage_map_f[var_a]);
                emit RoleRevoked(arg0, address(arg1), msg.sender);
                require(bytes1(storage_map_f[var_a]), CustomError_e2517d3f());
                require(!(bytes1(storage_map_f[var_a])), CustomError_e2517d3f());
                require(!0x01, CustomError_e2517d3f());
                emit SessionKeyDisablerRoleRevoked(address(arg1), msg.sender);
                require(!0x01, CustomError_e2517d3f());
                emit SessionKeyDisablerRoleRevoked(address(arg1), msg.sender);
                var_a = address(arg1);
                require(!0x01, CustomError_e2517d3f());
                require(!(arg0 == var_a), CustomError_e2517d3f());
                require(!storage_map_f[var_a], CustomError_e2517d3f());
                require(!((storage_map_f[var_a] - 0x01) > storage_map_f[var_a]), CustomError_e2517d3f());
                require(!((storage_map_f[var_a] - 0x01) > storage_map_f[var_a]), CustomError_e2517d3f());
                var_a = 0 + keccak256(var_a);
                require((storage_map_f[var_a] - 0x01) == (storage_map_f[var_a] - 0x01), CustomError_e2517d3f());
                var_a = 0 + keccak256(var_a);
                storage_map_h[storage_map_f[var_a] - 0x01] = storage_map_i[var_a];
                var_a = storage_map_j[var_a];
                storage_map_f[var_a] = storage_map_f[var_a];
                require((storage_map_f[var_a] - 0x01) < (storage_map_k[var_a]), CustomError_e2517d3f());
                var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                require((storage_map_f[var_a] - 0x01) < (storage_map_k[var_a]), CustomError_e2517d3f());
                require(storage_map_f[var_a], CustomError_e2517d3f());
            }
        }
    }
    
    /// @custom:selector    0xa240a6f8
    /// @custom:signature   getLiveSessionKeysForWallet(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getLiveSessionKeysForWallet(address arg0) public view returns (bytes memory) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        address var_c = 0x20 + (var_c + (0x20 * storage_map_f[var_a]));
        if (!storage_map_f[var_a]) {
            var_a = keccak256(var_a);
            if ((var_c + 0x20) + (0x20 * storage_map_f[var_a]) > (0x20 + (var_c + 0x20))) {
                if (!var_c.length > 0xffffffffffffffff) {
                    var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                    require(!storage_map_f[var_a]);
                    var_g = msg.data[4:4];
                    var_a = address(var_h);
                    var_c = var_c + 0x80;
                    require((var_c + 0x20) + (0x20 * storage_map_f[var_a]) > (0x20 + (var_c + 0x20)));
                    require(!var_c.length > 0xffffffffffffffff);
                    require(!var_c.length);
                    require(!bytes1(storage_map_g[var_a]));
                    require(!0x01);
                    require(0x01);
                    require(!(uint48(var_m)) < block.timestamp);
                }
            }
            require(0x01);
        }
        require(!0x01);
        require(0x01);
        require(0x01);
        require(0x01);
        require(0x01);
        require(!0 > 0xffffffffffffffff);
        var_c = var_c + 0x20;
        require(!0);
        require(!0 < 0);
        return abi.encodePacked(0x20, var_c.length);
    }
    
    /// @custom:selector    0xbdaa8c9c
    /// @custom:signature   setInvoiceManager(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setInvoiceManager(address arg0) public payable {
        require(arg0 == (address(arg0)));
        var_a = address(msg.sender);
        require(bytes1(storage_map_f[var_a]), CustomError_88d030b5());
        require(address(arg0), CustomError_88d030b5());
        invoiceManager = (address(arg0)) | (uint96(invoiceManager));
        emit CredibleAccountModule_InvoiceManagerUpdated(address(invoiceManager), address(arg0));
    }
    
    /// @custom:selector    0xca15c873
    /// @custom:signature   getRoleMemberCount(bytes32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getRoleMemberCount(bytes32 arg0) public view returns (uint256) {
        uint256 var_a = arg0;
        return storage_map_f[var_a];
    }
    
    /// @custom:selector    0x8e6fdf5a
    /// @custom:signature   revokeSessionKeyDisablerRole(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function revokeSessionKeyDisablerRole(address arg0) public payable {
        require(arg0 == (address(arg0)));
        var_a = address(msg.sender);
        require(bytes1(storage_map_f[var_a]), CustomError_e2517d3f());
        var_a = address(arg0);
        require(!(bytes1(storage_map_f[var_a])), CustomError_e2517d3f());
        var_a = address(arg0);
        storage_map_f[var_a] = uint248(storage_map_f[var_a]);
        emit RoleRevoked(var_a, address(arg0), msg.sender);
        require(!0x01, CustomError_e2517d3f());
        require(!0x01, CustomError_e2517d3f());
        require(!0x01, CustomError_e2517d3f());
        emit SessionKeyDisablerRoleRevoked(address(arg0), msg.sender);
        var_a = address(arg0);
        require(!storage_map_f[var_a], CustomError_e2517d3f());
        require(!((storage_map_f[var_a] - 0x01) > storage_map_f[var_a]), CustomError_e2517d3f());
        require(!((storage_map_f[var_a] - 0x01) > storage_map_f[var_a]), CustomError_e2517d3f());
        require((storage_map_f[var_a] - 0x01) == (storage_map_f[var_a] - 0x01), CustomError_e2517d3f());
        require((storage_map_f[var_a] - 0x01) < (storage_map_k[var_a]), CustomError_e2517d3f());
        var_a = 0 + keccak256(var_a);
        require((storage_map_f[var_a] - 0x01) < (storage_map_k[var_a]), CustomError_e2517d3f());
        var_a = 0 + keccak256(var_a);
        storage_map_h[storage_map_f[var_a] - 0x01] = storage_map_i[var_a];
        var_a = storage_map_j[var_a];
        storage_map_f[var_a] = storage_map_f[var_a];
        require(storage_map_f[var_a], CustomError_e2517d3f());
        require(!0, CustomError_e2517d3f());
        require(!0, CustomError_e2517d3f());
        require(!0, CustomError_e2517d3f());
        emit SessionKeyDisablerRoleRevoked(address(arg0), msg.sender);
    }
    
    /// @custom:selector    0xecd05961
    /// @custom:signature   isModuleType(uint256 arg0) public pure returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function isModuleType(uint256 arg0) public pure returns (bool) {
        require(arg0 == 0x01);
        return !(!arg0 == 0x01);
        return !(!0x04 == arg0);
    }
    
    /// @custom:selector    0x110891c1
    /// @custom:signature   getSessionKeyData(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getSessionKeyData(address arg0) public view returns (bool) {
        require(arg0 == (address(arg0)));
        var_f = address(arg0);
        var_a = var_a + 0x80;
        return abi.encodePacked(address(var_a.length), uint48(var_s), uint48(var_t), (var_u));
    }
    
    /// @custom:selector    0x2f2ff15d
    /// @custom:signature   grantRole(bytes32 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function grantRole(bytes32 arg0, address arg1) public payable {
        require(arg1 == (address(arg1)));
        var_a = address(msg.sender);
        if (storage_map_f[var_a]) {
            var_a = address(arg1);
            if (storage_map_f[var_a]) {
                require(bytes1(storage_map_f[var_a]), CustomError_e2517d3f());
                var_a = address(arg1);
                require(bytes1(storage_map_f[var_a]), CustomError_e2517d3f());
                require(!0, CustomError_e2517d3f());
                require(!0, CustomError_e2517d3f());
                emit SessionKeyDisablerRoleGranted(address(arg1), msg.sender);
                var_a = address(arg1);
                storage_map_f[var_a] = 0x01 | (uint248(storage_map_f[var_a]));
                emit RoleGranted(arg0, address(arg1), address(msg.sender));
                require(!(arg0 == var_a), CustomError_e2517d3f());
                require(!0x01, CustomError_e2517d3f());
                require(!0x01, CustomError_e2517d3f());
                emit SessionKeyDisablerRoleGranted(address(arg1), msg.sender);
                require(!0x01, CustomError_e2517d3f());
                emit SessionKeyDisablerRoleGranted(address(arg1), msg.sender);
                var_a = address(arg1);
                require(!(arg0 == var_a), CustomError_e2517d3f());
            }
        }
    }
    
    /// @custom:selector    0x420e59d9
    /// @custom:signature   getSessionKeysByWallet() public view returns (bytes memory)
    function getSessionKeysByWallet() public view returns (bytes memory) {
        address var_a = msg.sender;
        address var_c = 0x20 + (var_c + (0x20 * storage_map_f[var_a]));
        if (!storage_map_f[var_a]) {
            var_a = keccak256(var_a);
            if ((var_c + 0x20) + (0x20 * storage_map_f[var_a]) > (0x20 + (var_c + 0x20))) {
                return abi.encodePacked(0x20, var_c.length);
            }
        }
    }
    
    /// @custom:selector    0x8aaa6a40
    /// @custom:signature   walletSessionKeys(address arg0, uint256 arg1) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function walletSessionKeys(address arg0, uint256 arg1) public view returns (address) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        require(arg1 < storage_map_a[var_b]);
        var_b = keccak256(var_b);
        return address(storage_map_p[var_b]);
    }
    
    /// @custom:selector    0xd5b6b8b2
    /// @custom:signature   Unresolved_d5b6b8b2(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d5b6b8b2(uint256 arg0, address arg1) public payable {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        address var_a = address(msg.sender);
        require(bytes1(storage_map_f[var_a]));
        require(!0 < (arg0));
        require(0 < (arg0));
        require(!(((0 + (0x20 + (0x04 + arg0))) + 0x20) - (0 + (0x20 + (0x04 + arg0)))) < 0x20);
        require((0 + (0x20 + (arg0))) == (address(0 + (0x20 + (arg0)))));
        var_a = address(0 + (0x20 + (arg0)));
        require(!(address(storage_map_f[var_a])), CustomError_e2517d3f());
        var_a = address(0 + (0x20 + (arg0)));
        require(!(!uint48(storage_map_f[var_a] / 0x010000000000000000000000000000000000000000000000000000)), CustomError_e2517d3f());
        var_a = address(0 + (0x20 + (arg0)));
        require(!((uint48(storage_map_f[var_a] / 0x010000000000000000000000000000000000000000000000000000) - 0x1e) > (uint48(storage_map_f[var_a] / 0x010000000000000000000000000000000000000000000000000000))), CustomError_e2517d3f());
        var_a = address(0 + (0x20 + (arg0)));
        require(!(0 < storage_map_f[var_a]), CustomError_e2517d3f());
        require(var_e == (var_f), CustomError_e2517d3f());
        require(block.timestamp > (uint48(storage_map_f[var_a] / 0x010000000000000000000000000000000000000000000000000000) - 0x1e), CustomError_e2517d3f());
        require(!(block.timestamp > (uint48(storage_map_f[var_a] / 0x010000000000000000000000000000000000000000000000000000) - 0x1e)), CustomError_e2517d3f());
        var_a = address(0 + (0x20 + (arg0)));
        storage_map_f[var_a] = 0;
        storage_map_g[var_a] = uint248(storage_map_g[var_a]);
        storage_map_f[var_a] = 0;
        var_a = keccak256(var_a);
        require(!(keccak256(var_a) + (0x03 * storage_map_f[var_a]) > keccak256(var_a)), CustomError_e2517d3f());
        var_a = address(0 + (0x20 + (arg0)));
        storage_map_f[var_a] = uint96(storage_map_f[var_a]);
        var_a = address(storage_map_f[var_a]);
        require(!(0 < storage_map_f[var_a]), CustomError_e2517d3f());
        require(0 < storage_map_f[var_a], CustomError_e2517d3f());
        var_a = keccak256(var_a);
        require(address(storage_map_q[var_a]) - (address(0 + (0x20 + (arg0)))), CustomError_e2517d3f());
        require(!((storage_map_f[var_a] - 0x01) > storage_map_f[var_a]), CustomError_e2517d3f());
        require((storage_map_f[var_a] - 0x01) < storage_map_f[var_a], CustomError_e2517d3f());
        var_a = keccak256(var_a);
        require(0 < storage_map_f[var_a], CustomError_e2517d3f());
        var_a = keccak256(var_a);
        storage_map_q[var_a] = (address(storage_map_j[var_a] / 0x01) * 0x01) | (uint96(storage_map_q[var_a]));
        require(storage_map_f[var_a], CustomError_e2517d3f());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x94b2a3e3
    /// @custom:signature   getSessionKeysByWallet(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getSessionKeysByWallet(address arg0) public view returns (bytes memory) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        address var_c = 0x20 + (var_c + (0x20 * storage_map_f[var_a]));
        require(!storage_map_f[var_a]);
        var_a = keccak256(var_a);
        require((var_c + 0x20) + (0x20 * storage_map_f[var_a]) > (0x20 + (var_c + 0x20)));
        return abi.encodePacked(0x20, var_c.length);
    }
    
    /// @custom:selector    0x9a9d25dd
    /// @custom:signature   grantSessionKeyDisablerRole(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function grantSessionKeyDisablerRole(address arg0) public payable {
        require(arg0 == (address(arg0)));
        var_a = address(msg.sender);
        if (storage_map_f[var_a]) {
            var_a = address(arg0);
            if (storage_map_f[var_a]) {
                if (!0) {
                    var_a = address(arg0);
                    require(bytes1(storage_map_f[var_a]), CustomError_e2517d3f());
                    require(bytes1(storage_map_f[var_a]), CustomError_e2517d3f());
                    require(!0, CustomError_e2517d3f());
                    emit SessionKeyDisablerRoleGranted(address(arg0), msg.sender);
                    require(!0, CustomError_e2517d3f());
                    emit SessionKeyDisablerRoleGranted(address(arg0), msg.sender);
                    var_a = address(arg0);
                    storage_map_f[var_a] = 0x01 | (uint248(storage_map_f[var_a]));
                    emit RoleGranted(var_a, address(arg0), address(msg.sender));
                    require(!(var_a == var_a), CustomError_e2517d3f());
                    require(!0, CustomError_e2517d3f());
                }
                var_a = address(arg0);
                require(!0x01, CustomError_e2517d3f());
            }
        }
    }
    
    /// @custom:selector    0x18bd48fd
    /// @custom:signature   revokeOrchestratorRole(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function revokeOrchestratorRole(address arg0) public payable {
        require(arg0 == (address(arg0)));
        var_a = address(msg.sender);
        if (storage_map_f[var_a]) {
            var_a = address(arg0);
            if (!storage_map_f[var_a]) {
                var_a = address(arg0);
                storage_map_f[var_a] = uint248(storage_map_f[var_a]);
                emit RoleRevoked(var_a, address(arg0), msg.sender);
                require(bytes1(storage_map_f[var_a]), CustomError_e2517d3f());
                require(!(bytes1(storage_map_f[var_a])), CustomError_e2517d3f());
                require(!0x01, CustomError_e2517d3f());
                emit SessionKeyDisablerRoleRevoked(address(arg0), msg.sender);
                require(!0x01, CustomError_e2517d3f());
                emit SessionKeyDisablerRoleRevoked(address(arg0), msg.sender);
                var_a = address(arg0);
                require(!0x01, CustomError_e2517d3f());
                require(!(var_a == var_a), CustomError_e2517d3f());
                require(!storage_map_f[var_a], CustomError_e2517d3f());
                require(!((storage_map_f[var_a] - 0x01) > storage_map_f[var_a]), CustomError_e2517d3f());
                require(!((storage_map_f[var_a] - 0x01) > storage_map_f[var_a]), CustomError_e2517d3f());
                var_a = 0 + keccak256(var_a);
                require((storage_map_f[var_a] - 0x01) == (storage_map_f[var_a] - 0x01), CustomError_e2517d3f());
                var_a = 0 + keccak256(var_a);
                storage_map_h[storage_map_f[var_a] - 0x01] = storage_map_i[var_a];
                var_a = storage_map_j[var_a];
                storage_map_f[var_a] = storage_map_f[var_a];
                require((storage_map_f[var_a] - 0x01) < (storage_map_k[var_a]), CustomError_e2517d3f());
                var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                require((storage_map_f[var_a] - 0x01) < (storage_map_k[var_a]), CustomError_e2517d3f());
                require(storage_map_f[var_a], CustomError_e2517d3f());
            }
        }
    }
    
    /// @custom:selector    0x996cba68
    /// @custom:signature   Unresolved_996cba68(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_996cba68(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   supportsInterface(bytes4 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function supportsInterface(bytes4 arg0) public pure returns (bool) {
        require(arg0 == (uint32(arg0)));
        require(0x5a05180f00000000000000000000000000000000000000000000000000000000 == (uint32(arg0)));
        return !(!0x5a05180f00000000000000000000000000000000000000000000000000000000 == (uint32(arg0)));
        require(0x7965db0b00000000000000000000000000000000000000000000000000000000 == (uint32(arg0)));
        return !(!0x7965db0b00000000000000000000000000000000000000000000000000000000 == (uint32(arg0)));
        return !(!(uint32(arg0)) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x53719b6e
    /// @custom:signature   lockedTokens(address arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function lockedTokens(address arg0, uint256 arg1) public view returns (bytes memory) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        require(arg1 < storage_map_a[var_b]);
        var_b = keccak256(var_b);
        return abi.encodePacked(address(storage_map_r[arg1 * 0x03]), storage_map_s[(arg1 * 0x03) + keccak256(var_b)], storage_map_t[(arg1 * 0x03) + keccak256(var_b)]);
    }
    
    /// @custom:selector    0x248a9ca3
    /// @custom:signature   getRoleAdmin(bytes32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getRoleAdmin(bytes32 arg0) public view returns (uint256) {
        uint256 var_a = arg0;
        return storage_map_g[var_a];
    }
    
    /// @custom:selector    0x0bb9e193
    /// @custom:signature   hasOrchestratorRole(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function hasOrchestratorRole(address arg0) public view returns (bool) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_f[var_a]));
    }
    
    /// @custom:selector    0x015187ed
    /// @custom:signature   tokenTotalLockedForWallet(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function tokenTotalLockedForWallet(address arg0) public payable returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_a = address(msg.sender);
        address var_c = 0x20 + (var_c + (0x20 * storage_map_f[var_a]));
        if (!storage_map_f[var_a]) {
            var_a = keccak256(var_a);
            if ((var_c + 0x20) + (0x20 * storage_map_f[var_a]) > (0x20 + (var_c + 0x20))) {
                var_a = address(var_f);
                require(!storage_map_f[var_a]);
                require((var_c + 0x20) + (0x20 * storage_map_f[var_a]) > (0x20 + (var_c + 0x20)));
                require(bytes1(storage_map_u[var_a]));
                require(!(uint48(storage_map_f[var_a] / 0x010000000000000000000000000000000000000000000000000000)) < block.timestamp);
                var_a = address(var_f);
                require(!(uint48(storage_map_f[var_a] / 0x010000000000000000000000000000000000000000000000000000)) < block.timestamp);
                require(0);
                require(!0 < storage_map_f[var_a]);
                require(address(var_g) - (address(arg0)));
                var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                storage_map_g[var_a] = uint248(storage_map_g[var_a]);
                require(!(var_i - (var_j)) > (var_i));
            }
            require(!0 > (var_i - (var_j) + 0));
        }
        return 0;
    }
    
    /// @custom:selector    0xe470d5cf
    /// @custom:signature   Unresolved_e470d5cf(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e470d5cf(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x97003203
    /// @custom:signature   Unresolved_97003203(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_97003203(uint256 arg0, uint256 arg1) public payable {
        require(!arg0 > 0xffffffffffffffff);
        uint256 var_a = 0x60 + var_a;
        var_d = 0x20;
        (bool success, bytes memory ret0) = address(0x636f6e736f6c652e6c6f67).Unresolved_41304fac(var_d); // staticcall
        var_a = 0x40 + var_a;
        var_l = 0x40;
        (bool success, bytes memory ret0) = address(0x636f6e736f6c652e6c6f67).Unresolved_319af333(var_l); // staticcall
        require(!(((0 + (0x04 + arg0)) + 0x20) - (0 + (0x04 + arg0))) < 0x20);
        require((0 + (arg0)) == (address(0 + (arg0))));
    }
    
    /// @custom:selector    0x8a91b0e3
    /// @custom:signature   Unresolved_8a91b0e3(uint256 arg0, uint256 arg1, address arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8a91b0e3(uint256 arg0, uint256 arg1, address arg2) public payable {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!(arg0 < 0x40), CustomError_66a61bc2());
        require(msg.sender == (address((arg0 + 0x20) + 0x20)), CustomError_66a61bc2());
        require(!(!0xe629a99fe2fad23b1df6aa680ba6995cfda885a3 == msg.sender), CustomError_66a61bc2());
        require((arg0 + 0x20) - 0x01, CustomError_66a61bc2());
        uint256 var_a = address((arg0 + 0x20) + 0x20);
        uint256 var_c = 0x20 + (var_c + (0x20 * storage_map_f[var_a]));
        require(!storage_map_f[var_a], CustomError_66a61bc2());
        var_a = keccak256(var_a);
        require((var_c + 0x20) + (0x20 * storage_map_f[var_a]) > (0x20 + (var_c + 0x20)), CustomError_66a61bc2());
        var_a = address(var_f);
        require(!(0 < storage_map_f[var_a]), CustomError_66a61bc2());
        require(var_g == (var_h), CustomError_66a61bc2());
        require(0, CustomError_66a61bc2());
        require(0, CustomError_66a61bc2());
        var_a = address(var_f);
        if (storage_map_u[var_a]) {
            if (!(uint48(storage_map_f[var_a] / 0x010000000000000000000000000000000000000000000000000000)) < block.timestamp) {
                if (!(uint48(storage_map_f[var_a] / 0x010000000000000000000000000000000000000000000000000000)) < block.timestamp) {
                    storage_map_g[var_a] = uint248(storage_map_g[var_a]);
                    if (0x01) {
                    }
                    require(bytes1(storage_map_u[var_a]), CustomError_b3d9aef9());
                }
                var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                require(!(uint48(storage_map_f[var_a] / 0x010000000000000000000000000000000000000000000000000000) < block.timestamp), CustomError_b3d9aef9());
            }
            var_a = address((arg0 + 0x20) + 0x20);
            storage_map_f[var_a] = uint248(storage_map_f[var_a]);
            var_a = address(var_l);
            storage_map_f[var_a] = 0;
            storage_map_g[var_a] = uint248(storage_map_g[var_a]);
            storage_map_f[var_a] = 0;
            var_a = keccak256(var_a);
            require(!(uint48(storage_map_f[var_a] / 0x010000000000000000000000000000000000000000000000000000) < block.timestamp), CustomError_b3d9aef9());
        }
        var_a = address((arg0 + 0x20) + 0x20);
        storage_map_f[var_a] = 0;
        var_a = keccak256(var_a);
        require(!(keccak256(var_a) + storage_map_f[var_a] > keccak256(var_a)), CustomError_b3d9aef9());
        emit CredibleAccountModule_ModuleUninstalled(address((arg0 + 0x20) + 0x20));
        require((arg0 + 0x20) - 0x04, CustomError_b3d9aef9());
        var_a = address((arg0 + 0x20) + 0x20);
        require(!(bytes1(storage_map_f[var_a])), CustomError_b3d9aef9());
        var_a = address((arg0 + 0x20) + 0x20);
        storage_map_f[var_a] = uint248(storage_map_f[var_a]);
        require(!(!msg.sender == (address((arg0 + 0x20) + 0x20))), CustomError_b5cdd823());
    }
    
    /// @custom:selector    0xf6dcc4c1
    /// @custom:signature   sessionKeyToWallet(address arg0) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function sessionKeyToWallet(address arg0) public view returns (address) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return address(storage_map_a[var_b]);
    }
    
    /// @custom:selector    0xf551e2ee
    /// @custom:signature   Unresolved_f551e2ee(address arg0, uint256 arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_f551e2ee(address arg0, uint256 arg1, uint256 arg2) public payable returns (uint256) {
        require(arg0 == (address(arg0)));
        require(!arg2 > 0xffffffffffffffff);
        require(!(arg2) > 0xffffffffffffffff);
        require(!(arg2) < 0x41);
        require(!0 > 0x41);
        require(!(0x41 > (arg2)), CustomError_8baa579f());
        uint256 var_a = var_a + 0x80;
        require(var_a.length == 0x40, CustomError_8baa579f());
        var_e = 0x1b + (var_g >> 0xff);
        var_a = var_a;
        require(ret0.length, CustomError_8baa579f());
        require(address(var_e.length) == (address(arg0)), CustomError_8baa579f());
        return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
        require(var_a.length == 0x41, CustomError_8baa579f());
        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0xe02958b1
    /// @custom:signature   grantOrchestratorRole(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function grantOrchestratorRole(address arg0) public payable {
        require(arg0 == (address(arg0)));
        var_a = address(msg.sender);
        if (storage_map_f[var_a]) {
            var_a = address(arg0);
            if (storage_map_f[var_a]) {
                require(bytes1(storage_map_f[var_a]), CustomError_e2517d3f());
                var_a = address(arg0);
                require(bytes1(storage_map_f[var_a]), CustomError_e2517d3f());
                require(!0, CustomError_e2517d3f());
                require(!0, CustomError_e2517d3f());
                emit SessionKeyDisablerRoleGranted(address(arg0), msg.sender);
                var_a = address(arg0);
                storage_map_f[var_a] = 0x01 | (uint248(storage_map_f[var_a]));
                emit RoleGranted(var_a, address(arg0), address(msg.sender));
                require(!(var_a == var_a), CustomError_e2517d3f());
                require(!0x01, CustomError_e2517d3f());
                require(!0x01, CustomError_e2517d3f());
                emit SessionKeyDisablerRoleGranted(address(arg0), msg.sender);
                require(!0x01, CustomError_e2517d3f());
                emit SessionKeyDisablerRoleGranted(address(arg0), msg.sender);
                var_a = address(arg0);
                require(!(var_a == var_a), CustomError_e2517d3f());
            }
        }
    }
    
    /// @custom:selector    0xc67e8529
    /// @custom:signature   moduleInitialized(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function moduleInitialized(address arg0) public view returns (bool) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return abi.encodePacked(!(!bytes1(storage_map_a[var_b])), (bytes1(storage_map_a[var_b] / 0x0100)));
    }
    
    /// @custom:selector    0x07f82e68
    /// @custom:signature   getLockedTokensForSessionKey(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getLockedTokensForSessionKey(address arg0) public view returns (bytes memory) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        address var_c = 0x20 + (var_c + (0x20 * storage_map_f[var_a]));
        require(!0 < storage_map_f[var_a]);
        return abi.encodePacked(0x20, var_c.length);
    }
    
    /// @custom:selector    0x6d61fe70
    /// @custom:signature   Unresolved_6d61fe70(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_6d61fe70(uint256 arg0, uint256 arg1) public payable {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!(arg0 < 0x04), CustomError_52716b2d());
        require(0x20 - (arg0), CustomError_52716b2d());
        require(!(((0x04 + arg0) + 0x20) + (arg0) - ((0x04 + arg0) + 0x20) < 0x20), CustomError_52716b2d());
        require((arg0 + 0x20) - 0x01, CustomError_52716b2d());
        address var_a = msg.sender;
        require(bytes1(storage_map_f[var_a] / 0x0100), CustomError_52716b2d());
        var_a = msg.sender;
        storage_map_f[var_a] = 0x01 | (uint248(storage_map_f[var_a]));
        emit CredibleAccountModule_ModuleInstalled(msg.sender);
        require((arg0 + 0x20) - 0x04, CustomError_6029e42d());
        require(0xe629a99fe2fad23b1df6aa680ba6995cfda885a3 == msg.sender, CustomError_6029e42d());
        var_a = 0;
        storage_map_f[var_a] = 0x0100 | (uint248(storage_map_f[var_a]));
        require(0x40 - (arg0));
        require(!0 > 0x20);
        require(!0x20 > (arg0));
        require(!(((0 + ((0x04 + arg0) + 0x20)) + 0x20) - (0 + ((0x04 + arg0) + 0x20))) < 0x20);
        require(!0x44 > (arg0));
        require(!(arg0) > (arg0));
    }
    
    /// @custom:selector    0x500e0d08
    /// @custom:signature   getExpiredSessionKeysForWallet(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getExpiredSessionKeysForWallet(address arg0) public view returns (bytes memory) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        address var_c = 0x20 + (var_c + (0x20 * storage_map_f[var_a]));
        if (!storage_map_f[var_a]) {
            var_a = keccak256(var_a);
            if ((var_c + 0x20) + (0x20 * storage_map_f[var_a]) > (0x20 + (var_c + 0x20))) {
                if (!var_c.length > 0xffffffffffffffff) {
                    var_c = var_c + (0x20 + (0x20 * var_c.length));
                    if (!var_c.length) {
                        var_g = msg.data[4:4];
                        var_a = address(var_h);
                        var_c = var_c + 0x80;
                        require(!storage_map_f[var_a]);
                        require((var_c + 0x20) + (0x20 * storage_map_f[var_a]) > (0x20 + (var_c + 0x20)));
                        require(!var_c.length > 0xffffffffffffffff);
                        require(!var_c.length);
                        require(!bytes1(storage_map_g[var_a]));
                        require(!(uint48(var_m)) < block.timestamp);
                        require(uint48(var_m) < block.timestamp);
                    }
                }
                require(0x01);
            }
        }
        require(!0 > 0xffffffffffffffff);
        var_c = var_c + 0x20;
        require(!0);
        require(!0 < 0);
        return abi.encodePacked(0x20, var_c.length);
    }
    
    /// @custom:selector    0x173bf7da
    /// @custom:signature   Unresolved_173bf7da(uint256 arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_173bf7da(uint256 arg0, address arg1, uint256 arg2) public payable {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(0 - (arg0));
        require(0xe629a99fe2fad23b1df6aa680ba6995cfda885a3 == msg.sender);
        require(!(((0x04 + arg0) + 0x20) + (arg0) - ((0x04 + arg0) + 0x20)) < 0x40);
        require((arg0 + 0x20) == (address(arg0 + 0x20)));
        require(!((arg0 + 0x20) + 0x20) > 0xffffffffffffffff);
        require((((0x04 + arg0) + 0x20) + ((arg0 + 0x20) + 0x20) + 0x1f) < (((0x04 + arg0) + 0x20) + (arg0)));
        require(!((arg0 + 0x20) + ((arg0 + 0x20) + 0x20)) > 0xffffffffffffffff);
        require(!((var_c + (uint248((((arg0 + 0x20) + ((arg0 + 0x20) + 0x20) << 0x05) + 0x20) + 0x1f))) < var_c) | ((var_c + (uint248((((arg0 + 0x20) + ((arg0 + 0x20) + 0x20) << 0x05) + 0x20) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_c = var_c + (uint248((((arg0 + 0x20) + ((arg0 + 0x20) + 0x20) << 0x05) + 0x20) + 0x1f));
        require(!(0x20 + (((0x04 + arg0) + 0x20) + ((arg0 + 0x20) + 0x20) + ((arg0 + 0x20) + ((arg0 + 0x20) + 0x20) << 0x06))) > (((0x04 + arg0) + 0x20) + (arg0)));
        require(!(((0x04 + arg0) + 0x20) + ((arg0 + 0x20) + 0x20) + 0x20) < (0x20 + (((0x04 + arg0) + 0x20) + ((arg0 + 0x20) + 0x20) + ((arg0 + 0x20) + ((arg0 + 0x20) + 0x20) << 0x06))));
        require(!(((0x04 + arg0) + 0x20) + (arg0) - (((0x04 + arg0) + 0x20) + ((arg0 + 0x20) + 0x20) + 0x20)) < 0x40);
        require(!((var_c + 0x40) < var_c) | ((var_c + 0x40) > 0xffffffffffffffff));
        require(((arg0 + 0x20) + ((arg0 + 0x20) + 0x20) + 0x20) == (address((arg0 + 0x20) + ((arg0 + 0x20) + 0x20) + 0x20)));
        uint256 var_a = address(arg0 + 0x20);
        require(bytes1(storage_map_f[var_a] / 0x0100));
        uint256 var_g = address(arg0 + 0x20);
        (bool success, bytes memory ret0) = address(var_h).Unresolved_70a08231(var_g); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        if (!((var_c + ret0.length) - var_c) < 0x20) {
            var_a = address(arg0 + 0x20);
            var_c = 0x20 + (var_c + (0x20 * storage_map_f[var_a]));
            if (!storage_map_f[var_a]) {
                var_a = keccak256(var_a);
                require(!(((var_c + ret0.length) - var_c) < 0x20), CustomError_117bfedd());
                var_a = address(var_k);
                require(!storage_map_f[var_a], CustomError_117bfedd());
                require((var_c + 0x20) + (0x20 * storage_map_f[var_a]) > (0x20 + (var_c + 0x20)), CustomError_117bfedd());
                require(bytes1(storage_map_u[var_a]), CustomError_117bfedd());
                require(!(uint48(storage_map_f[var_a] / 0x010000000000000000000000000000000000000000000000000000) < block.timestamp), CustomError_117bfedd());
                var_a = address(var_k);
                var_c = var_c + (0x20 + (0x20 * storage_map_f[var_a]));
                require(!(uint48(storage_map_f[var_a] / 0x010000000000000000000000000000000000000000000000000000) < block.timestamp), CustomError_117bfedd());
                require(0, CustomError_117bfedd());
                require(!(0 < storage_map_f[var_a]), CustomError_117bfedd());
                require(address(var_h) - (address(var_h)), CustomError_117bfedd());
                var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                storage_map_g[var_a] = uint248(storage_map_g[var_a]);
                require(!(var_l - (var_m) > (var_l)), CustomError_117bfedd());
            }
            require(!(0 > (var_l - (var_m) + 0)), CustomError_117bfedd());
        }
        require(!(var_c.length < (var_n)), CustomError_117bfedd());
        require(!(var_c.length < 0), CustomError_117bfedd());
        require(!var_c.length, CustomError_117bfedd());
        require(!(var_c.length < 0), CustomError_117bfedd());
    }
    
    /// @custom:selector    0xdb082514
    /// @custom:signature   cumulativeLockedForWallet() public payable returns (bytes memory)
    function cumulativeLockedForWallet() public payable returns (bytes memory) {
        address var_a = address(msg.sender);
        address var_c = 0x20 + (var_c + (0x20 * storage_map_f[var_a]));
        if (!storage_map_f[var_a]) {
            var_a = keccak256(var_a);
            if ((var_c + 0x20) + (0x20 * storage_map_f[var_a]) > (0x20 + (var_c + 0x20))) {
                var_a = address(var_f);
                if (storage_map_u[var_a]) {
                    if (!(uint48(storage_map_f[var_a] / 0x010000000000000000000000000000000000000000000000000000)) < block.timestamp) {
                        if (!(uint48(storage_map_f[var_a] / 0x010000000000000000000000000000000000000000000000000000)) < block.timestamp) {
                            if (0) {
                                var_a = address(var_f);
                                if (!0 < storage_map_f[var_a]) {
                                    if (!0 < 0) {
                                        if (address(var_h) - (address(var_h))) {
                                            if (0x01) {
                                                if (!0x01 > 0x01) {
                                                    if (!0x01 > 0xffffffffffffffff) {
                                                        if (!0x01) {
                                                            if (!0 < 0) {
                                                                var_a = address(msg.sender);
                                                                var_c = 0x20 + (var_c + (0x20 * storage_map_f[var_a]));
                                                                if (!storage_map_f[var_a]) {
                                                                    var_a = keccak256(var_a);
                                                                    if ((var_c + 0x20) + (0x20 * storage_map_f[var_a]) > (0x20 + (var_c + 0x20))) {
                                                                        var_a = address(var_f);
                                                                        if (storage_map_u[var_a]) {
                                                                            if (!(uint48(storage_map_f[var_a] / 0x010000000000000000000000000000000000000000000000000000)) < block.timestamp) {
                                                                                if (!(uint48(storage_map_f[var_a] / 0x010000000000000000000000000000000000000000000000000000)) < block.timestamp) {
                                                                                    if (0) {
                                                                                        var_a = address(var_f);
                                                                                        if (!0 < storage_map_f[var_a]) {
                                                                                            if (address(var_h) - (address(var_h))) {
                                                                                                if (!(var_m - (var_n)) > (var_m)) {
                                                                                                    if (!0 > (var_m - (var_n) + 0)) {
                                                                                                        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                                                                                                        storage_map_g[var_a] = uint248(storage_map_g[var_a]);
                                                                                                        if (0x01) {
                                                                                                        }
                                                                                                    }
                                                                                                    if (!storage_map_u[var_a]) {
                                                                                                    }
                                                                                                    var_c = 0x40 + var_c;
                                                                                                    if (0x01) {
                                                                                                        var_c = 0x40 + var_c;
                                                                                                        if (0) {
                                                                                                            var_c = 0x40 + var_c;
                                                                                                            if (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) {
                                                                                                            }
                                                                                                            if (0) {
                                                                                                            }
                                                                                                        }
                                                                                                        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                                                                                                        storage_map_g[var_a] = uint248(storage_map_g[var_a]);
                                                                                                        if (0x01) {
                                                                                                        }
                                                                                                    }
                                                                                                    return abi.encodePacked(0x20, var_c.length);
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
    
    /// @custom:selector    0x52721fdd
    /// @custom:signature   Unresolved_52721fdd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_52721fdd(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xd8d38e42
    /// @custom:signature   disableSessionKey(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function disableSessionKey(address arg0) public payable {
        require(arg0 == (address(arg0)));
        var_a = address(msg.sender);
        require(!(!bytes1(storage_map_f[var_a])), CustomError_66a61bc2());
        require(!(!bytes1(storage_map_f[var_a])), CustomError_66a61bc2());
        require(address(storage_map_f[var_a]), CustomError_66a61bc2());
        var_a = address(arg0);
        require(0 - (uint48(storage_map_f[var_a] / 0x010000000000000000000000000000000000000000000000000000)), CustomError_66a61bc2());
        require(!(block.timestamp > (0x1e + block.timestamp)), CustomError_66a61bc2());
        var_a = address(arg0);
        require(uint48(storage_map_f[var_a] / 0x010000000000000000000000000000000000000000000000000000) < (0x1e + block.timestamp), CustomError_66a61bc2());
        var_a = address(arg0);
        require(!(0 < storage_map_f[var_a]), CustomError_66a61bc2());
        require(var_f == (var_g), CustomError_66a61bc2());
        require(0, CustomError_66a61bc2());
        var_a = address(arg0);
        storage_map_f[var_a] = 0;
        storage_map_g[var_a] = uint248(storage_map_g[var_a]);
        storage_map_f[var_a] = 0;
        var_a = keccak256(var_a);
        require(!(keccak256(var_a) + (0x03 * storage_map_f[var_a]) > keccak256(var_a)), CustomError_66a61bc2());
        var_a = address(arg0);
        storage_map_f[var_a] = uint96(storage_map_f[var_a]);
        var_a = address(storage_map_f[var_a]);
        require(!(0 < storage_map_f[var_a]), CustomError_66a61bc2());
        require(0 < storage_map_f[var_a], CustomError_66a61bc2());
        var_a = keccak256(var_a);
        require(address(storage_map_q[var_a]) - (address(arg0)), CustomError_66a61bc2());
        require(!((storage_map_f[var_a] - 0x01) > storage_map_f[var_a]), CustomError_66a61bc2());
        require((storage_map_f[var_a] - 0x01) < storage_map_f[var_a], CustomError_66a61bc2());
        var_a = keccak256(var_a);
        require(0 < storage_map_f[var_a], CustomError_66a61bc2());
        var_a = keccak256(var_a);
        storage_map_q[var_a] = (address(storage_map_j[var_a] / 0x01) * 0x01) | (uint96(storage_map_q[var_a]));
        require(storage_map_f[var_a], CustomError_66a61bc2());
        var_a = keccak256(var_a);
        storage_map_v[storage_map_f[var_a] + keccak256(var_a)] = uint96(storage_map_v[storage_map_f[var_a] + keccak256(var_a)]);
        storage_map_f[var_a] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + storage_map_f[var_a];
        emit CredibleAccountModule_SessionKeyDisabled(address(arg0), address(storage_map_f[var_a]));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        emit CredibleAccountModule_SessionKeyDisabled(address(arg0), address(storage_map_f[var_a]));
        require(0x01, CustomError_66a61bc2());
        var_a = address(arg0);
        require(0 - (uint48(storage_map_f[var_a] / 0x010000000000000000000000000000000000000000000000000000)), CustomError_66a61bc2());
        require(!(block.timestamp > (0x1e + block.timestamp)), CustomError_66a61bc2());
        var_a = address(arg0);
        require(uint48(storage_map_f[var_a] / 0x010000000000000000000000000000000000000000000000000000) < (0x1e + block.timestamp), CustomError_66a61bc2());
        require(!(!(uint48(storage_map_f[var_a] / 0x010000000000000000000000000000000000000000000000000000)) < (0x1e + block.timestamp)), CustomError_66a61bc2());
        require(!(!(address(storage_map_f[var_a])) == msg.sender), CustomError_40c04f4b());
    }
    
    /// @custom:selector    0xd68f6025
    /// @custom:signature   Unresolved_d68f6025(address arg0, uint256 arg1, uint256 arg2) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_d68f6025(address arg0, uint256 arg1, uint256 arg2) public payable returns (bytes memory) {
        require(arg0 == (address(arg0)));
        require(!arg2 > 0xffffffffffffffff);
        require(!(arg2) > 0xffffffffffffffff);
        require(0xe629a99fe2fad23b1df6aa680ba6995cfda885a3 == msg.sender);
        require(!(((0x04 + arg2) + 0x20) + (arg2) - ((0x04 + arg2) + 0x20)) < 0x40);
        require((arg2 + 0x20) == (address(arg2 + 0x20)));
        require(!(0x20 + (arg2 + 0x20)) > 0xffffffffffffffff);
        if ((((0x04 + arg2) + 0x20) + (0x20 + (arg2 + 0x20)) + 0x1f) < (((0x04 + arg2) + 0x20) + (arg2))) {
            if (!((arg2 + 0x20) + (0x20 + (arg2 + 0x20))) > 0xffffffffffffffff) {
                if (!((var_c + (uint248((0x20 + ((arg2 + 0x20) + (0x20 + (arg2 + 0x20)) + 0x1f)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + ((arg2 + 0x20) + (0x20 + (arg2 + 0x20)) + 0x1f)) + 0x1f))) > 0xffffffffffffffff)) {
                    if (!(((0x04 + arg2) + 0x20) + (0x20 + (arg2 + 0x20)) + ((arg2 + 0x20) + (0x20 + (arg2 + 0x20))) + 0x20) > (((0x04 + arg2) + 0x20) + (arg2))) {
                        uint256 var_a = address(arg2 + 0x20);
                        if (storage_map_f[var_a] / 0x0100) {
                            var_a = address(arg2 + 0x20);
                            var_c = 0x20 + (var_c + (0x20 * storage_map_f[var_a]));
                            if (!storage_map_f[var_a]) {
                                var_a = keccak256(var_a);
                                if ((var_c + 0x20) + (0x20 * storage_map_f[var_a]) > (0x20 + (var_c + 0x20))) {
                                    var_c = var_c + 0x20;
                                    var_a = address(var_i);
                                    if (storage_map_u[var_a]) {
                                        require((((0x04 + arg2) + 0x20) + (0x20 + (arg2 + 0x20)) + 0x1f) < (((0x04 + arg2) + 0x20) + (arg2)), CustomError_c022e837());
                                        require(!((arg2 + 0x20) + (0x20 + (arg2 + 0x20)) > 0xffffffffffffffff), CustomError_c022e837());
                                        require(!(((var_c + (uint248((0x20 + ((arg2 + 0x20) + (0x20 + (arg2 + 0x20)) + 0x1f)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + ((arg2 + 0x20) + (0x20 + (arg2 + 0x20)) + 0x1f)) + 0x1f))) > 0xffffffffffffffff)), CustomError_c022e837());
                                        var_a = address(var_i);
                                        var_c = var_c + (0x20 + (0x20 * storage_map_f[var_a]));
                                        require(!((((0x04 + arg2) + 0x20) + (0x20 + (arg2 + 0x20)) + ((arg2 + 0x20) + (0x20 + (arg2 + 0x20))) + 0x20) > (((0x04 + arg2) + 0x20) + (arg2))), CustomError_c022e837());
                                        require(bytes1(storage_map_f[var_a] / 0x0100), CustomError_c022e837());
                                        require(!storage_map_f[var_a], CustomError_c022e837());
                                        require((var_c + 0x20) + (0x20 * storage_map_f[var_a]) > (0x20 + (var_c + 0x20)), CustomError_c022e837());
                                        require(bytes1(storage_map_u[var_a]), CustomError_c022e837());
                                        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                                        require(!(uint48(storage_map_f[var_a] / 0x010000000000000000000000000000000000000000000000000000) < block.timestamp), CustomError_c022e837());
                                        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                                        require(!(uint48(storage_map_f[var_a] / 0x010000000000000000000000000000000000000000000000000000) < block.timestamp), CustomError_c022e837());
                                        require(!(0 < storage_map_f[var_a]), CustomError_c022e837());
                                        var_a = address(arg2 + 0x20);
                                        require(!(0 < 0), CustomError_c022e837());
                                        var_a = keccak256(var_a);
                                        require(address(var_n) - (address(var_n)), CustomError_c022e837());
                                        var_a = address(var_i);
                                        require(!(0x01 > 0x01), CustomError_c022e837());
                                        require(!(0x01 > 0xffffffffffffffff), CustomError_c022e837());
                                        require(!0x01, CustomError_c022e837());
                                        require(!(0 < 0), CustomError_c022e837());
                                        var_a = address(var_i);
                                        var_c = var_c + (0x20 + (0x20 * storage_map_f[var_a]));
                                        require(!storage_map_f[var_a], CustomError_c022e837());
                                        require((var_c + 0x20) + (0x20 * storage_map_f[var_a]) > (0x20 + (var_c + 0x20)), CustomError_c022e837());
                                        require(bytes1(storage_map_u[var_a]), CustomError_c022e837());
                                        require(!(uint48(storage_map_f[var_a] / 0x010000000000000000000000000000000000000000000000000000) < block.timestamp), CustomError_c022e837());
                                        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                                        storage_map_g[var_a] = uint248(storage_map_g[var_a]);
                                        require(!(uint48(storage_map_f[var_a] / 0x010000000000000000000000000000000000000000000000000000) < block.timestamp), CustomError_c022e837());
                                    }
                                }
                                require(!(0 < storage_map_f[var_a]), CustomError_c022e837());
                            }
                            var_c = 0x40 + var_c;
                            require(address(var_n) - (address(var_n)), CustomError_c022e837());
                            var_c = 0x40 + var_c;
                            require(!(var_q - (var_r) > (var_q)), CustomError_c022e837());
                            var_c = 0x40 + var_c;
                            require(!(0 > (var_q - (var_r) + 0)), CustomError_c022e837());
                        }
                        require(0, CustomError_c022e837());
                    }
                }
                var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                storage_map_g[var_a] = uint248(storage_map_g[var_a]);
                require(0, CustomError_c022e837());
            }
        }
        var_c = ((0x20 + var_c) + 0x40) + 0x20;
        return abi.encodePacked(0x20, var_c.length, 0);
    }
    
    /// @custom:selector    0x7ea0b859
    /// @custom:signature   getSessionKeyDisablers() public view returns (bytes memory)
    function getSessionKeyDisablers() public view returns (bytes memory) {
        var_a = var_a;
        if (!storage_map_f[var_a] > 0xffffffffffffffff) {
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            uint256 var_e = var_e + (0x20 + (0x20 * storage_map_f[var_a]));
            if (!storage_map_f[var_a]) {
                if (!0 < storage_map_f[var_a]) {
                    var_a = var_a;
                    if (0 < (storage_map_k[var_a])) {
                        return abi.encodePacked(0x20, var_e.length);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x91d14854
    /// @custom:signature   hasRole(bytes32 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function hasRole(bytes32 arg0, address arg1) public view returns (bool) {
        require(arg1 == (address(arg1)));
        var_a = address(arg1);
        return !(!bytes1(storage_map_f[var_a]));
    }
    
    /// @custom:selector    0x495079a0
    /// @custom:signature   Unresolved_495079a0(uint256 arg0, uint256 arg1, address arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_495079a0(uint256 arg0, uint256 arg1, address arg2) public view {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(address(resourceLockValidator));
        require(!(((0x04 + arg0) + 0x20) + (arg0) - ((0x04 + arg0) + 0x20)) < 0x20);
        require(!(arg0 + 0x20) > 0xffffffffffffffff);
        require(!(((0x04 + arg0) + 0x20) + (arg0) - (((0x04 + arg0) + 0x20) + (arg0 + 0x20))) < 0x0100);
        require(!((var_a + 0x0100) < var_a) | ((var_a + 0x0100) > 0xffffffffffffffff));
        require(((arg0 + 0x20) + (arg0 + 0x20) + 0x20) == (address((arg0 + 0x20) + (arg0 + 0x20) + 0x20)));
    }
    
    /// @custom:selector    0x4ce7e9aa
    /// @custom:signature   Unresolved_4ce7e9aa(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_4ce7e9aa(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x3c65991f
    /// @custom:signature   emergencyDisableSessionKey(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function emergencyDisableSessionKey(address arg0) public payable {
        require(arg0 == (address(arg0)));
        var_a = address(msg.sender);
        require(bytes1(storage_map_f[var_a]), CustomError_c2b01d0d());
        var_a = address(arg0);
        require(!(address(storage_map_f[var_a])), CustomError_c2b01d0d());
        var_a = address(arg0);
        require(!(!uint48(storage_map_f[var_a] / 0x010000000000000000000000000000000000000000000000000000)), CustomError_c2b01d0d());
        var_a = address(arg0);
        storage_map_f[var_a] = 0;
        storage_map_g[var_a] = uint248(storage_map_g[var_a]);
        storage_map_f[var_a] = 0;
        var_a = keccak256(var_a);
        require(!(keccak256(var_a) + (0x03 * storage_map_f[var_a]) > keccak256(var_a)), CustomError_c2b01d0d());
        var_a = address(arg0);
        storage_map_f[var_a] = uint96(storage_map_f[var_a]);
        var_a = address(storage_map_f[var_a]);
        require(!(0 < storage_map_f[var_a]), CustomError_c2b01d0d());
        require(0 < storage_map_f[var_a], CustomError_c2b01d0d());
        var_a = keccak256(var_a);
        require(address(storage_map_q[var_a]) - (address(arg0)), CustomError_c2b01d0d());
        require(!((storage_map_f[var_a] - 0x01) > storage_map_f[var_a]), CustomError_c2b01d0d());
        require((storage_map_f[var_a] - 0x01) < storage_map_f[var_a], CustomError_c2b01d0d());
        var_a = keccak256(var_a);
        require(0 < storage_map_f[var_a], CustomError_c2b01d0d());
        var_a = keccak256(var_a);
        storage_map_q[var_a] = (address(storage_map_j[var_a] / 0x01) * 0x01) | (uint96(storage_map_q[var_a]));
        require(storage_map_f[var_a], CustomError_c2b01d0d());
        var_a = keccak256(var_a);
        storage_map_v[storage_map_f[var_a] + keccak256(var_a)] = uint96(storage_map_v[storage_map_f[var_a] + keccak256(var_a)]);
        storage_map_f[var_a] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + storage_map_f[var_a];
        emit CredibleAccountModule_SessionKeyDisabled(address(arg0), address(storage_map_f[var_a]));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        emit CredibleAccountModule_SessionKeyDisabled(address(arg0), address(storage_map_f[var_a]));
    }
    
    /// @custom:selector    0xcd3e8697
    /// @custom:signature   hasSessionKeyDisablerRole(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function hasSessionKeyDisablerRole(address arg0) public view returns (bool) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_f[var_a]));
    }
    
    /// @custom:selector    0xa3246ad3
    /// @custom:signature   getRoleMembers(bytes32 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getRoleMembers(bytes32 arg0) public view returns (bytes memory) {
        uint256 var_a = arg0;
        uint256 var_c = var_c + (0x20 + (0x20 * (storage_map_k[var_a])));
        require(!storage_map_k[var_a]);
        var_a = 0 + keccak256(var_a);
        require((0x20 + var_c) + (0x20 * (storage_map_k[var_a])) > (0x20 + (0x20 + var_c)));
        return abi.encodePacked(0x20, var_c.length);
    }
    
    /// @custom:selector    0x9010d07c
    /// @custom:signature   getRoleMember(bytes32 arg0, uint256 arg1) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function getRoleMember(bytes32 arg0, uint256 arg1) public view returns (address) {
        uint256 var_a = arg0;
        require(arg1 < (storage_map_k[var_a]));
        var_a = 0 + keccak256(var_a);
        return address(storage_map_w[var_a]);
    }
    
    /// @custom:selector    0xd60b347f
    /// @custom:signature   isInitialized(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isInitialized(address arg0) public view returns (bool) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        require(!bytes1(storage_map_f[var_a]));
        var_a = address(arg0);
        return !(!bytes1(storage_map_f[var_a] / 0x0100));
        return !(!bytes1(storage_map_f[var_a]));
    }
    
    /// @custom:selector    0x40d69b55
    /// @custom:signature   Unresolved_40d69b55(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_40d69b55(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
}