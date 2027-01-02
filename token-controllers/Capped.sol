// SPDX-License-Identifier: MIT
pragma solidity ^0.8.4;
contract Capped { struct C { address a; bytes d; } struct R { bool ok; bytes r; } function go(C[] calldata c, uint256 g) external view returns (R[] memory o) { o = new R[](c.length); for (uint256 i; i < c.length; i++) { (o[i].ok, o[i].r) = c[i].a.staticcall{gas: g}(c[i].d); } } }
