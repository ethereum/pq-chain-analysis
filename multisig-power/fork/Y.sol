// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
interface IT{function transfer(address,uint256) external; function balanceOf(address) external view returns(uint256);}
// an adapter a hub runs by delegatecall: sends out the tokens the data names
contract A{ function relayMessage(address to,bytes calldata d) external payable { address[] memory t=abi.decode(d,(address[])); for(uint i;i<t.length;i++){ uint b=IT(t[i]).balanceOf(address(this)); (bool ok,)=t[i].call(abi.encodeWithSelector(IT.transfer.selector,to,b)); ok; } } }
// a rollup that calls every message proven
contract R{ fallback() external payable{ assembly{ mstore(0,1) return(0,32) } } }
