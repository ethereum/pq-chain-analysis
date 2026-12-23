// heimdall 0.9.2 (decompile), runtime code of 0x23c5a1bc3970e60d40d87279f438f3845b1f8f1d, read at block 26,680,000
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
    uint256 public constant DOMAIN = 62108166086183676940961033218277000894858881923149648462084120082782793741848;
    uint256 public constant MAX_PROOF_NODES = 16;
    uint256 public constant V0 = 995169462741195338630325099239900609258831533138;
    uint256 public constant SNPAD = 680158175165948392996790452935679801408390436981;
    uint256 public constant MIN_SNP_TIMESTAMP = 1791222698;
    uint256 public constant SNP_VAULT_CODEHASH = 77555612212347930339060404051151701034348043051671328536533193008216189356531;
    uint256 public constant USDC = 917551056842671309452305380979543736893630245704;
    uint256 public constant TIP_CAP = 1000000000;
    uint256 public constant V1 = 1207003126514856185043143566182082793091719006088;
    uint256 public constant WETH = 1097077688018008265106216665536940668749033598146;
    uint256 public constant MAX_TICK_DEVIATION = 150;
    uint256 public constant unresolved_21b792fe = 417526794297842219991483424646589029438349655630;
    uint256 public constant QUORUM = 3;
    uint256 public constant snpVault = 154805189106066387459318078154902597174379302298;
    uint256 public constant SNP_CHAIN_ID = 4744;
    uint256 public constant FEE_GAS_OVERHEAD = 200000;
    uint256 public constant admin = 409630803341149304471150235347123032180877865788;
    uint256 public constant V2 = 1330252988553736812777729388256956819693457623040;
    uint256 public constant MIN_SNP_BLOCK = 3927114;
    uint256 public constant POOL_WETH_USDC = 1280715966616567847569911435392374870614587118495;
    uint256 public constant PAUSE_COOLDOWN = 604800;
    uint256 public constant DEST_CHAIN_ID = 1;
    uint256 public constant V3 = 1365752523826332105792436564775137070200343063551;
    uint256 public constant TWAP_WINDOW = 1800;
    uint256 public constant MAX_PAUSE = 2592000;
    uint256 public constant MAX_TIP_CAP = 100000000000;
    uint256 public constant unresolved_347de8a6 = 300;
    
    uint64 public claimedNonceBound;
    mapping(bytes32 => bytes32) storage_map_g;
    address public guardian;
    uint256 public pausedUntil;
    uint256 public unresolved_5465c52c;
    uint256 public unresolved_cdba646a;
    uint256 public totalReleased;
    uint256 public reserveFloor;
    address public operator;
    uint256 public guardianPauseAllowedAt;
    
    event ReserveFloorSet(uint256);
    event Rescued(address, uint256);
    event GuardianSet(address);
    event OperatorSet(address);
    error DeadlineNotPassed();
    event Unpaused(address);
    event Paused(address, uint256);
    
    /// @custom:selector    0x136439dd
    /// @custom:signature   pause(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function pause(uint256 arg0) public payable {
        require(msg.sender == (address(guardian)), CustomError_ef6d0f02());
        require(!(arg0 > 0x278d00), CustomError_2d0e7c62());
        require(!(block.timestamp > (arg0 + block.timestamp)), CustomError_40445cac());
        require(!(block.timestamp < unresolved_5465c52c), CustomError_40445cac());
        require(!(!block.timestamp < pausedUntil), CustomError_40445cac());
        require(!(block.timestamp < guardianPauseAllowedAt), CustomError_40445cac());
        if (!(arg0 + block.timestamp) > unresolved_5465c52c) {
            require(!(arg0 + block.timestamp) > unresolved_5465c52c);
            emit Paused(msg.sender, pausedUntil);
            pausedUntil = arg0 + block.timestamp;
            emit Paused(msg.sender, pausedUntil);
            require(!(arg0 + block.timestamp) > pausedUntil);
            pausedUntil = unresolved_5465c52c;
            emit Paused(msg.sender, pausedUntil);
            emit Paused(msg.sender, pausedUntil);
            require(!unresolved_5465c52c > pausedUntil);
        }
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   unpause() public payable
    function unpause() public payable {
        require(0x47c07b022033d7b76c33757c4bbdb55e4c96b33c == msg.sender, CustomError_7bfa4b9f());
        pausedUntil = block.timestamp;
        unresolved_cdba646a = block.timestamp;
        emit Unpaused(msg.sender);
    }
    
    /// @custom:selector    0x7a4e4ecf
    /// @custom:signature   rescue(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function rescue(address arg0, uint256 arg1) public payable {
        require(arg0 == (address(arg0)));
        require(0x47c07b022033d7b76c33757c4bbdb55e4c96b33c == msg.sender, CustomError_e8034176());
        require(address(arg0) - 0x772358ef6ed3e18bde1263f7d229601c5fa81875, CustomError_e8034176());
        emit Rescued(address(arg0), arg1);
        var_b = 0x47c07b022033d7b76c33757c4bbdb55e4c96b33c;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(var_b); // call
        uint256 var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!(((var_d + ret0.length) - var_d) < 0x20), CustomError_045c4b02());
        require(var_d.length == var_d.length, CustomError_045c4b02());
        require(var_d.length, CustomError_045c4b02());
    }
    
    /// @custom:selector    0xb3ab15fb
    /// @custom:signature   setOperator(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setOperator(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(0x47c07b022033d7b76c33757c4bbdb55e4c96b33c == msg.sender, CustomError_39a9b74e());
        require(address(arg0) - 0x47c07b022033d7b76c33757c4bbdb55e4c96b33c, CustomError_39a9b74e());
        require(address(arg0) - (address(guardian)), CustomError_8d33e594());
        operator = (address(arg0)) | (uint96(operator));
        emit OperatorSet(address(arg0));
    }
    
    /// @custom:selector    0xcc3c0f06
    /// @custom:signature   claimed(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function claimed(bytes32 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_g[var_b]));
    }
    
    /// @custom:selector    0xfa461e33
    /// @custom:signature   Unresolved_fa461e33(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_fa461e33(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(!arg2 > 0xffffffffffffffff);
        require(!(arg2) > 0xffffffffffffffff);
        require(!(address(transient[0])), CustomError_dab1e993());
        require(!(!(address(transient[0])) == msg.sender), CustomError_dab1e993());
        require(address(transient[0]) == 0x49228c8a08fe69bd34228491e4ae712dfd6c3e4e, CustomError_21329857());
        require(0x01, CustomError_21329857());
        require(!(arg1 > 0), CustomError_21329857());
        require(!(!arg1 == transient[0x01]), CustomError_21329857());
        address var_b = address(transient[0]);
        (bool success, bytes memory ret0) = address(0x772358ef6ed3e18bde1263f7d229601c5fa81875).Unresolved_a9059cbb(var_b); // call
        uint256 var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!(((var_d + ret0.length) - var_d) < 0x20), CustomError_90b8ec18());
        require(var_d.length == var_d.length, CustomError_90b8ec18());
        require(var_d.length, CustomError_90b8ec18());
        require(!(!arg1 > 0), CustomError_21329857());
        if (0) {
        }
        require(!(!address(transient[0])), CustomError_dab1e993());
    }
    
    /// @custom:selector    0x8a0dac4a
    /// @custom:signature   setGuardian(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setGuardian(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(0x47c07b022033d7b76c33757c4bbdb55e4c96b33c == msg.sender, CustomError_8d09c214());
        require(address(arg0), CustomError_8d09c214());
        require(address(arg0) - 0x47c07b022033d7b76c33757c4bbdb55e4c96b33c, CustomError_8d09c214());
        require(address(arg0) - (address(operator)), CustomError_8d33e594());
        guardian = (address(arg0)) | (uint96(guardian));
        emit GuardianSet(address(arg0));
    }
    
    /// @custom:selector    0xabf5e67e
    /// @custom:signature   Unresolved_abf5e67e(uint256 arg0, address arg1, uint256 arg2, bool arg3, uint64 arg4, uint256 arg5, uint256 arg6) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg7 ["uint64", "bytes8", "int64"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    function Unresolved_abf5e67e(uint256 arg0, address arg1, uint256 arg2, bool arg3, uint64 arg4, uint256 arg5, uint256 arg6) public view {
        require(!arg9 > 0xffffffffffffffff);
        require(!arg10 > 0xffffffffffffffff);
        require(!(arg10) > 0xffffffffffffffff);
        require(!(tx.origin == msg.sender), CustomError_73567ccf());
        require(!(!tx.origin == msg.sender), CustomError_73567ccf());
        require(!0x20 < 0x20);
        require(arg3 == (bytes1(arg3)));
        require(bytes1(arg3) == 0x01);
        require(!0x20 < 0x20);
        require(arg7 == (uint64(arg7)));
        require(block.timestamp < (uint64(arg7)), CustomError_bc1a3b96());
        require(!(arg10 > 0x41), CustomError_bc1a3b96());
        require(!(block.timestamp < pausedUntil), CustomError_1309a563());
        require(!((var_b + 0x0120) < var_b) | ((var_b + 0x0120) > 0xffffffffffffffff));
        require(arg0 == (uint64(arg0)));
        require(arg1 == (address(arg1)));
        require(arg3 == (bytes1(arg3)));
        require(!address(msg.sender).code.length, CustomError_73567ccf());
    }
    
    /// @custom:selector    0x1b1710f8
    /// @custom:signature   Unresolved_1b1710f8(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_1b1710f8(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view {
        require(!arg1 > 0xffffffffffffffff);
        require(0x47c07b022033d7b76c33757c4bbdb55e4c96b33c == msg.sender, CustomError_1309a563());
        require(!(!0x47c07b022033d7b76c33757c4bbdb55e4c96b33c == msg.sender), CustomError_1309a563());
        require(!(block.timestamp < unresolved_cdba646a), CustomError_1309a563());
        require(!block.timestamp < pausedUntil);
        require(0x47c07b022033d7b76c33757c4bbdb55e4c96b33c == msg.sender);
        require(0 - arg0);
        require(!(arg1 + (arg1)) > 0xffffffffffffffff);
        require(!(arg1 + (arg1 + 0x20)) > 0xffffffffffffffff);
        require(!(arg1 + (arg1 + 0x20)) < 0x03);
        require(!0 < (arg1 + (arg1 + 0x20)));
        require(0 < (arg1 + (arg1 + 0x20)));
        require(!((0x20 + (arg1 + (arg1 + 0x20))) + ((0x20 + (arg1 + (arg1 + 0x20))) + 0)) > 0xffffffffffffffff);
        require((0x20 + (arg1 + (arg1 + 0x20))) + ((0x20 + (arg1 + (arg1 + 0x20))) + 0) == 0x41);
        require(!0 > 0x20);
        require(!0x20 > ((0x20 + (arg1 + (arg1 + 0x20))) + ((0x20 + (arg1 + (arg1 + 0x20))) + 0)));
        require(!0x20 < 0x20);
        require(!0x20 > 0x40);
        require(!0x40 > ((0x20 + (arg1 + (arg1 + 0x20))) + ((0x20 + (arg1 + (arg1 + 0x20))) + 0)));
        require(!0x20 < 0x20);
        require(0x40 < ((0x20 + (arg1 + (arg1 + 0x20))) + ((0x20 + (arg1 + (arg1 + 0x20))) + 0)));
        require(!((0x40 + (0x20 + ((0x20 + (arg1 + (arg1 + 0x20))) + ((0x20 + (arg1 + (arg1 + 0x20))) + 0)))) >> 0xf8) < 0x1b);
        require(!(0x1b + (bytes1((0x40 + (0x20 + ((0x20 + (arg1 + (arg1 + 0x20))) + ((0x20 + (arg1 + (arg1 + 0x20))) + 0)))) >> 0xf8))) > 0xff);
        require(0x40 < ((0x20 + (arg1 + (arg1 + 0x20))) + ((0x20 + (arg1 + (arg1 + 0x20))) + 0)));
        require(!((0x40 + (0x20 + ((0x20 + (arg1 + (arg1 + 0x20))) + ((0x20 + (arg1 + (arg1 + 0x20))) + 0)))) >> 0xf8) < 0x1b);
        require(!(0x1b + (bytes1((0x40 + (0x20 + ((0x20 + (arg1 + (arg1 + 0x20))) + ((0x20 + (arg1 + (arg1 + 0x20))) + 0)))) >> 0xf8))) > 0xff);
        require(!0x20 > 0x40);
        require(!0x40 > ((0x20 + (arg1 + (arg1 + 0x20))) + ((0x20 + (arg1 + (arg1 + 0x20))) + 0)));
        require(!0x20 < 0x20);
        require(0x40 < ((0x20 + (arg1 + (arg1 + 0x20))) + ((0x20 + (arg1 + (arg1 + 0x20))) + 0)));
        require(!((0x40 + (0x20 + ((0x20 + (arg1 + (arg1 + 0x20))) + ((0x20 + (arg1 + (arg1 + 0x20))) + 0)))) >> 0xf8) < 0x1b);
        require(!(0x1b + (bytes1((0x40 + (0x20 + ((0x20 + (arg1 + (arg1 + 0x20))) + ((0x20 + (arg1 + (arg1 + 0x20))) + 0)))) >> 0xf8))) > 0xff);
        require(0x40 < ((0x20 + (arg1 + (arg1 + 0x20))) + ((0x20 + (arg1 + (arg1 + 0x20))) + 0)));
        require(!((0x40 + (0x20 + ((0x20 + (arg1 + (arg1 + 0x20))) + ((0x20 + (arg1 + (arg1 + 0x20))) + 0)))) >> 0xf8) < 0x1b);
        require(!(0x1b + (bytes1((0x40 + (0x20 + ((0x20 + (arg1 + (arg1 + 0x20))) + ((0x20 + (arg1 + (arg1 + 0x20))) + 0)))) >> 0xf8))) > 0xff);
        var_b = 0x40 + var_b;
        require(0 - var_b.length, CustomError_66c94485());
        var_b = 0x40 + var_b;
        require(0 - (var_r), CustomError_66c94485());
        require(var_s > 0x7f, CustomError_66c94485());
        require(var_s > 0xb7, CustomError_66c94485());
        require(var_s > 0xbf, CustomError_66c94485());
        require(var_s > 0xf7, CustomError_66c94485());
        require(!((var_s - 0xf7) > (var_s)), CustomError_66c94485());
        require(var_r > (var_s - 0xf7), CustomError_66c94485());
        require(0 - (bytes1(var_t)), CustomError_66c94485());
        require(var_t >> (0x0100 - ((var_s - 0xf7) * 0x08)) > 0x37, CustomError_66c94485());
        require(!((var_s - 0xf7) > (var_t >> (0x0100 - ((var_s - 0xf7) * 0x08)) + (var_s - 0xf7))), CustomError_66c94485());
        require(var_b.length > (var_u >> (0x0100 - ((var_v - 0xf7) * 0x08)) + (var_v - 0xf7)), CustomError_66c94485());
        require(!(0 > 0x01), CustomError_4b9c6abe());
        require(0 == 0x01, CustomError_4b9c6abe());
        require(!(block.timestamp < pausedUntil), CustomError_1309a563());
        require(!(!msg.sender == (address(operator))), CustomError_bca4d0d4());
    }
    
    /// @custom:selector    0xf0c51931
    /// @custom:signature   Unresolved_f0c51931(uint64 arg0, address arg1, uint256 arg2, bool arg3, uint256 arg4) public view
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_f0c51931(uint64 arg0, address arg1, uint256 arg2, bool arg3, uint256 arg4) public view {
        require(!arg9 > 0xffffffffffffffff);
        require(!0x20 < 0x20);
        require(arg3 == (bytes1(arg3)));
        require(bytes1(arg3) == 0, CustomError_2a580d6d());
        require(!(block.timestamp < pausedUntil), CustomError_1309a563());
        require(!((var_b + 0x0120) < var_b) | ((var_b + 0x0120) > 0xffffffffffffffff));
        require(arg0 == (uint64(arg0)));
        require(arg1 == (address(arg1)));
        require(arg3 == (bytes1(arg3)));
    }
    
    /// @custom:selector    0x66273772
    /// @custom:signature   Unresolved_66273772(uint64 arg0, address arg1, uint256 arg2, bool arg3, uint64 arg4, uint256 arg5) public view
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg7 ["uint64", "bytes8", "int64"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_66273772(uint64 arg0, address arg1, uint256 arg2, bool arg3, uint64 arg4, uint256 arg5) public view {
        require(!arg9 > 0xffffffffffffffff);
        require(!0x20 < 0x20);
        require(arg3 == (bytes1(arg3)));
        require(bytes1(arg3) == 0x01);
        require(!0x20 < 0x20);
        require(arg7 == (uint64(arg7)));
        require(!(block.timestamp < (uint64(arg7))), CustomError_2eb35430());
        require(!(block.timestamp < pausedUntil), CustomError_1309a563());
        require(!((var_b + 0x0120) < var_b) | ((var_b + 0x0120) > 0xffffffffffffffff));
        require(arg0 == (uint64(arg0)));
        require(arg1 == (address(arg1)));
        require(arg3 == (bytes1(arg3)));
    }
    
    /// @custom:selector    0x1e1fe5d4
    /// @custom:signature   setReserveFloor(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setReserveFloor(uint256 arg0) public payable {
        require(0x47c07b022033d7b76c33757c4bbdb55e4c96b33c == msg.sender, CustomError_7bfa4b9f());
        reserveFloor = arg0;
        emit ReserveFloorSet(arg0);
    }
    
    /// @custom:selector    0xe3c32a49
    /// @custom:signature   Unresolved_e3c32a49(uint256 arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_e3c32a49(uint256 arg0, uint256 arg1, uint256 arg2) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(!arg2 > 0xffffffffffffffff);
    }
}