// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
interface Vm{function createSelectFork(string calldata,uint256) external returns(uint256);function envString(string calldata) external returns(string memory);function prank(address) external;function store(address,bytes32,bytes32) external;function warp(uint256) external;function expectRevert() external;}
contract Test{Vm constant vm=Vm(address(uint160(uint256(keccak256("hevm cheat code")))));event log(string);event log_named_uint(string,uint256);event log_named_bytes(string,bytes);event log_named_address(string,address);function assertTrue(bool x) internal pure{require(x,"T");}function assertFalse(bool x) internal pure{require(!x,"F");}}
interface ISafe{function execTransaction(address,uint256,bytes calldata,uint8,uint256,uint256,uint256,address,address payable,bytes calldata) external payable returns(bool);function getOwners() external view returns(address[] memory);function isOwner(address) external view returns(bool);function getThreshold() external view returns(uint256);}
interface IX{function transferExpiredOracle(address,uint256) external;function propose(address,uint256,bytes calldata,string calldata) external returns(bytes32);function execute(bytes32) external payable;function oracle() external view returns(address);function waitingPeriod() external view returns(uint256);}
interface IE{function swapOwner(address,address) external;}
contract YearnSwap is Test{
  ISafe s=ISafe(0xFEB4acf3df3cDEA7399794D0869ef76A6EfAff52);IX x=IX(0xE8Bd6Ee2A38709e677b02C875aD73d0aE373EB5C);address ej=0x991c8581Df1Bb51672e958a7fDCbE74288A1acAC;
  address lead;address oldO;address newO=0xcA11bde05977b3631167028862bE2a173976CA11;
  function run(address to,bytes memory d) internal returns(bool ok,bytes memory r){
    bytes memory sig=abi.encodePacked(bytes32(uint256(uint160(lead))),bytes32(0),uint8(1));
    vm.prank(lead);(ok,r)=address(s).call(abi.encodeCall(ISafe.execTransaction,(to,0,d,0,0,0,0,address(0),payable(0),sig)));}
  function setUp() public{vm.createSelectFork(vm.envString("RPC"),26738500);}
  function test_swap() public{
    address[] memory o=s.getOwners();lead=o[1];oldO=o[0];emit log_named_uint("real threshold",s.getThreshold());
    vm.store(address(s),bytes32(uint256(4)),bytes32(uint256(1)));// one approval stands in for six
    (bool ok,bytes memory r)=run(address(s),abi.encodeWithSignature("swapOwner(address,address,address)",address(1),oldO,newO));
    assertFalse(ok);emit log_named_bytes("swapOwner through execTransaction reverts with",r);
    (ok,r)=run(address(s),abi.encodeWithSignature("setGuard(address)",address(0)));assertFalse(ok);emit log_named_bytes("setGuard reverts with",r);
    vm.prank(address(s));vm.expectRevert();IE(ej).swapOwner(oldO,newO);
    (ok,r)=run(address(x),abi.encodeCall(IX.propose,(ej,0,abi.encodeCall(IE.swapOwner,(oldO,newO)),"swap")));assertFalse(ok);emit log("propose before the Safe is oracle: refused");
    (ok,)=run(address(x),abi.encodeCall(IX.transferExpiredOracle,(address(s),14 days)));assertTrue(ok);emit log("the Safe names itself the new oracle: ok");
    bytes memory d=abi.encodeCall(IE.swapOwner,(oldO,newO));
    (ok,)=run(address(x),abi.encodeCall(IX.propose,(ej,0,d,"swap")));assertTrue(ok);assertTrue(x.oracle()==address(s));emit log("the Safe proposes the owner swap: ok");
    bytes32 id=keccak256(abi.encodePacked(ej,uint256(0),d,"swap"));
    (ok,)=run(address(x),abi.encodeCall(IX.execute,(id)));assertFalse(ok);emit log("run at once: refused");
    vm.warp(block.timestamp+x.waitingPeriod());emit log_named_uint("wait, seconds",x.waitingPeriod());
    (ok,)=run(address(x),abi.encodeCall(IX.execute,(id)));assertTrue(ok);
    assertTrue(s.isOwner(newO));assertFalse(s.isOwner(oldO));emit log_named_address("owner now",newO);emit log_named_address("no longer owner",oldO);
  }
}
