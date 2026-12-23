// heimdall 0.9.2 (decompile), runtime code of 0xe15416aed055ed6053cf4ca122dbba4d14868603, read at block 26,660,000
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
    uint256 public constant OPERATOR_FILTER_REGISTRY = 3466662127864085180009463296544078;
    
    uint256 public totalSupply;
    mapping(bytes32 => bytes32) storage_map_f;
    uint256 public BatchQuantity;
    uint256 public Price;
    mapping(bytes32 => bytes32) storage_map_m;
    bytes32 store_a;
    bytes32 store_e;
    mapping(bytes32 => bytes32) storage_map_b;
    uint256 public Batch;
    uint256 public BatchMaxSupply;
    bool public IsPublic;
    uint256 store_l;
    bytes32 store_n;
    uint256 store_d;
    
    event Approval(address, address, uint256);
    error LimitExceeded();
    event ApprovalForAll(address, address, bool);
    event Transfer(address, address, uint256);
    
    /// @custom:selector    0x06fdde03
    /// @custom:signature   name() public view returns (string memory)
    function name() public view returns (string memory) {
        if (store_a) {
            if (store_a - ((store_a >> 0x01) < 0x20)) {
                uint256 var_c = var_c + (0x20 + (((0x1f + (store_a >> 0x01)) / 0x20) * 0x20));
                if (store_a) {
                    if (store_a - ((store_a >> 0x01) < 0x20)) {
                        if (!store_a >> 0x01) {
                            if (0x1f < (store_a >> 0x01)) {
                                var_a = 0x02;
                                if ((0x20 + var_c) + (store_a >> 0x01) > (0x20 + (0x20 + var_c))) {
                                    return abi.encodePacked(0x20, var_c.length);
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
    
    /// @custom:selector    0xc87b56dd
    /// @custom:signature   tokenURI(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function tokenURI(uint256 arg0) public view {
        require(!(arg0 < totalSupply), CustomError_a14c4b50());
        uint256 var_a = arg0;
        require(!(bytes1(storage_map_b[var_a])), CustomError_a14c4b50());
        if (store_d) {
            require(bytes1(store_d), CustomError_a14c4b50());
            uint256 var_e = var_e + (0x20 + (((0x1f + (store_d >> 0x01)) / 0x20) * 0x20));
            require(bytes1(store_d) - ((store_d >> 0x01) < 0x20), CustomError_a14c4b50());
            require(bytes1(store_d), CustomError_a14c4b50());
            require(bytes1(store_d) - ((store_d >> 0x01) < 0x20), CustomError_a14c4b50());
            require(!(store_d >> 0x01), CustomError_a14c4b50());
            var_a = 0x0e;
            require(0x1f < (store_d >> 0x01), CustomError_a14c4b50());
            require((0x20 + var_e) + (store_d >> 0x01) > (0x20 + (0x20 + var_e)), CustomError_a14c4b50());
            var_e = var_e + 0xa0;
            require(0 - var_e.length, CustomError_a14c4b50());
            require(arg0 / 0x0a, CustomError_a14c4b50());
            require(!(0 < (var_l)), CustomError_a14c4b50());
        }
        require(arg0 < totalSupply, CustomError_a14c4b50());
    }
    
    /// @custom:selector    0x3ed50bb3
    /// @custom:signature   whiteListMinted(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function whiteListMinted(address arg0) public view returns (bool) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return !(!bytes1(storage_map_f[var_b]));
    }
    
    /// @custom:selector    0x081812fc
    /// @custom:signature   getApproved(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getApproved(uint256 arg0) public view returns (address) {
        require(!(arg0 < totalSupply), CustomError_cf4700e4());
        uint256 var_a = arg0;
        require(!(bytes1(storage_map_b[var_a])), CustomError_cf4700e4());
        var_a = arg0;
        return address(storage_map_b[var_a]);
        require(arg0 < totalSupply, CustomError_cf4700e4());
        var_a = arg0;
        return address(storage_map_b[var_a]);
    }
    
    /// @custom:selector    0x51cff8d9
    /// @custom:signature   withdraw(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function withdraw(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(0x939b8bb461108bc6c6bbc5176a758d5d983b8fd8 == msg.sender);
        (bool success, bytes memory ret0) = address(arg0).transfer(address(this).balance);
    }
    
    /// @custom:selector    0x9d4b8c87
    /// @custom:signature   publicMintOffChain(address arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function publicMintOffChain(address arg0, uint256 arg1, uint256 arg2) public {
        require(arg0 == (address(arg0)));
        require(0x939b8bb461108bc6c6bbc5176a758d5d983b8fd8 == msg.sender, CustomError_a6f9ca65());
        require(bytes1(IsPublic / 0x0100), CustomError_a6f9ca65());
        require(Batch == arg1, CustomError_a6f9ca65());
        require(0x01 == (bytes1(IsPublic)), CustomError_3261c792());
        require(!((totalSupply - store_e) > (arg2 + (totalSupply - store_e))), CustomError_3261c792());
        require(!((arg2 + (totalSupply - store_e)) > 0x1a0a), CustomError_3261c792());
        require(!BatchMaxSupply, CustomError_3261c792());
        require(!BatchMaxSupply, CustomError_3261c792());
        uint256 var_d = 0x20 + var_d;
        uint256 var_a = 0;
        require(0 - arg2);
        address var_b = address(arg0);
        storage_map_f[var_b] = (arg2 * 0x010000000000000001) + storage_map_f[var_b];
        var_b = totalSupply;
        storage_map_f[var_b] = (address(arg0)) | ((block.timestamp << 0xa0) | ((arg2 == 0x01) << 0xe1));
        emit Transfer(0, address(arg0), totalSupply);
        require((totalSupply + 0x01) == (arg2 + totalSupply));
        require(0 - (address(arg0)));
        totalSupply = arg2 + totalSupply;
        require(!address(arg0).code.length);
        BatchQuantity = arg2 + BatchQuantity;
        address var_g = address(msg.sender);
        (bool success, bytes memory ret0) = address(arg0).{ value: var_a ether }Unresolved_150b7a02(var_g); // call
        require(!ret0.length);
        require(0 - var_m);
        var_d = var_d + (uint248(ret0.length + 0x3f));
        require(0 - var_d.length, CustomError_d1a57ed6());
        var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!((var_d + ret0.length) - var_d) < 0x20);
        require(var_d.length == (uint32(var_d.length)));
        require(0x01);
        require(!ret0.length);
        require(0 - var_m);
        var_d = var_d + (uint248(ret0.length + 0x3f));
        require(0 - var_d.length, CustomError_d1a57ed6());
        require(0x150b7a0200000000000000000000000000000000000000000000000000000000 == (uint32(var_d.length)), CustomError_d1a57ed6());
        require((0x01 + (totalSupply - arg2)) < totalSupply);
        require(totalSupply == totalSupply);
        BatchQuantity = arg2 + BatchQuantity;
    }
    
    /// @custom:selector    0x039b2ed7
    /// @custom:signature   Unresolved_039b2ed7(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_039b2ed7(uint256 arg0) public {
        require(arg0 == arg0);
        require(0x939b8bb461108bc6c6bbc5176a758d5d983b8fd8 == msg.sender, CustomError_82b42900());
        IsPublic = (uint248(IsPublic)) | (0x0100 * arg0);
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   approve(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function approve(address arg0, uint256 arg1) public payable {
        require(arg0 == (address(arg0)));
        require(!address(0xaaeb6d7670e522a718067333cd4e).code.length, CustomError_df2d9b42());
        require(!(arg1 < totalSupply), CustomError_df2d9b42());
        uint256 var_a = arg1;
        require(0 - (bytes1(storage_map_b[var_a])), CustomError_df2d9b42());
        require(0 - storage_map_b[var_a], CustomError_cfb3b942());
        require(address(storage_map_b[var_a]) == msg.sender, CustomError_cfb3b942());
        var_a = address(msg.sender);
        require(bytes1(storage_map_b[var_a]), CustomError_cfb3b942());
        var_a = arg1;
        storage_map_b[var_a] = (address(arg0)) | (uint96(storage_map_b[var_a]));
        emit Approval(address(storage_map_b[var_a]), address(arg0), arg1);
        var_a = arg1;
        storage_map_b[var_a] = (address(arg0)) | (uint96(storage_map_b[var_a]));
        emit Approval(address(storage_map_b[var_a]), address(arg0), arg1);
        var_a = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + arg1;
        if (0 - storage_map_b[var_a]) {
            var_a = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + arg1);
            if (0 - storage_map_b[var_a]) {
                var_a = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + arg1));
                if (0 - storage_map_b[var_a]) {
                }
            }
        }
        address var_d = address(this);
        (bool success, bytes memory ret0) = address(0xaaeb6d7670e522a718067333cd4e).Unresolved_c6171134(var_d); // staticcall
        uint256 var_f = var_f + (uint248(ret0.length + 0x1f));
        require(!(((var_f + ret0.length) - var_f) < 0x20), CustomError_ede71dcc());
        require(var_f.length == var_f.length, CustomError_ede71dcc());
        require(var_f.length, CustomError_ede71dcc());
    }
    
    /// @custom:selector    0xca6b5076
    /// @custom:signature   Unresolved_ca6b5076(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ca6b5076(uint256 arg0, uint256 arg1) public payable {
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1 > 0xffffffffffffffff), CustomError_a6f9ca65());
        require(!(((var_c + (uint248(0x3f + (arg1 + 0x1f)))) < var_c) | ((var_c + (uint248(0x3f + (arg1 + 0x1f)))) > 0xffffffffffffffff)), CustomError_a6f9ca65());
        uint256 var_c = var_c + (uint248(0x3f + (arg1 + 0x1f)));
        var_e = msg.data[36:36];
        require(bytes1(IsPublic / 0x0100), CustomError_a6f9ca65());
        require(Batch == arg0, CustomError_a6f9ca65());
        require(0 == (bytes1(IsPublic)), CustomError_1bc7ff79());
        require(!((totalSupply - store_e) > (0x01 + (totalSupply - store_e))), CustomError_3261c792());
        require(!((0x01 + (totalSupply - store_e)) > 0x1a0a), CustomError_3261c792());
        require(!BatchMaxSupply, CustomError_3261c792());
        require(!BatchMaxSupply, CustomError_3261c792());
        address var_a = address(msg.sender);
        require(!(bytes1(storage_map_b[var_a])), CustomError_ddefae28());
        var_c = 0x34 + (0x20 + var_c);
        var_c = (0x34 + (0x20 + var_c)) + 0x5c;
        require(0x41 - var_c.length, CustomError_d0b32bf4());
        require(!(var_n > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0), CustomError_d0b32bf4());
        require(!(0x03 > 0x04), CustomError_d0b32bf4());
        require(0x03, CustomError_d0b32bf4());
        require(0 == 0x939b8bb461108bc6c6bbc5176a758d5d983b8fd8, CustomError_d0b32bf4());
        require(!(msg.value < Price), CustomError_d0b32bf4());
        var_c = 0x20 + var_c;
        uint256 var_o = 0;
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_b562e8dd());
        var_a = address(msg.sender);
        storage_map_b[var_a] = 0x010000000000000001 + storage_map_b[var_a];
        var_a = totalSupply;
        storage_map_b[var_a] = (address(msg.sender)) | ((block.timestamp << 0xa0) | ((0x01 == 0x01) << 0xe1));
        emit Transfer(0, address(msg.sender), totalSupply);
        require((totalSupply + 0x01) == (0x01 + totalSupply));
        emit Transfer(0, address(msg.sender), totalSupply + 0x01);
        require((0x01 + (totalSupply + 0x01)) == (0x01 + totalSupply));
        require(0 - (address(msg.sender)));
        totalSupply = 0x01 + totalSupply;
        require(!address(msg.sender).code.length);
        var_a = msg.sender;
        storage_map_b[var_a] = 0x01 | (uint248(storage_map_b[var_a]));
        BatchQuantity = 0x01 + BatchQuantity;
        address var_q = address(msg.sender);
        (bool success, bytes memory ret0) = address(msg.sender).{ value: var_o ether }Unresolved_150b7a02(var_q); // call
        require(!ret0.length);
        require(0 - var_w);
        var_c = var_c + (uint248(ret0.length + 0x3f));
        require(0 - var_c.length, CustomError_d1a57ed6());
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(var_c.length == (uint32(var_c.length)));
        require(0x01);
        require(!ret0.length);
        require(0 - var_w);
        var_c = var_c + (uint248(ret0.length + 0x3f));
        require(0 - var_c.length, CustomError_d1a57ed6());
        require(0x150b7a0200000000000000000000000000000000000000000000000000000000 == (uint32(var_c.length)), CustomError_d1a57ed6());
        require((0x01 + (totalSupply - 0x01)) < totalSupply);
        require(totalSupply == totalSupply);
        var_a = msg.sender;
        var_g = 0x0f;
        storage_map_b[var_a] = 0x01 | (uint248(storage_map_b[var_a]));
        BatchQuantity = 0x01 + BatchQuantity;
        require(!(0x03 > 0x04), "ECDSA: invalid signature");
        require(0x02, "ECDSA: invalid signature");
        require(!(0x03 > 0x04), "ECDSA: invalid signature length");
        require(0x01, "ECDSA: invalid signature length");
        require(!(0x03 > 0x04), "ECDSA: invalid signature 'v' value");
        require(0, "ECDSA: invalid signature 'v' value");
        require(!(0x03 > 0x04), "ECDSA: invalid signature 'v' value");
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, "ECDSA: invalid signature 'v' value");
        require(0x1b == (bytes1(var_ab)));
        require(0x1b == (bytes1(var_ab)));
        require(var_g);
        if (address(var_ad)) {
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
    
    /// @custom:selector    0x42842e0e
    /// @custom:signature   Unresolved_42842e0e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_42842e0e(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xa22cb465
    /// @custom:signature   Unresolved_a22cb465(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a22cb465(address arg0, uint256 arg1) public {
        require(arg0 == (address(arg0)));
        require(arg1 == arg1);
        require(!address(0xaaeb6d7670e522a718067333cd4e).code.length);
        var_a = address(arg0);
        storage_map_b[var_a] = arg1 | (uint248(storage_map_b[var_a]));
        emit ApprovalForAll(msg.sender, address(arg0), arg1);
        address var_d = address(this);
        (bool success, bytes memory ret0) = address(0xaaeb6d7670e522a718067333cd4e).Unresolved_c6171134(var_d); // staticcall
        uint256 var_f = var_f + (uint248(ret0.length + 0x1f));
        require(!(((var_f + ret0.length) - var_f) < 0x20), CustomError_ede71dcc());
        require(var_f.length == var_f.length, CustomError_ede71dcc());
        require(var_f.length, CustomError_ede71dcc());
        var_a = address(arg0);
        storage_map_b[var_a] = arg1 | (uint248(storage_map_b[var_a]));
        emit ApprovalForAll(msg.sender, address(arg0), arg1);
    }
    
    /// @custom:selector    0xb88d4fde
    /// @custom:signature   Unresolved_b88d4fde(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b88d4fde(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x375a069a
    /// @custom:signature   devMint(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function devMint(uint256 arg0) public {
        require(0x939b8bb461108bc6c6bbc5176a758d5d983b8fd8 == msg.sender, CustomError_3261c792());
        require(!(store_l < arg0), CustomError_3261c792());
        uint256 var_b = 0x20 + var_b;
        require(0 - arg0);
        address var_c = address(msg.sender);
        storage_map_m[var_c] = (arg0 * 0x010000000000000001) + storage_map_m[var_c];
        var_c = totalSupply;
        storage_map_m[var_c] = (address(msg.sender)) | ((block.timestamp << 0xa0) | ((arg0 == 0x01) << 0xe1));
        emit Transfer(0, address(msg.sender), totalSupply);
        require((totalSupply + 0x01) == (arg0 + totalSupply));
        require(0 - (address(msg.sender)));
        totalSupply = arg0 + totalSupply;
        require(!address(msg.sender).code.length);
        store_l = store_l - arg0;
        address var_f = address(msg.sender);
        uint256 var_k = 0;
        (bool success, bytes memory ret0) = address(msg.sender).{ value: var_k ether }Unresolved_150b7a02(var_f); // call
        require(!ret0.length);
        require(0 - var_l);
        var_b = var_b + (uint248(ret0.length + 0x3f));
        require(0 - var_b.length, CustomError_d1a57ed6());
        var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!((var_b + ret0.length) - var_b) < 0x20);
        require(var_b.length == (uint32(var_b.length)));
        require(0x01);
        require(!ret0.length);
        require(0 - var_l);
        var_b = var_b + (uint248(ret0.length + 0x3f));
        require(0 - var_b.length, CustomError_d1a57ed6());
        require(0x150b7a0200000000000000000000000000000000000000000000000000000000 == (uint32(var_b.length)), CustomError_d1a57ed6());
        require((0x01 + (totalSupply - arg0)) < totalSupply);
        require(totalSupply == totalSupply);
        store_l = store_l - arg0;
    }
    
    /// @custom:selector    0xe9daf565
    /// @custom:signature   Unresolved_e9daf565(address arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_e9daf565(address arg0, uint256 arg1, uint256 arg2) public {
        require(arg0 == (address(arg0)));
        require(!arg2 > 0xffffffffffffffff);
        require(!(arg2 > 0xffffffffffffffff), CustomError_a6f9ca65());
        require(!(((var_c + (uint248(0x3f + (arg2 + 0x1f)))) < var_c) | ((var_c + (uint248(0x3f + (arg2 + 0x1f)))) > 0xffffffffffffffff)), CustomError_a6f9ca65());
        uint256 var_c = var_c + (uint248(0x3f + (arg2 + 0x1f)));
        var_e = msg.data[36:36];
        require(0x939b8bb461108bc6c6bbc5176a758d5d983b8fd8 == msg.sender, CustomError_a6f9ca65());
        require(bytes1(IsPublic / 0x0100), CustomError_a6f9ca65());
        require(Batch == arg1, CustomError_a6f9ca65());
        require(0 == (bytes1(IsPublic)), CustomError_1bc7ff79());
        require(!((totalSupply - store_e) > (0x01 + (totalSupply - store_e))), CustomError_3261c792());
        require(!((0x01 + (totalSupply - store_e)) > 0x1a0a), CustomError_3261c792());
        require(!BatchMaxSupply, CustomError_3261c792());
        require(!BatchMaxSupply, CustomError_3261c792());
        address var_a = address(arg0);
        require(!(bytes1(storage_map_b[var_a])), CustomError_ddefae28());
        var_c = 0x34 + (0x20 + var_c);
        var_c = (0x34 + (0x20 + var_c)) + 0x5c;
        require(0x41 - var_c.length, CustomError_b562e8dd());
        require(!(var_n > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0), CustomError_b562e8dd());
        require(!(0x03 > 0x04), CustomError_b562e8dd());
        require(0x03, CustomError_b562e8dd());
        require(0 == 0x939b8bb461108bc6c6bbc5176a758d5d983b8fd8, CustomError_b562e8dd());
        var_c = 0x20 + var_c;
        uint256 var_o = 0;
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_b562e8dd());
        var_a = address(arg0);
        storage_map_b[var_a] = 0x010000000000000001 + storage_map_b[var_a];
        var_a = totalSupply;
        storage_map_b[var_a] = (address(arg0)) | ((block.timestamp << 0xa0) | ((0x01 == 0x01) << 0xe1));
        emit Transfer(0, address(arg0), totalSupply);
        require((totalSupply + 0x01) == (0x01 + totalSupply));
        emit Transfer(0, address(arg0), totalSupply + 0x01);
        require((0x01 + (totalSupply + 0x01)) == (0x01 + totalSupply));
        require(0 - (address(arg0)));
        totalSupply = 0x01 + totalSupply;
        require(!address(arg0).code.length);
        var_a = address(arg0);
        storage_map_b[var_a] = 0x01 | (uint248(storage_map_b[var_a]));
        BatchQuantity = 0x01 + BatchQuantity;
        address var_q = address(msg.sender);
        (bool success, bytes memory ret0) = address(arg0).{ value: var_o ether }Unresolved_150b7a02(var_q); // call
        require(!ret0.length);
        require(0 - var_w);
        var_c = var_c + (uint248(ret0.length + 0x3f));
        require(0 - var_c.length, CustomError_d1a57ed6());
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(var_c.length == (uint32(var_c.length)));
        require(0x01);
        require(!ret0.length);
        require(0 - var_w);
        var_c = var_c + (uint248(ret0.length + 0x3f));
        require(0 - var_c.length, CustomError_d1a57ed6());
        require(0x150b7a0200000000000000000000000000000000000000000000000000000000 == (uint32(var_c.length)), CustomError_d1a57ed6());
        require((0x01 + (totalSupply - 0x01)) < totalSupply);
        require(totalSupply == totalSupply);
        var_a = address(arg0);
        var_g = 0x0f;
        storage_map_b[var_a] = 0x01 | (uint248(storage_map_b[var_a]));
        BatchQuantity = 0x01 + BatchQuantity;
        require(!(0x03 > 0x04), "ECDSA: invalid signature");
        require(0x02, "ECDSA: invalid signature");
        require(!(0x03 > 0x04), "ECDSA: invalid signature length");
        require(0x01, "ECDSA: invalid signature length");
        require(!(0x03 > 0x04), "ECDSA: invalid signature 'v' value");
        require(0, "ECDSA: invalid signature 'v' value");
        require(!(0x03 > 0x04), "ECDSA: invalid signature 'v' value");
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, "ECDSA: invalid signature 'v' value");
        require(0x1b == (bytes1(var_ab)));
        require(0x1b == (bytes1(var_ab)));
        require(var_g);
        if (address(var_ad)) {
        }
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   balanceOf(address arg0) public view returns (uint64)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function balanceOf(address arg0) public view returns (uint64) {
        require(arg0 == (address(arg0)));
        require(address(arg0), CustomError_8f4eb604());
        address var_a = address(arg0);
        return uint64(storage_map_b[var_a]);
    }
    
    /// @custom:selector    0x55f804b3
    /// @custom:signature   Unresolved_55f804b3(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_55f804b3(uint256 arg0) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0 > 0xffffffffffffffff), CustomError_82b42900());
        require(!(((var_c + (uint248(0x3f + (arg0 + 0x1f)))) < var_c) | ((var_c + (uint248(0x3f + (arg0 + 0x1f)))) > 0xffffffffffffffff)), CustomError_82b42900());
        uint256 var_c = var_c + (uint248(0x3f + (arg0 + 0x1f)));
        require(0x939b8bb461108bc6c6bbc5176a758d5d983b8fd8 == msg.sender, CustomError_82b42900());
        require(!(var_c.length > 0xffffffffffffffff), CustomError_82b42900());
        require(bytes1(store_d), CustomError_82b42900());
        require(bytes1(store_d) - ((store_d >> 0x01) < 0x20), CustomError_82b42900());
        require(!((store_d >> 0x01) > 0x1f), CustomError_82b42900());
        var_a = 0x0e;
        require(!(var_c.length < 0x20), CustomError_82b42900());
        require(!(keccak256(var_a) + ((var_c.length + 0x1f) >> 0x05) < (keccak256(var_a) + (((store_d >> 0x01) + 0x1f) >> 0x05))), CustomError_82b42900());
        require((var_c.length > 0x1f) == 0x01, CustomError_82b42900());
        var_a = 0x0e;
        require(!(0 < (uint248(var_c.length))), CustomError_82b42900());
        require(!(uint248(var_c.length) < var_c.length), CustomError_82b42900());
        storage_map_b[var_a] = (~(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff >> (bytes1(var_c.length << 0x03)))) & (var_g);
        store_d = (var_c.length << 0x01) + 0x01;
        store_d = (var_c.length << 0x01) + 0x01;
        require(!var_c.length, CustomError_82b42900());
        store_d = (var_c.length << 0x01) | (~(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff >> (var_c.length << 0x03)) & (var_g));
        store_d = (var_c.length << 0x01) | (~(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff >> (var_c.length << 0x03)) & (0));
    }
    
    /// @custom:selector    0x98ae99a8
    /// @custom:signature   publicMint(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function publicMint(uint256 arg0, uint256 arg1) public payable {
        require(bytes1(IsPublic / 0x0100), CustomError_a6f9ca65());
        require(Batch == arg0, CustomError_a6f9ca65());
        require(0x01 == (bytes1(IsPublic)), CustomError_3261c792());
        require(!((totalSupply - store_e) > (arg1 + (totalSupply - store_e))), CustomError_3261c792());
        require(!((arg1 + (totalSupply - store_e)) > 0x1a0a), CustomError_3261c792());
        require(!BatchMaxSupply, CustomError_3261c792());
        require(!BatchMaxSupply, CustomError_3261c792());
        require((arg1 == ((arg1 * Price) / Price)) | !Price, CustomError_d0b32bf4());
        require(!(msg.value < (arg1 * Price)), CustomError_d0b32bf4());
        uint256 var_d = 0x20 + var_d;
        uint256 var_a = 0;
        require(0 - arg1);
        address var_b = address(msg.sender);
        storage_map_f[var_b] = (arg1 * 0x010000000000000001) + storage_map_f[var_b];
        var_b = totalSupply;
        storage_map_f[var_b] = (address(msg.sender)) | ((block.timestamp << 0xa0) | ((arg1 == 0x01) << 0xe1));
        emit Transfer(0, address(msg.sender), totalSupply);
        require((totalSupply + 0x01) == (arg1 + totalSupply));
        require(0 - (address(msg.sender)));
        totalSupply = arg1 + totalSupply;
        require(!address(msg.sender).code.length);
        BatchQuantity = arg1 + BatchQuantity;
        address var_g = address(msg.sender);
        (bool success, bytes memory ret0) = address(msg.sender).{ value: var_a ether }Unresolved_150b7a02(var_g); // call
        require(!ret0.length);
        require(0 - var_m);
        var_d = var_d + (uint248(ret0.length + 0x3f));
        require(0 - var_d.length, CustomError_d1a57ed6());
        var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!((var_d + ret0.length) - var_d) < 0x20);
        require(var_d.length == (uint32(var_d.length)));
        require(0x01);
        require(!ret0.length);
        require(0 - var_m);
        var_d = var_d + (uint248(ret0.length + 0x3f));
        require(0 - var_d.length, CustomError_d1a57ed6());
        require(0x150b7a0200000000000000000000000000000000000000000000000000000000 == (uint32(var_d.length)), CustomError_d1a57ed6());
        require((0x01 + (totalSupply - arg1)) < totalSupply);
        require(totalSupply == totalSupply);
        BatchQuantity = arg1 + BatchQuantity;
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
        if (store_n) {
            if (store_n - ((store_n >> 0x01) < 0x20)) {
                uint256 var_c = var_c + (0x20 + (((0x1f + (store_n >> 0x01)) / 0x20) * 0x20));
                if (store_n) {
                    if (store_n - ((store_n >> 0x01) < 0x20)) {
                        if (!store_n >> 0x01) {
                            if (0x1f < (store_n >> 0x01)) {
                                var_a = 0x03;
                                if ((0x20 + var_c) + (store_n >> 0x01) > (0x20 + (0x20 + var_c))) {
                                    return abi.encodePacked(0x20, var_c.length);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x75243186
    /// @custom:signature   Unresolved_75243186(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_75243186(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public {
        require(arg3 == arg3);
        require(0x939b8bb461108bc6c6bbc5176a758d5d983b8fd8 == msg.sender, CustomError_82b42900());
        Batch = arg0;
        Price = arg1;
        BatchMaxSupply = arg2;
        IsPublic = arg3 | (uint248(IsPublic));
        BatchQuantity = 0;
    }
    
    /// @custom:selector    0x6352211e
    /// @custom:signature   ownerOf(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function ownerOf(uint256 arg0) public view returns (address) {
        require(!(arg0 < totalSupply), CustomError_df2d9b42());
        uint256 var_a = arg0;
        require(0 - (bytes1(storage_map_b[var_a])), CustomError_df2d9b42());
        require(0 - storage_map_b[var_a], CustomError_df2d9b42());
        return address(storage_map_b[var_a]);
        var_a = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + arg0;
        require(0 - storage_map_b[var_a], CustomError_df2d9b42());
        return address(storage_map_b[var_a]);
        var_a = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + arg0);
        require(0 - storage_map_b[var_a], CustomError_df2d9b42());
        return address(storage_map_b[var_a]);
        var_a = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + arg0));
        require(0 - storage_map_b[var_a], CustomError_df2d9b42());
        return address(storage_map_b[var_a]);
    }
}