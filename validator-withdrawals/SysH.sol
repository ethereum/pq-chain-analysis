// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
// placed by a state override at the system address, so it can empty the two request queues the way the beacon chain does at the end of a block
contract SysH {
    function run(address[] calldata to, bytes[] calldata data, address[] calldata q) external returns (bool[] memory ok, bytes[] memory got, bytes[] memory ret) {
        ok = new bool[](to.length); got = new bytes[](to.length); ret = new bytes[](to.length);
        for (uint256 i; i < to.length; i++) { (bool a,) = q[i].call(""); require(a, "queue"); (ok[i], ret[i]) = to[i].call(data[i]); (a, got[i]) = q[i].call(""); require(a, "queue"); }
    }
}
