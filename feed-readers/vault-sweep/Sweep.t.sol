pragma solidity ^0.8.20;
interface VM{function createSelectFork(string calldata,uint256) external returns(uint256);function warp(uint256) external;function store(address,bytes32,bytes32) external;function prank(address) external;}
interface I{function balanceOf(address) external view returns(uint256);function beneficiary() external view returns(address);function termEnd() external view returns(uint256);}
contract T{VM vm=VM(0x7109709ECfa91a80626fF3989D68f67F5b1DD12D);event R(string s,bool ok,uint256 v);
address constant V=address(bytes20(hex"ef5c08463ada80f8e093a0723a46100d014e9036"));I constant U=I(0xdAC17F958D2ee523a2206206994597C13D831ec7);
function give() internal{vm.store(address(U),keccak256(abi.encode(V,uint256(2))),bytes32(uint256(5e6)));}
function test_live() public{vm.createSelectFork("http://127.0.0.1:8546/v",26730000);give();address b=I(V).beneficiary();
bool ok;vm.prank(address(0x7713));(ok,)=V.call(hex"f4d1e0cb");emit R("before the end, stranger",ok,U.balanceOf(b));
vm.warp(I(V).termEnd()+1);uint256 x=U.balanceOf(b);vm.prank(address(0x7713));(ok,)=V.call(hex"f4d1e0cb");emit R("after the end, stranger",ok,U.balanceOf(b)-x);}}
