// heimdall 0.9.2 (decompile), runtime code of 0x7e6f81de3cd5af318a2ce95774ef66dc98a488fa, read at block 26,660,000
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
    uint256 public constant unresolved_2b7ac3f3 = 1420169186686120768454902890769367158571438653437;
    uint256 public constant unresolved_b0d691fe = 383729706848401342124629491441490834404733931529;
    
    address store_a;
    address public unresolved_8da5cb5b;
    uint256 store_b;
    
    error CustomError_00000000();
    
    /// @custom:selector    0x34fcd5be
    /// @custom:signature   Unresolved_34fcd5be(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_34fcd5be(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(!(arg0 + 0x23) < msg.data.length);
        require(arg0 > 0xffffffffffffffff);
        require(((arg0 + (arg0 << 0x05)) + 0x24) > msg.data.length);
        require(msg.sender - 0x433709009b8330fda32311df1c2afa402ed8d009);
        require(0 < (arg0));
        require(!0 < (arg0));
        require(!(msg.data[(arg0 + 0x24) + 0]) < ((msg.data.length - (arg0 + 0x24)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1));
        require(address(msg.data[(arg0 + 0x24) + (msg.data[(arg0 + 0x24) + 0])]) - (msg.data[(arg0 + 0x24) + (msg.data[(arg0 + 0x24) + 0])]));
        require(!(msg.data[((arg0 + 0x24) + (msg.data[(arg0 + 0x24) + 0])) + 0x40]) < ((msg.data.length - ((arg0 + 0x24) + (msg.data[(arg0 + 0x24) + 0]))) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1));
        require(msg.data[((arg0 + 0x24) + (msg.data[(arg0 + 0x24) + 0])) + (msg.data[((arg0 + 0x24) + (msg.data[(arg0 + 0x24) + 0])) + 0x40])] > 0xffffffffffffffff);
        require((0x20 + ((arg0 + 0x24) + (msg.data[(arg0 + 0x24) + 0]) + (msg.data[((arg0 + 0x24) + (msg.data[(arg0 + 0x24) + 0])) + 0x40]))) > (msg.data.length - (msg.data[((arg0 + 0x24) + (msg.data[(arg0 + 0x24) + 0])) + (msg.data[((arg0 + 0x24) + (msg.data[(arg0 + 0x24) + 0])) + 0x40])])));
        require(msg.data[((arg0 + 0x24) + (msg.data[(arg0 + 0x24) + 0])) + (msg.data[((arg0 + 0x24) + (msg.data[(arg0 + 0x24) + 0])) + 0x40])] > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (msg.data[((arg0 + 0x24) + (msg.data[(arg0 + 0x24) + 0])) + (msg.data[((arg0 + 0x24) + (msg.data[(arg0 + 0x24) + 0])) + 0x40])]))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (msg.data[((arg0 + 0x24) + (msg.data[(arg0 + 0x24) + 0])) + (msg.data[((arg0 + 0x24) + (msg.data[(arg0 + 0x24) + 0])) + 0x40])]))) + 0x1f))) < var_c));
        require((0x20 + ((arg0 + 0x24) + (msg.data[(arg0 + 0x24) + 0]) + (msg.data[((arg0 + 0x24) + (msg.data[(arg0 + 0x24) + 0])) + 0x40]))) + (msg.data[((arg0 + 0x24) + (msg.data[(arg0 + 0x24) + 0])) + (msg.data[((arg0 + 0x24) + (msg.data[(arg0 + 0x24) + 0])) + 0x40])]) > msg.data.length);
        (bool success, bytes memory ret0) = address(msg.data[(arg0 + 0x24) + (msg.data[(arg0 + 0x24) + 0])]).transfer(msg.data[((arg0 + 0x24) + (msg.data[(arg0 + 0x24) + 0])) + 0x20]);
        require(0 - (arg0 == 0x01));
        var_c = (var_c + ret0.length) + 0x20;
    }
    
    /// @custom:selector    0x83995c7d
    /// @custom:signature   Unresolved_83995c7d(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_83995c7d(address arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40, CustomError_cae6d8db());
        require(!(msg.sender == address(this)), CustomError_cae6d8db());
        require(!(0x433709009b8330fda32311df1c2afa402ed8d009 == msg.sender), CustomError_cae6d8db());
        require(arg0, CustomError_cae6d8db());
        require(arg1, CustomError_cae6d8db());
        require(!(address(arg0)), CustomError_cae6d8db());
        require(!(!address(arg0)), CustomError_cae6d8db());
        store_a = arg0;
        store_b = arg1;
        require(arg1, CustomError_cae6d8db());
        require(!arg1, CustomError_cae6d8db());
        store_a = arg0;
        store_b = arg1;
        require(!(msg.sender == address(this)), CustomError_f2654006());
    }
    
    /// @custom:selector    0x3c037ee3
    /// @custom:signature   Unresolved_3c037ee3(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3c037ee3(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(address(arg0) - arg0);
        require(!(msg.sender == address(this)), CustomError_49e27cff());
        require(!(0x433709009b8330fda32311df1c2afa402ed8d009 == msg.sender), CustomError_49e27cff());
        require(!(address(arg0)), CustomError_49e27cff());
        unresolved_8da5cb5b = (uint96(unresolved_8da5cb5b)) | (address(arg0));
        return ;
        require(!(msg.sender == address(this)), CustomError_f2654006());
    }
    
    /// @custom:selector    0xdc609fea
    /// @custom:signature   Unresolved_dc609fea(uint256 arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_dc609fea(uint256 arg0, uint256 arg1, uint256 arg2) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(((0x04 + arg0) + 0x20) + (arg0) - ((0x04 + arg0) + 0x20) < 0x40);
        require((arg0 + 0x20) > 0xffffffffffffffff);
        require(!(((0x04 + arg0) + 0x20) + (arg0 + 0x20) + 0x1f) < (((0x04 + arg0) + 0x20) + (arg0)));
        require((arg0 + 0x20) + (arg0 + 0x20) > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + ((arg0 + 0x20) + (arg0 + 0x20)))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + ((arg0 + 0x20) + (arg0 + 0x20)))) + 0x1f))) < var_c));
        require((((0x04 + arg0) + 0x20) + (arg0 + 0x20) + 0x20) + ((arg0 + 0x20) + (arg0 + 0x20)) > (((0x04 + arg0) + 0x20) + (arg0)));
        require(((arg0 + 0x20) + 0x20) > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xd087d288
    /// @custom:signature   Unresolved_d087d288() public payable returns (uint256)
    function Unresolved_d087d288() public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(0x433709009b8330fda32311df1c2afa402ed8d009).Unresolved_35567e1a(var_b); // staticcall
        return 0;
        require(0x20 > ret0.length);
        require(((var_d + 0x20) > 0xffffffffffffffff) | ((var_d + 0x20) < var_d));
        uint256 var_d = var_d + 0x20;
        require(((var_d + 0x20) - var_d) < 0x20);
        return var_d.length;
    }
    
    /// @custom:selector    0x19822f7c
    /// @custom:signature   Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120);
        require(msg.sender - 0x433709009b8330fda32311df1c2afa402ed8d009);
        require(arg0 + (arg0 + 0x0100) > 0xffffffffffffffff);
        var_b = 0x20;
        (bool success, bytes memory ret0) = address(this).Unresolved_dc609fea(var_b); // staticcall
        if (arg2) {
            (bool success, bytes memory ret0) = address(msg.sender).transfer(arg2);
            if (!ret0.length) {
                return 0x01;
                require(arg2);
                require(!ret0.length);
                var_f = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                uint256 var_h = var_h + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f));
                return 0x01;
                return 0x01;
                require(ret0.length > 0xffffffffffffffff);
                require(((var_h + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_h + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_h));
                require(var_f - 0x41);
                var_f = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                require(var_h > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0);
                require(!0x04 > 0x03);
                var_c = store_a;
                var_e = store_b;
                var_a = ((uint248(0x1f + var_f) + ((var_h + 0x24) + 0x80) + 0x20) - var_h) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0;
                require(!0x03);
                var_f = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                var_h = var_h + (uint248((((0x1f + var_f) + ((var_h + 0x24) + 0x80) + 0x20) - var_h) + 0x1f));
                (bool success, bytes memory ret0) = address(0xf8c296bc674ea7848409c719c7455af1047b3ffd).Unresolved_2bf6eda8(var_c, var_e); // staticcall
                require(!0 == (address(unresolved_8da5cb5b)));
                require(((var_h + (uint248((((0x1f + var_f) + ((var_h + 0x24) + 0x80) + 0x20) - var_h) + 0x1f))) > 0xffffffffffffffff) | ((var_h + (uint248((((0x1f + var_f) + ((var_h + 0x24) + 0x80) + 0x20) - var_h) + 0x1f))) < var_h));
                require(!ret0.length);
                return 0;
                require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + var_a);
            }
            require(arg2);
            require(ret0.length > 0xffffffffffffffff);
        }
        address var_f = ecrecover(arg1, bytes1(var_p), var_q, var_h);
        require(!var_q);
        if (!address(var_f)) {
        }
        require(((var_h + (uint248(ret0.length + 0x1f))) > 0xffffffffffffffff) | ((var_h + (uint248(ret0.length + 0x1f))) < var_h));
        var_h = var_h + (uint248(ret0.length + 0x1f));
        require(((var_h + ret0.length) - var_h) < 0x40);
        require(var_h.length > 0xffffffffffffffff);
        require(!((var_h + var_h.length) + 0x1f) < (var_h + ret0.length));
        require(var_s > 0xffffffffffffffff);
        require(((var_h + (uint248((0x20 + (0x1f + (var_t))) + 0x1f))) > 0xffffffffffffffff) | ((var_h + (uint248((0x20 + (0x1f + (var_t))) + 0x1f))) < var_h));
        var_h = var_h + (uint248((0x20 + (0x1f + (var_t))) + 0x1f));
        require(((var_h + var_h.length) + (var_t) + 0x20) > (var_h + ret0.length));
        require(var_u > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xb61d27f6
    /// @custom:signature   Unresolved_b61d27f6(address arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_b61d27f6(address arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(address(arg0) - arg0);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(msg.sender - 0x433709009b8330fda32311df1c2afa402ed8d009);
        require(arg2 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg2))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg2))) + 0x1f))) < var_c));
        (bool success, bytes memory ret0) = address(arg0).transfer(arg1);
    }
}