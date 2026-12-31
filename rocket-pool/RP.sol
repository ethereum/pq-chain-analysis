// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
contract RP {
    event Got(uint256 v);
    function receiveVaultWithdrawalETH() external payable { emit Got(msg.value); }
    receive() external payable {}
    function getExpirationTime() external pure returns (uint256) { return 0; }
    function x(address t, uint256 v, bytes calldata d) external payable returns (bytes memory r) { bool ok; (ok, r) = t.call{value: v}(d); if (!ok) assembly { revert(add(r, 32), mload(r)) } }
}
