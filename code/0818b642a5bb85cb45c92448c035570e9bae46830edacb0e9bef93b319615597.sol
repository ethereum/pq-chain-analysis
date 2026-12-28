// heimdall 0.9.2 (decompile), runtime code of 0x1932c038eadbc883a885ffadc8adb8d2dfccd49f, read at block 26,438,999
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
    uint256 public constant executioner = 954521070727300649503332017496692221168604282187;
    uint256 public constant unresolved_b54e0c63 = 92392248722899572970710508902491074260878834381092005351475212743438872924205;
    uint256 public constant unresolved_188d4d79 = 275019099691343232223936831595589287177688559534;
    uint256 public constant escrow = 498766853705281727457103043701341844424759809137;
    uint256 public constant vault = 630680457174563071977650195629322937705894770934;
    uint256 public constant permit2 = 180847076211518657644945212059388835;
    
    address public unresolved_8da5cb5b;
    bytes32 store_c;
    bool public isBricked;
    address public pendingOwner;
    
    event Event_26c1cecc();
    event Event_f338283f();
    event OwnershipTransferStarted(address, address);
    error ETHRescueFailed();
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0xcea9d26f
    /// @custom:signature   rescueTokens(address arg0, address arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function rescueTokens(address arg0, address arg1, uint256 arg2) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(!arg2);
        require(!address(arg1));
        require(address(arg0));
        address var_d = address(arg1);
        require(((var_g + (uint248(((var_g + 0x64) - var_g) + 0x1f))) > 0xffffffffffffffff) | ((var_g + (uint248(((var_g + 0x64) - var_g) + 0x1f))) < var_g));
        (bool success, bytes memory ret0) = address(arg0).{ value: 0 ether }Unresolved_a9059cbb(var_d); // call
        require(ret0.length, CustomError_5274afe7());
        require(!(address(arg0).code.length), CustomError_5274afe7());
        var_a = 0x5274afe700000000000000000000000000000000000000000000000000000000;
        return ;
        require(!(0x01 == var_a), CustomError_5274afe7());
        return ;
        (bool success, bytes memory ret0) = address(arg1).transfer(arg2);
        require(!ret0.length, CustomError_ca902141());
        return ;
        require(ret0.length > 0xffffffffffffffff, CustomError_9c8d2cd2());
    }
    
    /// @custom:selector    0x97516dba
    /// @custom:signature   rescueTokensFromExecutioner(address arg0, address arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function rescueTokensFromExecutioner(address arg0, address arg1, uint256 arg2) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(!arg2);
        require(!address(0xa7323483f3b37efb821a32d4ea34fd913b09fd4b).code.length);
        address var_d = address(arg0);
        (bool success, bytes memory ret0) = address(0xa7323483f3b37efb821a32d4ea34fd913b09fd4b).{ value: 0 ether }Unresolved_e0ca1474(var_d); // call
        return ;
        require(((var_g + 0) > 0xffffffffffffffff) | ((var_g + 0) < var_g));
        require(0);
        return ;
    }
    
    /// @custom:selector    0x378d3642
    /// @custom:signature   Unresolved_378d3642(uint256 arg0, address arg1, address arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, address arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["uint256", "bytes32", "int256"]
    function Unresolved_378d3642(uint256 arg0, address arg1, address arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, address arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x01c0);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xe0);
        require(((var_a + 0xe0) > 0xffffffffffffffff) | ((var_a + 0xe0) < var_a));
        uint256 var_a = var_a + 0xe0;
        require(arg1 - (address(arg1)));
        require(arg2 - (address(arg2)));
        require(arg3 - (address(arg3)));
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff1c + msg.data.length) < 0x20);
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a));
        var_a = var_a + 0x20;
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffefc + msg.data.length) < 0x80);
        require(((var_a + 0x60) > 0xffffffffffffffff) | ((var_a + 0x60) < var_a));
        var_a = var_a + 0x60;
        require((msg.data.length - 0x0104) < 0x40);
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require(arg8 - (address(arg8)));
        require(arg12 > 0xffffffffffffffff);
        require(arg12 > 0xffffffffffffffff);
        require(((var_a + (uint248((0x20 + (0x1f + (arg12))) + 0x1f))) > 0xffffffffffffffff) | ((var_a + (uint248((0x20 + (0x1f + (arg12))) + 0x1f))) < var_a));
        var_a = var_a + (uint248((0x20 + (0x1f + (arg12))) + 0x1f));
        require(arg13 > 0xffffffffffffffff);
        require(arg13 > 0xffffffffffffffff, CustomError_5db6054c());
        require(((var_a + (uint248((0x20 + (0x1f + (arg13))) + 0x1f))) > 0xffffffffffffffff) | ((var_a + (uint248((0x20 + (0x1f + (arg13))) + 0x1f))) < var_a), CustomError_5db6054c());
        var_a = var_a + (uint248((0x20 + (0x1f + (arg13))) + 0x1f));
        var_r = msg.data[36:36];
        require(bytes1(isBricked), CustomError_5db6054c());
        require(store_c == 0x02, CustomError_3ee5aeb5());
        store_c = 0x02;
        require(!var_a.length, CustomError_7d27b9b9());
        require(!(address(var_r)), CustomError_7d27b9b9());
        require(!var_a.length, CustomError_7d27b9b9());
        require(!var_a.length, CustomError_7d27b9b9());
        require(!var_a.length, CustomError_7d27b9b9());
        require(var_a.length - 0x41, CustomError_7d27b9b9());
    }
    
    /// @custom:selector    0x585aaf88
    /// @custom:signature   Unresolved_585aaf88(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_585aaf88(uint256 arg0) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xe0);
        require(arg0 > 0xffffffffffffffff);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + (msg.data.length - arg0)) < 0x0140);
        require(((var_a + 0x0140) > 0xffffffffffffffff) | ((var_a + 0x0140) < var_a));
        require(arg0 - (address(arg0)));
    }
    
    /// @custom:selector    0x5d13b83a
    /// @custom:signature   Unresolved_5d13b83a(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5d13b83a(uint256 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - arg0);
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require((bytes1(isBricked)) - arg0);
        isBricked = (uint248(isBricked)) | (bytes1(arg0));
        require(0 == arg0);
        emit Event_f338283f(msg.sender);
        return ;
        emit Event_26c1cecc(msg.sender);
        return ;
        return ;
    }
    
    /// @custom:selector    0x7d2d01fe
    /// @custom:signature   Unresolved_7d2d01fe(uint256 arg0, address arg1, address arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, address arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["uint256", "bytes32", "int256"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    function Unresolved_7d2d01fe(uint256 arg0, address arg1, address arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, address arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x01e0);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xe0);
        require(((var_a + 0xe0) > 0xffffffffffffffff) | ((var_a + 0xe0) < var_a));
        uint256 var_a = var_a + 0xe0;
        require(arg1 - (address(arg1)));
        require(arg2 - (address(arg2)));
        require(arg3 - (address(arg3)));
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff1c + msg.data.length) < 0x40);
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require(!arg8 < 0x03);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffedc + msg.data.length) < 0x80);
        require(((var_a + 0x60) > 0xffffffffffffffff) | ((var_a + 0x60) < var_a));
        var_a = var_a + 0x60;
        require((msg.data.length - 0x0124) < 0x40);
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require(arg9 - (address(arg9)));
        require(arg13 > 0xffffffffffffffff);
        require(arg13 > 0xffffffffffffffff);
        require(((var_a + (uint248((0x20 + (0x1f + (arg13))) + 0x1f))) > 0xffffffffffffffff) | ((var_a + (uint248((0x20 + (0x1f + (arg13))) + 0x1f))) < var_a));
        var_a = var_a + (uint248((0x20 + (0x1f + (arg13))) + 0x1f));
        require(arg14 > 0xffffffffffffffff);
        require(arg14 > 0xffffffffffffffff, CustomError_5db6054c());
        require(((var_a + (uint248((0x20 + (0x1f + (arg14))) + 0x1f))) > 0xffffffffffffffff) | ((var_a + (uint248((0x20 + (0x1f + (arg14))) + 0x1f))) < var_a), CustomError_5db6054c());
        var_a = var_a + (uint248((0x20 + (0x1f + (arg14))) + 0x1f));
        var_s = msg.data[36:36];
        require(bytes1(isBricked), CustomError_5db6054c());
        require(store_c == 0x02, CustomError_3ee5aeb5());
        store_c = 0x02;
        require(!var_a.length, CustomError_7d27b9b9());
        require(!(address(var_s)), CustomError_7d27b9b9());
        require(!var_a.length, CustomError_7d27b9b9());
        require(!var_a.length, CustomError_7d27b9b9());
        require(!var_a.length, CustomError_7d27b9b9());
        require(var_a.length - 0x41, CustomError_7d27b9b9());
    }
    
    /// @custom:selector    0xbcdc6f87
    /// @custom:signature   Unresolved_bcdc6f87(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_bcdc6f87(uint256 arg0) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xe0);
        require(arg0 > 0xffffffffffffffff);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + (msg.data.length - arg0)) < 0x0140);
        require(((var_a + 0x0140) > 0xffffffffffffffff) | ((var_a + 0x0140) < var_a));
        require(arg0 - (address(arg0)));
    }
    
    /// @custom:selector    0x3bb7e097
    /// @custom:signature   Unresolved_3bb7e097(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, address arg4) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3bb7e097(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, address arg4) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xa0);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(((var_a + 0x60) > 0xffffffffffffffff) | ((var_a + 0x60) < var_a));
        uint256 var_a = var_a + 0x60;
        require(arg0 > 0xffffffffffffffff);
        require(!((arg0 + (arg0)) + 0x23) < msg.data.length);
        require((arg0 + (arg0))  > 0xffffffffffffffff);
        require(((var_a + (uint248((0x20 + ((arg0 + (arg0))  << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_a + (uint248((0x20 + ((arg0 + (arg0))  << 0x05)) + 0x1f))) < var_a));
        var_a = var_a + (uint248((0x20 + ((arg0 + (arg0))  << 0x05)) + 0x1f));
        require((0x24 + (arg0 + (arg0))) < (((arg0 + (arg0)) + ((arg0 + (arg0))  << 0x06) + 0x04) + 0x20));
        require((msg.data.length - (0x24 + (arg0 + (arg0)))) < 0x40);
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require(msg.data[0x24 + (arg0 + (arg0))] - (address(msg.data[0x24 + (arg0 + (arg0))])));
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(((var_a + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) > 0xffffffffffffffff) | ((var_a + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) < var_a));
        var_a = var_a + (uint248((0x20 + (0x1f + (arg1))) + 0x1f));
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg4 - (address(arg4)));
        require(bytes1(isBricked), CustomError_5db6054c());
        require(store_c == 0x02, CustomError_3ee5aeb5());
        store_c = 0x02;
        require(!(arg2), CustomError_2c5211c6());
        require(arg2 - (arg3), CustomError_2c5211c6());
        require(var_k - (arg2), CustomError_2c5211c6());
        require(0 < (arg2));
        require((arg2 + 0x20) - (address(arg2 + 0x20)));
        require(((var_a + (uint248(((var_a + 0x20) - var_a) + 0x1f))) > 0xffffffffffffffff) | ((var_a + (uint248(((var_a + 0x20) - var_a) + 0x1f))) < var_a));
        var_a = var_a + (uint248(((var_a + 0x20) - var_a) + 0x1f));
        require(arg3 > 0x07ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        require(((var_a + (uint248((((var_a + (arg3 << 0x05)) - var_a) + 0x20) + 0x1f))) > 0xffffffffffffffff) | ((var_a + (uint248((((var_a + (arg3 << 0x05)) - var_a) + 0x20) + 0x1f))) < var_a), CustomError_9c8d2cd2());
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public payable returns (uint256)
    function renounceOwnership() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        pendingOwner = uint96(pendingOwner);
        unresolved_8da5cb5b = uint96(unresolved_8da5cb5b);
        emit OwnershipTransferred(address(unresolved_8da5cb5b), 0);
        return ;
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   Unresolved_79ba5097() public payable returns (uint256)
    function Unresolved_79ba5097() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(address(pendingOwner) - msg.sender, CustomError_118cdaa7());
        address var_b = msg.sender;
        pendingOwner = uint96(pendingOwner);
        unresolved_8da5cb5b = var_b | (uint96(unresolved_8da5cb5b));
        emit OwnershipTransferred(address(unresolved_8da5cb5b), msg.sender);
        return ;
    }
    
    /// @custom:selector    0xafd2d1f1
    /// @custom:signature   Unresolved_afd2d1f1(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_afd2d1f1(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x80);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f));
        require(arg2 - (address(arg2)));
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff, CustomError_118cdaa7());
        require(((var_c + (uint248((0x20 + (0x1f + (arg3))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg3))) + 0x1f))) < var_c), CustomError_118cdaa7());
        var_c = var_c + (uint248((0x20 + (0x1f + (arg3))) + 0x1f));
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(var_c.length - 0x41, CustomError_7d27b9b9());
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_7d27b9b9());
        var_c = var_c + 0x40;
    }
    
    /// @custom:selector    0x0e326069
    /// @custom:signature   Unresolved_0e326069(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_0e326069(uint256 arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff, CustomError_5db6054c());
        require(((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) < var_c), CustomError_5db6054c());
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f));
        require(bytes1(isBricked), CustomError_5db6054c());
        require(store_c == 0x02, CustomError_3ee5aeb5());
        store_c = 0x02;
        require(!arg0, CustomError_7d27b9b9());
        require(!var_c.length, CustomError_7d27b9b9());
        require(var_c.length - 0x41, CustomError_7d27b9b9());
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        pendingOwner = (address(arg0)) | (uint96(pendingOwner));
        emit OwnershipTransferStarted(address(unresolved_8da5cb5b), address(arg0));
        return ;
    }
    
    /// @custom:selector    0x62beb0b7
    /// @custom:signature   Unresolved_62beb0b7(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_62beb0b7(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x80);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f));
        require(arg2 - (address(arg2)));
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff, CustomError_118cdaa7());
        require(((var_c + (uint248((0x20 + (0x1f + (arg3))) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (0x1f + (arg3))) + 0x1f))) < var_c), CustomError_118cdaa7());
        var_c = var_c + (uint248((0x20 + (0x1f + (arg3))) + 0x1f));
        require(msg.sender - (address(unresolved_8da5cb5b)), CustomError_118cdaa7());
        require(var_c.length - 0x41, CustomError_7d27b9b9());
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_7d27b9b9());
        var_c = var_c + 0x40;
    }
}