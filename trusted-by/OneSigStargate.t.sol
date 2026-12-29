pragma solidity ^0.8.20;
interface Vm{function createSelectFork(string calldata,uint256) external returns(uint256);function envString(string calldata) external returns(string memory);function addr(uint256) external returns(address);function sign(uint256,bytes32) external returns(uint8,bytes32,bytes32);function prank(address) external;function expectRevert() external;}
struct Call{address to;uint256 value;bytes data;}
struct Tx{Call[] calls;bytes32[] proof;}
interface One{function getSigners() external view returns(address[] memory);function threshold() external view returns(uint256);function setSigner(address,bool) external;function encodeLeaf(uint64,Call[] calldata) external view returns(bytes32);function nonce() external view returns(uint64);function seed() external view returns(bytes32);function executeTransaction(Tx calldata,bytes32,uint256,bytes calldata) external payable;}
struct Cfg{address a;address b;address c;address tm;address e;address f;}
struct Origin{uint32 srcEid;bytes32 sender;uint64 nonce;}
interface Pool{function getAddressConfig() external view returns(Cfg memory);function setAddressConfig(Cfg calldata) external;function receiveTokenTaxi(Origin calldata,bytes32,address,uint64,bytes calldata) external;function poolBalance() external view returns(uint256);function token() external view returns(address);}
interface T20{function decimals() external view returns(uint8);function balanceOf(address) external view returns(uint256);}
contract T{
 Vm constant vm=Vm(address(uint160(uint256(keccak256("hevm cheat code")))));
 One constant o=One(0xBE634B030FEAaB661300667EaF82510a3a025413);
 Pool constant usdc=Pool(0xc026395860Db2d07ee33e05fE50ed7bD583189C7);
 Pool constant eth=Pool(0x77b2043768d28E9C9aB44E1aBfC95944bcE57931);
 T20 constant U=T20(0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48);
 event log_named_uint(string,uint256);
 uint256[] keys;address[] ps; bytes32 DS=keccak256(abi.encode(keccak256("EIP712Domain(string name,string version,uint256 chainId,address verifyingContract)"),keccak256("OneSig"),keccak256("0.0.1"),uint256(1),address(0xdEaD)));
 function setUp() public{vm.createSelectFork(vm.envString("RPC"),26732540);
  // stand-ins: keys the test holds take the place of five signers, as a recovered key would
  address[] memory s=o.getSigners();uint256 t=o.threshold();require(t==5&&s.length==7);
  for(uint256 i;i<t;i++){keys.push(0xA11CE+i);vm.prank(address(o));o.setSigner(vm.addr(keys[i]),true);}
  for(uint256 i;i<keys.length;i++)for(uint256 j=i+1;j<keys.length;j++)if(vm.addr(keys[j])<vm.addr(keys[i])){(keys[i],keys[j])=(keys[j],keys[i]);}
 }
 function run(uint256 n) internal{
  Call[] memory c=new Call[](ps.length);for(uint256 i;i<ps.length;i++){Cfg memory a=Pool(ps[i]).getAddressConfig();a.tm=address(this);c[i]=Call(ps[i],0,abi.encodeCall(Pool.setAddressConfig,(a)));}
  bytes32 root=o.encodeLeaf(o.nonce(),c);uint256 ex=block.timestamp+1 days;
  bytes32 h=keccak256(abi.encodePacked(bytes2(0x1901),DS,keccak256(abi.encode(keccak256("SignMerkleRoot(bytes32 seed,bytes32 merkleRoot,uint256 expiry)"),o.seed(),root,ex))));
  bytes memory sig;for(uint256 i;i<n;i++){(uint8 v,bytes32 r,bytes32 s)=vm.sign(keys[i],h);sig=abi.encodePacked(sig,r,s,v);}
  Tx memory t;t.calls=c;vm.prank(vm.addr(keys[0]));if(n<5)vm.expectRevert();o.executeTransaction(t,root,ex,sig);
 }
 function testFiveSignaturesEmptySixPools() public{
  address[6] memory p=[address(usdc),address(eth),0x933597a323Eb81cAe705C5bC29985172fd5A3973,0x783129E4d7bA0Af0C896c239E57C06DF379aAE8c,0x268Ca24DAefF1FaC2ed883c598200CcbB79E931D,0xcDafB1b2dB43f366E48e6F614b8DCCBFeeFEEcD3];
  uint256[6] memory b;for(uint256 i;i<6;i++){b[i]=Pool(p[i]).poolBalance();ps.push(p[i]);}
  run(5);
  for(uint256 i;i<6;i++){uint8 d=i==1?18:T20(Pool(p[i]).token()).decimals();uint256 u=10**(d-6);
   Pool(p[i]).receiveTokenTaxi(Origin(30110,0,1),bytes32(uint256(i+1)),address(0xBEEF),uint64(b[i]/u),"");
   uint256 got=i==1?address(0xBEEF).balance:T20(Pool(p[i]).token()).balanceOf(address(0xBEEF));
   require(got>=b[i]/u*u,"short");emit log_named_uint("pool paid, 6 decimals",got/u);}
 }
 function testFourSignaturesFail() public{ps.push(address(usdc));run(4);}
 function testControlNoConfig() public{vm.expectRevert();usdc.receiveTokenTaxi(Origin(30110,0,1),bytes32(uint256(1)),address(0xBEEF),1,"");}
}
