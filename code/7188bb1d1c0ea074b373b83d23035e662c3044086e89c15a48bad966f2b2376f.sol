// heimdall 0.9.2 (decompile), runtime code of 0xf1e85f146b1eafeee0ed6f7e29dd1599286542ed, read at block 26,700,000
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
    bool public constant HASHI_IS_ENABLED = 0xBool(false);
    bytes public constant unresolved_3f7658fd = ;
    bool public constant HASHI_IS_MANDATORY = 0xBool(false);
    address public constant DAI = 0xAddress(0x6b175474e89094c44da98b954eedeac495271d0f);
    uint256 public constant getBridgeMode = 11064308785424114947765829140357014303631211616738983160992554023337173450752;
    bytes public constant versionRecipient = 0xBytes([49, 46, 48, 46, 49]);
    address public constant daiToken = 0xAddress(0xdc035d45d973e3ec169d2276ddab16f1e407384f);
    address public constant DAI_USDS = 0xAddress(0x3225737a9bbb6473cb4a45b7244aca2befdb276a);
    address public constant erc20token = 0xAddress(0xdc035d45d973e3ec169d2276ddab16f1e407384f);
    address public constant sDaiToken = 0xAddress(0xa3931d71877c0e7a3148cb7eb4463524fec27fbd);
    bytes public constant getBridgeInterfacesVersion = 000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000;
    address public constant USDS = 0xAddress(0xdc035d45d973e3ec169d2276ddab16f1e407384f);
    
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_e;
    uint256 public decimalShift;
    bytes32 store_b;
    bytes32 store_i;
    bytes32 store_g;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    mapping(bytes32 => bytes32) storage_map_k;
    address store_d;
    
    event DailyLimitChanged(uint256);
    event RequiredBlockConfirmationChanged(uint256);
    event GasPriceChanged(uint256);
    event ExecutionDailyLimitChanged(uint256);
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0x4fb3fef7
    /// @custom:signature   totalExecutedPerDay(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function totalExecutedPerDay(uint256 arg0) public view returns (uint256) {
        uint256 var_d = 0x20 + (0x13 + (0x20 + var_d));
        if (var_d.length < 0x20) {
            var_g = keccak256(var_h);
            return storage_map_a[var_g];
            if ((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
                if (((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
                    var_g = keccak256(var_h);
                    return storage_map_a[var_g];
                    var_g = keccak256(var_h);
                    return storage_map_a[var_g];
                }
            }
        }
    }
    
    /// @custom:selector    0x6da8b996
    /// @custom:signature   Unresolved_6da8b996(address arg0, address arg1, uint256 arg2, uint256 arg3, address arg4, uint256 arg5, address arg6) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6da8b996(address arg0, address arg1, uint256 arg2, uint256 arg3, address arg4, uint256 arg5, address arg6) public returns (bool) {
        uint256 var_b = var_b + 0x24;
        require(!bytes1(var_b.length));
        (bool success, bytes memory ret0) = address(this).transfer(0);
        require(!bytes1(store_b));
        require(address(arg0).code.length > 0);
        var_e = var_e;
        require(address(var_e) == (address(arg1)));
        require(!arg10);
        store_b = (address(arg0)) | (uint96(store_b));
        store_b = block.number;
        require(arg2 > 0);
        store_b = arg2;
        emit RequiredBlockConfirmationChanged(arg2);
        require(arg3 > 0);
        store_b = arg3;
        emit GasPriceChanged(arg3);
        var_b = 0x60 + var_b;
        require(!0 < (var_i));
        require(!(var_d) > (var_i));
        require(var_b.length > (var_j));
        store_b = var_b.length;
        store_b = var_d;
        store_b = var_i;
        emit DailyLimitChanged(var_l);
        var_b = 0x40 + var_b;
        require(var_d < var_b.length);
        store_b = var_b.length;
        store_b = var_d;
        emit ExecutionDailyLimitChanged(var_l);
        require(address(arg9));
        emit OwnershipTransferred(address(store_b), address(arg9));
        store_b = (address(arg9)) | (uint96(store_b));
        require(address(arg11));
        store_b = (address(arg11)) | (uint96(store_b));
        store_b = 0x01 | (uint248(store_b));
        return !(!bytes1(store_b));
        require(address(this) == msg.sender);
        require(address(this).code.length);
        (bool success, bytes memory ret0) = address(this).{ value: 0 ether }upgradeabilityOwner(); // call
        if (!ret0.length < 0x20) {
            require(!ret0.length < 0x20);
        }
    }
    
    /// @custom:selector    0xbbc6f1dc
    /// @custom:signature   previewWithdraw(address arg0, uint256 arg1) public returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function previewWithdraw(address arg0, uint256 arg1) public returns (uint256) {
        var_a = var_a;
        require(address(arg0) == var_a);
        var_a = var_a;
        uint256 var_c = arg1;
        require(address(var_a).code.length);
        (bool success, bytes memory ret0) = address(var_a).{ value: 0 ether }Unresolved_0a28a477(var_c); // call
        require(!ret0.length < 0x20);
        return var_d.length;
    }
    
    /// @custom:selector    0x9a454b99
    /// @custom:signature   deployedAtBlock() public view returns (uint256)
    function deployedAtBlock() public view returns (uint256) {
        return store_d;
    }
    
    /// @custom:selector    0xcd0fc033
    /// @custom:signature   initializeInterest(address arg0, uint256 arg1, uint256 arg2, address arg3) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    function initializeInterest(address arg0, uint256 arg1, uint256 arg2, address arg3) public {
        require(msg.sender == (address(store_d)));
        var_a = var_a;
        require(!(!var_a == (address(arg0))), "Interest already enabled");
        uint256 var_f = 0x14 + (0x0f + (0x20 + var_f));
        require(var_f.length < 0x20, "Interest already enabled");
        var_a = keccak256(var_i);
        require(!(bytes1(storage_map_e[var_a])), "Interest already enabled");
        var_f = 0x14 + (0x0f + (0x20 + var_f));
        require(var_f.length < 0x20, "Receiver can't be the Bridge");
        var_a = keccak256(var_i);
        storage_map_e[var_a] = 0x01 | (uint248(storage_map_e[var_a]));
        var_f = 0x14 + (0x10 + (0x20 + var_f));
        require(var_f.length < 0x20, "Receiver can't be the Bridge");
        var_a = keccak256(var_i);
        storage_map_e[var_a] = arg1;
        var_f = 0x14 + (0x0f + (0x20 + var_f));
        require(var_f.length < 0x20, "Receiver can't be the Bridge");
        var_a = keccak256(var_i);
        storage_map_e[var_a] = arg2;
        require(!(address(this) == (address(arg3))), "Receiver can't be the Bridge");
        var_f = 0x14 + (0x10 + (0x20 + var_f));
        require(var_f.length < 0x20, "Receiver can't be the Bridge");
        var_a = keccak256(var_i);
        storage_map_e[var_a] = (address(arg3)) | (uint96(storage_map_e[var_a]));
        require((var_f.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Receiver can't be the Bridge");
        var_a = keccak256(var_i);
        storage_map_e[var_a] = (address(arg3)) | (uint96(storage_map_e[var_a]));
        var_a = var_a;
        if ((var_f.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
            if (((var_f.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
            }
            if ((var_f.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
                require((var_f.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Token not supported");
            }
            require((var_f.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Token not supported");
            require((var_f.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Token not supported");
        }
    }
    
    /// @custom:selector    0x8aa1949a
    /// @custom:signature   executionMaxPerTx() public view returns (uint256)
    function executionMaxPerTx() public view returns (uint256) {
        return store_d;
    }
    
    /// @custom:selector    0xbf1fe420
    /// @custom:signature   setGasPrice(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setGasPrice(uint256 arg0) public {
        require(msg.sender == (address(store_d)));
        require(arg0 > 0);
        store_d = arg0;
        emit GasPriceChanged(arg0);
    }
    
    /// @custom:selector    0x43b37dd3
    /// @custom:signature   executionDailyLimit() public view returns (uint256)
    function executionDailyLimit() public view returns (uint256) {
        return store_d;
    }
    
    /// @custom:selector    0x1e86b291
    /// @custom:signature   Unresolved_1e86b291(uint256 arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_1e86b291(uint256 arg0, uint256 arg1, uint256 arg2) public view {
        require(!(!(address(msg.sender)) == (address(store_d))), "invalid forwarder");
    }
    
    /// @custom:selector    0xa36b85fd
    /// @custom:signature   setMinInterestPaid(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function setMinInterestPaid(address arg0, uint256 arg1) public {
        require(msg.sender == (address(store_d)));
        uint256 var_f = 0x14 + (0x0f + (0x20 + var_f));
        if (var_f.length < 0x20) {
            var_a = keccak256(var_i);
            storage_map_e[var_a] = arg1;
            if ((var_f.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
                if (((var_f.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
                    var_a = keccak256(var_i);
                    storage_map_e[var_a] = arg1;
                    var_a = keccak256(var_i);
                    storage_map_e[var_a] = arg1;
                }
            }
        }
    }
    
    /// @custom:selector    0xf50dace6
    /// @custom:signature   disableInterest(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function disableInterest(address arg0) public {
        require(msg.sender == (address(store_d)));
        uint256 var_f = 0x14 + (0x0e + (0x20 + var_f));
        require(var_f.length < 0x20);
        var_a = keccak256(var_i);
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff > storage_map_e[var_a]);
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        var_f = 0x14 + (0x0f + (0x20 + var_f));
        require(var_f.length < 0x20);
        var_a = keccak256(var_i);
        storage_map_e[var_a] = 0 | (uint248(storage_map_e[var_a]));
        require((var_f.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        require(((var_f.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        var_a = keccak256(var_i);
        storage_map_e[var_a] = 0 | (uint248(storage_map_e[var_a]));
        var_a = keccak256(var_i);
        storage_map_e[var_a] = 0 | (uint248(storage_map_e[var_a]));
        address var_s = address(this);
        require(address(arg0).code.length);
        (bool success, bytes memory ret0) = address(arg0).{ value: 0 ether }balanceOf(var_s); // call
        require(!ret0.length < 0x20);
        var_a = var_a;
        require(address(arg0) == var_a);
        var_s = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff;
        address var_t = address(this);
        var_a = var_a;
        require(address(var_a).code.length);
        (bool success, bytes memory ret0) = address(var_a).{ value: 0 ether }Unresolved_b460af94(var_s, var_t); // call
        require(!(ret0.length < 0x20), "Failed to withdraw");
        require(var_f.length > 0, "Failed to withdraw");
        var_s = address(this);
        require(address(arg0).code.length);
        (bool success, bytes memory ret0) = address(arg0).{ value: 0 ether }balanceOf(var_s); // call
        if (!ret0.length < 0x20) {
            require(!(ret0.length < 0x20), "Withdrawn less than Amount");
            require(!((var_f.length - var_f.length) < 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff), "Withdrawn less than Amount");
            var_f = 0x14 + (0x0e + (0x20 + var_f));
            require(storage_map_e[var_a] > (var_f.length - var_f.length), "Withdrawn less than Amount");
            require(var_f.length < 0x20, "Withdrawn less than Amount");
            require((var_f.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Withdrawn less than Amount");
        }
        if (storage_map_e[var_a]) {
        }
        if ((var_f.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
            if (((var_f.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
            }
        }
    }
    
    /// @custom:selector    0xf20151e1
    /// @custom:signature   setExecutionMaxPerTx(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setExecutionMaxPerTx(uint256 arg0) public {
        require(msg.sender == (address(store_d)));
        require(arg0 < store_d);
        store_d = arg0;
    }
    
    /// @custom:selector    0x4774f563
    /// @custom:signature   minInterestPaid(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function minInterestPaid(address arg0) public view returns (uint256) {
        uint256 var_d = 0x14 + (0x0f + (0x20 + var_d));
        if (var_d.length < 0x20) {
            var_g = keccak256(var_h);
            return storage_map_a[var_g];
            if ((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
                if (((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
                    var_g = keccak256(var_h);
                    return storage_map_a[var_g];
                    var_g = keccak256(var_h);
                    return storage_map_a[var_g];
                }
            }
        }
    }
    
    /// @custom:selector    0x392e53cd
    /// @custom:signature   isInitialized() public view returns (bool)
    function isInitialized() public view returns (bool) {
        return !(!bytes1(store_d));
    }
    
    /// @custom:selector    0x3dd95d1b
    /// @custom:signature   setExecutionDailyLimit(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setExecutionDailyLimit(uint256 arg0) public {
        require(msg.sender == (address(store_d)));
        require(arg0 > store_d);
        require(arg0 > store_d);
        store_d = arg0;
        emit ExecutionDailyLimitChanged(arg0);
        require(!arg0);
        store_d = arg0;
        emit ExecutionDailyLimitChanged(arg0);
    }
    
    /// @custom:selector    0xcff77444
    /// @custom:signature   investedAmount(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function investedAmount(address arg0) public view returns (uint256) {
        uint256 var_d = 0x14 + (0x0e + (0x20 + var_d));
        if (var_d.length < 0x20) {
            var_g = keccak256(var_h);
            return storage_map_a[var_g];
            if ((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
                if (((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
                    var_g = keccak256(var_h);
                    return storage_map_a[var_g];
                    var_g = keccak256(var_h);
                    return storage_map_a[var_g];
                }
            }
        }
    }
    
    /// @custom:selector    0xb20d30a9
    /// @custom:signature   setDailyLimit(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setDailyLimit(uint256 arg0) public {
        require(msg.sender == (address(store_d)));
        require(arg0 > store_d);
        require(arg0 > store_d);
        store_d = arg0;
        emit DailyLimitChanged(arg0);
        require(!arg0);
        store_d = arg0;
        emit DailyLimitChanged(arg0);
    }
    
    /// @custom:selector    0x8dc8cf87
    /// @custom:signature   isApprovedByHashi(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function isApprovedByHashi(bytes32 arg0) public view returns (bool) {
        uint256 var_d = 0x20 + (0x17 + (0x20 + var_d));
        if (var_d.length < 0x20) {
            var_g = keccak256(var_h);
            return !(!bytes1(storage_map_a[var_g]));
            if ((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
                if (((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
                    var_g = keccak256(var_h);
                    return !(!bytes1(storage_map_a[var_g]));
                    var_g = keccak256(var_h);
                    return !(!bytes1(storage_map_a[var_g]));
                }
            }
        }
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   owner() public view returns (address)
    function owner() public view returns (address) {
        return address(store_d);
    }
    
    /// @custom:selector    0x2bd0bb05
    /// @custom:signature   totalSpentPerDay(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function totalSpentPerDay(uint256 arg0) public view returns (uint256) {
        uint256 var_d = 0x20 + (0x10 + (0x20 + var_d));
        if (var_d.length < 0x20) {
            var_g = keccak256(var_h);
            return storage_map_a[var_g];
            if ((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
                var_g = keccak256(var_h);
                return storage_map_a[var_g];
            }
        }
    }
    
    /// @custom:selector    0xce1b815f
    /// @custom:signature   getTrustedForwarder() public view returns (address)
    function getTrustedForwarder() public view returns (address) {
        return address(store_d);
    }
    
    /// @custom:selector    0xd496af24
    /// @custom:signature   Unresolved_d496af24(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_d496af24(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public returns (bytes memory) {
        uint256 var_a = var_a + (0x20 + (0x20 * (arg4)));
        var_c = msg.data[36:36];
        require(0);
        var_f = msg.data[36:36];
        var_a = 0x20 + (0x17 + (0x20 + var_a));
        require(var_a.length < 0x20);
        var_d = keccak256(var_f);
        require(!bytes1(storage_map_f[var_d]));
        var_a = 0x20 + (0x17 + (0x20 + var_a));
        if (var_a.length < 0x20) {
            var_d = keccak256(var_f);
            storage_map_f[var_d] = 0x01 | (uint248(storage_map_f[var_d]));
            if (!0 < var_p) {
                require(var_a.length < 0x20);
                return abi.encodePacked(0x20, var_p, (~((0x0100 ** (0x20 - (bytes1(var_p)))) - 0x01)) & (var_r));
                return abi.encodePacked(0x20, var_p);
                require(!0 < var_p);
                require(!bytes1(var_p));
            }
            require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
            require((var_a.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        }
    }
    
    /// @custom:selector    0xa83bb236
    /// @custom:signature   interestReceiver(address arg0) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function interestReceiver(address arg0) public view returns (address) {
        uint256 var_d = 0x14 + (0x10 + (0x20 + var_d));
        if (var_d.length < 0x20) {
            var_g = keccak256(var_h);
            return address(storage_map_a[var_g]);
            if ((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
                var_g = keccak256(var_h);
                return address(storage_map_a[var_g]);
            }
        }
    }
    
    /// @custom:selector    0x3f0a9f65
    /// @custom:signature   requiredBlockConfirmations() public view returns (uint256)
    function requiredBlockConfirmations() public view returns (uint256) {
        return store_d;
    }
    
    /// @custom:selector    0xd2ef8660
    /// @custom:signature   isInterestEnabled(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isInterestEnabled(address arg0) public view returns (bool) {
        uint256 var_d = 0x14 + (0x0f + (0x20 + var_d));
        if (var_d.length < 0x20) {
            var_g = keccak256(var_h);
            return !(!bytes1(storage_map_a[var_g]));
            if ((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
                if (((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
                    var_g = keccak256(var_h);
                    return !(!bytes1(storage_map_a[var_g]));
                    var_g = keccak256(var_h);
                    return !(!bytes1(storage_map_a[var_g]));
                }
            }
        }
    }
    
    /// @custom:selector    0x1b7623be
    /// @custom:signature   payInterest(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function payInterest(address arg0, uint256 arg1) public {
        uint256 var_d = 0x14 + (0x0f + (0x20 + var_d));
        require(var_d.length < 0x20);
        var_g = keccak256(var_h);
        require(bytes1(storage_map_a[var_g]));
        var_g = var_g;
        require(address(var_g) == (address(arg0)));
        var_g = var_g;
        require(address(arg0) == var_g);
        address var_j = address(this);
        var_g = var_g;
        require(address(var_g).code.length);
        (bool success, bytes memory ret0) = address(var_g).{ value: 0 ether }Unresolved_ce96cb77(var_j); // call
        require(!(ret0.length < 0x20), "Collectable interest too low");
        var_d = 0x14 + (0x0e + (0x20 + var_d));
        require(var_d.length < 0x20, "Collectable interest too low");
        var_g = keccak256(var_h);
        require(var_d.length > (0x0de0b6b3a7640000 + storage_map_a[var_g]), "Collectable interest too low");
        require(arg1 < 0, "Collectable interest too low");
        var_d = 0x14 + (0x0f + (0x20 + var_d));
        require(var_d.length < 0x20, "Collectable interest too low");
        var_g = keccak256(var_h);
        require(!(arg1 < storage_map_a[var_g]), "Collectable interest too low");
        if ((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
            if (((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
            }
            if (arg1 < (var_d.length - (0x0de0b6b3a7640000 + storage_map_a[var_g]))) {
            }
            require((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
            require((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        }
        if ((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
            if (((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
            }
        }
    }
    
    /// @custom:selector    0xc2a2872d
    /// @custom:signature   recoverLegacyTransfer(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function recoverLegacyTransfer(address arg0, uint256 arg1) public {
        require(address(this).code.length);
        (bool success, bytes memory ret0) = address(this).{ value: 0 ether }upgradeabilityOwner(); // call
        require(!ret0.length < 0x20);
        require(msg.sender == (address(var_b.length)));
        address var_c = address(this);
        var_d = var_d;
        require(address(var_d).code.length);
        (bool success, bytes memory ret0) = address(var_d).{ value: 0 ether }Unresolved_70a08231(var_c); // call
        require(!(ret0.length < 0x20), "invalid withdraw balance");
        var_d = var_d;
        uint256 var_b = 0x14 + (0x10 + (0x20 + var_b));
        require(var_b.length < 0x20, "invalid withdraw balance");
        var_d = keccak256(var_i);
        require(arg1 < var_b.length, "invalid withdraw balance");
        require(!(var_b.length - arg1) < storage_map_f[var_d]);
        var_d = var_d;
        var_b = 0x14 + (0x0e + (0x20 + var_b));
        require(var_b.length < 0x20);
        var_d = keccak256(var_i);
        var_j = 0;
        require(((storage_map_f[var_d] + arg1) - var_b.length) > storage_map_f[var_d]);
        require((storage_map_f[var_d] + arg1) - var_b.length);
        address var_q = address(arg0);
        var_d = var_d;
        require(address(var_d).code.length);
        (bool success, bytes memory ret0) = address(var_d).{ value: var_j ether }Unresolved_a9059cbb(var_q); // call
        require(!ret0.length < 0x20);
        var_q = address(this);
        require(address(var_d).code.length);
        (bool success, bytes memory ret0) = address(var_d).{ value: var_j ether }Unresolved_70a08231(var_q); // call
        require(!(ret0.length < 0x20), "not USDS");
        var_d = var_d;
        require(address(var_d) == var_d, "not USDS");
        var_q = (storage_map_f[var_d] + arg1) - var_b.length;
        var_d = var_d;
        require(address(var_d).code.length);
        (bool success, bytes memory ret0) = address(var_d).{ value: var_j ether }Unresolved_b460af94(var_q); // call
        require(!(ret0.length < 0x20), "Failed to withdraw");
        require(var_b.length > 0, "Failed to withdraw");
        var_q = address(this);
        require(address(var_d).code.length);
        (bool success, bytes memory ret0) = address(var_d).{ value: var_j ether }Unresolved_70a08231(var_q); // call
        require(!ret0.length < 0x20);
        require(!(var_b.length - var_b.length) < ((storage_map_f[var_d] + arg1) - var_b.length));
        require(storage_map_f[var_d] > (var_b.length - var_b.length));
        var_b = 0x14 + (0x0e + (0x20 + var_b));
        require(var_b.length < 0x20);
        var_d = keccak256(var_i);
        var_j = 0;
        storage_map_f[var_d] = storage_map_f[var_d] - (var_b.length - var_b.length);
        address var_w = address(arg0);
        var_d = var_d;
        require(address(var_d).code.length);
        (bool success, bytes memory ret0) = address(var_d).{ value: var_j ether }Unresolved_a9059cbb(var_w); // call
        require(!ret0.length < 0x20);
        if ((var_b.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
            require((var_b.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Withdrawn less than Amount");
        }
        if (storage_map_f[var_d]) {
        }
        if ((var_b.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
            require((var_b.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        }
    }
    
    /// @custom:selector    0x879ce676
    /// @custom:signature   withinExecutionLimit(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function withinExecutionLimit(uint256 arg0) public view returns (bool) {
        uint256 var_d = 0x20 + (0x13 + (0x20 + var_d));
        if (var_d.length < 0x20) {
            var_g = keccak256(var_h);
            if (!(arg0 + storage_map_a[var_g]) < storage_map_a[var_g]) {
                var_g = var_g;
                if (store_g < (arg0 + storage_map_a[var_g])) {
                    return !(store_g < (arg0 + storage_map_a[var_g]));
                    return !(arg0 > store_g);
                    if ((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
                        if (((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xea9f4968
    /// @custom:signature   withinLimit(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function withinLimit(uint256 arg0) public view returns (bool) {
        uint256 var_d = 0x20 + (0x10 + (0x20 + var_d));
        if (var_d.length < 0x20) {
            var_g = keccak256(var_h);
            if (!(arg0 + storage_map_a[var_g]) < storage_map_a[var_g]) {
                var_g = var_g;
                if (store_g < (arg0 + storage_map_a[var_g])) {
                    if (store_g < (arg0 + storage_map_a[var_g])) {
                        return !(store_g < (arg0 + storage_map_a[var_g]));
                        return !(arg0 < store_g);
                        if ((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x03f9c793
    /// @custom:signature   invest(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function invest(address arg0) public {
        uint256 var_d = 0x14 + (0x0f + (0x20 + var_d));
        require(var_d.length < 0x20);
        var_g = keccak256(var_h);
        require(bytes1(storage_map_a[var_g]));
        address var_j = address(this);
        require(address(arg0).code.length);
        (bool success, bytes memory ret0) = address(arg0).{ value: 0 ether }Unresolved_70a08231(var_j); // call
        require(!(ret0.length < 0x20), "Balance too Low");
        var_d = 0x14 + (0x10 + (0x20 + var_d));
        require(var_d.length < 0x20, "Balance too Low");
        var_g = keccak256(var_h);
        require(var_d.length > storage_map_a[var_g], "Balance too Low");
        var_d = 0x14 + (0x0e + (0x20 + var_d));
        require(var_d.length < 0x20);
        var_g = keccak256(var_h);
        require(!((var_d.length - storage_map_a[var_g]) + storage_map_a[var_g]) < storage_map_a[var_g]);
        var_d = 0x14 + (0x0e + (0x20 + var_d));
        require(var_d.length < 0x20);
        var_g = keccak256(var_h);
        var_i = 0;
        storage_map_a[var_g] = (var_d.length - storage_map_a[var_g]) + storage_map_a[var_g];
        var_g = var_g;
        require(address(arg0) == var_g);
        var_g = var_g;
        var_w = var_g;
        var_g = var_g;
        require(address(var_g).code.length);
        (bool success, bytes memory ret0) = address(var_g).{ value: var_i ether }Unresolved_095ea7b3(var_w); // call
        require(!ret0.length < 0x20);
        uint256 var_w = var_d.length - storage_map_a[var_g];
        var_g = var_g;
        require(address(var_g).code.length);
        (bool success, bytes memory ret0) = address(var_g).{ value: var_i ether }Unresolved_6e553f65(var_w); // call
        require(!(ret0.length < 0x20), "Failed to deposit");
        require(var_d.length > 0, "Failed to deposit");
        if ((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
            if (((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
            }
            require((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
            require((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        }
        if ((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
            if (((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
            }
        }
    }
    
    /// @custom:selector    0xc779c1c3
    /// @custom:signature   interestAmount(address arg0) public returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function interestAmount(address arg0) public returns (uint256) {
        var_a = var_a;
        require(address(arg0) == var_a);
        address var_c = address(this);
        var_a = var_a;
        require(address(var_a).code.length);
        (bool success, bytes memory ret0) = address(var_a).{ value: 0 ether }Unresolved_ce96cb77(var_c); // call
        if (!ret0.length < 0x20) {
            uint256 var_f = 0x14 + (0x0e + (0x20 + var_f));
            require(!ret0.length < 0x20);
            var_a = keccak256(var_i);
            require(var_f.length < 0x20);
            return 0;
            return var_f.length - (0x0de0b6b3a7640000 + storage_map_e[var_a]);
            require(var_f.length > (0x0de0b6b3a7640000 + storage_map_e[var_a]));
            require((var_f.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        }
    }
    
    /// @custom:selector    0xf968adbe
    /// @custom:signature   maxPerTx() public view returns (uint256)
    function maxPerTx() public view returns (uint256) {
        return store_d;
    }
    
    /// @custom:selector    0xa4b4b233
    /// @custom:signature   setMinCashThreshold(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function setMinCashThreshold(address arg0, uint256 arg1) public {
        require(msg.sender == (address(store_d)));
        uint256 var_f = 0x14 + (0x10 + (0x20 + var_f));
        if (var_f.length < 0x20) {
            var_a = keccak256(var_i);
            storage_map_e[var_a] = arg1;
            if ((var_f.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
                if (((var_f.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
                    var_a = keccak256(var_i);
                    storage_map_e[var_a] = arg1;
                    var_a = keccak256(var_i);
                    storage_map_e[var_a] = arg1;
                }
            }
        }
    }
    
    /// @custom:selector    0xbec9fa7c
    /// @custom:signature   setHashiManager(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setHashiManager(address arg0) public {
        require(msg.sender == (address(store_d)));
        store_d = (address(arg0)) | (uint96(store_d));
    }
    
    /// @custom:selector    0x21d800ec
    /// @custom:signature   relayedMessages(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function relayedMessages(bytes32 arg0) public view returns (bool) {
        uint256 var_d = 0x20 + (0x0f + (0x20 + var_d));
        if (var_d.length < 0x20) {
            var_g = keccak256(var_h);
            return !(!bytes1(storage_map_a[var_g]));
            if ((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
                var_g = keccak256(var_h);
                return !(!bytes1(storage_map_a[var_g]));
            }
        }
    }
    
    /// @custom:selector    0x67eeba0c
    /// @custom:signature   dailyLimit() public view returns (uint256)
    function dailyLimit() public view returns (uint256) {
        return store_d;
    }
    
    /// @custom:selector    0x785b15d5
    /// @custom:signature   Unresolved_785b15d5(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_785b15d5(uint256 arg0) public {
        uint256 var_d = (0x11 + (0x20 + var_d)) + (arg0);
        require(var_d.length < 0x20);
        require((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        var_j = keccak256(var_k);
        require(bytes1(storage_map_h[var_j]));
        require(address(store_i).code.length);
        (bool success, bytes memory ret0) = address(store_i).{ value: 0 ether }yaho(); // call
        require(!ret0.length < 0x20);
        require(address(store_i).code.length);
        (bool success, bytes memory ret0) = address(store_i).{ value: 0 ether }targetChainId(); // call
        require(!ret0.length < 0x20);
        require(address(store_i).code.length);
        (bool success, bytes memory ret0) = address(store_i).{ value: 0 ether }threshold(); // call
        require(!ret0.length < 0x20);
        require(address(store_i).code.length);
        (bool success, bytes memory ret0) = address(store_i).{ value: 0 ether }targetAddress(); // call
        require(!ret0.length < 0x20);
        require(address(store_i).code.length);
        (bool success, bytes memory ret0) = address(store_i).{ value: 0 ether }reporters(); // call
        var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x20);
        require(!var_d.length > 0x0100000000);
        require(!((var_d + var_d.length) + 0x20) > (var_d + ret0.length));
        require(!(var_m > 0x0100000000) | (((var_d + var_d.length) + 0x20) + (var_m * 0x20) > (var_d + ret0.length)));
        require(address(store_i).code.length);
        (bool success, bytes memory ret0) = address(store_i).{ value: 0 ether }adapters(); // call
        var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!ret0.length < 0x20);
        require(!var_d.length > 0x0100000000);
        require(!((var_d + var_d.length) + 0x20) > (var_d + ret0.length));
        require(!(var_m > 0x0100000000) | (((var_d + var_d.length) + 0x20) + (var_m * 0x20) > (var_d + ret0.length)));
        uint256 var_p = var_d.length;
        require(!bytes1(var_d.length));
        require(!0 < (var_m * 0x20));
        require(!0 < (0x20 * (var_m)));
        require(address(var_d.length).code.length);
        (bool success, bytes memory ret0) = address(var_d.length).{ value: 0 ether }Unresolved_39d0bf63(var_p); // call
        require(!ret0.length < 0x20);
    }
    
    /// @custom:selector    0x5726ff30
    /// @custom:signature   minCashThreshold(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function minCashThreshold(address arg0) public view returns (uint256) {
        uint256 var_d = 0x14 + (0x10 + (0x20 + var_d));
        if (var_d.length < 0x20) {
            var_g = keccak256(var_h);
            return storage_map_a[var_g];
            if ((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
                if (((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
                    var_g = keccak256(var_h);
                    return storage_map_a[var_g];
                    var_g = keccak256(var_h);
                    return storage_map_a[var_g];
                }
            }
        }
    }
    
    /// @custom:selector    0xacf5c689
    /// @custom:signature   setRequiredBlockConfirmations(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setRequiredBlockConfirmations(uint256 arg0) public {
        require(msg.sender == (address(store_d)));
        require(arg0 > 0);
        store_d = arg0;
        emit RequiredBlockConfirmationChanged(arg0);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public {
        require(msg.sender == (address(store_d)));
        require(address(arg0));
        emit OwnershipTransferred(address(store_d), address(arg0));
        store_d = (address(arg0)) | (uint96(store_d));
    }
    
    /// @custom:selector    0xa2a6ca27
    /// @custom:signature   setMinPerTx(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setMinPerTx(uint256 arg0) public {
        require(msg.sender == (address(store_d)));
        require(!arg0 > 0);
        require(!arg0 < store_d);
        require(arg0 < store_d);
        store_d = arg0;
    }
    
    /// @custom:selector    0xdf25f3f0
    /// @custom:signature   minPerTx() public view returns (uint256)
    function minPerTx() public view returns (uint256) {
        return store_d;
    }
    
    /// @custom:selector    0x01e4f53a
    /// @custom:signature   relayTokens(address arg0, uint256 arg1) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function relayTokens(address arg0, uint256 arg1) public view {
        require(!(address(store_d) == (address(arg0))), "Exceeds bridge daily limit");
        require(!(!address(arg0)), "Exceeds bridge daily limit");
        require(!(address(this) == (address(arg0))), "Exceeds bridge daily limit");
        require(arg1 > 0, "Exceeds bridge daily limit");
        uint256 var_f = 0x20 + (0x10 + (0x20 + var_f));
        require(var_f.length < 0x20, "Exceeds bridge daily limit");
        var_a = keccak256(var_i);
        require(!((arg1 + storage_map_e[var_a]) < storage_map_e[var_a]), "Exceeds bridge daily limit");
        var_a = var_a;
        require(!(!store_d < (arg1 + storage_map_e[var_a])), "Exceeds bridge daily limit");
        require(!(!store_d < (arg1 + storage_map_e[var_a])), "Exceeds bridge daily limit");
        require(!(store_d < (arg1 + storage_map_e[var_a])), "Exceeds bridge daily limit");
        if ((var_f.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
        }
    }
    
    /// @custom:selector    0x84fe8ab2
    /// @custom:signature   setPayMaster(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setPayMaster(address arg0) public {
        require(msg.sender == (address(store_d)));
        store_d = (address(arg0)) | (uint96(store_d));
    }
    
    /// @custom:selector    0x69ffa08a
    /// @custom:signature   claimTokens(address arg0, address arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function claimTokens(address arg0, address arg1) public {
        require(address(this).code.length);
        (bool success, bytes memory ret0) = address(this).{ value: 0 ether }upgradeabilityOwner(); // call
        require(!ret0.length < 0x20);
        require(msg.sender == (address(var_b.length)));
        var_c = var_c;
        require(!(var_c == (address(arg0))), "Can't claim USDS");
        var_d = 0x20;
        require(!(address(arg0) == (address(var_c))), "Can't claim sUSDS");
        uint256 var_b = 0x14 + (0x0f + (0x20 + var_b));
        require(var_b.length < 0x20, "Can't claim sUSDS");
        var_c = keccak256(var_k);
        require(!(bytes1(storage_map_j[var_c])), "Can't claim sUSDS");
        require(address(arg1));
        require(address(arg0));
        address var_m = address(this);
        require(address(arg0).code.length);
        (bool success, bytes memory ret0) = address(arg0).{ value: 0 ether }Unresolved_70a08231(var_m); // call
        require(!ret0.length < 0x20);
        var_m = address(arg1);
        require(address(arg0).code.length);
        (bool success, bytes memory ret0) = address(arg0).{ value: 0 ether }Unresolved_a9059cbb(var_m); // call
        require(!ret0.length);
        require(var_c);
        (bool success, bytes memory ret0) = address(arg1).transfer(address(this).balance);
        assembly { addr := create(address(this).balance, var_b, var_d + ((0x21 + var_b) - var_b)) }
        require(240);
        if ((var_b.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
            require((var_b.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        }
    }
    
    /// @custom:selector    0x572b6c05
    /// @custom:signature   isTrustedForwarder(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isTrustedForwarder(address arg0) public view returns (bool) {
        return !(!(address(arg0)) == (address(store_d)));
    }
    
    /// @custom:selector    0xfda8babc
    /// @custom:signature   swapSDAIToUSDS() public
    function swapSDAIToUSDS() public {
        var_b = keccak256(var_c);
        require(!(bytes1(storage_map_k[var_b])), "USDS bridge ugprade completed");
        address var_e = address(this);
        require(address(0x83f20f44975d03b1b09e64809b757c47f942beea).code.length);
        (bool success, bytes memory ret0) = address(0x83f20f44975d03b1b09e64809b757c47f942beea).{ value: 0 ether }Unresolved_ce96cb77(var_e); // call
        require(!ret0.length < 0x20);
        var_e = var_h.length;
        require(address(0x83f20f44975d03b1b09e64809b757c47f942beea).code.length);
        (bool success, bytes memory ret0) = address(0x83f20f44975d03b1b09e64809b757c47f942beea).{ value: 0 ether }Unresolved_b460af94(var_e); // call
        require(!ret0.length < 0x20);
        var_b = var_b;
        uint256 var_h = 0x14 + (0x0e + (0x20 + var_h));
        require(var_h.length < 0x20);
        var_b = keccak256(var_c);
        storage_map_k[var_b] = 0;
        var_b = var_b;
        var_h = 0x14 + (0x0f + (0x20 + var_h));
        require(var_h.length < 0x20);
        var_b = keccak256(var_c);
        storage_map_k[var_b] = 0 | (uint248(storage_map_k[var_b]));
        var_b = var_b;
        var_h = 0x14 + (0x10 + (0x20 + var_h));
        require(var_h.length < 0x20);
        var_b = keccak256(var_c);
        storage_map_k[var_b] = 0;
        var_b = var_b;
        var_h = 0x14 + (0x0f + (0x20 + var_h));
        require(var_h.length < 0x20);
        var_b = keccak256(var_c);
        storage_map_k[var_b] = 0;
        address var_v = address(this);
        var_b = var_b;
        require(address(var_b).code.length);
        (bool success, bytes memory ret0) = address(var_b).{ value: storage_map_k[var_b] ether }Unresolved_70a08231(var_v); // call
        require(!ret0.length < 0x20);
        var_b = var_b;
        var_v = var_b;
        var_b = var_b;
        require(address(var_b).code.length);
        (bool success, bytes memory ret0) = address(var_b).{ value: storage_map_k[var_b] ether }Unresolved_095ea7b3(var_v); // call
        require(!ret0.length < 0x20);
        var_v = address(this);
        var_b = var_b;
        require(address(var_b).code.length);
        (bool success, bytes memory ret0) = address(var_b).{ value: storage_map_k[var_b] ether }Unresolved_f2c07aae(var_v); // call
        var_b = keccak256(var_c);
        storage_map_k[var_b] = 0x01 | (uint248(storage_map_k[var_b]));
        if ((var_h.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
            if (((var_h.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
            }
            require((var_h.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
            require((var_h.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        }
    }
    
    /// @custom:selector    0xfe173b97
    /// @custom:signature   gasPrice() public view returns (uint256)
    function gasPrice() public view returns (uint256) {
        return store_d;
    }
    
    /// @custom:selector    0x74948c52
    /// @custom:signature   investDai() public
    function investDai() public {
        var_a = var_a;
        uint256 var_e = 0x14 + (0x0f + (0x20 + var_e));
        require(var_e.length < 0x20);
        var_a = keccak256(var_h);
        require(bytes1(storage_map_e[var_a]));
        address var_j = address(this);
        require(address(var_a).code.length);
        (bool success, bytes memory ret0) = address(var_a).{ value: 0 ether }Unresolved_70a08231(var_j); // call
        require(!(ret0.length < 0x20), "Balance too Low");
        var_e = 0x14 + (0x10 + (0x20 + var_e));
        require(var_e.length < 0x20, "Balance too Low");
        var_a = keccak256(var_h);
        require(var_e.length > storage_map_e[var_a], "Balance too Low");
        var_e = 0x14 + (0x0e + (0x20 + var_e));
        require(var_e.length < 0x20, "not USDS");
        var_a = keccak256(var_h);
        require(!((var_e.length - storage_map_e[var_a]) + storage_map_e[var_a] < storage_map_e[var_a]), "not USDS");
        var_e = 0x14 + (0x0e + (0x20 + var_e));
        require(var_e.length < 0x20, "not USDS");
        var_a = keccak256(var_h);
        var_i = 0;
        storage_map_e[var_a] = (var_e.length - storage_map_e[var_a]) + storage_map_e[var_a];
        var_a = var_a;
        require(address(var_a) == var_a, "not USDS");
        var_a = var_a;
        var_w = var_a;
        var_a = var_a;
        require(address(var_a).code.length);
        (bool success, bytes memory ret0) = address(var_a).{ value: var_i ether }Unresolved_095ea7b3(var_w); // call
        require(!ret0.length < 0x20);
        uint256 var_w = var_e.length - storage_map_e[var_a];
        var_a = var_a;
        require(address(var_a).code.length);
        (bool success, bytes memory ret0) = address(var_a).{ value: var_i ether }Unresolved_6e553f65(var_w); // call
        require(!(ret0.length < 0x20), "Failed to deposit");
        require(var_e.length > 0, "Failed to deposit");
        if ((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
            if (((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
            }
            require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
            require((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20);
        }
        if ((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
            if (((var_e.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
            }
        }
    }
    
    /// @custom:selector    0x3e6968b6
    /// @custom:signature   getCurrentDay() public view returns (uint256)
    function getCurrentDay() public view returns (uint256) {
        return block.timestamp / 0x015180;
    }
    
    /// @custom:selector    0xc6f6f216
    /// @custom:signature   setMaxPerTx(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setMaxPerTx(uint256 arg0) public {
        require(msg.sender == (address(store_d)));
        require(!arg0);
        require(!arg0 > store_d);
        require(arg0 < store_d);
        store_d = arg0;
        require(!arg0);
        store_d = arg0;
    }
    
    /// @custom:selector    0x0fd6d528
    /// @custom:signature   refillBridge() public
    function refillBridge() public {
        address var_b = address(this);
        var_c = var_c;
        require(address(var_c).code.length);
        (bool success, bytes memory ret0) = address(var_c).{ value: 0 ether }Unresolved_70a08231(var_b); // call
        require(!ret0.length < 0x20);
        var_c = var_c;
        uint256 var_f = 0x14 + (0x10 + (0x20 + var_f));
        require(var_f.length < 0x20);
        var_c = keccak256(var_i);
        require(var_f.length < storage_map_j[var_c]);
        var_c = var_c;
        var_f = 0x14 + (0x0e + (0x20 + var_f));
        require(var_f.length < 0x20);
        var_c = keccak256(var_i);
        var_j = 0;
        require((storage_map_j[var_c] - var_f.length) > storage_map_j[var_c]);
        require(storage_map_j[var_c] - var_f.length);
        address var_n = address(this);
        require(address(var_c).code.length);
        (bool success, bytes memory ret0) = address(var_c).{ value: var_j ether }Unresolved_70a08231(var_n); // call
        require(!(ret0.length < 0x20), "not USDS");
        var_c = var_c;
        require(address(var_c) == var_c, "not USDS");
        var_n = storage_map_j[var_c] - var_f.length;
        var_c = var_c;
        require(address(var_c).code.length);
        (bool success, bytes memory ret0) = address(var_c).{ value: var_j ether }Unresolved_b460af94(var_n); // call
        require(!(ret0.length < 0x20), "Failed to withdraw");
        require(var_f.length > 0, "Failed to withdraw");
        var_n = address(this);
        require(address(var_c).code.length);
        (bool success, bytes memory ret0) = address(var_c).{ value: var_j ether }Unresolved_70a08231(var_n); // call
        require(!(ret0.length < 0x20), "Withdrawn less than Amount");
        require(!((var_f.length - var_f.length) < (storage_map_j[var_c] - var_f.length)), "Withdrawn less than Amount");
        require(storage_map_j[var_c] > (var_f.length - var_f.length), "Withdrawn less than Amount");
        var_f = 0x14 + (0x0e + (0x20 + var_f));
        require(var_f.length < 0x20, "Withdrawn less than Amount");
        var_c = keccak256(var_i);
        storage_map_j[var_c] = storage_map_j[var_c] - (var_f.length - var_f.length);
        require((var_f.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Withdrawn less than Amount");
        require(((var_f.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Withdrawn less than Amount");
        var_c = keccak256(var_i);
        storage_map_j[var_c] = storage_map_j[var_c] - (var_f.length - var_f.length);
        var_c = keccak256(var_i);
        storage_map_j[var_c] = storage_map_j[var_c] - (var_f.length - var_f.length);
        if (storage_map_j[var_c]) {
            require(storage_map_j[var_c], "Bridge is Filled");
            require((var_f.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Bridge is Filled");
        }
    }
    
    /// @custom:selector    0x8d068043
    /// @custom:signature   requiredSignatures() public returns (uint256)
    function requiredSignatures() public returns (uint256) {
        require(address(store_d).code.length);
        (bool success, bytes memory ret0) = address(store_d).{ value: 0 ether }requiredSignatures(); // call
        require(!ret0.length < 0x20);
        return var_d.length;
    }
    
    /// @custom:selector    0x95e54a17
    /// @custom:signature   maxAvailablePerTx() public view returns (uint256)
    function maxAvailablePerTx() public view returns (uint256) {
        uint256 var_f = 0x20 + (0x10 + (0x20 + var_f));
        if (var_f.length < 0x20) {
            var_a = keccak256(var_i);
            if (store_d > storage_map_e[var_a]) {
                if (store_d < (store_d - storage_map_e[var_a])) {
                    return store_d;
                    return store_d - storage_map_e[var_a];
                    if ((var_f.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20) {
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x99439089
    /// @custom:signature   validatorContract() public view returns (address)
    function validatorContract() public view returns (address) {
        return address(store_d);
    }
    
    /// @custom:selector    0xaffed0e0
    /// @custom:signature   nonce() public view returns (uint256)
    function nonce() public view returns (uint256) {
        return store_d;
    }
    
    /// @custom:selector    0xda742228
    /// @custom:signature   setTrustedForwarder(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setTrustedForwarder(address arg0) public {
        require(msg.sender == (address(store_d)));
        store_d = (address(arg0)) | (uint96(store_d));
    }
    
    /// @custom:selector    0x904377ec
    /// @custom:signature   setInterestReceiver(address arg0, address arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function setInterestReceiver(address arg0, address arg1) public {
        require(msg.sender == (address(store_d)));
        require(!(address(this) == (address(arg1))), "Receiver can't be the Bridge");
        uint256 var_f = 0x14 + (0x10 + (0x20 + var_f));
        require(var_f.length < 0x20, "Receiver can't be the Bridge");
        var_a = keccak256(var_i);
        storage_map_e[var_a] = (address(arg1)) | (uint96(storage_map_e[var_a]));
        require((var_f.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0x20, "Receiver can't be the Bridge");
        var_a = keccak256(var_i);
        storage_map_e[var_a] = (address(arg1)) | (uint96(storage_map_e[var_a]));
        var_a = var_a;
    }
    
    /// @custom:selector    0x7ea5f8d4
    /// @custom:signature   hashiManager() public view returns (address)
    function hashiManager() public view returns (address) {
        return address(store_d);
    }
}