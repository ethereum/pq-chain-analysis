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
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_f; // storage slot: 0x00
    address store_d; // storage slot: 0x01
    bytes32 store_c; // storage slot: 0x01
    address public unresolved_7b7d63d5; // storage slot: 0x02
    bytes32 store_h; // storage slot: 0x02
    address public unresolved_38af3eed; // storage slot: 0x03
    address store_e; // storage slot: 0x03
    
    event Event_8be0079c();
    
    /// @custom:selector    0xdc070657
    /// @custom:signature   changeBeneficiary(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function changeBeneficiary(address arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        unresolved_38af3eed = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & unresolved_38af3eed;
    }
    
    /// @custom:selector    0xaad2b723
    /// @custom:signature   changeSigner(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function changeSigner(address arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        store_c = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_c;
    }
    
    /// @custom:selector    0x238ac933
    /// @custom:signature   Unresolved_238ac933() public view returns (address)
    function Unresolved_238ac933() public view returns (address) {
        return store_d;
    }
    
    /// @custom:selector    0x4a70919b
    /// @custom:signature   Unresolved_4a70919b(address arg0, uint256 arg1) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4a70919b(address arg0, uint256 arg1) public pure {
        revert();
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        store_f = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x75e8986b
    /// @custom:signature   Unresolved_75e8986b(address arg0, uint256 arg1) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_75e8986b(address arg0, uint256 arg1) public pure {
        revert();
    }
    
    /// @custom:selector    0xac9650d8
    /// @custom:signature   Unresolved_ac9650d8(uint256 arg0, uint256 arg1) public payable returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ac9650d8(uint256 arg0, uint256 arg1) public payable returns (bytes memory) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] * 0x20 <= 0x04 + (msg.data.length - 0x04));
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff) {
            uint256 var_b = var_b + (0x20 + 0x20 * msg.data[0x04 + arg0]);
            if (0 >= msg.data[0x04 + arg0]) {
                if (address(this).balance <= 0) {
                    return abi.encodePacked(var_b + 0x20 - var_b, var_e);
                } else {
                    payable(address(unresolved_38af3eed)).transfer(address(this).balance);
                    revert();
                }
            } else {
                if (0 < msg.data[0x04 + arg0]) {
                    require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) - 0x1f);
                    require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] <= 0xffffffffffffffff);
                    require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]);
                    uint256 var_e = msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20:0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20 + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]];
                    (bool success, bytes memory ret0) = address(address(this)).Unresolved_(memory[var_b:var_b + (var_b + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] - var_b)]); // delegatecall
                    if (ret0.length == 0 && !success) {
                        require(var_k >= 0x44);
                        require(0x84 + var_l - 0x84 >= 0x20);
                        require(var_m <= 0xffffffffffffffff);
                        require(0x84 + var_m + 0x1f < 0x84 + var_l);
                        if (var_n <= 0xffffffffffffffff && !(var_b + ((var_n + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_b + ((var_n + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_b)) {
                            require(0x84 + var_m + 0x20 + var_n <= 0x84 + var_l);
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xad434bce
    /// @custom:signature   Unresolved_ad434bce(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_ad434bce(address arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        store_h = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        require(arg0, "Ownable: new owner is the zero address");
        store_f = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
    }
}