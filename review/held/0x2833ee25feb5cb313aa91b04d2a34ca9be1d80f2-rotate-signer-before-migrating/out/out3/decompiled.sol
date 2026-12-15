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
    uint256 public constant unresolved_f93360c0 = 1000000000;
    
    address public unresolved_8da5cb5b;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    bytes32 store_o;
    mapping(bytes32 => bytes32) storage_map_m;
    uint256 store_k;
    bytes32 store_a;
    address public unresolved_0d0285ef;
    mapping(bytes32 => bytes32) storage_map_b;
    address public unresolved_f2c4da93;
    uint256 public unresolved_18160ddd;
    address public unresolved_5b7633d0;
    address public unresolved_884311ca;
    address public unresolved_a5e741e5;
    bool public unresolved_5c975abb;
    
    event Event_99148b8f();
    event Event_40eb385d();
    event Event_ddf252ad();
    event Event_7a75a2ba();
    event Event_4f7429c4();
    event Event_8c5be1e5();
    event Event_8836504d();
    event Event_17307eab();
    event Event_8be0079c();
    
    /// @custom:selector    0x06fdde03
    /// @custom:signature   Unresolved_06fdde03() public view returns (string memory)
    function Unresolved_06fdde03() public view returns (string memory) {
        if (store_a) {
            if (store_a - ((store_a >> 0x01) < 0x20)) {
                uint256 var_c = var_c + (0x20 + (((0x1f + (store_a >> 0x01)) / 0x20) * 0x20));
                if (store_a) {
                    if (store_a - ((store_a >> 0x01) < 0x20)) {
                        if (!store_a >> 0x01) {
                            if (0x1f < (store_a >> 0x01)) {
                                var_a = 0x97;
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
    
    /// @custom:selector    0x16c38b3c
    /// @custom:signature   Unresolved_16c38b3c(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_16c38b3c(uint256 arg0) public payable {
        require(arg0 == arg0);
        require(msg.sender == (address(unresolved_8da5cb5b)), "Ownable: caller is not the owner");
        unresolved_5c975abb = arg0 | (uint248(unresolved_5c975abb));
    }
    
    /// @custom:selector    0xd90563d5
    /// @custom:signature   Unresolved_d90563d5(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d90563d5(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), "Ownable: caller is not the owner");
        require(address(arg0), "Invalid zero address");
        unresolved_0d0285ef = (address(arg0)) | (uint96(unresolved_0d0285ef));
        emit Event_4f7429c4(msg.sender, address(arg0));
    }
    
    /// @custom:selector    0x9d36788e
    /// @custom:signature   Unresolved_9d36788e(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_9d36788e(uint256 arg0) public view returns (bool) {
        uint256 var_a = arg0;
        return !(!address(storage_map_b[var_a]));
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x672f4f81
    /// @custom:signature   Unresolved_672f4f81(uint256 arg0) public view returns (uint32)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_672f4f81(uint256 arg0) public view returns (uint32) {
        uint256 var_b = arg0;
        return uint32(storage_map_f[var_b]);
    }
    
    /// @custom:selector    0x8928cb85
    /// @custom:signature   Unresolved_8928cb85(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8928cb85(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), "Ownable: caller is not the owner");
        require(address(arg0), "Invalid zero address");
        unresolved_f2c4da93 = (address(arg0)) | (uint96(unresolved_f2c4da93));
        emit Event_40eb385d(msg.sender, address(arg0));
    }
    
    /// @custom:selector    0x8fa2a9f0
    /// @custom:signature   Unresolved_8fa2a9f0(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8fa2a9f0(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), "Ownable: caller is not the owner");
        require(address(arg0), "Invalid zero address");
        unresolved_5b7633d0 = (address(arg0)) | (uint96(unresolved_5b7633d0));
        emit Event_7a75a2ba(msg.sender, address(arg0));
    }
    
    /// @custom:selector    0xbece46c3
    /// @custom:signature   Unresolved_bece46c3(address arg0, uint256 arg1, uint32 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint32", "bytes4", "int32"]
    function Unresolved_bece46c3(address arg0, uint256 arg1, uint32 arg2) public payable {
        require(arg0 == (address(arg0)));
        require(arg2 == (uint32(arg2)));
        require(msg.sender == (address(unresolved_f2c4da93)), "Store only");
        var_b = 0x20;
        require(address(arg0), "ERC721: token already minted");
        uint256 var_e = var_b + var_e;
        require(address(arg0), "ERC721: token already minted");
        uint256 var_f = arg1;
        require(!(address(storage_map_j[var_f])), "ERC721: token already minted");
        var_f = arg1;
        require(!(address(storage_map_j[var_f])), "ERC721: token already minted");
        var_f = address(arg0);
        storage_map_j[var_f] = 0x01 + storage_map_j[var_f];
        var_f = arg1;
        storage_map_j[var_f] = (address(arg0)) | (uint96(storage_map_j[var_f]));
        emit Event_ddf252ad(0, address(arg0), arg1);
        require(!(address(arg0).code.length), "ERC721: transfer to non ERC721Receiver implementer");
        require(0x01, "ERC721: transfer to non ERC721Receiver implementer");
        require(!uint32(arg2));
        var_f = arg1;
        storage_map_j[var_f] = (uint32(arg2)) | (uint224(storage_map_j[var_f]));
        require(0x3b9aca00);
        var_f = arg1 / 0x3b9aca00;
        require(!storage_map_j[var_f] > (0x01 + storage_map_j[var_f]));
        address var_c = address(msg.sender);
        uint256 var_m = 0;
        (bool success, bytes memory ret0) = address(arg0).{ value: var_m ether }Unresolved_150b7a02(var_c); // call
        require(!ret0.length);
        require(0 - var_n);
        var_e = var_e + (uint248(ret0.length + 0x3f));
        require(0 - var_e.length, "ERC721: transfer to non ERC721Receiver implementer");
        var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!((var_e + ret0.length) - var_e) < 0x20);
        require(var_e.length == (uint32(var_e.length)));
        require(0x01);
        require(!ret0.length);
        require(0 - var_n);
        var_e = var_e + (uint248(ret0.length + 0x3f));
        require(0 - var_e.length, "ERC721: transfer to non ERC721Receiver implementer");
    }
    
    /// @custom:selector    0xc87b56dd
    /// @custom:signature   Unresolved_c87b56dd(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c87b56dd(uint256 arg0) public view {
        uint256 var_a = arg0;
        require(address(storage_map_b[var_a]), "ERC721: invalid token ID");
        require(bytes1(store_k), "ERC721: invalid token ID");
        require(bytes1(store_k) - ((store_k >> 0x01) < 0x20), "ERC721: invalid token ID");
        uint256 var_d = var_d + (0x20 + (((0x1f + (store_k >> 0x01)) / 0x20) * 0x20));
        require(bytes1(store_k), "ERC721: invalid token ID");
        require(bytes1(store_k) - ((store_k >> 0x01) < 0x20), "ERC721: invalid token ID");
        require(!(store_k >> 0x01), "ERC721: invalid token ID");
        require(0x1f < (store_k >> 0x01), "ERC721: invalid token ID");
        var_a = 0xcd;
        require((0x20 + var_d) + (store_k >> 0x01) > (0x20 + (0x20 + var_d)), "ERC721: invalid token ID");
        require(var_d.length > 0, "ERC721: invalid token ID");
        require(arg0 < 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000, "ERC721: invalid token ID");
        require((arg0 / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) < 0x04ee2d6d415b85acef8100000000, "ERC721: invalid token ID");
        require(((arg0 / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) / 0x04ee2d6d415b85acef8100000000) < 0x2386f26fc10000, "ERC721: invalid token ID");
        require((((arg0 / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) / 0x04ee2d6d415b85acef8100000000) / 0x2386f26fc10000) < 0x05f5e100, "ERC721: invalid token ID");
        require(((((arg0 / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) / 0x04ee2d6d415b85acef8100000000) / 0x2386f26fc10000) / 0x05f5e100) < 0x2710, "ERC721: invalid token ID");
        require((((((arg0 / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) / 0x04ee2d6d415b85acef8100000000) / 0x2386f26fc10000) / 0x05f5e100) / 0x2710) < 0x64, "ERC721: invalid token ID");
        require(((((((arg0 / 0x184f03e93ff9f4daa797ed6e38ed64bf6a1f010000000000000000) / 0x04ee2d6d415b85acef8100000000) / 0x2386f26fc10000) / 0x05f5e100) / 0x2710) / 0x64) < 0x0a, "ERC721: invalid token ID");
        require(!(0x80 > 0xffffffffffffffff), "ERC721: invalid token ID");
        require(!0x80, "ERC721: invalid token ID");
        require(arg0 / 0x0a, "ERC721: invalid token ID");
    }
    
    /// @custom:selector    0xf4f0270b
    /// @custom:signature   Unresolved_f4f0270b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f4f0270b(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), "Ownable: caller is not the owner");
        require(address(arg0), "Invalid zero address");
        unresolved_884311ca = (address(arg0)) | (uint96(unresolved_884311ca));
        emit Event_8836504d(msg.sender, address(arg0));
    }
    
    /// @custom:selector    0x081812fc
    /// @custom:signature   Unresolved_081812fc(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_081812fc(uint256 arg0) public view returns (address) {
        uint256 var_a = arg0;
        require(address(storage_map_b[var_a]), "ERC721: invalid token ID");
        var_a = arg0;
        return address(storage_map_b[var_a]);
    }
    
    /// @custom:selector    0x9511324d
    /// @custom:signature   Unresolved_9511324d(uint256 arg0, uint32 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    function Unresolved_9511324d(uint256 arg0, uint32 arg1) public payable {
        require(arg1 == (uint32(arg1)));
        require(msg.sender == (address(unresolved_8da5cb5b)), "Ownable: caller is not the owner");
        uint256 var_e = arg0;
        storage_map_m[var_e] = (uint32(arg1)) | (uint224(storage_map_m[var_e]));
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public payable {
        require(arg0 == (address(arg0)));
        uint256 var_a = arg1;
        require(address(storage_map_b[var_a]), "ERC721: invalid token ID");
        require(address(arg0) - (address(storage_map_b[var_a])), "ERC721: invalid token ID");
        require(address(storage_map_b[var_a]) == msg.sender, "ERC721: invalid token ID");
        var_a = address(msg.sender);
        require(bytes1(storage_map_b[var_a]), "ERC721: invalid token ID");
        var_a = arg1;
        storage_map_b[var_a] = (address(arg0)) | (uint96(storage_map_b[var_a]));
        var_a = arg1;
        require(address(storage_map_b[var_a]), "ERC721: invalid token ID");
        emit Event_8c5be1e5(address(storage_map_b[var_a]), address(arg0), arg1);
        require(address(storage_map_b[var_a]) == msg.sender, "ERC721: approve caller is not token owner or approved for all");
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), "Ownable: caller is not the owner");
        require(address(arg0), "Ownable: new owner is the zero address");
        unresolved_8da5cb5b = (address(arg0)) | (uint96(unresolved_8da5cb5b));
        emit Event_8be0079c(address(unresolved_8da5cb5b), address(arg0));
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(arg0 == (uint32(arg0)));
        require(0x80ac58cd00000000000000000000000000000000000000000000000000000000 == (uint32(arg0)));
        require(0x80ac58cd00000000000000000000000000000000000000000000000000000000 == (uint32(arg0)));
        return !(!0x80ac58cd00000000000000000000000000000000000000000000000000000000 == (uint32(arg0)));
        return !(!(uint32(arg0)) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x42842e0e
    /// @custom:signature   Unresolved_42842e0e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_42842e0e(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xa22cb465
    /// @custom:signature   Unresolved_a22cb465(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a22cb465(address arg0, uint256 arg1) public payable {
        require(arg0 == (address(arg0)));
        require(arg1 == arg1);
        require(address(msg.sender) - (address(arg0)), "ERC721: approve to caller");
        var_a = address(arg0);
        storage_map_b[var_a] = arg1 | (uint248(storage_map_b[var_a]));
        emit Event_17307eab(address(msg.sender), address(arg0), arg1);
    }
    
    /// @custom:selector    0xb88d4fde
    /// @custom:signature   Unresolved_b88d4fde(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b88d4fde(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x6c0360eb
    /// @custom:signature   Unresolved_6c0360eb() public view returns (bytes memory)
    function Unresolved_6c0360eb() public view returns (bytes memory) {
        if (store_k) {
            if (store_k - ((store_k >> 0x01) < 0x20)) {
                uint256 var_c = var_c + (0x20 + (((0x1f + (store_k >> 0x01)) / 0x20) * 0x20));
                if (store_k) {
                    if (store_k - ((store_k >> 0x01) < 0x20)) {
                        if (!store_k >> 0x01) {
                            if (0x1f < (store_k >> 0x01)) {
                                var_a = 0xcd;
                                if ((0x20 + var_c) + (store_k >> 0x01) > (0x20 + (0x20 + var_c))) {
                                    return abi.encodePacked(0x20, var_c.length);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   Unresolved_70a08231(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_70a08231(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        require(address(arg0), "ERC721: address zero is not a valid owner");
        address var_a = address(arg0);
        return storage_map_b[var_a];
    }
    
    /// @custom:selector    0x01f7af14
    /// @custom:signature   Unresolved_01f7af14(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_01f7af14(uint256 arg0, uint256 arg1) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!arg1 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x55f804b3
    /// @custom:signature   Unresolved_55f804b3(uint256 arg0, uint0 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint0", "bytes0", "int0"]
    function Unresolved_55f804b3(uint256 arg0, uint0 arg1) public payable {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(msg.sender == (address(unresolved_8da5cb5b)), "Ownable: caller is not the owner");
        require(!(arg0) > 0xffffffffffffffff);
        require(bytes1(store_k));
        require(bytes1(store_k) - ((store_k >> 0x01) < 0x20));
        require(!(store_k >> 0x01) > 0x1f);
        var_e = 0xcd;
        require(!(arg0) < 0x20);
        require(!(keccak256(var_e) + ((arg0 + 0x1f) >> 0x05)) < (keccak256(var_e) + (((store_k >> 0x01) + 0x1f) >> 0x05)));
        require((arg0 > 0x1f) == 0x01);
        var_e = 0xcd;
        require(!0 < (uint248(arg0)));
        require(!(uint248(arg0)) < (arg0));
        storage_map_m[var_e] = ((arg0 + 0x20) + 0) & (~(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff >> (bytes1(arg0 << 0x03))));
        store_k = (arg0 << 0x01) + 0x01;
        store_k = (arg0 << 0x01) + 0x01;
        require(!arg0);
        store_k = (arg0 << 0x01) | (~(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff >> (arg0 << 0x03)) & (0 + (arg0 + 0x20)));
        store_k = (arg0 << 0x01) | (~(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff >> (arg0 << 0x03)) & (0));
    }
    
    /// @custom:selector    0x6468316b
    /// @custom:signature   Unresolved_6468316b(address arg0, uint256 arg1, uint32 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint32", "bytes4", "int32"]
    function Unresolved_6468316b(address arg0, uint256 arg1, uint32 arg2) public payable {
        require(arg0 == (address(arg0)));
        require(arg2 == (uint32(arg2)));
        require(msg.sender == (address(unresolved_f2c4da93)), "Store only");
        require(0x3b9aca00);
        uint256 var_b = arg1 / 0x3b9aca00;
        (bool success, bytes memory ret0) = address(unresolved_0d0285ef).Unresolved_a342fbc3(var_b); // staticcall
        uint256 var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!(((var_g + ret0.length) - var_g) < 0x20), "SupplyLimit exceeded");
        uint256 var_e = arg1 / 0x3b9aca00;
        require(storage_map_m[var_e] < var_g.length, "SupplyLimit exceeded");
        var_c = 0x20;
        require(address(arg0), "ERC721: token already minted");
        var_g = var_c + var_g;
        require(address(arg0), "ERC721: token already minted");
        var_e = arg1;
        require(!(address(storage_map_m[var_e])), "ERC721: token already minted");
        var_e = arg1;
        require(!(address(storage_map_m[var_e])), "ERC721: token already minted");
        var_e = address(arg0);
        storage_map_m[var_e] = 0x01 + storage_map_m[var_e];
        var_e = arg1;
        storage_map_m[var_e] = (address(arg0)) | (uint96(storage_map_m[var_e]));
        emit Event_ddf252ad(0, address(arg0), arg1);
        require(!(address(arg0).code.length), "ERC721: transfer to non ERC721Receiver implementer");
        require(0x01, "ERC721: transfer to non ERC721Receiver implementer");
        require(!uint32(arg2));
        var_e = arg1;
        storage_map_m[var_e] = (uint32(arg2)) | (uint224(storage_map_m[var_e]));
        require(0x3b9aca00);
        var_e = arg1 / 0x3b9aca00;
        require(!storage_map_m[var_e] > (0x01 + storage_map_m[var_e]));
        address var_d = address(msg.sender);
        uint256 var_o = 0;
        (bool success, bytes memory ret0) = address(arg0).{ value: var_o ether }Unresolved_150b7a02(var_d); // call
        require(!ret0.length);
        require(0 - var_p);
        var_g = var_g + (uint248(ret0.length + 0x3f));
        require(0 - var_g.length, "ERC721: transfer to non ERC721Receiver implementer");
        var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x20);
        require(var_g.length == (uint32(var_g.length)));
        require(0x01);
        require(!ret0.length);
        require(0 - var_p);
        var_g = var_g + (uint248(ret0.length + 0x3f));
        require(0 - var_g.length, "ERC721: transfer to non ERC721Receiver implementer");
    }
    
    /// @custom:selector    0xffef6f3f
    /// @custom:signature   Unresolved_ffef6f3f(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_ffef6f3f(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(unresolved_8da5cb5b)), "Ownable: caller is not the owner");
        require(address(arg0), "Invalid zero address");
        unresolved_a5e741e5 = (address(arg0)) | (uint96(unresolved_a5e741e5));
        emit Event_99148b8f(msg.sender, address(arg0));
    }
    
    /// @custom:selector    0xe985e9c5
    /// @custom:signature   Unresolved_e985e9c5(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e985e9c5(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x95d89b41
    /// @custom:signature   Unresolved_95d89b41() public view returns (string memory)
    function Unresolved_95d89b41() public view returns (string memory) {
        if (store_o) {
            if (store_o - ((store_o >> 0x01) < 0x20)) {
                uint256 var_c = var_c + (0x20 + (((0x1f + (store_o >> 0x01)) / 0x20) * 0x20));
                if (store_o) {
                    if (store_o - ((store_o >> 0x01) < 0x20)) {
                        if (!store_o >> 0x01) {
                            if (0x1f < (store_o >> 0x01)) {
                                var_a = 0x98;
                                if ((0x20 + var_c) + (store_o >> 0x01) > (0x20 + (0x20 + var_c))) {
                                    return abi.encodePacked(0x20, var_c.length);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable
    function Unresolved_715018a6() public payable {
        require(msg.sender == (address(unresolved_8da5cb5b)), "Ownable: caller is not the owner");
        unresolved_8da5cb5b = 0 | (uint96(unresolved_8da5cb5b));
        emit Event_8be0079c(address(unresolved_8da5cb5b), 0);
    }
    
    /// @custom:selector    0xb2174d65
    /// @custom:signature   Unresolved_b2174d65(uint256 arg0, uint32 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    function Unresolved_b2174d65(uint256 arg0, uint32 arg1) public payable {
        require(arg1 == (uint32(arg1)));
        require(msg.sender == (address(unresolved_884311ca)), "VIMManager only");
        uint256 var_e = arg0;
        storage_map_m[var_e] = (uint32(arg1)) | (uint224(storage_map_m[var_e]));
    }
    
    /// @custom:selector    0x462c640d
    /// @custom:signature   Unresolved_462c640d(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint32 arg4, uint256 arg5) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint32", "bytes4", "int32"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_462c640d(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint32 arg4, uint256 arg5) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(arg2 == (address(arg2)));
        require(!arg3 > 0xffffffffffffffff);
        require(!(arg3) > 0xffffffffffffffff);
        require(arg4 == (uint32(arg4)));
        require(!arg5 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x6352211e
    /// @custom:signature   Unresolved_6352211e(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6352211e(uint256 arg0) public view returns (address) {
        uint256 var_a = arg0;
        require(address(storage_map_b[var_a]), "ERC721: invalid token ID");
        return address(storage_map_b[var_a]);
    }
    
    /// @custom:selector    0xf8c8765e
    /// @custom:signature   Unresolved_f8c8765e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f8c8765e(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x93639da2
    /// @custom:signature   Unresolved_93639da2(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_93639da2(uint256 arg0) public view returns (uint256) {
        uint256 var_b = arg0;
        return storage_map_f[var_b];
    }
}