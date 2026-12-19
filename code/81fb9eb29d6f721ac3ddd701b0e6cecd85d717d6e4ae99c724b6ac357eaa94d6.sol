// heimdall 0.9.2 (decompile), runtime code of 0x544ee990af4d8d9724a0d03717cc79a328c4e6e7, read at block 26,660,000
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
    uint256 public constant unresolved_7b8c5d1a = 719320502993143068193557223077378993081649236787;
    uint256 public constant unresolved_33603e9a = 1453822395560349603530399329814403950200955431978;
    uint256 public constant unresolved_94430fa5 = 383729645941358223586800115189053225969362399496;
    uint256 public constant unresolved_d0874d44 = 1324651974802358684791087448920044549263305198181;
    uint256 public constant unresolved_4dede3de = 269262443724357235802635889154661174566859856655;
    bytes public constant unresolved_b6020edb = 0xBytes([0, 0, 0]);
    uint256 public constant unresolved_ad5c4648 = 746077813119786162781824270067693791825153211057;
    uint256 public constant unresolved_3a7e4713 = 1364068194842176056990105843868530818345537040110;
    uint256 public constant unresolved_ce9e13bb = 1002124440272863313389528143402176764941454694449;
    uint256 public constant unresolved_0a540dfc = 361603862301175830270829295471574042632211261965;
    uint256 public constant unresolved_33808381 = 324353770474104471911848712228213737293802044305;
    uint256 public constant unresolved_84b366dc = 324353770474104471911848712228213737293802044305;
    uint256 public constant unresolved_9bb43d0b = 136926590244741707835783511284120444470520823151;
    uint256 public constant unresolved_c7e7af64 = 1444562459983776253370588405576509923705325865913;
    uint256 public constant unresolved_75dc1c91 = 532232367980217530447904059684292708405360127796;
    bytes public constant unresolved_c8c72455 = 0xBytes([0, 0, 0]);
    uint256 public constant unresolved_e5372d07 = 1459160963428372593982847283750836524859042520264;
    uint256 public constant unresolved_f66d9d19 = 1244916853298529880220974280737388995941582769569;
    
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_d;
    bool public unresolved_076a3920;
    uint256 public unresolved_affed0e0;
    address public unresolved_8da5cb5b;
    
    event Event_fa7b8eab();
    event Event_15e48f4d();
    event Event_e958c33a();
    event Event_933eb72e();
    event Event_64aa4f6d();
    event Event_dbf36a10();
    event Event_eb262e01();
    error CustomError_00000000();
    event Event_8be0079c();
    
    /// @custom:selector    0x2e7a2062
    /// @custom:signature   Unresolved_2e7a2062(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_2e7a2062(uint256 arg0, uint256 arg1) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(!bytes1(unresolved_076a3920));
        require(((var_h + 0xe0) < var_h) | ((var_h + 0xe0) > 0xffffffffffffffff));
        require(arg1 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xb69ef8a8
    /// @custom:signature   Unresolved_b69ef8a8() public payable returns (uint256)
    function Unresolved_b69ef8a8() public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        var_a = var_a;
        require(address(var_a).code.length);
        return abi.encodePacked(address(this).balance, 0);
        address var_d = address(this);
        var_b = 0x24;
        require(((var_e + 0x60) < var_e) | ((var_e + 0x60) > 0xffffffffffffffff));
        var_a = var_a;
        (bool success, bytes memory ret0) = address(var_a).Unresolved_70a08231(var_d); // staticcall
        require(!ret0.length);
        return abi.encodePacked(address(this).balance, 0);
        require((((0x60 + var_i) + 0x20) - 0x80) < 0x20);
        return abi.encodePacked(address(this).balance, var_b);
        if (!var_i < 0x20) {
            return abi.encodePacked(address(this).balance, 0);
            if (ret0.length > 0xffffffffffffffff) {
            }
        }
    }
    
    /// @custom:selector    0xf04e283e
    /// @custom:signature   Unresolved_f04e283e(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f04e283e(address arg0) public payable {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - unresolved_8da5cb5b, CustomError_82b42900());
        var_b = 0x389a75e1;
        require(block.timestamp > storage_map_c[var_b], CustomError_6f5e8818());
        storage_map_c[var_b] = 0;
        emit Event_8be0079c(unresolved_8da5cb5b, address(arg0));
        unresolved_8da5cb5b = address(arg0);
    }
    
    /// @custom:selector    0x3ccfd60b
    /// @custom:signature   Unresolved_3ccfd60b() public payable
    function Unresolved_3ccfd60b() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        var_a = var_a;
        require(msg.sender - var_a, "reentrancy");
        require(!(!bytes1(unresolved_076a3920 >> 0x10)), "reentrancy");
        unresolved_076a3920 = (uint248(unresolved_076a3920)) | 0x010000;
        var_a = var_a;
        require(address(var_a).code.length);
        require(!address(var_a).code.length);
        require(address(0x2f2a2543b76a4166549f7aab2e75bef0aefc5b0f).code.length);
        require(!address(0x2f2a2543b76a4166549f7aab2e75bef0aefc5b0f).code.length);
        require(address(0xda10009cbd5d07dd0cecc66161fc93d7c9000da1).code.length);
        require(!address(0xda10009cbd5d07dd0cecc66161fc93d7c9000da1).code.length);
        require(!address(this).balance);
        require(((var_f + 0x80) < var_f) | ((var_f + 0x80) > 0xffffffffffffffff));
        uint256 var_f = var_f + 0x80;
        var_h = msg.data[4:100];
        require(!var_f.length);
        var_a = var_a;
        require(!0x02 < var_f.length);
        (bool success, bytes memory ret0) = address(this).Unresolved_b69ef8a8(var_m); // staticcall
        var_a = var_a;
        emit Event_eb262e01(0 ^ var_a, 0 ^ var_a, block.number);
        unresolved_076a3920 = uint248(unresolved_076a3920);
        require(0x40 > ret0.length);
        require(((var_f + 0x40) < var_f) | ((var_f + 0x40) > 0xffffffffffffffff));
        var_f = var_f + 0x40;
        require(((var_f + 0x40) - var_f) < 0x40);
        var_a = var_a;
        emit Event_eb262e01(var_f.length ^ var_a, (var_r) ^ var_a, block.number);
        unresolved_076a3920 = uint248(unresolved_076a3920);
        if (address(var_s)) {
            require(address(var_s));
            address var_t = address(this);
            require(!address(var_s));
            var_f = var_f + 0x60;
            (bool success, bytes memory ret0) = address(var_s).Unresolved_70a08231(var_t, var_u); // staticcall
            require(((var_f + 0x60) < var_f) | ((var_f + 0x60) > 0xffffffffffffffff));
            require(!ret0.length);
            require((((0x60 + var_v) + 0x20) - 0x80) < 0x20);
        }
        if (var_v < 0x20) {
        }
        if (ret0.length > 0xffffffffffffffff) {
        }
    }
    
    /// @custom:selector    0x5cb18b36
    /// @custom:signature   Unresolved_5cb18b36() public payable
    function Unresolved_5cb18b36() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        var_a = var_a;
        require(msg.sender - var_a, "reentrancy");
        require(!(!bytes1(unresolved_076a3920 >> 0x10)), "reentrancy");
        unresolved_076a3920 = (uint248(unresolved_076a3920)) | 0x010000;
        var_a = var_a;
        if (address(var_a).code.length) {
            if (!address(var_a).code.length) {
                if (address(0x2f2a2543b76a4166549f7aab2e75bef0aefc5b0f).code.length) {
                    if (!address(0x2f2a2543b76a4166549f7aab2e75bef0aefc5b0f).code.length) {
                        if (address(0xda10009cbd5d07dd0cecc66161fc93d7c9000da1).code.length) {
                            if (!address(0xda10009cbd5d07dd0cecc66161fc93d7c9000da1).code.length) {
                                if (!address(this).balance) {
                                    var_a = var_a;
                                    emit Event_15e48f4d(msg.sender ^ var_a);
                                    unresolved_076a3920 = uint248(unresolved_076a3920);
                                    var_a = var_a;
                                    (bool success, bytes memory ret0) = address(var_a).transfer(address(this).balance);
                                    var_a = var_a;
                                    emit Event_15e48f4d(msg.sender ^ var_a);
                                    unresolved_076a3920 = uint248(unresolved_076a3920);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x0aab6e8c
    /// @custom:signature   Unresolved_0aab6e8c() public payable
    function Unresolved_0aab6e8c() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        var_a = var_a;
        if (msg.sender - var_a) {
            var_a = var_a;
            if (address(var_a).code.length) {
                if (!address(var_a).code.length) {
                    if (address(0x2f2a2543b76a4166549f7aab2e75bef0aefc5b0f).code.length) {
                        if (!address(0x2f2a2543b76a4166549f7aab2e75bef0aefc5b0f).code.length) {
                            if (address(0xda10009cbd5d07dd0cecc66161fc93d7c9000da1).code.length) {
                                if (!address(0xda10009cbd5d07dd0cecc66161fc93d7c9000da1).code.length) {
                                    if (!address(this).balance) {
                                        var_a = var_a;
                                        emit Event_15e48f4d(msg.sender ^ var_a);
                                        var_a = var_a;
                                        (bool success, bytes memory ret0) = address(var_a).transfer(address(this).balance);
                                        var_a = var_a;
                                        emit Event_15e48f4d(msg.sender ^ var_a);
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x25692962
    /// @custom:signature   Unresolved_25692962() public payable
    function Unresolved_25692962() public payable {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        var_a = 0x389a75e1;
        storage_map_d[var_a] = block.timestamp + 0x02a300;
        emit Event_dbf36a10(msg.sender);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - unresolved_8da5cb5b, CustomError_82b42900());
        require(!(arg0 << 0x60), CustomError_7448fbae());
        emit Event_8be0079c(unresolved_8da5cb5b, address(arg0));
        unresolved_8da5cb5b = address(arg0);
    }
    
    /// @custom:selector    0xfee81cf4
    /// @custom:signature   Unresolved_fee81cf4(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_fee81cf4(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        var_a = 0x389a75e1;
        return storage_map_d[var_a];
    }
    
    /// @custom:selector    0x54d1f13d
    /// @custom:signature   Unresolved_54d1f13d() public payable
    function Unresolved_54d1f13d() public payable {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        var_a = 0x389a75e1;
        storage_map_d[var_a] = 0;
        emit Event_fa7b8eab(msg.sender);
    }
    
    /// @custom:selector    0x8261f2d0
    /// @custom:signature   Unresolved_8261f2d0() public payable
    function Unresolved_8261f2d0() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        var_a = var_a;
        if (msg.sender - var_a) {
            require(msg.sender - var_a);
            uint256 var_c = var_c + 0x80;
            require(((var_c + 0x80) < var_c) | ((var_c + 0x80) > 0xffffffffffffffff));
            var_a = var_a;
            require(!var_c.length);
            var_a = var_a;
            emit Event_e958c33a(msg.sender ^ var_a);
            require(!0x02 < var_c.length);
            require(address(var_i));
            address var_k = address(this);
            require(!address(var_i));
            var_c = var_c + 0x60;
            (bool success, bytes memory ret0) = address(var_i).Unresolved_70a08231(var_k); // staticcall
            require(((var_c + 0x60) < var_c) | ((var_c + 0x60) > 0xffffffffffffffff));
            require(!ret0.length);
            require((((0x60 + var_m) + 0x20) - 0x80) < 0x20);
        }
        if (var_m < 0x20) {
        }
        if (ret0.length > 0xffffffffffffffff) {
        }
    }
    
    /// @custom:selector    0x89fc6692
    /// @custom:signature   Unresolved_89fc6692(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_89fc6692(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_d[var_a];
    }
    
    /// @custom:selector    0x09c5eabe
    /// @custom:signature   Unresolved_09c5eabe(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_09c5eabe(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        var_a = var_a;
        require(msg.sender - var_a, "reentrancy");
        require(!(!bytes1(unresolved_076a3920 >> 0x10)), "reentrancy");
        unresolved_076a3920 = (uint248(unresolved_076a3920)) | 0x010000;
        if (msg.sender - 0x4337084d9e255ff0702461cf8895ce9e3b5ff108) {
            var_a = var_a;
            require(msg.sender - 0x4337084d9e255ff0702461cf8895ce9e3b5ff108);
            require(address(var_a).code.length);
            require(!address(var_a).code.length);
            require(address(0x2f2a2543b76a4166549f7aab2e75bef0aefc5b0f).code.length);
            require(!address(0x2f2a2543b76a4166549f7aab2e75bef0aefc5b0f).code.length);
            require(address(0xda10009cbd5d07dd0cecc66161fc93d7c9000da1).code.length);
            require(!address(0xda10009cbd5d07dd0cecc66161fc93d7c9000da1).code.length);
            require(!address(this).balance);
            uint256 var_g = var_g + 0x80;
            require(((var_g + 0x80) < var_g) | ((var_g + 0x80) > 0xffffffffffffffff));
            var_a = var_a;
            require(!var_g.length);
            unresolved_076a3920 = uint248(unresolved_076a3920);
            require(!0x02 < var_g.length);
            require(address(var_l));
            address var_n = address(this);
            require(!address(var_l));
            var_g = var_g + 0x60;
            (bool success, bytes memory ret0) = address(var_l).Unresolved_70a08231(var_n); // staticcall
            require(((var_g + 0x60) < var_g) | ((var_g + 0x60) > 0xffffffffffffffff));
            require(!ret0.length);
            require((((0x60 + var_p) + 0x20) - 0x80) < 0x20);
        }
        if (var_p < 0x20) {
        }
        require(ret0.length > 0xffffffffffffffff);
        unresolved_076a3920 = uint248(unresolved_076a3920);
    }
    
    /// @custom:selector    0x8f970df0
    /// @custom:signature   Unresolved_8f970df0() public payable
    function Unresolved_8f970df0() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        var_a = var_a;
        require(msg.sender - var_a, "reentrancy");
        require(!(!bytes1(unresolved_076a3920 >> 0x10)), "reentrancy");
        var_c = 0x20;
        unresolved_076a3920 = (uint248(unresolved_076a3920)) | 0x010000;
        (bool success, bytes memory ret0) = address(this).Unresolved_b69ef8a8(var_c); // staticcall
        var_a = var_a;
        emit Event_eb262e01(0 ^ var_a, 0 ^ var_a, block.number);
        require(!address(this).balance);
        unresolved_076a3920 = uint248(unresolved_076a3920);
        var_a = var_a;
        (bool success, bytes memory ret0) = address(var_a).transfer(address(this).balance);
        unresolved_076a3920 = uint248(unresolved_076a3920);
        require(0x40 > ret0.length);
        require(((var_h + 0x40) < var_h) | ((var_h + 0x40) > 0xffffffffffffffff));
        uint256 var_h = var_h + 0x40;
        require(((var_h + 0x40) - var_h) < 0x40);
    }
    
    /// @custom:selector    0x1f2bc010
    /// @custom:signature   Unresolved_1f2bc010() public payable
    function Unresolved_1f2bc010() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(!(!bytes1(unresolved_076a3920 >> 0x10)), "reentrancy");
        unresolved_076a3920 = (uint248(unresolved_076a3920)) | 0x010000;
        if (unresolved_076a3920) {
            unresolved_076a3920 = uint248(unresolved_076a3920);
            unresolved_076a3920 = 0x0101 | (uint240(unresolved_076a3920));
            var_e = var_e;
            emit Event_64aa4f6d(var_e ^ msg.sender);
            emit Event_933eb72e(0x5e56a03e33fba01db518f02e39ed8b6c408d0b51dc04922680baa1a757c48925);
            unresolved_076a3920 = uint248(unresolved_076a3920);
        }
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable
    function Unresolved_715018a6() public payable {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - unresolved_8da5cb5b, CustomError_82b42900());
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
        unresolved_8da5cb5b = 0;
    }
    
    /// @custom:selector    0x19822f7c
    /// @custom:signature   Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120);
        require(msg.sender - 0x4337084d9e255ff0702461cf8895ce9e3b5ff108);
        require(arg0 - (address(arg0)));
        require(address(this) - (address(arg0)));
        return 0x01;
        require((arg0 + 0x20) - unresolved_affed0e0);
        return 0x01;
        require(arg0 + (arg0 + 0xe0) > 0xffffffffffffffff);
        if (!(arg0 + (arg0 + 0xe0)) < 0x14) {
        }
        return 0x01;
    }
}