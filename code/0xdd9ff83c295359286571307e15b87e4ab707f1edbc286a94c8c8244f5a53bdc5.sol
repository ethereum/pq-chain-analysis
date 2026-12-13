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
    uint256 public constant BLOCKS_PER_READJUSTMENT = 2048;
    uint256 public constant FLEX_MINT_TYPEHASH = 7270974233482209710130776852946491216827268519840222327775970697957372925426;
    uint256 public constant INITIAL_REWARD = 100000000000000000000;
    uint256 public constant MAXIMUM_TARGET = 27606985387162255149739023449108101809804435888681546220650096895197184;
    uint256 public constant MINIMUM_TARGET = 65536;
    uint256 public constant REGISTER_FLEX_USER_TYPEHASH = 2448712627575271656242700031006173255126042351591311897987354484008593971360;
    uint256 public constant SIGNATURE_VALIDITY = 3600;
    uint256 public constant TARGET_BLOCKS_PER_PERIOD = 81920;
    uint256 public constant unresolved_3644e515 = 103451721098343859657272368612830723313403494340650875517842131524422794923679;
    uint256 public constant unresolved_c7977be7 = 63076024560530113402979550242307453568063438748328787417531900361828837441551;
    
    address public unresolved_fc0c546a; // storage slot: 0x00
    bytes32 store_w; // storage slot: 0x00
    uint8 store_p; // storage slot: 0x00
    address public unresolved_238ac933; // storage slot: 0x01
    bytes32 store_x; // storage slot: 0x01
    address public unresolved_8da5cb5b; // storage slot: 0x02
    bytes32 store_y; // storage slot: 0x02
    bytes32 store_j; // storage slot: 0x03
    bytes32 store_a; // storage slot: 0x04
    bytes32 store_g; // storage slot: 0x05
    uint256 public flexMintCount; // storage slot: 0x06
    uint256 public rewardEra; // storage slot: 0x07
    bytes32 store_n; // storage slot: 0x08
    uint256 store_c; // storage slot: 0x09
    uint256 public tokensDistributed; // storage slot: 0x0a
    bytes32 store_m; // storage slot: 0x0b
    uint256 public flexTokensDistributed; // storage slot: 0x0c
    bytes32 store_u; // storage slot: 0x0d
    bytes32 store_s; // storage slot: 0x0e
    address public lastRewardTo; // storage slot: 0x0f
    bytes32 store_v; // storage slot: 0x0f
    uint256 public lastRewardAmount; // storage slot: 0x10
    uint256 public flexUserCount; // storage slot: 0x13
    
    mapping(address => bytes32) storage_map_e; // storage slot: 0x11
    mapping(uint256 => bytes32) storage_map_q; // storage slot: 0x12
    
    error TokenAlreadySet();
    event Event_8be0079c();
    event FlexUserDeregistered(address, uint256);
    event FlexUserRegistered(address, uint256);
    event SignerUpdated(address, address);
    event TokenSet(address, uint256);
    
    /// @custom:selector    0x8ae0368b
    /// @custom:signature   challengeNumber() public view returns (uint256)
    function challengeNumber() public view returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_a;
    }
    
    /// @custom:selector    0x9d7a7cc6
    /// @custom:signature   checkMintSolution(uint256 arg0, address arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function checkMintSolution(uint256 arg0, address arg1) public view {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg1 - arg1));
        require(unresolved_fc0c546a, CustomError_4b62f013());
    }
    
    /// @custom:selector    0xcaa7a158
    /// @custom:signature   currentMiningReward() public view returns (uint256)
    function currentMiningReward() public view returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_c;
    }
    
    /// @custom:selector    0xfd32ed49
    /// @custom:signature   deregisterFlexUser(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function deregisterFlexUser(address arg0) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_82b42900());
        require(storage_map_e[arg0].field_0, CustomError_d6260de9());
        storage_map_e[arg0] = storage_map_e[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        flexUserCount += type(uint256).max;
        emit FlexUserDeregistered(arg0, block.timestamp);
    }
    
    /// @custom:selector    0x829965cc
    /// @custom:signature   epochCount() public view returns (uint256)
    function epochCount() public view returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_g;
    }
    
    /// @custom:selector    0x855c2560
    /// @custom:signature   flexUsers(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function flexUsers(address arg0) public view returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_e[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x4ef37628
    /// @custom:signature   getChallengeNumber() public view returns (uint256)
    function getChallengeNumber() public view returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_a;
    }
    
    /// @custom:selector    0x17da485f
    /// @custom:signature   getMiningDifficulty() public view returns (uint256)
    function getMiningDifficulty() public view returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        if (store_j) {
            return 0x040000000000000000000000000000000000000000000000000000000000 / store_j;
        }
    }
    
    /// @custom:selector    0x490203a7
    /// @custom:signature   getMiningReward() public view returns (uint256)
    function getMiningReward() public view returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_c;
    }
    
    /// @custom:selector    0x08cd8d84
    /// @custom:signature   getMiningStats() public payable returns (bool)
    function getMiningStats() public payable returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        if (!(var_a + 0x0280 > 0xffffffffffffffff | var_a + 0x0280 < var_a)) {
            uint256 var_a = var_a + 0x0280;
            require(unresolved_fc0c546a, CustomError_4b62f013());
            (bool success, bytes memory ret0) = address(unresolved_fc0c546a).MAXIMUM_SUPPLY(); // staticcall
            require(success);
            if (!success) {
                (bool success, bytes memory ret0) = address(unresolved_fc0c546a).Unresolved_70a08231(address(this)); // staticcall
                require(success);
                if (success) {
                    if (!(var_a + 0x20 > 0xffffffffffffffff | var_a + 0x20 < var_a)) {
                        uint256 var_a = var_a + 0x20;
                        require(var_a + 0x20 - var_a >= 0x20);
                        if (store_j && (!tokensDistributed | 0x64 == tokensDistributed * 0x64 / tokensDistributed && (0 && 0x0800 - (store_g & 0x07ff) <= 0x0800))) {
                            return abi.encodePacked(var_z, var_ac, var_ae, var_ag, var_ai, var_ak, var_am, var_ao, var_aq, var_as, var_au, var_aw, var_ay, var_ba, var_bc, var_be, var_be, var_be, var_be, var_bm);
                        }
                    }
                } else {
                    if (store_j && (!tokensDistributed | 0x64 == tokensDistributed * 0x64 / tokensDistributed && (0 && 0x0800 - (store_g & 0x07ff) <= 0x0800))) {
                        return abi.encodePacked(var_z, var_ac, var_ae, var_ag, var_ai, var_ak, var_am, var_ao, var_aq, var_as, var_au, var_aw, var_ay, var_ba, var_bc, var_be, address(var_bg), address(var_bi), address(var_bk), var_bm);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x32e99708
    /// @custom:signature   getMiningTarget() public view returns (uint256)
    function getMiningTarget() public view returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_j;
    }
    
    /// @custom:selector    0xabd70aa2
    /// @custom:signature   getPoolBalance() public payable returns (uint256)
    function getPoolBalance() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(unresolved_fc0c546a, CustomError_4b62f013());
        (bool success, bytes memory ret0) = address(unresolved_fc0c546a).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        if (success) {
            if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                uint256 var_d = var_d + 0x20;
                require(var_d + 0x20 - var_d >= 0x20);
                return var_g;
            }
        } else {
            return 0;
        }
    }
    
    /// @custom:selector    0x0229c624
    /// @custom:signature   isFlexUser(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isFlexUser(address arg0) public view returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_e[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0xb90665e5
    /// @custom:signature   isNonceUsed(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function isNonceUsed(bytes32 arg0) public view returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        var_c = storage_map_q[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x9ee7138c
    /// @custom:signature   isTokenSet() public view returns (bool)
    function isTokenSet() public view returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_p;
    }
    
    /// @custom:selector    0x163aa00d
    /// @custom:signature   lastRewardEthBlockNumber() public view returns (uint256)
    function lastRewardEthBlockNumber() public view returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_s;
    }
    
    /// @custom:selector    0xcb9ae707
    /// @custom:signature   latestDifficultyPeriodStarted() public view returns (uint256)
    function latestDifficultyPeriodStarted() public view returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_u;
    }
    
    /// @custom:selector    0x4fa972e1
    /// @custom:signature   maxSupplyForEra() public view returns (uint256)
    function maxSupplyForEra() public view returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_n;
    }
    
    /// @custom:selector    0x8a769d35
    /// @custom:signature   miningTarget() public view returns (uint256)
    function miningTarget() public view returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_j;
    }
    
    /// @custom:selector    0x062712eb
    /// @custom:signature   mintFlex(address arg0, uint256 arg1, uint256 arg2, bytes32 arg3, uint8 arg4, bytes32 arg5, bytes32 arg6) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function mintFlex(address arg0, uint256 arg1, uint256 arg2, bytes32 arg3, uint8 arg4, bytes32 arg5, bytes32 arg6) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0xe0);
        require(!(arg0 - arg0));
        require(!(arg4 - uint8(arg4)));
        require(unresolved_fc0c546a, CustomError_4b62f013());
        if (block.timestamp <= block.timestamp + 0x0e10 && arg2 > block.timestamp + 0x0e10) {
            if (!0) {
                require(storage_map_e[msg.sender].field_0, CustomError_d6260de9());
                require(arg0, CustomError_d92e233d());
                require(arg1, CustomError_bc6072f1());
                require(block.timestamp <= arg2, CustomError_0819bdcd());
                if (block.timestamp <= block.timestamp + 0x0e10) {
                    require(arg2 <= block.timestamp + 0x0e10, CustomError_48f0fae6());
                    if (storage_map_q[arg3].field_0) {
                        revert CustomError_1fb09b80();
                    } else {
                        revert CustomError_8baa579f();
                    }
                }
            } else {
                storage_map_q[arg3] = storage_map_q[arg3] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
                if (tokensDistributed <= tokensDistributed + arg1) {
                    require(rewardEra < 0x07, CustomError_5ac84b18());
                    if (rewardEra >= 0x07) {
                        if (tokensDistributed <= tokensDistributed + arg1) {
                            require(store_n >= tokensDistributed + arg1, CustomError_bc6072f1());
                            (bool success, bytes memory ret0) = address(unresolved_fc0c546a).Unresolved_70a08231(address(this)); // staticcall
                            require(success);
                            if (!success) {
                                require(0 >= arg1, CustomError_bc6072f1());
                                (bool success, bytes memory ret0) = address(unresolved_fc0c546a).Unresolved_a9059cbb(var_m); // call
                                require(success);
                                if (success) {
                                    if (!(var_g + 0x20 > 0xffffffffffffffff | var_g + 0x20 < var_g)) {
                                        uint256 var_g = var_g + 0x20;
                                        require(var_g + 0x20 - var_g >= 0x20);
                                        require(var_h - var_h, "Transfer failed");
                                    }
                                } else {
                                    require(0, "Transfer failed");
                                    tokensDistributed += arg1;
                                    flexTokensDistributed += arg1;
                                    flexMintCount += 0x01;
                                    store_v = store_v & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | var_m;
                                    lastRewardAmount = arg1;
                                    store_s = block.number;
                                }
                            }
                        }
                    } else {
                        rewardEra += 0x01;
                        store_c = store_c >> 0x01;
                        (bool success, bytes memory ret0) = address(unresolved_fc0c546a).MAXIMUM_SUPPLY(); // staticcall
                        require(success);
                        if (success && !(var_g + 0x20 > 0xffffffffffffffff | var_g + 0x20 < var_g)) {
                            uint256 var_g = var_g + 0x20;
                            require(var_g + 0x20 - var_g < 0x20);
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xb723b34e
    /// @custom:signature   mintTo(uint256 arg0, address arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function mintTo(uint256 arg0, address arg1) public view {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg1 - arg1));
        require(unresolved_fc0c546a, CustomError_4b62f013());
        require(arg1, CustomError_d92e233d());
    }
    
    /// @custom:selector    0xf94ba5a0
    /// @custom:signature   powTokensDistributed() public view returns (uint256)
    function powTokensDistributed() public view returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_m;
    }
    
    /// @custom:selector    0x3ddd9454
    /// @custom:signature   registerFlexUser(address arg0, uint256 arg1, bytes32 arg2, uint8 arg3, bytes32 arg4, bytes32 arg5) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function registerFlexUser(address arg0, uint256 arg1, bytes32 arg2, uint8 arg3, bytes32 arg4, bytes32 arg5) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0xc0);
        require(!(arg0 - arg0));
        require(!(arg3 - uint8(arg3)));
        require(unresolved_fc0c546a, CustomError_4b62f013());
        if (block.timestamp <= block.timestamp + 0x0e10 && arg1 > block.timestamp + 0x0e10) {
            if (!0) {
                require(arg0, CustomError_d92e233d());
                require(!storage_map_e[arg0].field_0, CustomError_3a81d6fc());
                require(block.timestamp <= arg1, CustomError_0819bdcd());
                if (block.timestamp <= block.timestamp + 0x0e10) {
                    require(arg1 <= block.timestamp + 0x0e10, CustomError_48f0fae6());
                    if (storage_map_q[arg2].field_0) {
                        revert CustomError_1fb09b80();
                    } else {
                        revert CustomError_8baa579f();
                    }
                }
            } else {
                storage_map_q[arg2] = storage_map_q[arg2] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
                storage_map_e[var_f] = storage_map_e[var_f] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
                flexUserCount += 0x01;
                emit FlexUserRegistered(var_f, block.timestamp);
            }
        }
    }
    
    /// @custom:selector    0x144fa6d7
    /// @custom:signature   Unresolved_144fa6d7(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_144fa6d7(address arg0) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_82b42900());
        require(arg0, CustomError_d92e233d());
        require(!store_p, CustomError_e22d1c9e());
        store_w = store_w & 0xffffffffffffffffffffff000000000000000000000000000000000000000000 | arg0 | 0x010000000000000000000000000000000000000000;
        emit TokenSet(arg0, block.timestamp);
    }
    
    /// @custom:selector    0xa0712d68
    /// @custom:signature   Unresolved_a0712d68(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_a0712d68(uint256 arg0) public view {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(unresolved_fc0c546a, CustomError_4b62f013());
        require(msg.sender, CustomError_d92e233d());
    }
    
    /// @custom:selector    0xa7ecd37e
    /// @custom:signature   Unresolved_a7ecd37e(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a7ecd37e(address arg0) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_82b42900());
        require(arg0, CustomError_d92e233d());
        store_x = store_x & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
        emit SignerUpdated(unresolved_238ac933, arg0);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_82b42900());
        require(arg0, CustomError_d92e233d());
        store_y = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_y;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
    }
    
    /// @custom:selector    0xfeb61724
    /// @custom:signature   usedNonces(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function usedNonces(bytes32 arg0) public view returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        var_c = storage_map_q[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x55cc558e
    /// @custom:signature   verifyFlexMintSignature(address arg0, address arg1, uint256 arg2, uint256 arg3, bytes32 arg4, uint8 arg5, bytes32 arg6, bytes32 arg7) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function verifyFlexMintSignature(address arg0, address arg1, uint256 arg2, uint256 arg3, bytes32 arg4, uint8 arg5, bytes32 arg6, bytes32 arg7) public view returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x0100);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg5 - uint8(arg5)));
        if (!storage_map_e[arg0].field_0) {
            return false;
        } else {
            if (!arg1) {
                return false;
            } else {
                if (!arg2) {
                    return false;
                } else {
                    if (block.timestamp > arg3) {
                        return false;
                    } else {
                        if (block.timestamp <= block.timestamp + 0x0e10) {
                            if (arg3 > block.timestamp + 0x0e10) {
                                return false;
                            } else {
                                if (storage_map_q[arg4].field_0) {
                                    return false;
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x94557293
    /// @custom:signature   verifyRegisterFlexUserSignature(address arg0, uint256 arg1, bytes32 arg2, uint8 arg3, bytes32 arg4, bytes32 arg5) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function verifyRegisterFlexUserSignature(address arg0, uint256 arg1, bytes32 arg2, uint8 arg3, bytes32 arg4, bytes32 arg5) public view returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0xc0);
        require(!(arg0 - arg0));
        require(!(arg3 - uint8(arg3)));
        if (!arg0) {
            return false;
        } else {
            if (block.timestamp > arg1) {
                return false;
            } else {
                if (block.timestamp <= block.timestamp + 0x0e10) {
                    if (arg1 > block.timestamp + 0x0e10) {
                        return false;
                    } else {
                        if (storage_map_q[arg2].field_0) {
                            return false;
                        }
                    }
                }
            }
        }
    }
}