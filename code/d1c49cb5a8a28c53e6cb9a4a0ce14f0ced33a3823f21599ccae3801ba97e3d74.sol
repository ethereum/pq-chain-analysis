// heimdall 0.9.2 (decompile), runtime code of 0x10ac4706898fda22ed3aa865dc6f0bc105a193a1, read at block 26,660,000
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
    uint256 public constant unresolved_4a661418 = 26034985584920515817865511296805509964393915909746003875397750374103052649227;
    bytes public constant unresolved_31d2e930 = 7e3e226866a78d71be6ca8f88aa66c54cbe75364be9cb8995192626cf608e04e;
    uint256 public constant unresolved_8b1fd2d1 = 76046288518525197604484014824043762503357407304055425910965532884957979332652;
    uint256 public constant unresolved_b0d691fe = 150797238586684342137401109178576904242;
    uint256 public constant unresolved_d1ea33eb = 27027839577323165245054247495109091165326996759694123334295903697663277662208;
    uint256 public constant unresolved_86e6f297 = 15637493965993357427309667757173045574539096520612765309952965858417660919808;
    uint256 public constant unresolved_2c7c9f89 = 74374771606822983251701021375967283867398843804538257123027990046922399285248;
    uint256 public constant unresolved_8fe83405 = 64232516749128433944626463253226632597100646001374397799133535346389042593792;
    uint256 public constant unresolved_a0865839 = 4238056678808933066457772256406219440718756300954938350892797929791311314944;
    uint256 public constant unresolved_7b04c181 = 741188885652535800488315185647004519499628432228;
    uint256 public constant unresolved_fc84024c = 76787944112304010131879279733580516241024886749624862664769950335979839553536;
    uint256 public constant unresolved_c63663d6 = 1364068194842176056990105843868530818345537040110;
    uint256 public constant unresolved_d5d62b67 = 82958959275685509487210807757492043255298134953657627795178013467807443845120;
    uint256 public constant unresolved_4ba6dba1 = 643503650924778561730212239069215861134472142852856952061046897294476050432;
    
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_d;
    bytes32 store_a;
    mapping(bytes32 => bytes32) storage_map_b;
    
    error CustomError_00000000();
    
    /// @custom:selector    0x4358f1fd
    /// @custom:signature   Unresolved_4358f1fd(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    /// @param              arg19 ["uint256", "bytes32", "int256"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    /// @param              arg23 ["uint256", "bytes32", "int256"]
    /// @param              arg24 ["uint256", "bytes32", "int256"]
    /// @param              arg25 ["uint256", "bytes32", "int256"]
    /// @param              arg26 ["uint256", "bytes32", "int256"]
    function Unresolved_4358f1fd(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10) public payable {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0360);
        require(0x02c0 > (msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc));
        require(arg22 > 0xffffffffffffffff);
        require(arg22 > 0xffffffffffffffff);
        require(arg23 > 0xffffffffffffffff);
        require(arg23 > 0xffffffffffffffff);
        require(arg24 > 0xffffffffffffffff);
        require(arg24 > 0xffffffffffffffff);
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(arg1 - (address(arg1)));
        require(address(arg1) - address(this), CustomError_fd684c3b());
        require(arg2 - (address(arg2)));
        require(arg1 - (address(arg1)));
        require(address(arg1) == (address(arg2)), CustomError_9c8d2cd2());
        require(!(address(arg1) == (address(arg2))), CustomError_9c8d2cd2());
        var_a = var_a;
        require(arg19 - var_a, CustomError_0d255823());
        require(arg11, CustomError_0d255823());
        require(block.timestamp > arg17);
        require(arg23 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg23 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg23 << 0x05)) + 0x1f))) < var_c));
        require(((0x04 + arg23) + 0x20) < (((0x04 + arg23) + 0x20) + (arg23 << 0x05)));
        require((arg23 + 0x20) - (address(arg23 + 0x20)));
    }
    
    /// @custom:selector    0x8c0e881a
    /// @custom:signature   Unresolved_8c0e881a(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    /// @param              arg19 ["uint256", "bytes32", "int256"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    /// @param              arg23 ["uint256", "bytes32", "int256"]
    /// @param              arg24 ["uint256", "bytes32", "int256"]
    /// @param              arg25 ["uint256", "bytes32", "int256"]
    function Unresolved_8c0e881a(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0340);
        require(0x02c0 > (msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc));
        require(arg22 > 0xffffffffffffffff);
        require(arg22 > 0xffffffffffffffff);
        require(arg23 > 0xffffffffffffffff);
        require(arg23 > 0xffffffffffffffff);
        require(arg24 > 0xffffffffffffffff);
        require(arg24 > 0xffffffffffffffff);
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(arg1 - (address(arg1)));
        require(address(arg1) - address(this), CustomError_fd684c3b());
        require(arg2 - (address(arg2)));
        require(arg1 - (address(arg1)));
        require(address(arg1) == (address(arg2)), CustomError_9c8d2cd2());
        require(!(address(arg1) == (address(arg2))), CustomError_9c8d2cd2());
        var_a = var_a;
        require(arg19 - var_a, CustomError_0d255823());
        require(arg11, CustomError_0d255823());
        require(block.timestamp > arg17);
        require(arg23 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg23 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg23 << 0x05)) + 0x1f))) < var_c));
        require(((0x04 + arg23) + 0x20) < (((0x04 + arg23) + 0x20) + (arg23 << 0x05)));
        require((arg23 + 0x20) - (address(arg23 + 0x20)));
    }
    
    /// @custom:selector    0x5a1db14a
    /// @custom:signature   Unresolved_5a1db14a(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    /// @param              arg19 ["uint256", "bytes32", "int256"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    /// @param              arg23 ["uint256", "bytes32", "int256"]
    /// @param              arg24 ["uint256", "bytes32", "int256"]
    function Unresolved_5a1db14a(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0320);
        require(0x02c0 > (msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc));
        require(arg22 > 0xffffffffffffffff);
        require(arg22 > 0xffffffffffffffff);
        require(arg23 > 0xffffffffffffffff);
        require(arg23 > 0xffffffffffffffff);
        require(arg24 > 0xffffffffffffffff);
        require(arg24 > 0xffffffffffffffff);
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(arg1 - (address(arg1)));
        require(address(arg1) - address(this), CustomError_fd684c3b());
        require(arg2 - (address(arg2)));
        require(arg1 - (address(arg1)));
        require(address(arg1) == (address(arg2)), CustomError_9c8d2cd2());
        require(!(address(arg1) == (address(arg2))), CustomError_9c8d2cd2());
        var_a = var_a;
        require(arg19 - var_a, CustomError_0d255823());
        require(arg11, CustomError_0d255823());
        require(block.timestamp > arg17);
        require(arg23 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg23 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg23 << 0x05)) + 0x1f))) < var_c));
        require(((0x04 + arg23) + 0x20) < (((0x04 + arg23) + 0x20) + (arg23 << 0x05)));
        require((arg23 + 0x20) - (address(arg23 + 0x20)));
    }
    
    /// @custom:selector    0x7dc21a8c
    /// @custom:signature   Unresolved_7dc21a8c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint24 arg4, uint256 arg5, uint256 arg6) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    /// @param              arg23 ["uint256", "bytes32", "int256"]
    /// @param              arg24 ["uint256", "bytes32", "int256"]
    /// @param              arg25 ["uint24", "bytes3", "int24"]
    /// @param              arg26 ["uint256", "bytes32", "int256"]
    /// @param              arg27 ["uint256", "bytes32", "int256"]
    function Unresolved_7dc21a8c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint24 arg4, uint256 arg5, uint256 arg6) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0380);
        require(0x02c0 > (msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc));
        require(arg22 > 0xffffffffffffffff);
        require(arg22 > 0xffffffffffffffff);
        require(arg23 > 0xffffffffffffffff);
        require(arg23 > 0xffffffffffffffff);
        require(arg24 > 0xffffffffffffffff);
        require(arg24 > 0xffffffffffffffff);
        require(arg25 - (uint24(arg25)));
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
    }
    
    /// @custom:selector    0x0e791fae
    /// @custom:signature   Unresolved_0e791fae(uint256 arg0, address arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    function Unresolved_0e791fae(uint256 arg0, address arg1, uint256 arg2) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x02e0);
        require(0x02c0 > (msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc));
        require(arg22 > 0xffffffffffffffff);
        require(arg22 > 0xffffffffffffffff);
        require(((var_a + 0x02c0) > 0xffffffffffffffff) | ((var_a + 0x02c0) < var_a));
        require(arg1 - (address(arg1)));
    }
    
    /// @custom:selector    0xfbdc1ef1
    /// @custom:signature   Unresolved_fbdc1ef1(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_fbdc1ef1(uint256 arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return abi.encodePacked(!(!bytes1(storage_map_b[var_a])), !(!bytes1(storage_map_b[var_a] >> 0x08)), !(!bytes1(storage_map_b[var_a] >> 0x10)), !(!bytes1(storage_map_b[var_a] >> 0x18)), !(!bytes1(storage_map_b[var_a] >> 0x20)), storage_map_c[var_a], storage_map_d[var_a]);
    }
    
    /// @custom:selector    0x1a5cfb96
    /// @custom:signature   Unresolved_1a5cfb96(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint16 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint24 arg11, uint256 arg12, uint256 arg13) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    /// @param              arg19 ["uint256", "bytes32", "int256"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    /// @param              arg23 ["uint16", "bytes2", "int16"]
    /// @param              arg24 ["uint256", "bytes32", "int256"]
    /// @param              arg25 ["uint256", "bytes32", "int256"]
    /// @param              arg26 ["uint256", "bytes32", "int256"]
    /// @param              arg27 ["uint24", "bytes3", "int24"]
    /// @param              arg28 ["uint256", "bytes32", "int256"]
    /// @param              arg29 ["uint256", "bytes32", "int256"]
    function Unresolved_1a5cfb96(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint16 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint24 arg11, uint256 arg12, uint256 arg13) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x03c0);
        require(0x0300 > (msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc));
        require(arg24 > 0xffffffffffffffff);
        require(arg24 > 0xffffffffffffffff);
        require(arg25 > 0xffffffffffffffff);
        require(arg25 > 0xffffffffffffffff);
        require(arg26 > 0xffffffffffffffff);
        require(arg26 > 0xffffffffffffffff);
        require(arg27 - (uint24(arg27)));
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(arg23 - (uint16(arg23)));
        require(uint16(arg23) - 0x02);
        require(!arg22);
        require(arg1 - (address(arg1)));
        require(address(arg1) - address(this), CustomError_fd684c3b());
        require(arg2 - (address(arg2)));
        require(arg1 - (address(arg1)));
        require(address(arg1) == (address(arg2)), CustomError_9c8d2cd2());
        require(!(address(arg1) == (address(arg2))), CustomError_9c8d2cd2());
        var_a = var_a;
        require(arg19 - var_a, CustomError_0d255823());
        require(arg11, CustomError_0d255823());
        require(block.timestamp > arg17);
        require(arg25 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg25 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg25 << 0x05)) + 0x1f))) < var_c));
        require(((0x04 + arg25) + 0x20) < (((0x04 + arg25) + 0x20) + (arg25 << 0x05)));
        require((arg25 + 0x20) - (address(arg25 + 0x20)));
    }
    
    /// @custom:selector    0x4aaf5cbb
    /// @custom:signature   Unresolved_4aaf5cbb(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint16 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    /// @param              arg19 ["uint256", "bytes32", "int256"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    /// @param              arg23 ["uint16", "bytes2", "int16"]
    /// @param              arg24 ["uint256", "bytes32", "int256"]
    /// @param              arg25 ["uint256", "bytes32", "int256"]
    /// @param              arg26 ["uint256", "bytes32", "int256"]
    /// @param              arg27 ["uint256", "bytes32", "int256"]
    function Unresolved_4aaf5cbb(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint16 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0380);
        require(0x0300 > (msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc));
        require(arg24 > 0xffffffffffffffff);
        require(arg24 > 0xffffffffffffffff);
        require(arg25 > 0xffffffffffffffff);
        require(arg25 > 0xffffffffffffffff);
        require(arg26 > 0xffffffffffffffff);
        require(arg26 > 0xffffffffffffffff);
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(arg23 - (uint16(arg23)));
        require(uint16(arg23) - 0x02);
        require(!arg22);
        require(arg1 - (address(arg1)));
        require(address(arg1) - address(this), CustomError_fd684c3b());
        require(arg2 - (address(arg2)));
        require(arg1 - (address(arg1)));
        require(address(arg1) == (address(arg2)), CustomError_9c8d2cd2());
        require(!(address(arg1) == (address(arg2))), CustomError_9c8d2cd2());
        var_a = var_a;
        require(arg19 - var_a, CustomError_0d255823());
        require(arg11, CustomError_0d255823());
        require(block.timestamp > arg17);
        require(arg25 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg25 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg25 << 0x05)) + 0x1f))) < var_c));
        require(((0x04 + arg25) + 0x20) < (((0x04 + arg25) + 0x20) + (arg25 << 0x05)));
        require((arg25 + 0x20) - (address(arg25 + 0x20)));
    }
    
    /// @custom:selector    0x3aadc3c4
    /// @custom:signature   Unresolved_3aadc3c4(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_3aadc3c4(uint256 arg0, uint256 arg1) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_c));
        require(((0x04 + arg0) + 0x20) < (((0x04 + arg0) + 0x20) + (arg0 << 0x05)));
        require((arg0 + 0x20) - (address(arg0 + 0x20)));
    }
    
    /// @custom:selector    0x274471b5
    /// @custom:signature   Unresolved_274471b5(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint16 arg7, uint256 arg8, uint256 arg9, uint256 arg10) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    /// @param              arg19 ["uint256", "bytes32", "int256"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    /// @param              arg23 ["uint16", "bytes2", "int16"]
    /// @param              arg24 ["uint256", "bytes32", "int256"]
    /// @param              arg25 ["uint256", "bytes32", "int256"]
    /// @param              arg26 ["uint256", "bytes32", "int256"]
    function Unresolved_274471b5(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint16 arg7, uint256 arg8, uint256 arg9, uint256 arg10) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0360);
        require(0x0300 > (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length));
        require(arg24 > 0xffffffffffffffff);
        require(arg24 > 0xffffffffffffffff);
        require(arg25 > 0xffffffffffffffff);
        require(arg25 > 0xffffffffffffffff);
        require(arg26 > 0xffffffffffffffff);
        require(arg26 > 0xffffffffffffffff);
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(arg23 - (uint16(arg23)));
        require(uint16(arg23) - 0x02);
        require(!arg22);
        require(arg1 - (address(arg1)));
        require(address(arg1) - address(this), CustomError_fd684c3b());
        require(arg2 - (address(arg2)));
        require(address(arg2) == (address(arg1)), CustomError_9c8d2cd2());
        require(!(address(arg2) == (address(arg1))), CustomError_9c8d2cd2());
        var_a = var_a;
        require(arg19 - var_a, CustomError_0d255823());
        require(arg11, CustomError_0d255823());
        require(block.timestamp > arg17);
        require(arg25 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg25 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg25 << 0x05)) + 0x1f))) < var_c));
        require(((0x04 + arg25) + 0x20) < (((0x04 + arg25) + 0x20) + (arg25 << 0x05)));
        require((arg25 + 0x20) - (address(arg25 + 0x20)));
        require(!(address(arg2)), CustomError_9c8d2cd2());
    }
    
    /// @custom:selector    0x43bdabd5
    /// @custom:signature   Unresolved_43bdabd5(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_43bdabd5(uint256 arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return !(!bytes1(storage_map_b[var_a]));
    }
    
    /// @custom:selector    0x948b0973
    /// @custom:signature   Unresolved_948b0973(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint16 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    /// @param              arg19 ["uint256", "bytes32", "int256"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    /// @param              arg23 ["uint16", "bytes2", "int16"]
    /// @param              arg24 ["uint256", "bytes32", "int256"]
    /// @param              arg25 ["uint256", "bytes32", "int256"]
    /// @param              arg26 ["uint256", "bytes32", "int256"]
    /// @param              arg27 ["uint256", "bytes32", "int256"]
    /// @param              arg28 ["uint256", "bytes32", "int256"]
    function Unresolved_948b0973(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint16 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x03a0);
        require(0x0300 > (msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc));
        require(arg24 > 0xffffffffffffffff);
        require(arg24 > 0xffffffffffffffff);
        require(arg25 > 0xffffffffffffffff);
        require(arg25 > 0xffffffffffffffff);
        require(arg26 > 0xffffffffffffffff);
        require(arg26 > 0xffffffffffffffff);
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(arg23 - (uint16(arg23)));
        require(uint16(arg23) - 0x02);
        require(!arg22);
        require(arg1 - (address(arg1)));
        require(address(arg1) - address(this), CustomError_fd684c3b());
        require(arg2 - (address(arg2)));
        require(arg1 - (address(arg1)));
        require(address(arg1) == (address(arg2)), CustomError_9c8d2cd2());
        require(!(address(arg1) == (address(arg2))), CustomError_9c8d2cd2());
        var_a = var_a;
        require(arg19 - var_a, CustomError_0d255823());
        require(arg11, CustomError_0d255823());
        require(block.timestamp > arg17);
        require(arg25 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg25 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg25 << 0x05)) + 0x1f))) < var_c));
        require(((0x04 + arg25) + 0x20) < (((0x04 + arg25) + 0x20) + (arg25 << 0x05)));
        require((arg25 + 0x20) - (address(arg25 + 0x20)));
    }
    
    /// @custom:selector    0xc4f23d4b
    /// @custom:signature   Unresolved_c4f23d4b(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    /// @param              arg19 ["uint256", "bytes32", "int256"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    /// @param              arg23 ["uint256", "bytes32", "int256"]
    /// @param              arg24 ["uint256", "bytes32", "int256"]
    /// @param              arg25 ["uint256", "bytes32", "int256"]
    function Unresolved_c4f23d4b(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0340);
        require(0x02c0 > (msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc));
        require(arg22 > 0xffffffffffffffff);
        require(arg22 > 0xffffffffffffffff);
        require(arg23 > 0xffffffffffffffff);
        require(arg23 > 0xffffffffffffffff);
        require(arg24 > 0xffffffffffffffff);
        require(arg24 > 0xffffffffffffffff);
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(arg1 - (address(arg1)));
        require(address(arg1) - address(this), CustomError_fd684c3b());
        require(arg2 - (address(arg2)));
        require(arg1 - (address(arg1)));
        require(address(arg1) == (address(arg2)), CustomError_9c8d2cd2());
        require(!(address(arg1) == (address(arg2))), CustomError_9c8d2cd2());
        var_a = var_a;
        require(arg19 - var_a, CustomError_0d255823());
        require(arg11, CustomError_0d255823());
        require(block.timestamp > arg17);
        require(arg23 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg23 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg23 << 0x05)) + 0x1f))) < var_c));
        require(((0x04 + arg23) + 0x20) < (((0x04 + arg23) + 0x20) + (arg23 << 0x05)));
        require((arg23 + 0x20) - (address(arg23 + 0x20)));
    }
    
    /// @custom:selector    0xd7108644
    /// @custom:signature   Unresolved_d7108644(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint16 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    /// @param              arg19 ["uint256", "bytes32", "int256"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    /// @param              arg23 ["uint16", "bytes2", "int16"]
    /// @param              arg24 ["uint256", "bytes32", "int256"]
    /// @param              arg25 ["uint256", "bytes32", "int256"]
    /// @param              arg26 ["uint256", "bytes32", "int256"]
    /// @param              arg27 ["uint256", "bytes32", "int256"]
    function Unresolved_d7108644(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint16 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0380);
        require(0x0300 > (msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc));
        require(arg24 > 0xffffffffffffffff);
        require(arg24 > 0xffffffffffffffff);
        require(arg25 > 0xffffffffffffffff);
        require(arg25 > 0xffffffffffffffff);
        require(arg26 > 0xffffffffffffffff);
        require(arg26 > 0xffffffffffffffff);
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(arg23 - (uint16(arg23)));
        require(uint16(arg23) - 0x02);
        require(!arg22);
        require(arg1 - (address(arg1)));
        require(address(arg1) - address(this), CustomError_fd684c3b());
        require(arg2 - (address(arg2)));
        require(arg1 - (address(arg1)));
        require(address(arg1) == (address(arg2)), CustomError_9c8d2cd2());
        require(!(address(arg1) == (address(arg2))), CustomError_9c8d2cd2());
        var_a = var_a;
        require(arg19 - var_a, CustomError_0d255823());
        require(arg11, CustomError_0d255823());
        require(block.timestamp > arg17);
        require(arg25 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg25 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg25 << 0x05)) + 0x1f))) < var_c));
        require(((0x04 + arg25) + 0x20) < (((0x04 + arg25) + 0x20) + (arg25 << 0x05)));
        require((arg25 + 0x20) - (address(arg25 + 0x20)));
    }
    
    /// @custom:selector    0xaff21608
    /// @custom:signature   Unresolved_aff21608(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    /// @param              arg19 ["uint256", "bytes32", "int256"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    /// @param              arg23 ["uint256", "bytes32", "int256"]
    /// @param              arg24 ["uint256", "bytes32", "int256"]
    /// @param              arg25 ["uint256", "bytes32", "int256"]
    function Unresolved_aff21608(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0340);
        require(0x02c0 > (msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc));
        require(arg22 > 0xffffffffffffffff);
        require(arg22 > 0xffffffffffffffff);
        require(arg23 > 0xffffffffffffffff);
        require(arg23 > 0xffffffffffffffff);
        require(arg24 > 0xffffffffffffffff);
        require(arg24 > 0xffffffffffffffff);
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(arg1 - (address(arg1)));
        require(address(arg1) - address(this), CustomError_fd684c3b());
        require(arg2 - (address(arg2)));
        require(arg1 - (address(arg1)));
        require(address(arg1) == (address(arg2)), CustomError_9c8d2cd2());
        require(!(address(arg1) == (address(arg2))), CustomError_9c8d2cd2());
        var_a = var_a;
        require(arg19 - var_a, CustomError_0d255823());
        require(arg11, CustomError_0d255823());
        require(block.timestamp > arg17);
        require(arg23 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg23 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg23 << 0x05)) + 0x1f))) < var_c));
        require(((0x04 + arg23) + 0x20) < (((0x04 + arg23) + 0x20) + (arg23 << 0x05)));
        require((arg23 + 0x20) - (address(arg23 + 0x20)));
    }
    
    /// @custom:selector    0xf94f9609
    /// @custom:signature   Unresolved_f94f9609(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, address arg9, uint256 arg10, uint256 arg11, uint256 arg12) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    /// @param              arg19 ["uint256", "bytes32", "int256"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    /// @param              arg23 ["uint256", "bytes32", "int256"]
    /// @param              arg24 ["uint256", "bytes32", "int256"]
    /// @param              arg25 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg26 ["uint256", "bytes32", "int256"]
    /// @param              arg27 ["uint256", "bytes32", "int256"]
    /// @param              arg28 ["uint256", "bytes32", "int256"]
    function Unresolved_f94f9609(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, address arg9, uint256 arg10, uint256 arg11, uint256 arg12) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x03a0);
        require(0x02c0 > (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length));
        require(arg22 > 0xffffffffffffffff);
        require(arg22 > 0xffffffffffffffff);
        require(arg23 > 0xffffffffffffffff);
        require(arg23 > 0xffffffffffffffff);
        require(arg24 > 0xffffffffffffffff);
        require(arg24 > 0xffffffffffffffff);
        require(arg25 - (address(arg25)));
        require(arg28 > 0xffffffffffffffff);
        require(((msg.data.length - arg28) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x80, CustomError_3ee5aeb5());
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(arg1 - (address(arg1)));
        require(address(arg1) - address(this), CustomError_fd684c3b());
        require(arg2 - (address(arg2)));
        require(address(arg2) == (address(arg1)), CustomError_9c8d2cd2());
        require(!(address(arg2) == (address(arg1))), CustomError_9c8d2cd2());
        var_a = var_a;
        require(arg19 - var_a, CustomError_0d255823());
        require(arg11, CustomError_0d255823());
        require(block.timestamp > arg17);
        require(arg23 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg23 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg23 << 0x05)) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248((0x20 + (arg23 << 0x05)) + 0x1f));
        require(((0x04 + arg23) + 0x20) < (((0x04 + arg23) + 0x20) + (arg23 << 0x05)));
        require((arg23 + 0x20) - (address(arg23 + 0x20)));
        require(arg24 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg24 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg24 << 0x05)) + 0x1f))) < var_c));
        require(((0x04 + arg24) + 0x20) < (((0x04 + arg24) + 0x20) + (arg24 << 0x05)));
        require((arg24 + 0x20) - (uint32(arg24 + 0x20)));
        require(!(address(arg2)), CustomError_9c8d2cd2());
    }
    
    /// @custom:selector    0x0bc24b89
    /// @custom:signature   Unresolved_0bc24b89(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    /// @param              arg23 ["uint256", "bytes32", "int256"]
    /// @param              arg24 ["uint256", "bytes32", "int256"]
    /// @param              arg25 ["uint256", "bytes32", "int256"]
    /// @param              arg26 ["uint256", "bytes32", "int256"]
    function Unresolved_0bc24b89(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0360);
        require(0x02c0 > (msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc));
        require(arg22 > 0xffffffffffffffff);
        require(arg22 > 0xffffffffffffffff);
        require(arg23 > 0xffffffffffffffff);
        require(arg23 > 0xffffffffffffffff);
        require(arg24 > 0xffffffffffffffff);
        require(arg24 > 0xffffffffffffffff);
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
    }
    
    /// @custom:selector    0x08b6fd1b
    /// @custom:signature   Unresolved_08b6fd1b(uint256 arg0, address arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    function Unresolved_08b6fd1b(uint256 arg0, address arg1, uint256 arg2) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x02e0);
        require(0x02c0 > (msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc));
        require(arg22 > 0xffffffffffffffff);
        require(arg22 > 0xffffffffffffffff);
        require(((var_a + 0x02c0) > 0xffffffffffffffff) | ((var_a + 0x02c0) < var_a));
        require(arg1 - (address(arg1)));
    }
    
    /// @custom:selector    0x65d8fe4f
    /// @custom:signature   Unresolved_65d8fe4f(uint256 arg0, address arg1, address arg2, uint64 arg3, uint64 arg4, address arg5, uint256 arg6, address arg7, address arg8, address arg9, uint32 arg10, uint256 arg11, address arg12, address arg13, address arg14, uint256 arg15, uint16 arg16, uint256 arg17, uint256 arg18, uint256 arg19, uint256 arg20, uint256 arg21, uint256 arg22, uint16 arg23, uint256 arg24, address arg25) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint64", "bytes8", "int64"]
    /// @param              arg4 ["uint64", "bytes8", "int64"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg8 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg9 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg10 ["uint32", "bytes4", "int32"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg13 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg14 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg15 ["uint256", "bytes32", "int256"]
    /// @param              arg16 ["uint16", "bytes2", "int16"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    /// @param              arg18 ["uint256", "bytes32", "int256"]
    /// @param              arg19 ["uint256", "bytes32", "int256"]
    /// @param              arg20 ["uint256", "bytes32", "int256"]
    /// @param              arg21 ["uint256", "bytes32", "int256"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    /// @param              arg23 ["uint16", "bytes2", "int16"]
    /// @param              arg24 ["uint256", "bytes32", "int256"]
    /// @param              arg25 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_65d8fe4f(uint256 arg0, address arg1, address arg2, uint64 arg3, uint64 arg4, address arg5, uint256 arg6, address arg7, address arg8, address arg9, uint32 arg10, uint256 arg11, address arg12, address arg13, address arg14, uint256 arg15, uint16 arg16, uint256 arg17, uint256 arg18, uint256 arg19, uint256 arg20, uint256 arg21, uint256 arg22, uint16 arg23, uint256 arg24, address arg25) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0340);
        require(0x0300 > (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length));
        require(arg25 - (address(arg25)));
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0300);
        require(((var_a + 0x0300) > 0xffffffffffffffff) | ((var_a + 0x0300) < var_a));
        uint256 var_a = var_a + 0x0300;
        require(arg1 - (address(arg1)));
        require(arg2 - (address(arg2)));
        require(arg3 - (uint64(arg3)));
        require(arg4 - (uint64(arg4)));
        require(arg5 - (address(arg5)));
        require(arg7 - (address(arg7)));
        require(arg8 - (address(arg8)));
        require(arg9 - (address(arg9)));
        require(arg10 - (uint32(arg10)));
        require(arg12 - (address(arg12)));
        require(arg13 - (address(arg13)));
        require(arg14 - (address(arg14)));
        require(arg16 - (uint16(arg16)));
        require(arg23 - (uint16(arg23)));
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
    }
    
    /// @custom:selector    0x3974904a
    /// @custom:signature   Unresolved_3974904a(uint256 arg0, address arg1, address arg2, uint64 arg3, uint64 arg4, address arg5, uint256 arg6, address arg7, address arg8, address arg9, uint32 arg10, uint256 arg11, address arg12, address arg13, address arg14, uint256 arg15, uint16 arg16, uint256 arg17, uint256 arg18, uint256 arg19, uint256 arg20, uint256 arg21, uint256 arg22, uint16 arg23, uint256 arg24, uint256 arg25, address arg26) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint64", "bytes8", "int64"]
    /// @param              arg4 ["uint64", "bytes8", "int64"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg8 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg9 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg10 ["uint32", "bytes4", "int32"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg13 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg14 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg15 ["uint256", "bytes32", "int256"]
    /// @param              arg16 ["uint16", "bytes2", "int16"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    /// @param              arg18 ["uint256", "bytes32", "int256"]
    /// @param              arg19 ["uint256", "bytes32", "int256"]
    /// @param              arg20 ["uint256", "bytes32", "int256"]
    /// @param              arg21 ["uint256", "bytes32", "int256"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    /// @param              arg23 ["uint16", "bytes2", "int16"]
    /// @param              arg24 ["uint256", "bytes32", "int256"]
    /// @param              arg25 ["uint256", "bytes32", "int256"]
    /// @param              arg26 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3974904a(uint256 arg0, address arg1, address arg2, uint64 arg3, uint64 arg4, address arg5, uint256 arg6, address arg7, address arg8, address arg9, uint32 arg10, uint256 arg11, address arg12, address arg13, address arg14, uint256 arg15, uint16 arg16, uint256 arg17, uint256 arg18, uint256 arg19, uint256 arg20, uint256 arg21, uint256 arg22, uint16 arg23, uint256 arg24, uint256 arg25, address arg26) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0360);
        require(0x0300 > (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length));
        require(arg24 > 0xffffffffffffffff);
        require(arg24 > 0xffffffffffffffff);
        require(arg26 - (address(arg26)));
        require(arg23 - (uint16(arg23)));
        require(uint16(arg23) - 0x03, CustomError_10dfc033());
        require(arg25 == block.chainid, CustomError_10dfc033());
        require(!(address(this) == (address(arg26))), CustomError_10dfc033());
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0300);
        require(((var_b + 0x0300) > 0xffffffffffffffff) | ((var_b + 0x0300) < var_b));
        uint256 var_b = var_b + 0x0300;
        require(arg1 - (address(arg1)));
        require(arg2 - (address(arg2)));
        require(arg3 - (uint64(arg3)));
        require(arg4 - (uint64(arg4)));
        require(arg5 - (address(arg5)));
        require(arg7 - (address(arg7)));
        require(arg8 - (address(arg8)));
        require(arg9 - (address(arg9)));
        require(arg10 - (uint32(arg10)));
        require(arg12 - (address(arg12)));
        require(arg13 - (address(arg13)));
        require(arg14 - (address(arg14)));
        require(arg16 - (uint16(arg16)));
        require(arg23 - (uint16(arg23)));
        require(((var_b + 0x40) > 0xffffffffffffffff) | ((var_b + 0x40) < var_b));
        var_b = var_b + 0x40;
        require(((var_b + 0x40) > 0xffffffffffffffff) | ((var_b + 0x40) < var_b));
        require(!(arg25 == block.chainid), CustomError_10dfc033());
    }
    
    /// @custom:selector    0x8c67be32
    /// @custom:signature   Unresolved_8c67be32(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint24 arg4, uint256 arg5, uint256 arg6) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    /// @param              arg23 ["uint256", "bytes32", "int256"]
    /// @param              arg24 ["uint256", "bytes32", "int256"]
    /// @param              arg25 ["uint24", "bytes3", "int24"]
    /// @param              arg26 ["uint256", "bytes32", "int256"]
    /// @param              arg27 ["uint256", "bytes32", "int256"]
    function Unresolved_8c67be32(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint24 arg4, uint256 arg5, uint256 arg6) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0380);
        require(0x02c0 > (msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc));
        require(arg22 > 0xffffffffffffffff);
        require(arg22 > 0xffffffffffffffff);
        require(arg23 > 0xffffffffffffffff);
        require(arg23 > 0xffffffffffffffff);
        require(arg24 > 0xffffffffffffffff);
        require(arg24 > 0xffffffffffffffff);
        require(arg25 - (uint24(arg25)));
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
    }
    
    /// @custom:selector    0x128af239
    /// @custom:signature   Unresolved_128af239(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint16 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    /// @param              arg19 ["uint256", "bytes32", "int256"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    /// @param              arg23 ["uint16", "bytes2", "int16"]
    /// @param              arg24 ["uint256", "bytes32", "int256"]
    /// @param              arg25 ["uint256", "bytes32", "int256"]
    /// @param              arg26 ["uint256", "bytes32", "int256"]
    /// @param              arg27 ["uint256", "bytes32", "int256"]
    /// @param              arg28 ["uint256", "bytes32", "int256"]
    function Unresolved_128af239(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint16 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12) public payable {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x03a0);
        require(0x0300 > (msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc));
        require(arg24 > 0xffffffffffffffff);
        require(arg24 > 0xffffffffffffffff);
        require(arg25 > 0xffffffffffffffff);
        require(arg25 > 0xffffffffffffffff);
        require(arg26 > 0xffffffffffffffff);
        require(arg26 > 0xffffffffffffffff);
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(arg23 - (uint16(arg23)));
        require(uint16(arg23) - 0x02);
        require(!arg22);
        require(arg1 - (address(arg1)));
        require(address(arg1) - address(this), CustomError_fd684c3b());
        require(arg2 - (address(arg2)));
        require(arg1 - (address(arg1)));
        require(address(arg1) == (address(arg2)), CustomError_9c8d2cd2());
        require(!(address(arg1) == (address(arg2))), CustomError_9c8d2cd2());
        var_a = var_a;
        require(arg19 - var_a, CustomError_0d255823());
        require(arg11, CustomError_0d255823());
        require(block.timestamp > arg17);
        require(arg25 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg25 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg25 << 0x05)) + 0x1f))) < var_c));
        require(((0x04 + arg25) + 0x20) < (((0x04 + arg25) + 0x20) + (arg25 << 0x05)));
        require((arg25 + 0x20) - (address(arg25 + 0x20)));
    }
    
    /// @custom:selector    0x814a831e
    /// @custom:signature   Unresolved_814a831e(uint256 arg0, address arg1, address arg2, uint64 arg3, uint64 arg4, address arg5, uint256 arg6, address arg7, address arg8, address arg9, uint32 arg10, uint256 arg11, address arg12, address arg13, address arg14, uint256 arg15, uint16 arg16, uint256 arg17, uint256 arg18, uint256 arg19, uint256 arg20, uint256 arg21, uint256 arg22, uint16 arg23, uint256 arg24, uint256 arg25, uint256 arg26, uint256 arg27, uint256 arg28, uint24 arg29, uint256 arg30, uint256 arg31) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint64", "bytes8", "int64"]
    /// @param              arg4 ["uint64", "bytes8", "int64"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg8 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg9 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg10 ["uint32", "bytes4", "int32"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg13 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg14 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg15 ["uint256", "bytes32", "int256"]
    /// @param              arg16 ["uint16", "bytes2", "int16"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    /// @param              arg18 ["uint256", "bytes32", "int256"]
    /// @param              arg19 ["uint256", "bytes32", "int256"]
    /// @param              arg20 ["uint256", "bytes32", "int256"]
    /// @param              arg21 ["uint256", "bytes32", "int256"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    /// @param              arg23 ["uint16", "bytes2", "int16"]
    /// @param              arg24 ["uint256", "bytes32", "int256"]
    /// @param              arg25 ["uint256", "bytes32", "int256"]
    /// @param              arg26 ["uint256", "bytes32", "int256"]
    /// @param              arg27 ["uint256", "bytes32", "int256"]
    /// @param              arg28 ["uint256", "bytes32", "int256"]
    /// @param              arg29 ["uint24", "bytes3", "int24"]
    /// @param              arg30 ["uint256", "bytes32", "int256"]
    /// @param              arg31 ["uint256", "bytes32", "int256"]
    function Unresolved_814a831e(uint256 arg0, address arg1, address arg2, uint64 arg3, uint64 arg4, address arg5, uint256 arg6, address arg7, address arg8, address arg9, uint32 arg10, uint256 arg11, address arg12, address arg13, address arg14, uint256 arg15, uint16 arg16, uint256 arg17, uint256 arg18, uint256 arg19, uint256 arg20, uint256 arg21, uint256 arg22, uint16 arg23, uint256 arg24, uint256 arg25, uint256 arg26, uint256 arg27, uint256 arg28, uint24 arg29, uint256 arg30, uint256 arg31) public payable {
        require(msg.value);
        require(0x0300 > (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length));
        require(arg24 > 0xffffffffffffffff);
        require(arg24 > 0xffffffffffffffff);
        require(arg25 > 0xffffffffffffffff);
        require(arg25 > 0xffffffffffffffff);
        require(arg26 > 0xffffffffffffffff);
        require(arg26 > 0xffffffffffffffff);
        require(arg27 > 0xffffffffffffffff);
        require(arg27 > 0xffffffffffffffff);
        require(arg28 > 0xffffffffffffffff);
        require(arg28 > 0xffffffffffffffff);
        require(arg29 - (uint24(arg29)));
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(msg.sender - 0x71727de22e5e9d8baf0edac6f37da032);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0300);
        require(((var_b + 0x0300) > 0xffffffffffffffff) | ((var_b + 0x0300) < var_b));
        uint256 var_b = var_b + 0x0300;
        require(arg1 - (address(arg1)));
        require(arg2 - (address(arg2)));
        require(arg3 - (uint64(arg3)));
        require(arg4 - (uint64(arg4)));
        require(arg5 - (address(arg5)));
        require(arg7 - (address(arg7)));
        require(arg8 - (address(arg8)));
        require(arg9 - (address(arg9)));
        require(arg10 - (uint32(arg10)));
        require(arg12 - (address(arg12)));
        require(arg13 - (address(arg13)));
        require(arg14 - (address(arg14)));
        require(arg16 - (uint16(arg16)));
        require(arg23 - (uint16(arg23)));
        require(arg24 > 0xffffffffffffffff);
        require(((var_b + (uint248((0x20 + (0x1f + (arg24))) + 0x1f))) > 0xffffffffffffffff) | ((var_b + (uint248((0x20 + (0x1f + (arg24))) + 0x1f))) < var_b));
        var_b = var_b + (uint248((0x20 + (0x1f + (arg24))) + 0x1f));
        require(arg25 > 0xffffffffffffffff);
        require(((var_b + (uint248((0x20 + (arg25 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_b + (uint248((0x20 + (arg25 << 0x05)) + 0x1f))) < var_b));
        require(((0x04 + arg25) + 0x20) < (((0x04 + arg25) + 0x20) + (arg25 << 0x05)));
        require((arg25 + 0x20) - (address(arg25 + 0x20)));
    }
    
    /// @custom:selector    0x106d6722
    /// @custom:signature   Unresolved_106d6722(uint256 arg0, address arg1, address arg2, uint64 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint64", "bytes8", "int64"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    /// @param              arg19 ["uint256", "bytes32", "int256"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    /// @param              arg23 ["uint256", "bytes32", "int256"]
    /// @param              arg24 ["uint256", "bytes32", "int256"]
    /// @param              arg25 ["uint256", "bytes32", "int256"]
    /// @param              arg26 ["uint256", "bytes32", "int256"]
    function Unresolved_106d6722(uint256 arg0, address arg1, address arg2, uint64 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0360);
        require(0x02c0 > (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length));
        require(arg22 > 0xffffffffffffffff);
        require(arg22 > 0xffffffffffffffff);
        require(arg23 > 0xffffffffffffffff);
        require(arg23 > 0xffffffffffffffff);
        require(arg24 > 0xffffffffffffffff);
        require(arg24 > 0xffffffffffffffff);
        require(arg25 > 0xffffffffffffffff);
        require(arg25 > 0xffffffffffffffff);
        require(arg26 > 0xffffffffffffffff);
        require(arg26 > 0xffffffffffffffff);
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(msg.sender - 0x71727de22e5e9d8baf0edac6f37da032);
        require(arg1 - (address(arg1)));
        require(address(arg1) - address(this), CustomError_fd684c3b());
        require(arg2 - (address(arg2)));
        require(!(address(arg2)), CustomError_0d255823());
        require(arg19 + 0x8d4e98e6603065244e03d984f0f7ddce135990fc229ac3d4351f5923a85eb826, CustomError_0d255823());
        require(arg11, CustomError_0d255823());
        require(block.timestamp > arg17);
        require(arg4 - (uint64(arg4)));
        require(block.chainid - (uint64(arg4)));
        require(arg23 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg23 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg23 << 0x05)) + 0x1f))) < var_c));
        require(((0x04 + arg23) + 0x20) < (((0x04 + arg23) + 0x20) + (arg23 << 0x05)));
        require((arg23 + 0x20) - (address(arg23 + 0x20)));
    }
    
    /// @custom:selector    0x4434f2f8
    /// @custom:signature   Unresolved_4434f2f8(uint256 arg0, address arg1, address arg2, uint64 arg3, uint64 arg4, address arg5, uint256 arg6, address arg7, address arg8, address arg9, uint32 arg10, uint256 arg11, address arg12, address arg13, address arg14, uint256 arg15, uint16 arg16, uint256 arg17, uint256 arg18, uint256 arg19, uint256 arg20, uint256 arg21, uint256 arg22, uint16 arg23) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint64", "bytes8", "int64"]
    /// @param              arg4 ["uint64", "bytes8", "int64"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg8 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg9 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg10 ["uint32", "bytes4", "int32"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg13 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg14 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg15 ["uint256", "bytes32", "int256"]
    /// @param              arg16 ["uint16", "bytes2", "int16"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    /// @param              arg18 ["uint256", "bytes32", "int256"]
    /// @param              arg19 ["uint256", "bytes32", "int256"]
    /// @param              arg20 ["uint256", "bytes32", "int256"]
    /// @param              arg21 ["uint256", "bytes32", "int256"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    /// @param              arg23 ["uint16", "bytes2", "int16"]
    function Unresolved_4434f2f8(uint256 arg0, address arg1, address arg2, uint64 arg3, uint64 arg4, address arg5, uint256 arg6, address arg7, address arg8, address arg9, uint32 arg10, uint256 arg11, address arg12, address arg13, address arg14, uint256 arg15, uint16 arg16, uint256 arg17, uint256 arg18, uint256 arg19, uint256 arg20, uint256 arg21, uint256 arg22, uint16 arg23) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0300);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0300);
        require(((var_a + 0x0300) > 0xffffffffffffffff) | ((var_a + 0x0300) < var_a));
        uint256 var_a = var_a + 0x0300;
        require(arg1 - (address(arg1)));
        require(arg2 - (address(arg2)));
        require(arg3 - (uint64(arg3)));
        require(arg4 - (uint64(arg4)));
        require(arg5 - (address(arg5)));
        require(arg7 - (address(arg7)));
        require(arg8 - (address(arg8)));
        require(arg9 - (address(arg9)));
        require(arg10 - (uint32(arg10)));
        require(arg12 - (address(arg12)));
        require(arg13 - (address(arg13)));
        require(arg14 - (address(arg14)));
        require(arg16 - (uint16(arg16)));
        require(arg23 - (uint16(arg23)));
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
    }
    
    /// @custom:selector    0x836c1e45
    /// @custom:signature   Unresolved_836c1e45(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    /// @param              arg19 ["uint256", "bytes32", "int256"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    /// @param              arg23 ["uint256", "bytes32", "int256"]
    /// @param              arg24 ["uint256", "bytes32", "int256"]
    function Unresolved_836c1e45(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0320);
        require(0x02c0 > (msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc));
        require(arg22 > 0xffffffffffffffff);
        require(arg22 > 0xffffffffffffffff);
        require(arg23 > 0xffffffffffffffff);
        require(arg23 > 0xffffffffffffffff);
        require(arg24 > 0xffffffffffffffff);
        require(arg24 > 0xffffffffffffffff);
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(arg1 - (address(arg1)));
        require(address(arg1) - address(this), CustomError_fd684c3b());
        require(arg2 - (address(arg2)));
        require(arg1 - (address(arg1)));
        require(address(arg1) == (address(arg2)), CustomError_9c8d2cd2());
        require(!(address(arg1) == (address(arg2))), CustomError_9c8d2cd2());
        var_a = var_a;
        require(arg19 - var_a, CustomError_0d255823());
        require(arg11, CustomError_0d255823());
        require(block.timestamp > arg17);
        require(arg23 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg23 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg23 << 0x05)) + 0x1f))) < var_c));
        require(((0x04 + arg23) + 0x20) < (((0x04 + arg23) + 0x20) + (arg23 << 0x05)));
        require((arg23 + 0x20) - (address(arg23 + 0x20)));
    }
    
    /// @custom:selector    0x1bf76bf8
    /// @custom:signature   Unresolved_1bf76bf8(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint16 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    /// @param              arg19 ["uint256", "bytes32", "int256"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    /// @param              arg23 ["uint16", "bytes2", "int16"]
    /// @param              arg24 ["uint256", "bytes32", "int256"]
    /// @param              arg25 ["uint256", "bytes32", "int256"]
    /// @param              arg26 ["uint256", "bytes32", "int256"]
    /// @param              arg27 ["uint256", "bytes32", "int256"]
    function Unresolved_1bf76bf8(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint16 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0380);
        require(0x0300 > (msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc));
        require(arg24 > 0xffffffffffffffff);
        require(arg24 > 0xffffffffffffffff);
        require(arg25 > 0xffffffffffffffff);
        require(arg25 > 0xffffffffffffffff);
        require(arg26 > 0xffffffffffffffff);
        require(arg26 > 0xffffffffffffffff);
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(arg23 - (uint16(arg23)));
        require(uint16(arg23) - 0x02);
        require(!arg22);
        require(arg1 - (address(arg1)));
        require(address(arg1) - address(this), CustomError_fd684c3b());
        require(arg2 - (address(arg2)));
        require(arg1 - (address(arg1)));
        require(address(arg1) == (address(arg2)), CustomError_9c8d2cd2());
        require(!(address(arg1) == (address(arg2))), CustomError_9c8d2cd2());
        var_a = var_a;
        require(arg19 - var_a, CustomError_0d255823());
        require(arg11, CustomError_0d255823());
        require(block.timestamp > arg17);
        require(arg25 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg25 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg25 << 0x05)) + 0x1f))) < var_c));
        require(((0x04 + arg25) + 0x20) < (((0x04 + arg25) + 0x20) + (arg25 << 0x05)));
        require((arg25 + 0x20) - (address(arg25 + 0x20)));
    }
    
    /// @custom:selector    0x19822f7c
    /// @custom:signature   Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120);
        require(msg.sender - 0x71727de22e5e9d8baf0edac6f37da032);
        require(arg0 - (address(arg0)));
        require(address(arg0) - address(this), CustomError_b36c08d8());
        require(arg0 + (arg0 + 0x60) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x60) < 0x04, CustomError_4f0f3280());
    }
}