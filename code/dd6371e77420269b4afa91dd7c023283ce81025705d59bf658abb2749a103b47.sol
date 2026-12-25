// heimdall 0.9.2 (decompile), runtime code of 0x2ff32604cbc5f531aca7f04072be7ef84e27c707, read at block 26,660,000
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
    uint256 store_c;
    mapping(bytes32 => bytes32) storage_map_p;
    uint256 store_f;
    mapping(bytes32 => bytes32) storage_map_j;
    bytes32 store_o;
    mapping(bytes32 => bytes32) storage_map_m;
    mapping(bytes32 => bytes32) storage_map_g;
    bytes32 store_k;
    address public owner;
    bytes32 store_e;
    uint256 public MAX_SUPPLY;
    uint256 public totalSupply;
    bytes32 store_i;
    bytes32 store_l;
    bytes32 store_n;
    mapping(bytes32 => bytes32) storage_map_d;
    
    event ApprovalForAll(address, address, bool);
    event Approval(address, address, uint256);
    error OwnerQueryForNonexistentToken();
    event Initialized(uint8);
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0xf103b433
    /// @custom:signature   updateMaxSupply(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function updateMaxSupply(uint256 arg0) public {
        require(arg0 == arg0);
        require(address(owner / 0x01) == (address(msg.sender)), "Ownable: caller is not the owner");
        MAX_SUPPLY = arg0;
    }
    
    /// @custom:selector    0x42842e0e
    /// @custom:signature   Unresolved_42842e0e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_42842e0e(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x06fdde03
    /// @custom:signature   name() public view returns (string memory)
    function name() public view returns (string memory) {
        if (store_c) {
            if (!(store_c) == ((store_c / 0x02) < 0x20)) {
                uint256 var_c = var_c + (0x20 + (((0x1f + (store_c / 0x02)) / 0x20) * 0x20));
                if (store_c) {
                    if (!(store_c) == ((store_c / 0x02) < 0x20)) {
                        if (!store_c / 0x02) {
                            if (0x1f < (store_c / 0x02)) {
                                var_a = 0x2569078dfb4b0305704d3008e7403993ae9601b85f7ae5e742de3de8f8011c42;
                                if ((0x20 + var_c) + (store_c / 0x02) > (0x20 + (0x20 + var_c))) {
                                    if (!0 > var_c.length) {
                                        return abi.encodePacked((var_c + 0x20) - var_c, var_c.length);
                                        return abi.encodePacked((var_c + 0x20) - var_c, var_c.length);
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xa22cb465
    /// @custom:signature   Unresolved_a22cb465(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a22cb465(address arg0, uint256 arg1) public {
        require(arg0 == (address(arg0)));
        require(arg1 == arg1);
        require(!(address(arg0) == (address(msg.sender))), CustomError_b06307db());
        var_a = address(arg0);
        storage_map_d[var_a] = (arg1 * 0x01) | (uint248(storage_map_d[var_a]));
        emit ApprovalForAll(address(msg.sender), address(arg0), arg1);
    }
    
    /// @custom:selector    0xb88d4fde
    /// @custom:signature   Unresolved_b88d4fde(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b88d4fde(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x5cd8a76b
    /// @custom:signature   initializeV2() public
    function initializeV2() public {
        require(!(!bytes1(store_e / 0x0100)), "Initializable: contract is already initialized");
        require(!(bytes1(store_e / 0x0100)), "Initializable: contract is already initialized");
        store_e = 0x02 | (uint248(store_e));
        store_e = (0x01 * 0x0100) | (uint248(store_e));
        require(bytes1(store_e / 0x0100), "Initializable: contract is not initializing");
        require(bytes1(store_e / 0x0100), "Initializable: contract is not initializing");
        require(!address(0xaaeb6d7670e522a718067333cd4e).code.length > 0);
        store_e = (0 * 0x0100) | (uint248(store_e));
        emit Initialized(0x02);
        var_b = address(this);
        (bool success, bytes memory ret0) = address(0xaaeb6d7670e522a718067333cd4e).{ value: 0 ether }Unresolved_c3c5a547(var_b); // call
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(var_g == (var_g));
        require(var_g);
        require(!0x01);
        require(0x3cc6cdda760b79bafa08df41ecfa224f810dceb6 == 0);
        address var_d = address(this);
        require(address(0xaaeb6d7670e522a718067333cd4e).code.length);
        (bool success, bytes memory ret0) = address(0xaaeb6d7670e522a718067333cd4e).{ value: 0 ether }Unresolved_4420e486(var_d); // call
        store_e = (0 * 0x0100) | (uint248(store_e));
        emit Initialized(0x02);
        var_d = address(this);
        require(address(0xaaeb6d7670e522a718067333cd4e).code.length);
        (bool success, bytes memory ret0) = address(0xaaeb6d7670e522a718067333cd4e).{ value: 0 ether }Unresolved_a0af2903(var_d); // call
        store_e = (0 * 0x0100) | (uint248(store_e));
        emit Initialized(0x02);
        var_d = address(this);
        require(address(0xaaeb6d7670e522a718067333cd4e).code.length);
        (bool success, bytes memory ret0) = address(0xaaeb6d7670e522a718067333cd4e).{ value: 0 ether }Unresolved_7d3e3dbe(var_d); // call
        store_e = (0 * 0x0100) | (uint248(store_e));
        emit Initialized(0x02);
        store_e = (0 * 0x0100) | (uint248(store_e));
        emit Initialized(0x02);
    }
    
    /// @custom:selector    0xdbddb26a
    /// @custom:signature   BASE_URI() public view returns (bytes memory)
    function BASE_URI() public view returns (bytes memory) {
        if (store_f) {
            if (!(store_f) == ((store_f / 0x02) < 0x20)) {
                uint256 var_c = var_c + (0x20 + (((0x1f + (store_f / 0x02)) / 0x20) * 0x20));
                if (store_f) {
                    if (!(store_f) == ((store_f / 0x02) < 0x20)) {
                        if (!store_f / 0x02) {
                            if (0x1f < (store_f / 0x02)) {
                                var_a = 0x9b;
                                if ((0x20 + var_c) + (store_f / 0x02) > (0x20 + (0x20 + var_c))) {
                                    if (!0 > var_c.length) {
                                        return abi.encodePacked((var_c + 0x20) - var_c, var_c.length);
                                        return abi.encodePacked((var_c + 0x20) - var_c, var_c.length);
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   balanceOf(address arg0) public view returns (uint64)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function balanceOf(address arg0) public view returns (uint64) {
        require(arg0 == (address(arg0)));
        require(!(address(arg0) == 0), CustomError_8f4eb604());
        address var_a = address(arg0);
        return uint64(storage_map_d[var_a]);
    }
    
    /// @custom:selector    0xc87b56dd
    /// @custom:signature   tokenURI(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function tokenURI(uint256 arg0) public view {
        require(arg0 == arg0);
        require(!(!0 > arg0), CustomError_a14c4b50());
        require(!(!0 > arg0), CustomError_a14c4b50());
        require(!(0 > arg0), CustomError_a14c4b50());
        if (store_f) {
            require(bytes1(store_f), CustomError_a14c4b50());
            uint256 var_d = var_d + (0x20 + (((0x1f + (store_f / 0x02)) / 0x20) * 0x20));
            require(!(bytes1(store_f) == ((store_f / 0x02) < 0x20)), CustomError_a14c4b50());
            require(bytes1(store_f), CustomError_a14c4b50());
            require(!(bytes1(store_f) == ((store_f / 0x02) < 0x20)), CustomError_a14c4b50());
            require(!(store_f / 0x02), CustomError_a14c4b50());
            var_b = 0x9b;
            require(0x1f < (store_f / 0x02), CustomError_a14c4b50());
            require((0x20 + var_d) + (store_f / 0x02) > (0x20 + (0x20 + var_d)), CustomError_a14c4b50());
            var_d = var_d + 0x80;
            require(!(var_d.length == 0), CustomError_a14c4b50());
            require(!(arg0 / 0x0a), CustomError_a14c4b50());
            require(!(0 > var_d.length), CustomError_a14c4b50());
        }
        require(!(arg0 < totalSupply), CustomError_a14c4b50());
        require(arg0 < totalSupply, CustomError_a14c4b50());
    }
    
    /// @custom:selector    0x081812fc
    /// @custom:signature   getApproved(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getApproved(uint256 arg0) public view returns (address) {
        require(arg0 == arg0);
        require(!(!0 > arg0), CustomError_cf4700e4());
        require(!(!0 > arg0), CustomError_cf4700e4());
        require(!(0 > arg0), CustomError_cf4700e4());
        uint256 var_b = arg0;
        return address(storage_map_j[var_b] / 0x01);
        require(!(arg0 < totalSupply), CustomError_cf4700e4());
        require(arg0 < totalSupply, CustomError_cf4700e4());
        var_b = arg0;
        return address(storage_map_j[var_b] / 0x01);
    }
    
    /// @custom:selector    0xe985e9c5
    /// @custom:signature   Unresolved_e985e9c5(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e985e9c5(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x95d89b41
    /// @custom:signature   symbol() public view returns (string memory)
    function symbol() public view returns (string memory) {
        if (store_k) {
            if (!(store_k) == ((store_k / 0x02) < 0x20)) {
                uint256 var_c = var_c + (0x20 + (((0x1f + (store_k / 0x02)) / 0x20) * 0x20));
                if (store_k) {
                    if (!(store_k) == ((store_k / 0x02) < 0x20)) {
                        if (!store_k / 0x02) {
                            if (0x1f < (store_k / 0x02)) {
                                var_a = 0x2569078dfb4b0305704d3008e7403993ae9601b85f7ae5e742de3de8f8011c43;
                                if ((0x20 + var_c) + (store_k / 0x02) > (0x20 + (0x20 + var_c))) {
                                    if (!0 > var_c.length) {
                                        return abi.encodePacked((var_c + 0x20) - var_c, var_c.length);
                                        return abi.encodePacked((var_c + 0x20) - var_c, var_c.length);
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x931688cb
    /// @custom:signature   Unresolved_931688cb(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_931688cb(uint256 arg0) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0 > 0xffffffffffffffff), "Ownable: caller is not the owner");
        require(!(((var_c + (uint248(((arg0 + 0x1f) + 0x20) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248(((arg0 + 0x1f) + 0x20) + 0x1f))) < var_c)), "Ownable: caller is not the owner");
        uint256 var_c = var_c + (uint248(((arg0 + 0x1f) + 0x20) + 0x1f));
        require(address(owner / 0x01) == (address(msg.sender)), "Ownable: caller is not the owner");
        require(bytes1(store_f));
        require(!(bytes1(store_f)) == ((store_f / 0x02) < 0x20));
        var_a = 0x9b;
        require(var_c.length);
        require(0x1f < var_c.length);
        store_f = 0x01 + (var_c.length + var_c.length);
        require(!var_c.length);
        require(!((0x20 + var_c) + var_c.length) > (0x20 + var_c));
        require(!(keccak256(var_a) + ((0x1f + (store_f / 0x02)) / 0x20)) > keccak256(var_a));
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public
    function renounceOwnership() public {
        require(address(owner / 0x01) == (address(msg.sender)), "Ownable: caller is not the owner");
        owner = 0 | (uint96(owner));
        emit OwnershipTransferred(address(owner / 0x01), 0);
    }
    
    /// @custom:selector    0x8129fc1c
    /// @custom:signature   initialize() public
    function initialize() public {
        if (store_l / 0x0100) {
            if (address(this).code.length == 0) {
                require(bytes1(store_l / 0x0100), "ERC721A__Initializable: contract is not initializing");
                require(address(this).code.length == 0, "ERC721A__Initializable: contract is not initializing");
                require(!(!bytes1(store_l / 0x0100)), "ERC721A__Initializable: contract is not initializing");
                require(!(!bytes1(store_e / 0x0100)), "ERC721A__Initializable: contract is not initializing");
                require(!(bytes1(store_e / 0x0100)), "ERC721A__Initializable: contract is not initializing");
                store_e = 0x01 | (uint248(store_e));
                require(!(!(address(this).code.length) > 0), "ERC721A__Initializable: contract is not initializing");
                var_a = 0x40 + var_a;
                require(bytes1(store_e / 0x01) == 0x01, "ERC721A__Initializable: contract is not initializing");
                require(!(!bytes1(store_e / 0x0100)), "ERC721A__Initializable: contract is not initializing");
                require(bytes1(store_l / 0x0100), "ERC721A__Initializable: contract is not initializing");
                require(bytes1(store_l / 0x0100), "ERC721A__Initializable: contract is not initializing");
                var_f = 0x2569078dfb4b0305704d3008e7403993ae9601b85f7ae5e742de3de8f8011c42;
                require(bytes1(store_c), "ERC721A__Initializable: contract is not initializing");
                store_c = 0;
                require(!(bytes1(store_c) == ((store_c / 0x02) < 0x20)), "ERC721A__Initializable: contract is not initializing");
            }
            require(var_a.length, "ERC721A__Initializable: contract is not initializing");
            store_c = 0x01 + (var_a.length + var_a.length);
            require(0x1f < var_a.length, "ERC721A__Initializable: contract is not initializing");
            require(!var_a.length, "ERC721A__Initializable: contract is not initializing");
            storage_map_m[var_f] = var_h;
            require(!(((0x20 + var_a) + var_a.length) > (0x20 + var_a)), "ERC721A__Initializable: contract is not initializing");
        }
        require(!(bytes1(store_e / 0x0100)), "Initializable: contract is already initialized");
        require(!(bytes1(store_l / 0x01)), "ERC721A__Initializable: contract is already initialized");
    }
    
    /// @custom:selector    0xf6be6f99
    /// @custom:signature   Unresolved_f6be6f99(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, address arg4, address arg5, uint256 arg6, uint256 arg7) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg5 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_f6be6f99(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, address arg4, address arg5, uint256 arg6, uint256 arg7) public payable {
        require(!arg7 > 0xffffffffffffffff);
        require(!(arg7) > 0xffffffffffffffff);
        require(arg2 > 0);
        require(!0x20 < 0x20);
        require(arg0 == (address(arg0)));
        require(!(address(arg0) == 0), "Ether too low for minting!");
        require(!(arg2 & (arg3 > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / arg2))), "Ether too low for minting!");
        require(!(msg.value < (arg2 * arg3)), "Ether too low for minting!");
        uint256 var_e = var_e + (0x20 + (((0x1f + (arg7)) / 0x20) * 0x20));
        var_h = msg.data[36:36];
        require(!0x20 < 0x20);
        require(arg0 == (address(arg0)));
        require(!0x20 < 0x20);
        require(arg1 == (address(arg1)));
        require(!0x20 < 0x20);
        require(arg4 == (address(arg4)));
        require(!0x20 < 0x20);
        require(arg5 == (address(arg5)));
        var_e = (0x20 + var_e) + 0x0100;
        var_e = (0x20 + var_e) + 0xa0;
        var_e = (((0x20 + var_e) + 0x02) + 0x20) + 0x20;
        require(!(var_e.length == 0x41), "Invalid req");
        require(!((var_ab >> 0) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0), "Invalid req");
        require(!(0 > 0x04), "Invalid req");
        require(!(0x03 > 0x04), "Invalid req");
        require(!(0x03 == 0), "Invalid req");
        uint256 var_a = arg6;
        uint256 var_ac = 0x35;
        require(!(!bytes1(storage_map_d[var_a] / 0x01)), "Invalid req");
        require(!(bytes1(storage_map_d[var_a] / 0x01)), "Invalid req");
        require(!(0x01 > 0x04), "ECDSA: invalid signature");
        require(!(0x03 > 0x04), "ECDSA: invalid signature");
        require(!(0x03 == 0x01), "ECDSA: invalid signature");
        require(!(0x02 > 0x04), "ECDSA: invalid signature length");
        require(!(0x03 > 0x04), "ECDSA: invalid signature length");
        require(!(0x03 == 0x02), "ECDSA: invalid signature length");
        require(!(0x03 > 0x04), "ECDSA: invalid signature 'v' value");
        require(!(0x03 > 0x04), "ECDSA: invalid signature 'v' value");
        require(!(0x03 == 0x03), "ECDSA: invalid signature 'v' value");
        require(!(0x04 > 0x04), "ECDSA: invalid signature 'v' value");
        require(!(0x03 > 0x04), "ECDSA: invalid signature 'v' value");
        require(!(0x03 == 0x04), "ECDSA: invalid signature 'v' value");
        require(bytes1(var_ai) == 0x1b);
        require(bytes1(var_ai) == 0x1b);
        var_e = 0x20 + var_e;
        address var_ao = ecrecover(keccak256(var_h), bytes1(var_ai), var_am, var_ab);
        require(var_ac);
        if (!(address(var_ao)) == 0) {
        }
        if (!var_e.length == 0x40) {
            if (!((var_ab >> 0) >> 0xff) > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe4) {
                if (!(uint256(var_ab) >> 0) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                    require(!(var_e.length == 0x40), "address(0)");
                    require(!(((var_ab >> 0) >> 0xff) > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe4), "address(0)");
                }
                require(!((uint256(var_ab) >> 0) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0), "address(0)");
            }
        }
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   approve(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function approve(address arg0, uint256 arg1) public {
        require(arg0 == (address(arg0)));
        require(arg1 == arg1);
        require(0 > arg1, CustomError_df2d9b42());
        require(!(arg1 < totalSupply), CustomError_df2d9b42());
        uint256 var_b = arg1;
        require(!(bytes1(storage_map_g[var_b]) == 0), CustomError_df2d9b42());
        require(!(storage_map_g[var_b] == 0), CustomError_cfb3b942());
        require(address(msg.sender) == (address(storage_map_g[var_b])), CustomError_cfb3b942());
        var_b = address(msg.sender);
        require(bytes1(storage_map_g[var_b] / 0x01), CustomError_cfb3b942());
        var_b = arg1;
        storage_map_j[var_b] = (address(arg0) * 0x01) | (uint96(storage_map_j[var_b]));
        emit Approval(address(storage_map_g[var_b]), address(arg0), arg1);
        var_b = arg1;
        storage_map_j[var_b] = (address(arg0) * 0x01) | (uint96(storage_map_j[var_b]));
        emit Approval(address(storage_map_g[var_b]), address(arg0), arg1);
        var_b = arg1 - 0x01;
        if (!storage_map_g[var_b] == 0) {
            var_b = (arg1 - 0x01) - 0x01;
            if (!storage_map_g[var_b] == 0) {
                var_b = ((arg1 - 0x01) - 0x01) - 0x01;
                if (!storage_map_g[var_b] == 0) {
                }
            }
        }
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public {
        require(arg0 == (address(arg0)));
        require(address(owner / 0x01) == (address(msg.sender)), "Ownable: caller is not the owner");
        require(!(address(arg0) == 0), "Ownable: new owner is the zero address");
        owner = (address(arg0) * 0x01) | (uint96(owner));
        emit OwnershipTransferred(address(owner / 0x01), address(arg0));
    }
    
    /// @custom:selector    0x6352211e
    /// @custom:signature   ownerOf(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function ownerOf(uint256 arg0) public view returns (address) {
        require(arg0 == arg0);
        require(0 > arg0, CustomError_df2d9b42());
        require(!(arg0 < totalSupply), CustomError_df2d9b42());
        uint256 var_b = arg0;
        require(!(bytes1(storage_map_g[var_b]) == 0), CustomError_df2d9b42());
        require(!(storage_map_g[var_b] == 0), CustomError_df2d9b42());
        return address(storage_map_g[var_b]);
        var_b = arg0 - 0x01;
        require(!(storage_map_g[var_b] == 0), CustomError_df2d9b42());
        return address(storage_map_g[var_b]);
        var_b = (arg0 - 0x01) - 0x01;
        require(!(storage_map_g[var_b] == 0), CustomError_df2d9b42());
        return address(storage_map_g[var_b]);
        var_b = ((arg0 - 0x01) - 0x01) - 0x01;
        require(!(storage_map_g[var_b] == 0), CustomError_df2d9b42());
        return address(storage_map_g[var_b]);
    }
    
    /// @custom:selector    0x2e9ec532
    /// @custom:signature   Unresolved_2e9ec532(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, address arg4, address arg5, uint256 arg6, uint256 arg7) public returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg5 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_2e9ec532(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, address arg4, address arg5, uint256 arg6, uint256 arg7) public returns (bool) {
        require(!arg7 > 0xffffffffffffffff);
        require(!(arg7) > 0xffffffffffffffff);
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg7)) / 0x20) * 0x20));
        var_c = msg.data[36:36];
        require(!0x20 < 0x20);
        require(arg0 == (address(arg0)));
        require(!0x20 < 0x20);
        require(arg1 == (address(arg1)));
        require(!0x20 < 0x20);
        require(arg4 == (address(arg4)));
        require(!0x20 < 0x20);
        require(arg5 == (address(arg5)));
        var_a = (0x20 + var_a) + 0x0100;
        var_a = (0x20 + var_a) + 0xa0;
        var_a = (((0x20 + var_a) + 0x02) + 0x20) + 0x20;
        require(!(var_a.length == 0x41), "ECDSA: invalid signature");
        require(!((var_w >> 0) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0), "ECDSA: invalid signature");
        require(!(0 > 0x04), "ECDSA: invalid signature");
        require(!(0x03 > 0x04), "ECDSA: invalid signature");
        require(!(0x03 == 0), "ECDSA: invalid signature");
        uint256 var_x = arg6;
        var_z = 0x35;
        require(!(!bytes1(storage_map_p[var_x] / 0x01)), "ECDSA: invalid signature");
        return abi.encodePacked(!(bytes1(storage_map_p[var_x] / 0x01)), 0);
        return abi.encodePacked(!(!0 == (address(owner / 0x01))), 0);
        require(!(0x01 > 0x04), "ECDSA: invalid signature");
        require(!(0x03 > 0x04), "ECDSA: invalid signature");
        require(!(0x03 == 0x01), "ECDSA: invalid signature");
        require(!(0x02 > 0x04), "ECDSA: invalid signature length");
        require(!(0x03 > 0x04), "ECDSA: invalid signature length");
        require(!(0x03 == 0x02), "ECDSA: invalid signature length");
        require(!(0x03 > 0x04), "ECDSA: invalid signature 'v' value");
        require(!(0x03 > 0x04), "ECDSA: invalid signature 'v' value");
        require(!(0x03 == 0x03), "ECDSA: invalid signature 'v' value");
        require(!(0x04 > 0x04), "ECDSA: invalid signature 'v' value");
        require(!(0x03 > 0x04), "ECDSA: invalid signature 'v' value");
        require(!(0x03 == 0x04), "ECDSA: invalid signature 'v' value");
        require(bytes1(var_ag) == 0x1b);
        require(bytes1(var_ag) == 0x1b);
        var_a = 0x20 + var_a;
        address var_al = ecrecover(keccak256(var_c), bytes1(var_ag), var_aj, var_w);
        require(var_z);
        if (!(address(var_al)) == 0) {
        }
        require(!var_a.length == 0x40);
        require(!((var_w >> 0) >> 0xff) > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe4);
        require(!(uint256(var_w) >> 0) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0);
        require(bytes1(((var_w >> 0) >> 0xff) + 0x1b) == 0x1b);
        require(bytes1(((var_w >> 0) >> 0xff) + 0x1b) == 0x1c);
        address var_al = ecrecover(keccak256(var_c), bytes1(((var_w >> 0) >> 0xff) + 0x1b), var_aj, uint256(var_w));
        require(var_z);
        if (!(address(var_al)) == 0) {
        }
        if ((((var_w >> 0) >> 0xff) + 0x1b) == 0x1b) {
        }
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   supportsInterface(bytes4 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function supportsInterface(bytes4 arg0) public pure returns (bool) {
        require(arg0 == (uint32(arg0)));
        require(uint32(arg0) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000);
        require(uint32(arg0) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000);
        return !(!(uint32(arg0)) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000);
        return !(!(uint32(arg0)) == 0x5b5e139f00000000000000000000000000000000000000000000000000000000);
    }
}