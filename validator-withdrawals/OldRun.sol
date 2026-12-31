// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
interface IW { function transactionCount() external view returns (uint256); }
// placed by a state override at the system address. The three owners' accounts get a few bytes that pass a call on, which stands for a transaction signed with each owner's key.
contract OldRun {
    address constant Q = 0x00000961Ef480Eb55e80D19ad83579A64c007002;
    function f(address o, address w, bytes memory d) internal { (bool ok,) = o.call(abi.encodePacked(uint256(uint160(w)), d)); require(ok, "owner"); }
    // orders one exit for each public key, then empties the queue the way the beacon chain does and returns the requests
    function run(address w, address[] calldata o, bytes calldata pks) external returns (bytes memory got) {
        for (uint256 i; i < pks.length; i += 48) {
            uint256 id = IW(w).transactionCount(); f(o[0], w, abi.encodeWithSignature("submitTransaction(address,uint256,bytes)", Q, 1, abi.encodePacked(pks[i:i + 48], uint64(0))));
            for (uint256 j = 1; j < o.length; j++) f(o[j], w, abi.encodeWithSignature("confirmTransaction(uint256)", id));
        }
        while (true) { (bool ok, bytes memory r) = Q.call(""); require(ok, "queue"); if (r.length == 0) break; got = bytes.concat(got, r); }
    }
}
