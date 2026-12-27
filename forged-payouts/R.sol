// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;
contract R { fallback(bytes calldata d) external payable returns (bytes memory o) {
  (address[] memory to, bytes[] memory data) = abi.decode(d, (address[], bytes[]));
  for (uint256 i; i < to.length; i++) { bool ok; (ok, o) = to[i].call(data[i]); if (!ok) assembly { revert(add(o, 32), mload(o)) } }
} }
