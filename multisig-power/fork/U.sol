// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
struct MP{address a;address b;address c;address d;uint256 e;address f;}
interface IM{function accrueInterest(MP memory) external; function withdraw(MP memory,uint256,uint256,address,address) external returns(uint256,uint256);}
// takes what the lending market can pay out at once from the strategy's own deposit
contract U{ function take(address m,bytes32 id,MP memory p,address to) external returns(uint256 owned,uint256 free,uint256 got){
  IM(m).accrueInterest(p); (,bytes memory x)=m.staticcall(abi.encodeWithSignature("position(bytes32,address)",id,address(this))); uint256 sh=abi.decode(x,(uint256));
  (,x)=m.staticcall(abi.encodeWithSignature("market(bytes32)",id)); (uint256 sa,uint256 ss,uint256 ba)=abi.decode(x,(uint256,uint256,uint256));
  owned=sh*(sa+1)/(ss+1e6); free=sa-ba; uint256 q=owned<free?owned:free; (got,)=IM(m).withdraw(p,q,0,address(this),to); } }
