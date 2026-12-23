// heimdall 0.9.2 (decompile), runtime code of 0xa3ddefd9a1d38db4715878bb5f623234b3695bd1, read at block 26,660,000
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
    uint256 public constant MAX_ORDER_USDC = 10000000;
    uint256 public constant SETTLEMENT_TYPEHASH = 29141324245853297252593659211447085759556075623129056637307319607205014835027;
    uint256 public constant PAYOUT_TYPEHASH = 5378857062544328679191777488859381658006264026190922801165494474436721280354;
    uint256 public constant usdc = 917551056842671309452305380979543736893630245704;
    uint256 public constant unresolved_6995c497 = 25000000;
    uint256 public constant CANCEL_TYPEHASH = 101079625963981370477343980403295290933302480444284775073596547314566931474147;
    uint256 public constant QUOTE_TYPEHASH = 23726664302744331071367688246487778905437316274594641378750327345023568773177;
    
    bytes32 store_j;
    mapping(bytes32 => bytes32) storage_map_g;
    bytes32 store_k;
    bytes32 store_a;
    uint256 public accruedFees;
    bool public paused;
    address public pendingOwner;
    address public owner;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_f;
    uint256 public escrowedUSDC;
    
    event OwnershipTransferStarted(address, address);
    error OwnableUnauthorizedAccount(address);
    event Paused(address);
    event Unpaused(address);
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0x459eb6b3
    /// @custom:signature   Unresolved_459eb6b3(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4, address arg5, address arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["uint256", "bytes32", "int256"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    function Unresolved_459eb6b3(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4, address arg5, address arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x01e0);
        require(0x0140 > (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length));
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffebc + msg.data.length) < 0x80);
        require(arg14 > 0xffffffffffffffff);
        require(arg14 > 0xffffffffffffffff);
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(bytes1(paused), CustomError_d93c0665());
        require(arg0);
        require(arg3 - (address(arg3)));
        require(address(arg3));
        require(arg6 - (address(arg6)));
        require(!address(arg6));
        require(arg2 - (address(arg2)));
        require(address(arg2));
        require(arg5 - (address(arg5)));
        require(address(arg5));
        require(arg6 - (address(arg6)));
        require(arg5 - (address(arg5)));
        require(!(!(address(arg6)) == (address(arg5))), "amount or chains");
        require(!(arg1 == arg4), "amount or chains");
        require(!(arg7 < 0x0186a0), "amount or chains");
        require(!(!arg7 > 0x989680), "amount or chains");
        require(!(!arg7 | (0x32 == ((arg7 * 0x32) / arg7))), "50 bps fee");
        require(arg8 - ((arg7 * 0x32) / 0x2710), "50 bps fee");
        require(arg4 == block.chainid);
        require(arg5 - (address(arg5)));
        require(!(address(this) == (address(arg5))), "destination domain");
        uint256 var_a = arg0;
        require(!(!bytes1(storage_map_c[var_a])), "destination terminal");
        require(arg10);
        require(arg11);
        require(arg12);
        require(block.timestamp > arg13);
        require(arg2 - (address(arg2)));
        require(arg3 - (address(arg3)));
        require(arg5 - (address(arg5)));
        require(arg6 - (address(arg6)));
        require(((var_r + 0x0160) > 0xffffffffffffffff) | ((var_r + 0x0160) < var_r), "reference");
        require(!(arg4 == block.chainid), "destination domain");
        require(!(!arg7 < 0x0186a0), "amount or chains");
    }
    
    /// @custom:selector    0x5f65130c
    /// @custom:signature   Unresolved_5f65130c(uint256 arg0, address arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    function Unresolved_5f65130c(uint256 arg0, address arg1, uint256 arg2) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0160);
        require(0x0140 > (msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc));
        require(arg10 > 0xffffffffffffffff);
        require(arg10 > 0xffffffffffffffff);
        require(arg0);
        require(arg3 - (address(arg3)));
        require(!(!address(arg3)), "identity");
        require(!(address(arg3)), "identity");
    }
    
    /// @custom:selector    0x1ea82221
    /// @custom:signature   availableUSDC() public payable
    function availableUSDC() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_70a08231(var_b); // staticcall
        require((0 - escrowedUSDC) > 0);
        require(0x20 > ret0.length);
        require(((var_e + 0x20) > 0xffffffffffffffff) | ((var_e + 0x20) < var_e));
        uint256 var_e = var_e + 0x20;
        require(((var_e + 0x20) - var_e) < 0x20);
    }
    
    /// @custom:selector    0x3d4dff7b
    /// @custom:signature   deposits(bytes32 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function deposits(bytes32 arg0) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return abi.encodePacked(storage_map_c[var_a], storage_map_f[var_a], bytes1(storage_map_g[var_a]));
    }
    
    /// @custom:selector    0xafea3c19
    /// @custom:signature   Unresolved_afea3c19(uint256 arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    function Unresolved_afea3c19(uint256 arg0, address arg1, uint256 arg2) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0160);
        require(0x0140 > (msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc));
        require(arg10 > 0xffffffffffffffff);
        require(arg10 > 0xffffffffffffffff);
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(bytes1(paused), CustomError_d93c0665());
        require(arg0);
        require(arg3 - (address(arg3)));
        require(!(!address(arg3)), "identity");
        require(!(address(arg3)), "identity");
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   acceptOwnership() public payable
    function acceptOwnership() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(address(pendingOwner) - msg.sender, CustomError_118cdaa7());
        address var_b = msg.sender;
        pendingOwner = uint96(pendingOwner);
        owner = var_b | (uint96(owner));
        emit OwnershipTransferred(address(owner), msg.sender);
    }
    
    /// @custom:selector    0x939f30e2
    /// @custom:signature   withdrawInventory(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function withdrawInventory(address arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(address(arg0));
        address var_d = address(this);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_70a08231(var_d); // staticcall
        require((0 - escrowedUSDC) > 0);
        require(0x20 > ret0.length);
        require(((var_e + 0x20) > 0xffffffffffffffff) | ((var_e + 0x20) < var_e));
        uint256 var_e = var_e + 0x20;
        require(((var_e + 0x20) - var_e) < 0x20);
        require(!(address(arg0)), "reserved funds");
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        pendingOwner = (address(arg0)) | (uint96(pendingOwner));
        emit OwnershipTransferStarted(address(owner), address(arg0));
        return ;
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   eip712Domain() public view
    function eip712Domain() public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(0x47616d6269744c6976655553444300000000000000000000000000000000000e == 0xff, CustomError_b3512b0c());
        require(!(bytes1(store_j)), CustomError_b3512b0c());
        require(bytes1(store_j) == ((store_j >> 0x01) < 0x20), CustomError_b3512b0c());
        require(!(bytes1(store_j)), CustomError_b3512b0c());
        require(0x01 == (bytes1(store_j)), CustomError_b3512b0c());
        require(0 < (store_j >> 0x01), CustomError_b3512b0c());
        require(((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) < var_d), CustomError_b3512b0c());
        uint248 var_d = var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f));
        require(0x3100000000000000000000000000000000000000000000000000000000000001 == 0xff, CustomError_b3512b0c());
        require(!(bytes1(store_k)), CustomError_b3512b0c());
        require(bytes1(store_k) == ((store_k >> 0x01) < 0x20), CustomError_b3512b0c());
        require(!(bytes1(store_k)), CustomError_b3512b0c());
        require(0x01 == (bytes1(store_k)), CustomError_b3512b0c());
        require(0 < (store_k >> 0x01), CustomError_b3512b0c());
        require(((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) < var_d), CustomError_b3512b0c());
        var_d = var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f));
        require(((var_d + 0x20) > 0xffffffffffffffff) | ((var_d + 0x20) < var_d), CustomError_b3512b0c());
        var_d = var_d + 0x20;
        require(0x01 > 0x1f, CustomError_b3512b0c());
        require(0x0e > 0x1f, CustomError_b3512b0c());
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   pause() public payable
    function pause() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(bytes1(paused), CustomError_d93c0665());
        paused = (uint248(paused)) | 0x01;
        emit Paused(msg.sender);
    }
    
    /// @custom:selector    0xad3b1b47
    /// @custom:signature   withdrawFees(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function withdrawFees(address arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(!(!address(arg0)), "fees");
        require(!(!arg1 > accruedFees), "fees");
        require((accruedFees - arg1) > accruedFees);
        accruedFees = accruedFees - arg1;
        address var_e = address(arg0);
        require(((var_h + 0x80) > 0xffffffffffffffff) | ((var_h + 0x80) < var_h));
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_a9059cbb(var_e); // call
        require(ret0.length, CustomError_5274afe7());
        require(!address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length, CustomError_5274afe7());
        var_a = 0x5274afe700000000000000000000000000000000000000000000000000000000;
        store_a = 0x01;
        require(!(0x01 == var_a), CustomError_5274afe7());
        store_a = 0x01;
        require(!(address(arg0)), "fees");
    }
    
    /// @custom:selector    0x3b20b2ce
    /// @custom:signature   Unresolved_3b20b2ce(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_3b20b2ce(uint256 arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return bytes1(storage_map_c[var_a]);
    }
    
    /// @custom:selector    0xcc849270
    /// @custom:signature   Unresolved_cc849270(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_cc849270(uint256 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return storage_map_c[var_a];
    }
    
    /// @custom:selector    0xcd2db8d2
    /// @custom:signature   Unresolved_cd2db8d2(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4, address arg5, address arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    function Unresolved_cd2db8d2(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4, address arg5, address arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0180);
        require(0x0140 > (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length));
        require(arg10 > 0xffffffffffffffff);
        require(arg10 > 0xffffffffffffffff);
        require(arg11 > 0xffffffffffffffff);
        require(!(arg11 + 0x23) < msg.data.length);
        require(arg11 > 0xffffffffffffffff);
        require(((arg11 + (arg11)) + 0x24) > msg.data.length, CustomError_3ee5aeb5());
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(bytes1(paused));
        require(arg0);
        require(arg3 - (address(arg3)));
        require(address(arg3));
        require(arg6 - (address(arg6)));
        require(!address(arg6));
        require(arg2 - (address(arg2)));
        require(address(arg2));
        require(arg5 - (address(arg5)));
        require(address(arg5));
        require(arg6 - (address(arg6)));
        require(arg5 - (address(arg5)));
        require(!(!(address(arg6)) == (address(arg5))), "amount or chains");
        require(!(arg1 == arg4), "amount or chains");
        require(!(arg7 < 0x0186a0), "amount or chains");
        require(!(!arg7 > 0x989680), "amount or chains");
        require(!(!arg7 | (0x32 == ((arg7 * 0x32) / arg7))), "50 bps fee");
        require(arg8 - ((arg7 * 0x32) / 0x2710), "50 bps fee");
        require(arg1 == block.chainid);
        require(arg2 - (address(arg2)));
        require(!(address(this) == (address(arg2))), "source");
        require(!(!block.timestamp > arg9), "duplicate deposit");
        uint256 var_a = arg0;
        require(!(!bytes1(storage_map_g[var_a])), "duplicate deposit");
        require(arg2 - (address(arg2)));
        require(arg3 - (address(arg3)));
        require(arg5 - (address(arg5)));
        require(arg6 - (address(arg6)));
        require(((var_r + 0x0160) > 0xffffffffffffffff) | ((var_r + 0x0160) < var_r));
        uint256 var_r = var_r + 0x0160;
        require(((var_r + 0x60) > 0xffffffffffffffff) | ((var_r + 0x60) < var_r));
        var_r = var_r + 0x60;
        require(0xa3ddefd9a1d38db4715878bb5f623234b3695bd1 == address(this));
        require(!block.chainid == 0x01);
        require(((var_r + 0xc0) > 0xffffffffffffffff) | ((var_r + 0xc0) < var_r));
        var_r = var_r + 0xc0;
        require(arg10 - 0x02);
        require(0 < 0x02);
        uint256 var_af = address(this);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_70a08231(var_af); // staticcall
        require(arg3 - (address(arg3)));
        require(!address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length);
        var_af = address(arg3);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_88b7ab63(var_af); // call
        var_af = address(this);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_70a08231(var_af); // staticcall
        require(0 > 0, "USDC amount");
        require(!(0 == arg7), "USDC amount");
        if (((var_r + 0x60) > 0xffffffffffffffff) | ((var_r + 0x60) < var_r)) {
            var_r = var_r + 0x60;
            var_a = arg0;
            var_g = 0x07;
            storage_map_c[var_a] = var_r.length;
            storage_map_f[var_a] = var_u;
            storage_map_g[var_a] = (uint248(storage_map_g[var_a])) | (bytes1(var_ar));
            if (escrowedUSDC > (escrowedUSDC + arg7)) {
                require(((var_r + 0x60) > 0xffffffffffffffff) | ((var_r + 0x60) < var_r));
            }
            require(escrowedUSDC > (escrowedUSDC + arg7));
        }
        require(!0 < (arg10));
        require((arg10 + 0x20) + ((arg10 + 0x20) + 0) > 0xffffffffffffffff);
        require(((var_r + (uint248((0x20 + ((arg10 + 0x20) + ((arg10 + 0x20) + 0) + 0x1f)) + 0x1f))) > 0xffffffffffffffff) | ((var_r + (uint248((0x20 + ((arg10 + 0x20) + ((arg10 + 0x20) + 0) + 0x1f)) + 0x1f))) < var_r));
        var_r = var_r + (uint248((0x20 + ((arg10 + 0x20) + ((arg10 + 0x20) + 0) + 0x1f)) + 0x1f));
        var_u = msg.data[68:68];
        require(var_r.length - 0x41);
        require(var_ar > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0);
        address var_a = ecrecover(keccak256(var_as), bytes1(var_at), var_u, var_ar);
        require(!var_g);
        require(!(address(var_a)), CustomError_f645eedf());
        require(!(0 < 0x04), CustomError_f645eedf());
        require(0, CustomError_f645eedf());
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_f645eedf());
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe, CustomError_fce698f7());
        require(0x03 == 0, CustomError_d78bce0c());
        var_a = address(var_a);
        require(bytes1(storage_map_c[var_a]), "distinct authorized signers");
        require(!(0 < (address(var_a))), "distinct authorized signers");
        require(arg10 - 0x02, "two signatures");
        if (!0xa3ddefd9a1d38db4715878bb5f623234b3695bd1 == address(this)) {
        }
        require(!(arg1 == block.chainid), "source");
        require(!(!arg7 < 0x0186a0), "amount or chains");
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public payable
    function renounceOwnership() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        pendingOwner = uint96(pendingOwner);
        owner = uint96(owner);
        emit OwnershipTransferred(address(owner), 0);
    }
    
    /// @custom:selector    0xea9aff6d
    /// @custom:signature   Unresolved_ea9aff6d(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4, address arg5, address arg6, uint256 arg7, uint256 arg8, uint256 arg9, bool arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14, uint256 arg15) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["uint256", "bytes32", "int256"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    /// @param              arg15 ["uint256", "bytes32", "int256"]
    function Unresolved_ea9aff6d(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4, address arg5, address arg6, uint256 arg7, uint256 arg8, uint256 arg9, bool arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14, uint256 arg15) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0200);
        require(0x0140 > (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length));
        require(arg10 - (bytes1(arg10)));
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe9c + msg.data.length) < 0x80);
        require(arg15 > 0xffffffffffffffff);
        require(arg15 > 0xffffffffffffffff);
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(arg1 == block.chainid);
        require(arg2 - (address(arg2)));
        require(!(address(this) == (address(arg2))), "source domain");
        uint256 var_a = arg0;
        require(bytes1(storage_map_g[var_a]) == 0x01);
        require(arg2 - (address(arg2)));
        require(arg3 - (address(arg3)));
        require(arg5 - (address(arg5)));
        require(arg6 - (address(arg6)));
        require(((var_q + 0x0160) > 0xffffffffffffffff) | ((var_q + 0x0160) < var_q));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_q = var_q + 0x0160;
        require(!(keccak256(var_s)) == storage_map_c[var_a]);
        require(!(bytes1(arg10)) == 0x01);
        require(!(bytes1(arg10)) == 0x01);
        require(arg11);
        require(arg12);
        require(arg13);
        require(block.timestamp > arg14);
        require(arg2 - (address(arg2)));
        require(arg3 - (address(arg3)));
        require(arg5 - (address(arg5)));
        require(arg6 - (address(arg6)));
        require(((var_q + 0x0160) > 0xffffffffffffffff) | ((var_q + 0x0160) < var_q), "reference");
        require(!(arg1 == block.chainid), "source domain");
    }
    
    /// @custom:selector    0x1f64ffd6
    /// @custom:signature   Unresolved_1f64ffd6(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_1f64ffd6(uint256 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return storage_map_c[var_a];
    }
    
    /// @custom:selector    0x809f3bc4
    /// @custom:signature   verifier(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function verifier(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_c[var_a]));
    }
    
    /// @custom:selector    0x9b82a171
    /// @custom:signature   Unresolved_9b82a171(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4, address arg5, address arg6, uint256 arg7, uint256 arg8, uint256 arg9) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_9b82a171(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4, address arg5, address arg6, uint256 arg7, uint256 arg8, uint256 arg9) public pure returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0140);
        require(arg2 - (address(arg2)));
        require(arg3 - (address(arg3)));
        require(arg5 - (address(arg5)));
        require(arg6 - (address(arg6)));
        require(((var_l + 0x0160) > 0xffffffffffffffff) | ((var_l + 0x0160) < var_l));
        return keccak256(var_p);
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   unpause() public payable
    function unpause() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(!(bytes1(paused)), CustomError_8dfc202b());
        paused = uint248(paused);
        emit Unpaused(msg.sender);
    }
}