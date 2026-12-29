pragma solidity ^0.8.20;
interface Vm{function createSelectFork(string calldata,uint256) external returns(uint256);function envString(string calldata) external returns(string memory);function addr(uint256) external returns(address);function sign(uint256,bytes32) external returns(uint8,bytes32,bytes32);function prank(address) external;function expectRevert() external;}
interface Mod{function addDelegate(address) external;function setAllowance(address,address,uint96,uint16,uint32) external;function getTokenAllowance(address,address,address) external view returns(uint256[5] memory);function generateTransferHash(address,address,address,uint96,address,uint96,uint16) external view returns(bytes32);function executeAllowanceTransfer(address,address,address payable,uint96,address,uint96,address,bytes calldata) external;}
contract T{
 Vm constant vm=Vm(address(uint160(uint256(keccak256("hevm cheat code")))));
 Mod constant m=Mod(0xCFbFaC74C26F8647cBDb8c5caf80BB5b32E43134);
 address constant S=0x2bf916f8169Ed2a77324d3E168284FC252aE4087;
 address constant D=0xd656374CEB16e2dF41e8C66Eb71b8f30a63b422d;
 event log_named_uint(string,uint256);
 uint256 constant K=0xA11CE;address d;
 function setUp() public{vm.createSelectFork(vm.envString("RPC"),26732540);d=vm.addr(K);
  uint256[5] memory a=m.getTokenAllowance(S,D,address(0));emit log_named_uint("live delegate's allowance",a[0]-a[1]);
  // the test key stands in for a recovered delegate key: same Safe, same allowance as the live delegate
  vm.prank(S);m.addDelegate(d);vm.prank(S);m.setAllowance(d,address(0),uint96(a[0]-a[1]),0,0);}
 function go(uint256 k) internal{uint256[5] memory a=m.getTokenAllowance(S,d,address(0));uint96 v=uint96(a[0]);address payable me=payable(address(0xBEEF));
  bytes32 h=m.generateTransferHash(S,address(0),me,v,address(0),0,uint16(a[4]));(uint8 w,bytes32 r,bytes32 s)=vm.sign(k,h);
  if(k!=K)vm.expectRevert();vm.prank(address(0xCAFE));m.executeAllowanceTransfer(S,address(0),me,v,address(0),0,d,abi.encodePacked(r,s,w));}
 function testSignedByDelegateKey() public{uint256 b=address(0xBEEF).balance;go(K);emit log_named_uint("paid",address(0xBEEF).balance-b);require(address(0xBEEF).balance>b);}
 function testOtherKeyRefused() public{go(0xBAD);}
}
