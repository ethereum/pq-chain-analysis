// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
interface VM{function createSelectFork(string calldata,uint256) external returns(uint256);function envString(string calldata) external returns(string memory);function sign(uint256,bytes32) external returns(uint8,bytes32,bytes32);function addr(uint256) external returns(address);function store(address,bytes32,bytes32) external;function prank(address) external;function etch(address,bytes calldata) external;function deal(address,uint256) external;function mockCall(address,bytes calldata,bytes calldata) external;function warp(uint256) external;}
interface T20{function balanceOf(address) external view returns(uint256);}
struct Permit{address factory;address wallet;address policy;address member;address service;address first;address second;uint256 epoch;uint256 sequence;}
struct Consent{uint48 deadline;bytes device;bytes service;}
struct Exit{uint256 sourceChainId;address sourceFactory;address wallet;address policy;bytes32 requestHash;address nextFirst;address nextSecond;}
interface FAC{function predict(bytes32,bytes32,bytes32) external view returns(address,address);function activate(bytes32,bytes32,bytes32,Consent calldata) external returns(address,address);function hans() external view returns(address);function resumeExit(bytes32,bytes32,bytes32,uint48,bytes calldata,bytes calldata) external;}
interface ACC{function open(Permit calldata) external;}
interface VER{function accountId(bytes32,bytes32,bytes32) external view returns(bytes32);}
interface POL{function pay(bytes32,address,uint256,uint48,bytes[] calldata) external;function withdrawEther(bytes32,address,uint256,uint48,bytes[] calldata) external;function registerExit(bytes32,address,uint48,bytes calldata) external;function registerExitDigest(address,uint48) external view returns(bytes32);function useFeature(bytes32,bytes calldata) external;function payRelayed(bytes32,address,address,uint256,uint48,uint256) external;function exited() external view returns(bool);function recoveryNonce() external view returns(uint256);function useAccess(address,address,uint256,bytes32,uint48) external;}
interface SAFE{function execTransaction(address,uint256,bytes calldata,uint8,uint256,uint256,uint256,address,address payable,bytes calldata) external payable returns(bool);function getTransactionHash(address,uint256,bytes calldata,uint8,uint256,uint256,uint256,address,address,uint256) external view returns(bytes32);function nonce() external view returns(uint256);function setGuard(address) external;function getOwners() external view returns(address[] memory);function execTransactionFromModule(address,uint256,bytes calldata,uint8) external returns(bool);}
interface CH{function record(Exit calldata) external;}
contract H{
 VM vm=VM(0x7109709ECfa91a80626fF3989D68f67F5b1DD12D);
 FAC F=FAC(0xBcB1c171FD7dd9C76BF402db8a2FAEe0f4737f66);address POLI=0x94C2e845c33A901cc169AeAf3cD4BeB900b108cD;address BUDI=0x11a4589a93F95fBd5284e54Ab953CbB883D5F590;address MEMI=0xB5bd245839634F6a832d1F1D0B36934A181e32f2;
 ACC A=ACC(0x5d2669ef13B83e5760B191592728d45f17cF3Be0);address MSG=0x866E82a600A1414e583f7F13623F1aC5d58b0Afa;CH X=CH(0x4bd063302cb6BF32a326615175a80ca126F0bd9d);VER V=VER(0x4C944910a2137548e13840d6aC172E7fc4eC7d2C);T20 U=T20(0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48);
 bytes32 constant GX=0x6b17d1f2e12c4247f8bce6e563a440f277037d812deb33a0f4a13945d898c296;bytes32 constant GY=0x4fe342e2fe1a7f9b8ee7eb4a7c0f9e162bce33576b315ececbb6406837bf51f5;bytes32 constant SALT=bytes32(uint256(7));
 uint256 HK=0x981acbe43b4492695e8e7efaa31a2c20def503b1641657f0cac64146f5dc5450;uint256 G1=0xc053c5ea826b4bf239600ede9c47d870620555525239b5929d152f72b4cf55a2;uint256 G2=0x283dc8e538a198a0d3d2a17defa348d47d3c3206c2eb6f434bd802084ffa4e2e;uint256 N1=0x4972533eb004018c1f160adafddf1463ca43357c6f2d5e3b1823cec8e6c98b84;uint256 N2=0xd4452efddc41b93ac281ec7fc9e3ca52ba92ef840207289e6a45360000d030e7;uint256 PK=0x4370a5d4bce309351876f0bd0c53e80b4f97c709c8302d0a558a74dfc8caa379;
 address PX;address hans;address W;address P;address M;bytes32 id;Permit pm;
 event log_named_uint(string,uint256);event log_named_bytes(string,bytes);event log_named_address(string,address);
 function rep(address a,address from,address to) internal{bytes memory c=a.code;bytes20 f=bytes20(from);bytes20 t=bytes20(to);for(uint i=0;i+20<=c.length;i++){bool k=true;for(uint j=0;j<20;j++)if(c[i+j]!=f[j]){k=false;break;}if(k)for(uint j=0;j<20;j++)c[i+j]=t[j];}vm.etch(a,c);}
 function sg(uint256 k,bytes32 h) internal returns(bytes memory){(uint8 v,bytes32 r,bytes32 s)=vm.sign(k,h);return abi.encodePacked(r,s,v);}
 function mem(bytes32 aid) internal view returns(address){bytes memory args=abi.encode(GX,GY);bytes memory ic=abi.encodePacked(hex"61",uint16(args.length+0x2d),hex"3d81600a3d39f3363d3d373d3d3d363d73",MEMI,hex"5af43d82803e903d91602b57fd5bf3",args);return address(uint160(uint256(keccak256(abi.encodePacked(bytes1(0xff),address(F),aid,keccak256(ic))))));}
 function up() internal{
  vm.createSelectFork(vm.envString("RPC"),26726400);
  address old=F.hans();hans=vm.addr(HK);rep(address(F),old,hans);rep(POLI,old,hans);rep(BUDI,old,hans);
  // the passkey owner always approves: only the service key is under test
  vm.etch(MEMI,hex"631626ba7e60e01b5f5260205ff3");
  bytes32 aid=V.accountId(GX,GY,SALT);(W,P)=F.predict(GX,GY,SALT);M=mem(aid);
  pm=Permit(address(F),W,P,M,hans,vm.addr(G1),vm.addr(G2),0,1);id=keccak256(abi.encode(pm));
  vm.mockCall(MSG,abi.encodeWithSignature("xDomainMessageSender()"),abi.encode(address(A)));vm.prank(MSG);A.open(pm);
  uint48 d=uint48(block.timestamp+300);
  bytes32 dom=keccak256(abi.encode(keccak256("EIP712Domain(string name,string version,uint256 chainId,address verifyingContract)"),keccak256("HANS Wallet Activation"),keccak256("1"),block.chainid,address(F)));
  bytes32 h=keccak256(abi.encodePacked(hex"1901",dom,keccak256(abi.encode(keccak256("Activate(address wallet,address policy,bytes32 control,uint48 deadline)"),W,P,id,d))));
  F.activate(GX,GY,SALT,Consent(d,"",sg(HK,h)));
  vm.deal(W,2 ether);vm.store(address(U),keccak256(abi.encode(W,uint256(9))),bytes32(uint256(5000e6)));
  emit log_named_address("wallet",W);emit log_named_uint("USDC",U.balanceOf(W)/1e6);
 }
 function sigs(bytes32 h) internal returns(bytes memory){bytes memory c=abi.encodePacked(bytes32(uint256(uint160(M))),bytes32(uint256(130)),uint8(0));bytes memory s=sg(HK,h);return abi.encodePacked(M<hans?c:s,M<hans?s:c,uint256(0));}
 function ex(address to,uint256 v,bytes memory data) internal returns(bool k,bytes memory r){SAFE s=SAFE(W);bytes32 h=s.getTransactionHash(to,v,data,0,0,0,0,address(0),address(0),s.nonce());bytes memory q=sigs(h);if(PX!=address(0))vm.prank(PX);(k,r)=W.call(abi.encodeCall(SAFE.execTransaction,(to,v,data,0,0,0,0,address(0),payable(address(0)),q)));}
 function show(string memory n,bool k,bytes memory r) internal{emit log_named_uint(n,k?1:0);if(!k)emit log_named_bytes("   reverts",r);}
 function payData() internal view returns(bytes memory){return abi.encodeCall(POL.pay,(id,address(uint160(uint256(keccak256("hans-run-payee")))),10e6,uint48(block.timestamp+300),new bytes[](0)));}
 function feat() internal view returns(bytes memory){return abi.encodeCall(POL.useFeature,(id,hex"00"));}
 function test_ways() public{up();bool k;bytes memory r;
  (k,r)=ex(P,0,payData());show("before: pay 10 USDC",k,r);
  uint48 d=uint48(block.timestamp+300);address me=vm.addr(PK);bytes memory pr=sg(PK,POL(P).registerExitDigest(me,d));
  // registerExit's digest is over the nonce the transaction uses
  PX=me;(k,r)=ex(P,0,abi.encodeCall(POL.registerExit,(id,me,d,pr)));PX=address(0);show("before: register a personal exit address",k,r);
  vm.warp(block.timestamp+1 days+1);fresh();
  uint48 d2=d+1 days+1;
  (k,r)=ex(P,0,abi.encodeCall(POL.withdrawEther,(id,me,0.01 ether,d2,new bytes[](0))));show("before: withdrawEther 0.01",k,r);
  vm.etch(hans,hex"6000");
  (k,r)=ex(P,0,payData());show("hans has code: pay",k,r);
  (k,r)=ex(P,0,abi.encodeCall(POL.withdrawEther,(id,me,0.01 ether,d2,new bytes[](0))));show("hans has code: withdrawEther",k,r);
  (k,r)=ex(P,0,feat());show("hans has code: useFeature",k,r);
  (k,r)=ex(W,0,abi.encodeWithSignature("setGuard(address)",address(0)));show("hans has code: remove the guard",k,r);
  (k,r)=ex(address(uint160(uint256(keccak256("hans-run-payee")))),1 ether,"");show("hans has code: plain ETH transfer",k,r);
  vm.prank(M);(k,r)=P.call(payData());show("hans has code: policy called by the passkey owner",k,r);
  vm.prank(M);(k,r)=W.call(abi.encodeCall(SAFE.execTransactionFromModule,(address(uint160(uint256(keccak256("hans-run-payee")))),1 ether,"",0)));show("hans has code: module call by the passkey owner",k,r);
 }
 function fresh() internal{ // keep the price feeds fresh after moving time
  vm.mockCall(0x8fFfFfd4AfB6115b954Bd326cbe7B4BA576818f6,abi.encodeWithSignature("latestRoundData()"),abi.encode(uint80(5),int256(1e8),block.timestamp,block.timestamp,uint80(5)));
  vm.mockCall(0x5f4eC3Df9cbd43714FE2740f5E3616155c5b8419,abi.encodeWithSignature("latestRoundData()"),abi.encode(uint80(5),int256(3000e8),block.timestamp,block.timestamp,uint80(5)));}
 function test_exit() public{up();vm.etch(hans,hex"6000");bool k;bytes memory r;
  address a=vm.addr(N1);address b=vm.addr(N2);Exit memory e=Exit(8453,address(F),W,P,keccak256("handover on Base"),a,b);
  uint48 d=uint48(block.timestamp+300);
  bytes32 dom=keccak256(abi.encode(keccak256("EIP712Domain(string name,string version,uint256 chainId,address verifyingContract)"),keccak256("HANS Wallet Ethereum"),keccak256("1"),block.chainid,P));
  bytes32 h=keccak256(abi.encodePacked(hex"1901",dom,keccak256(abi.encode(keccak256("ResumeExit(bytes32 handover,address wallet,address nextFirst,address nextSecond,uint256 safeNonce,uint256 epoch,uint48 deadline)"),keccak256(abi.encode(e)),W,a,b,SAFE(W).nonce(),POL(P).recoveryNonce(),d))));
  bytes memory s1=sg(N1,h);bytes memory s2=sg(N2,h);
  (k,r)=address(F).call(abi.encodeCall(FAC.resumeExit,(GX,GY,SALT,d,s1,s2)));show("resumeExit before a handover from Base",k,r);
  vm.mockCall(MSG,abi.encodeWithSignature("xDomainMessageSender()"),abi.encode(address(X)));vm.prank(MSG);X.record(e);
  (k,r)=address(F).call(abi.encodeCall(FAC.resumeExit,(GX,GY,SALT,d,s1,s2)));show("resumeExit after it",k,r);
  address[] memory o=SAFE(W).getOwners();emit log_named_address("owner",o[0]);emit log_named_address("owner",o[1]);emit log_named_uint("exited",POL(P).exited()?1:0);
  // the new owners move everything by a plain Safe transaction
  bytes memory data=abi.encodeWithSignature("transfer(address,uint256)",a,U.balanceOf(W));h=SAFE(W).getTransactionHash(address(U),0,data,0,0,0,0,address(0),address(0),SAFE(W).nonce());
  bytes memory q=a<b?abi.encodePacked(sg(N1,h),sg(N2,h)):abi.encodePacked(sg(N2,h),sg(N1,h));
  (k,r)=W.call(abi.encodeCall(SAFE.execTransaction,(address(U),0,data,0,0,0,0,address(0),payable(address(0)),q)));show("new owners move the USDC",k,r);emit log_named_uint("USDC at a new owner",U.balanceOf(a)/1e6);
 }
}
