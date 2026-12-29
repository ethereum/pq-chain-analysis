pragma solidity ^0.8.20;
interface Vm{function createSelectFork(string calldata,uint256) external returns(uint256);function envString(string calldata) external returns(string memory);function addr(uint256) external returns(address);function sign(uint256,bytes32) external returns(uint8,bytes32,bytes32);function prank(address) external;function expectRevert() external;function store(address,bytes32,bytes32) external;}
interface Co{function owner() external view returns(address);function addExecutor(address) external;function nonce(address) external view returns(uint256);function treasury() external view returns(address);function withdrawAsset(address,address,uint256,address,uint256,bytes32,bytes calldata,bytes32[] calldata,bytes[] calldata,bool) external;function makePaymentFromCollateral(address,address,uint256,uint256,bytes32,bytes calldata,string calldata) external;}
interface Col{function admins(uint256) external view returns(address);function adminNonce() external view returns(uint256);function adminThreshold() external view returns(uint8);}
interface T20{function balanceOf(address) external view returns(uint256);}
contract T{
 Vm constant vm=Vm(address(uint160(uint256(keccak256("hevm cheat code")))));
 Co constant c=Co(0x2A6070558151D47410Ce9e72F8A3483946E5cf35);
 Col constant p=Col(0xEf92B8aF3C92Dc87D1526eFB195c514608De15B5);
 T20 constant U=T20(0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48);
 bytes32 constant D=keccak256("EIP712Domain(string name,string version,uint256 chainId,address verifyingContract,bytes32 salt)");
 event log_named_uint(string,uint256);
 uint256 constant E=0xA11CE;uint256 constant A=0xB0B;address constant ME=address(0xBEEF);
 function setUp() public{vm.createSelectFork(vm.envString("RPC"),26732540);require(p.adminThreshold()==1);
  // stand-ins: one key as the coordinator's executor, one as the collateral contract's admin
  address o=c.owner();vm.prank(o);c.addExecutor(vm.addr(E));
  vm.store(address(p),keccak256(abi.encode(uint256(3))),bytes32(uint256(uint160(vm.addr(A)))));require(p.admins(0)==vm.addr(A));}
 function sg(uint256 k,string memory n,address v,bytes32 m) internal returns(bytes memory){bytes32 h=keccak256(abi.encodePacked("\x19\x01",keccak256(abi.encode(D,keccak256(bytes(n)),keccak256("2"),uint256(1),v,bytes32(0))),m));(uint8 w,bytes32 r,bytes32 s)=vm.sign(k,h);return abi.encodePacked(r,s,w);}
 function go(uint256 e,uint256 a,bool ok) internal{uint256 amt=U.balanceOf(address(p));uint256 x=block.timestamp+1 days;
  bytes memory s1=sg(e,"Coordinator",address(c),keccak256(bytes.concat(abi.encode(keccak256("Withdraw(address user,address collateral,address asset,uint256 amount,address recipient,uint256 nonce,uint256 expiresAt)"),ME,p,U,amt),abi.encode(ME,c.nonce(address(p)),x))));
  bytes[] memory s2=new bytes[](1);s2[0]=sg(a,"Collateral",address(p),keccak256(abi.encode(keccak256("Withdraw(address user,address asset,uint256 amount,address recipient,uint256 nonce)"),ME,U,amt,ME,p.adminNonce())));
  if(!ok)vm.expectRevert();vm.prank(ME);c.withdrawAsset(address(p),address(U),amt,ME,x,0,s1,new bytes32[](1),s2,true);
  if(ok){emit log_named_uint("USDC taken",U.balanceOf(ME)/1e6);require(U.balanceOf(ME)==amt&&U.balanceOf(address(p))==0);}}
 function testBothKeys() public{go(E,A,true);}
 function testOnlyExecutor() public{go(E,0xBAD,false);}
 function testOnlyAdmin() public{go(0xBAD,A,false);}
}
