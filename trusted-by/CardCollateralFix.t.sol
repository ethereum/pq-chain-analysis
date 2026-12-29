pragma solidity ^0.8.20;
interface Vm{function createSelectFork(string calldata,uint256) external returns(uint256);function envString(string calldata) external returns(string memory);function prank(address) external;function expectRevert() external;}
interface Line{function updateWhitelist(bytes4,bool) external returns(bool);function admin() external view returns(address);}
interface Spig{function updateWhitelistedFunction(bytes4,bool) external;function operate(address,bytes calldata) external returns(bool);function operator() external view returns(address);function isWhitelisted(bytes4) external view returns(bool);}
interface Fac{function coordinator() external view returns(address);function getImplementation() external view returns(address);}
contract F{
 Vm constant vm=Vm(address(uint160(uint256(keccak256("hevm cheat code")))));
 Line constant l=Line(0x93eD61107799aA745C3f5eC1fC4B0221A9336bDb);Spig constant s=Spig(0x6d1e1634E1fCC463D682123868a0567A27F2b7b6);
 Fac constant f=Fac(0x31EBf70312f488D0bdAc374b340f0D01dBf153B5);address constant be=0xeDc03F8abfc7685DE60B7CA8cdC435985d8fC182;
 function setUp() public{vm.createSelectFork(vm.envString("RPC"),26732540);}
 function go(bytes4 q,address t) internal{address o=s.operator();address a=l.admin();bytes memory d=abi.encodeWithSelector(q,address(f));
  vm.expectRevert();vm.prank(o);s.operate(t,d);
  vm.prank(a);s.updateWhitelistedFunction(q,true);require(s.isWhitelisted(q));
  vm.prank(o);s.operate(t,d);}
 function testNewCoordinator() public{go(bytes4(keccak256("updateCoordinator(address)")),address(f));require(f.coordinator()==address(f));}
 function testNewCode() public{go(bytes4(keccak256("updateImplementation(address)")),be);require(f.getImplementation()==address(f));}
}
