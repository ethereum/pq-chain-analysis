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
    uint256 public constant ALLOWLIST_STRUCT_TYPEHASH = 89230965684678649644460010046025271620435513590496207059986964166024913101951;
    uint256 public constant getPoolId = 55537745593425690879546166877834902876303741303681934884848186611855639183395;
    uint256 public constant getProtocolFeesCollector = 917992851721425517949484045373545663128781962520;
    bytes public constant getScalingFactors = 0xBytes([0, 0]);
    uint256 public constant getSwapFeePercentage = 0;
    uint256 public constant getVault = 1205080156814174426969210395551571685601853268627;
    uint256 public constant SWAP_STRUCT_TYPEHASH = 59724907413171505987882424400181912438182245561993035939481905887339441767158;
    uint256 public constant unresolved_893d20e8 = 1062488491900878629424266116482631147622884293147;
    
    bytes32 store_f; // storage slot: 0x02
    string public unresolved_06fdde03; // storage slot: 0x03
    string public unresolved_95d89b41; // storage slot: 0x04
    uint8 store_k; // storage slot: 0x05
    bytes32 store_l; // storage slot: 0x08
    uint8 store_e; // storage slot: 0x08
    bytes32 store_h; // storage slot: 0x09
    uint256 store_a; // storage slot: 0x0a
    uint8 store_o; // storage slot: 0x0b
    bytes public getOracleParams; // storage slot: 0x0c
    uint128 store_c; // storage slot: 0x0d
    
    mapping(address => bytes32) storage_map_m; // storage slot: 0x00
    mapping(address => mapping(address => uint256)) storage_map_j; // storage slot: 0x01
    mapping(address => bytes32) storage_map_d; // storage slot: 0x06
    mapping(uint256 => bytes32) storage_map_g; // storage slot: 0x07
    
    event Event_8c5be1e5();
    event PausedStateChanged(bool);
    event PegStatesUpdated(bool, bool);
    
    /// @custom:selector    0x63843be4
    /// @custom:signature   evaluateStablesPegStates() public payable
    function evaluateStablesPegStates() public payable {
        require(store_a != 0x02, "BAL#400");
        store_a = 0x02;
        require(block.timestamp > 0x6baf654b, "BAL#402");
        if (!(0x01 & getOracleParams >> 0x5c)) {
            getOracleParams = getOracleParams;
            emit PegStatesUpdated(0x01 & getOracleParams >> 0x5e, 0x01 & getOracleParams >> 0x5d);
            store_a = 0x01;
        } else {
            require(address(0xf4030086522a5beea4988f8ca5b36dbc97bee88c).code.length);
            (bool success, bytes memory ret0) = address(0xf4030086522a5beea4988f8ca5b36dbc97bee88c).Unresolved_feaf968c(var_c); // staticcall
            require(success);
            uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_d + ret0.length - var_d >= 0xa0);
            require(var_e == uint80(var_e));
            require(var_f != uint80(var_f), "SWAAP#23");
        }
    }
    
    /// @custom:selector    0x851c1bb3
    /// @custom:signature   getActionId(bytes4 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function getActionId(bytes4 arg0) public pure returns (uint256) {
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        uint256 var_d = var_d + 0x44;
        return keccak256(memory[0x20 + var_d:0x20 + var_d + var_f]);
    }
    
    /// @custom:selector    0xaaabadc5
    /// @custom:signature   getAuthorizer() public payable returns (address)
    function getAuthorizer() public payable returns (address) {
        require(address(0xd315a9c38ec871068fec378e4ce78af528c76293).code.length);
        (bool success, bytes memory ret0) = address(0xd315a9c38ec871068fec378e4ce78af528c76293).getAuthorizer(); // staticcall
        require(success);
        uint256 var_b = var_b + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_b + ret0.length - var_b >= 0x20);
        require(var_c == address(var_c));
        return address(var_c);
    }
    
    /// @custom:selector    0xed24911d
    /// @custom:signature   getDomainSeparator() public view returns (uint256)
    function getDomainSeparator() public view returns (uint256) {
        uint256 var_g = 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_g)))));
        var_h = keccak256(memory[0x20 + var_g:0x20 + var_g + var_i]);
        return var_h;
    }
    
    /// @custom:selector    0x291a4f2c
    /// @custom:signature   getHodlBalancesPerPT() public view returns (bytes memory)
    function getHodlBalancesPerPT() public view returns (bytes memory) {
        return abi.encodePacked(store_c, store_c);
    }
    
    /// @custom:selector    0x90193b7c
    /// @custom:signature   getNextNonce(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getNextNonce(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_d[arg0];
    }
    
    /// @custom:selector    0x976cc290
    /// @custom:signature   getOnChainAmountInPerOut(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getOnChainAmountInPerOut(address arg0) public payable returns (uint256) {
        require(true);
        if (!0x01 && !0x01) {
            if (!0x01) {
                require(address(0x3e7d1eab13ad0104d2750b8863b489d65364e32d).code.length);
                (bool success, bytes memory ret0) = address(0x3e7d1eab13ad0104d2750b8863b489d65364e32d).Unresolved_feaf968c(var_b); // staticcall
                require(success);
                uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_c + ret0.length - var_c >= 0xa0);
                require(var_d == uint80(var_d));
                require(var_e != uint80(var_e), "SWAAP#23");
            } else {
                require(!0x0de0b6b3a7640000, "BAL#005");
                require(!0x0de0b6b3a7640000, "BAL#005");
                return 0x0de0b6b3a7640000;
                revert("BAL#004");
            }
        }
    }
    
    /// @custom:selector    0x1c0de051
    /// @custom:signature   getPausedState() public view returns (bool)
    function getPausedState() public view returns (bool) {
        if (block.timestamp > 0x6baf654b) {
            return abi.encodePacked(block.timestamp <= 0x6baf654b, 0x6b38be4b, 0x6baf654b);
        } else {
            return abi.encodePacked(store_e, 0x6b38be4b, 0x6baf654b);
        }
    }
    
    /// @custom:selector    0xf67446ed
    /// @custom:signature   getPoolParameters() public view returns (bytes memory)
    function getPoolParameters() public view returns (bytes memory) {
        return abi.encodePacked((getOracleParams >> 0x4d & 0x3fff) * 0x0de0b6b3a7640000 / 0x2710, (getOracleParams >> 0x3f & 0x3fff) * 0x0de0b6b3a7640000 / 0x2710, (getOracleParams >> 0x31 & 0x3fff) * 0x0de0b6b3a7640000 / 0x2710, getOracleParams, getOracleParams >> 0x20 & 0x01ffff);
    }
    
    /// @custom:selector    0xa2056649
    /// @custom:signature   getPoolPerformance() public payable
    function getPoolPerformance() public payable {
        require(address(0xd315a9c38ec871068fec378e4ce78af528c76293).code.length);
        (bool success, bytes memory ret0) = address(0xd315a9c38ec871068fec378e4ce78af528c76293).Unresolved_f94d4668(0x7ac940038125796a7819652136c3f16db9b5568c000200000000000000000023); // staticcall
        require(success);
        uint256 var_c = var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
        require(var_c + ret0.length - var_c >= 0x60);
        require(var_d <= 0xffffffffffffffff);
        require(var_c + var_d + 0x1f < var_c + ret0.length);
        if (var_e <= 0xffffffffffffffff && !(var_c + (0x20 * var_e + 0x20) < var_c | var_c + (0x20 * var_e + 0x20) > 0xffffffffffffffff)) {
            uint256 var_c = var_c + (0x20 * var_e + 0x20);
            require(var_c + ret0.length >= 0x20 + (var_c + var_d + var_e * 0x20));
            if (0 >= var_e) {
                require(var_g <= 0xffffffffffffffff);
                require(var_c + var_g + 0x1f < var_c + ret0.length);
                if (var_h <= 0xffffffffffffffff && !(var_c + (0x20 * var_h + 0x20) < var_c | var_c + (0x20 * var_h + 0x20) > 0xffffffffffffffff)) {
                    uint256 var_c = var_c + (0x20 * var_h + 0x20);
                    require(var_c + ret0.length >= 0x20 + (var_c + var_g + var_h * 0x20));
                    uint256 var_c = var_c + 0x60;
                    if (0 < var_d && 0x01 < var_d) {
                        if (0 >= var_d && (!0x01 && !0x01)) {
                            if (!0x01) {
                                require(address(0x3e7d1eab13ad0104d2750b8863b489d65364e32d).code.length);
                                (bool success, bytes memory ret0) = address(0x3e7d1eab13ad0104d2750b8863b489d65364e32d).Unresolved_(memory[var_c:var_c + (0x04 + var_c - var_c)]); // staticcall
                                require(success);
                                uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                require(var_c + ret0.length - var_c >= 0xa0);
                                require(var_d == uint80(var_d));
                            } else {
                                require(!0x0de0b6b3a7640000, "BAL#005");
                                if (0 < var_d && 0x01 < var_d) {
                                    require(store_f, "BAL#004");
                                    require(var_n, "BAL#005");
                                    if (var_n) {
                                        require(var_n * 0x0de0b6b3a7640000 / var_n == 0x0de0b6b3a7640000, "BAL#005");
                                    }
                                }
                                revert("BAL#004");
                            }
                        }
                        revert("BAL#103");
                    }
                }
            } else {
                require(var_s == address(var_s));
            }
        }
    }
    
    /// @custom:selector    0x2d8bc495
    /// @custom:signature   getQuoteBitmapWord(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getQuoteBitmapWord(uint256 arg0) public view returns (uint256) {
        return storage_map_g[arg0];
    }
    
    /// @custom:selector    0xb35056b8
    /// @custom:signature   inRecoveryMode() public view returns (bool)
    function inRecoveryMode() public view returns (bool) {
        return 0x01 & store_h >> 0xff;
    }
    
    /// @custom:selector    0xd146fd1b
    /// @custom:signature   isAllowlistEnabled() public view returns (bool)
    function isAllowlistEnabled() public view returns (bool) {
        return 0x01 & getOracleParams >> 0x5f;
    }
    
    /// @custom:selector    0xc7e50217
    /// @custom:signature   setMaxPerfDev(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setMaxPerfDev(uint256 arg0) public payable {
        uint256 var_d = var_d + 0x44;
        require(msg.sender == 0xba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1b, "BAL#401");
        require(address(0xd315a9c38ec871068fec378e4ce78af528c76293).code.length);
        (bool success, bytes memory ret0) = address(0xd315a9c38ec871068fec378e4ce78af528c76293).getAuthorizer(); // staticcall
        require(success);
        uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_d + ret0.length - var_d >= 0x20);
        require(var_m == address(var_m));
        var_o = keccak256(memory[0x20 + var_d:0x20 + var_d + var_m]);
        require(address(var_m).code.length);
        (bool success, bytes memory ret0) = address(address(var_m)).Unresolved_9be2a884(var_o); // staticcall
        require(success);
        require(ret0.length < 0x20, "BAL#401");
    }
    
    /// @custom:selector    0x5e54841a
    /// @custom:signature   setMaxPriceDev(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setMaxPriceDev(uint256 arg0) public payable {
        uint256 var_d = var_d + 0x44;
        require(msg.sender == 0xba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1b, "BAL#401");
        require(address(0xd315a9c38ec871068fec378e4ce78af528c76293).code.length);
        (bool success, bytes memory ret0) = address(0xd315a9c38ec871068fec378e4ce78af528c76293).getAuthorizer(); // staticcall
        require(success);
        uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_d + ret0.length - var_d >= 0x20);
        require(var_m == address(var_m));
        var_o = keccak256(memory[0x20 + var_d:0x20 + var_d + var_m]);
        require(address(var_m).code.length);
        (bool success, bytes memory ret0) = address(address(var_m)).Unresolved_9be2a884(var_o); // staticcall
        require(success);
        require(ret0.length < 0x20, "BAL#401");
    }
    
    /// @custom:selector    0x68eda8c7
    /// @custom:signature   setMaxTargetDev(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setMaxTargetDev(uint256 arg0) public payable {
        uint256 var_d = var_d + 0x44;
        require(msg.sender == 0xba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1b, "BAL#401");
        require(address(0xd315a9c38ec871068fec378e4ce78af528c76293).code.length);
        (bool success, bytes memory ret0) = address(0xd315a9c38ec871068fec378e4ce78af528c76293).getAuthorizer(); // staticcall
        require(success);
        uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_d + ret0.length - var_d >= 0x20);
        require(var_m == address(var_m));
        var_o = keccak256(memory[0x20 + var_d:0x20 + var_d + var_m]);
        require(address(var_m).code.length);
        (bool success, bytes memory ret0) = address(address(var_m)).Unresolved_9be2a884(var_o); // staticcall
        require(success);
        require(ret0.length < 0x20, "BAL#401");
    }
    
    /// @custom:selector    0x72dde816
    /// @custom:signature   setPerfUpdateInterval(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setPerfUpdateInterval(uint256 arg0) public payable {
        uint256 var_d = var_d + 0x44;
        require(msg.sender == 0xba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1b, "BAL#401");
        require(address(0xd315a9c38ec871068fec378e4ce78af528c76293).code.length);
        (bool success, bytes memory ret0) = address(0xd315a9c38ec871068fec378e4ce78af528c76293).getAuthorizer(); // staticcall
        require(success);
        uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_d + ret0.length - var_d >= 0x20);
        require(var_m == address(var_m));
        var_o = keccak256(memory[0x20 + var_d:0x20 + var_d + var_m]);
        require(address(var_m).code.length);
        (bool success, bytes memory ret0) = address(address(var_m)).Unresolved_9be2a884(var_o); // staticcall
        require(success);
        require(ret0.length < 0x20, "BAL#401");
    }
    
    /// @custom:selector    0x38e9922e
    /// @custom:signature   setSwapFeePercentage(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setSwapFeePercentage(uint256 arg0) public payable {
        uint256 var_d = var_d + 0x44;
        if (!0) {
            require(address(0xd315a9c38ec871068fec378e4ce78af528c76293).code.length);
            (bool success, bytes memory ret0) = address(0xd315a9c38ec871068fec378e4ce78af528c76293).getAuthorizer(); // staticcall
            require(success);
            uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_d + ret0.length - var_d >= 0x20);
            require(var_i == address(var_i));
            var_k = keccak256(memory[0x20 + var_d:0x20 + var_d + var_i]);
            require(address(var_i).code.length);
            (bool success, bytes memory ret0) = address(address(var_i)).Unresolved_9be2a884(var_k); // staticcall
            require(success);
            require(ret0.length < 0x20, "BAL#401");
        } else {
            require(msg.sender == 0xba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1b, "BAL#401");
        }
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (bool) {
        require(true);
        storage_map_j[msg.sender][arg0] = arg1;
        emit Event_8c5be1e5(msg.sender, arg0, arg1);
        return true;
    }
    
    /// @custom:selector    0x18160ddd
    /// @custom:signature   Unresolved_18160ddd() public view returns (uint256)
    function Unresolved_18160ddd() public view returns (uint256) {
        return store_f;
    }
    
    /// @custom:selector    0x238ac933
    /// @custom:signature   Unresolved_238ac933() public view returns (address)
    function Unresolved_238ac933() public view returns (address) {
        return getOracleParams;
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x313ce567
    /// @custom:signature   Unresolved_313ce567() public view returns (bool)
    function Unresolved_313ce567() public view returns (bool) {
        return store_k;
    }
    
    /// @custom:selector    0x3644e515
    /// @custom:signature   Unresolved_3644e515() public view returns (uint256)
    function Unresolved_3644e515() public view returns (uint256) {
        uint256 var_g = 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_g)))));
        var_h = keccak256(memory[0x20 + var_g:0x20 + var_g + var_i]);
        return var_h;
    }
    
    /// @custom:selector    0x39509351
    /// @custom:signature   Unresolved_39509351(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_39509351(address arg0, uint256 arg1) public payable returns (bool) {
        require(true);
        require(arg1 + storage_map_j[msg.sender][arg0] >= storage_map_j[msg.sender][arg0], "BAL#000");
        storage_map_j[msg.sender][arg0] += arg1;
        emit Event_8c5be1e5(msg.sender, arg0, arg1 + storage_map_j[msg.sender][arg0]);
        return true;
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a(uint32 arg0) public payable
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_3f4ba83a(uint32 arg0) public payable {
        uint256 var_d = var_d + 0x44;
        require(msg.sender == 0xba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1b, "BAL#401");
        require(block.timestamp < 0x6b38be4b, "BAL#403");
        store_l = store_l & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        emit PausedStateChanged(0);
        require(address(0xd315a9c38ec871068fec378e4ce78af528c76293).code.length);
        (bool success, bytes memory ret0) = address(0xd315a9c38ec871068fec378e4ce78af528c76293).getAuthorizer(); // staticcall
        require(success);
        uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_d + ret0.length - var_d >= 0x20);
        require(var_m == address(var_m));
        var_o = keccak256(memory[0x20 + var_d:0x20 + var_d + var_m]);
        require(address(var_m).code.length);
        (bool success, bytes memory ret0) = address(address(var_m)).Unresolved_9be2a884(var_o); // staticcall
        require(success);
        require(ret0.length >= 0x20);
    }
    
    /// @custom:selector    0x45aafdca
    /// @custom:signature   Unresolved_45aafdca(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_45aafdca(uint256 arg0) public pure {
        revert();
    }
    
    /// @custom:selector    0x54a844ba
    /// @custom:signature   Unresolved_54a844ba(uint32 arg0) public payable
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_54a844ba(uint32 arg0) public payable {
        uint256 var_d = var_d + 0x44;
        revert("BAL#401");
    }
    
    /// @custom:selector    0x6028bfd4
    /// @custom:signature   Unresolved_6028bfd4(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6028bfd4(uint256 arg0, address arg1) public pure {
        require(true);
    }
    
    /// @custom:selector    0x6c19e783
    /// @custom:signature   Unresolved_6c19e783(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6c19e783(address arg0) public payable {
        require(true);
        uint256 var_d = var_d + 0x44;
        require(msg.sender == 0xba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1b, "BAL#401");
        require(address(0xd315a9c38ec871068fec378e4ce78af528c76293).code.length);
        (bool success, bytes memory ret0) = address(0xd315a9c38ec871068fec378e4ce78af528c76293).getAuthorizer(); // staticcall
        require(success);
        uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_d + ret0.length - var_d >= 0x20);
        require(var_m == address(var_m));
        var_o = keccak256(memory[0x20 + var_d:0x20 + var_d + var_m]);
        require(address(var_m).code.length);
        (bool success, bytes memory ret0) = address(address(var_m)).Unresolved_9be2a884(var_o); // staticcall
        require(success);
        require(ret0.length < 0x20, "BAL#401");
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   Unresolved_70a08231(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_70a08231(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_m[arg0];
    }
    
    /// @custom:selector    0x74f3b009
    /// @custom:signature   Unresolved_74f3b009(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_74f3b009(uint256 arg0, address arg1) public pure {
        require(true);
    }
    
    /// @custom:selector    0x7b749c45
    /// @custom:signature   Unresolved_7b749c45(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_7b749c45(uint256 arg0) public payable {
        if (msg.data.length - 0x04 >= 0x20) {
            uint256 var_d = var_d + 0x44;
            require(msg.sender == 0xba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1b, "BAL#401");
            require(address(0xd315a9c38ec871068fec378e4ce78af528c76293).code.length);
            (bool success, bytes memory ret0) = address(0xd315a9c38ec871068fec378e4ce78af528c76293).getAuthorizer(); // staticcall
            require(success);
            uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_d + ret0.length - var_d >= 0x20);
            require(var_m == address(var_m));
            var_o = keccak256(memory[0x20 + var_d:0x20 + var_d + var_m]);
            require(address(var_m).code.length);
            (bool success, bytes memory ret0) = address(address(var_m)).Unresolved_9be2a884(var_o); // staticcall
            require(success);
            require(ret0.length < 0x20, "BAL#401");
        }
        revert();
    }
    
    /// @custom:selector    0x7ecebe00
    /// @custom:signature   Unresolved_7ecebe00(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7ecebe00(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_d[arg0];
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59(uint32 arg0) public payable
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_8456cb59(uint32 arg0) public payable {
        uint256 var_d = var_d + 0x44;
        require(msg.sender == 0xba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1b, "BAL#401");
        require(block.timestamp < 0x6baf654b, "BAL#425");
        store_l = 0x01 | store_l & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        emit PausedStateChanged(0x01);
        require(address(0xd315a9c38ec871068fec378e4ce78af528c76293).code.length);
        (bool success, bytes memory ret0) = address(0xd315a9c38ec871068fec378e4ce78af528c76293).getAuthorizer(); // staticcall
        require(success);
        uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_d + ret0.length - var_d >= 0x20);
        require(var_m == address(var_m));
        var_o = keccak256(memory[0x20 + var_d:0x20 + var_d + var_m]);
        require(address(var_m).code.length);
        (bool success, bytes memory ret0) = address(address(var_m)).Unresolved_9be2a884(var_o); // staticcall
        require(success);
        require(ret0.length >= 0x20);
    }
    
    /// @custom:selector    0x87ec6817
    /// @custom:signature   Unresolved_87ec6817(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_87ec6817(uint256 arg0, address arg1) public pure {
        require(true);
    }
    
    /// @custom:selector    0x9d2c110c
    /// @custom:signature   Unresolved_9d2c110c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_9d2c110c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length - (0x04 + arg0) < 0x0120, "BAL#205");
    }
    
    /// @custom:selector    0xa457c2d7
    /// @custom:signature   Unresolved_a457c2d7(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a457c2d7(address arg0, uint256 arg1) public payable returns (bool) {
        require(true);
        if (arg0 != 0xd315a9c38ec871068fec378e4ce78af528c76293) {
            if (arg1 < storage_map_j[msg.sender][arg0]) {
                storage_map_j[msg.sender][arg0] -= arg1;
                emit Event_8c5be1e5(msg.sender, arg0, storage_map_j[msg.sender][arg0] - arg1);
            } else {
                storage_map_j[msg.sender][arg0] = 0;
                emit Event_8c5be1e5(msg.sender, arg0, 0);
            }
        } else {
            if (arg1 < type(uint256).max) {
                storage_map_j[msg.sender][arg0] = type(uint256).max - arg1;
                emit Event_8c5be1e5(msg.sender, arg0, type(uint256).max - arg1);
            } else {
                storage_map_j[msg.sender][arg0] = 0;
                emit Event_8c5be1e5(msg.sender, arg0, 0);
            }
        }
        return true;
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   Unresolved_a9059cbb(address arg0, uint256 arg1) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a9059cbb(address arg0, uint256 arg1) public view {
        require(false, "BAL#408");
    }
    
    /// @custom:selector    0xb7b814fc
    /// @custom:signature   Unresolved_b7b814fc(uint32 arg0) public payable
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_b7b814fc(uint32 arg0) public payable {
        uint256 var_d = var_d + 0x44;
        revert("BAL#401");
    }
    
    /// @custom:selector    0xbc0ed3de
    /// @custom:signature   Unresolved_bc0ed3de(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_bc0ed3de(address arg0) public payable {
        require(true);
        uint256 var_d = var_d + 0x44;
        require(msg.sender == 0xba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1b, "BAL#401");
        require(address(0xd315a9c38ec871068fec378e4ce78af528c76293).code.length);
        (bool success, bytes memory ret0) = address(0xd315a9c38ec871068fec378e4ce78af528c76293).getAuthorizer(); // staticcall
        require(success);
        uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_d + ret0.length - var_d >= 0x20);
        require(var_m == address(var_m));
        var_o = keccak256(memory[0x20 + var_d:0x20 + var_d + var_m]);
        require(address(var_m).code.length);
        (bool success, bytes memory ret0) = address(address(var_m)).Unresolved_9be2a884(var_o); // staticcall
        require(success);
        require(ret0.length < 0x20, "BAL#401");
    }
    
    /// @custom:selector    0xd505accf
    /// @custom:signature   Unresolved_d505accf(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d505accf(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xd5c096c4
    /// @custom:signature   Unresolved_d5c096c4(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d5c096c4(uint256 arg0, address arg1) public pure {
        require(true);
    }
    
    /// @custom:selector    0xdd62ed3e
    /// @custom:signature   Unresolved_dd62ed3e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dd62ed3e(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xf05a4dc4
    /// @custom:signature   Unresolved_f05a4dc4() public view returns (bytes memory)
    function Unresolved_f05a4dc4() public view returns (bytes memory) {
        return abi.encodePacked(store_o, store_o, store_o);
    }
    
    /// @custom:selector    0x1708a3f1
    /// @custom:signature   updatePerformance() public payable
    function updatePerformance() public payable {
        require(store_a != 0x02, "BAL#400");
        store_a = 0x02;
        require(!store_e, "BAL#402");
        if (block.timestamp >= getOracleParams + (getOracleParams >> 0x20 & 0x01ffff)) {
            require(address(0xd315a9c38ec871068fec378e4ce78af528c76293).code.length);
            (bool success, bytes memory ret0) = address(0xd315a9c38ec871068fec378e4ce78af528c76293).Unresolved_f94d4668(0x7ac940038125796a7819652136c3f16db9b5568c000200000000000000000023); // staticcall
            require(success);
            uint256 var_c = var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
            require(var_c + ret0.length - var_c >= 0x60);
            require(var_d <= 0xffffffffffffffff);
            require(var_c + var_d + 0x1f < var_c + ret0.length);
            if (var_e <= 0xffffffffffffffff && !(var_c + (0x20 * var_e + 0x20) < var_c | var_c + (0x20 * var_e + 0x20) > 0xffffffffffffffff)) {
                uint256 var_c = var_c + (0x20 * var_e + 0x20);
                require(var_c + ret0.length >= 0x20 + (var_c + var_d + var_e * 0x20));
                if (0 >= var_e) {
                    require(var_g <= 0xffffffffffffffff);
                    require(var_c + var_g + 0x1f < var_c + ret0.length);
                    if (var_h <= 0xffffffffffffffff && !(var_c + (0x20 * var_h + 0x20) < var_c | var_c + (0x20 * var_h + 0x20) > 0xffffffffffffffff)) {
                        uint256 var_c = var_c + (0x20 * var_h + 0x20);
                        require(var_c + ret0.length >= 0x20 + (var_c + var_g + var_h * 0x20));
                        uint256 var_c = var_c + 0x60;
                        if (0 < var_d && 0x01 < var_d) {
                            if (0 >= var_d && (!0x01 && !0x01)) {
                                if (!0x01) {
                                    require(address(0x3e7d1eab13ad0104d2750b8863b489d65364e32d).code.length);
                                    (bool success, bytes memory ret0) = address(0x3e7d1eab13ad0104d2750b8863b489d65364e32d).Unresolved_(memory[var_c:var_c + (0x04 + var_c - var_c)]); // staticcall
                                    require(success);
                                    uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                    require(var_c + ret0.length - var_c >= 0xa0);
                                    require(var_d == uint80(var_d));
                                } else {
                                    if (!0x0de0b6b3a7640000) {
                                        require(!0x0de0b6b3a7640000, "BAL#005");
                                        if (0 < var_d && 0x01 < var_d) {
                                            require(var_n, "BAL#003");
                                            require(!var_n, "BAL#003");
                                        }
                                    }
                                    revert("BAL#004");
                                }
                            }
                            revert("BAL#103");
                        }
                    }
                } else {
                    require(var_s == address(var_s));
                }
            }
        } else {
            store_a = 0x01;
        }
    }
}