// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
interface VM{function createSelectFork(string calldata,uint256) external returns(uint256);function envString(string calldata) external returns(string memory);function sign(uint256,bytes32) external returns(uint8,bytes32,bytes32);function addr(uint256) external returns(address);function store(address,bytes32,bytes32) external;function prank(address) external;function etch(address,bytes calldata) external;function deal(address,uint256) external;function mockCall(address,bytes calldata,bytes calldata) external;function warp(uint256) external;}
interface T20{function balanceOf(address) external view returns(uint256);}
struct Permit{address factory;address wallet;address policy;address member;address service;address first;address second;uint256 epoch;uint256 sequence;}
struct Consent{uint48 deadline;bytes device;bytes service;}
struct Exit{uint256 sourceChainId;address sourceFactory;address wallet;address policy;bytes32 requestHash;address nextFirst;address nextSecond;}
interface FAC{function create(bytes32,bytes32,bytes32) external returns(address,address);function predict(bytes32,bytes32,bytes32) external view returns(address,address);function activate(bytes32,bytes32,bytes32,Consent calldata) external returns(address,address);function hans() external view returns(address);function resumeExit(bytes32,bytes32,bytes32,uint48,bytes calldata,bytes calldata) external;}
interface ACC{function open(Permit calldata) external;}
interface VER{function accountId(bytes32,bytes32,bytes32) external view returns(bytes32);}
interface POL{function enroll(address,address,bool,uint48,bytes calldata,bytes calldata) external;function requestRecovery(address,address,uint48,bytes calldata,bytes calldata,bytes calldata,bytes calldata) external;function recoveryDigest(address,address,uint48) external view returns(bytes32);function finalizeRecovery() external;function guardian1() external view returns(address);function hana() external view returns(address);function member() external view returns(address);function eip712Domain() external view returns(bytes1,string memory,string memory,uint256,address,bytes32,uint256[] memory);function pay(bytes32,address,uint256,uint48,bytes[] calldata) external;function withdrawEther(bytes32,address,uint256,uint48,bytes[] calldata) external;function registerExit(bytes32,address,uint48,bytes calldata) external;function registerExitDigest(address,uint48) external view returns(bytes32);function useFeature(bytes32,bytes calldata) external;function payRelayed(bytes32,address,address,uint256,uint48,uint256) external;function exited() external view returns(bool);function recoveryNonce() external view returns(uint256);function useAccess(address,address,uint256,bytes32,uint48) external;}
interface SAFE{function execTransaction(address,uint256,bytes calldata,uint8,uint256,uint256,uint256,address,address payable,bytes calldata) external payable returns(bool);function getTransactionHash(address,uint256,bytes calldata,uint8,uint256,uint256,uint256,address,address,uint256) external view returns(bytes32);function nonce() external view returns(uint256);function setGuard(address) external;function getOwners() external view returns(address[] memory);function execTransactionFromModule(address,uint256,bytes calldata,uint8) external returns(bool);}
interface CH{function record(Exit calldata) external;}
contract B{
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
  vm.createSelectFork("https://mainnet.base.org",76277000);
  address old=F.hans();hans=vm.addr(HK);rep(address(F),old,hans);rep(POLI,old,hans);rep(BUDI,old,hans);
  (W,P)=F.predict(GX,GY,SALT);F.create(GX,GY,SALT);M=POL(P).member();vm.etch(M,hex"631626ba7e60e01b5f5260205ff3");
  emit log_named_address("wallet",W);
 }
 function sigs(bytes32 h) internal returns(bytes memory){bytes memory c=abi.encodePacked(bytes32(uint256(uint160(M))),bytes32(uint256(130)),uint8(0));bytes memory s=sg(HK,h);return abi.encodePacked(M<hans?c:s,M<hans?s:c,uint256(0));}
 function ex(address to,uint256 v,bytes memory data) internal returns(bool k,bytes memory r){SAFE s=SAFE(W);bytes32 h=s.getTransactionHash(to,v,data,0,0,0,0,address(0),address(0),s.nonce());bytes memory q=sigs(h);if(PX!=address(0))vm.prank(PX);(k,r)=W.call(abi.encodeCall(SAFE.execTransaction,(to,v,data,0,0,0,0,address(0),payable(address(0)),q)));}
 function show(string memory n,bool k,bytes memory r) internal{emit log_named_uint(n,k?1:0);if(!k)emit log_named_bytes("   reverts",r);}
 function test_base() public{up();bool k;bytes memory r;uint48 d=uint48(block.timestamp+300);
  (,string memory nm,string memory ver,,,,)=POL(P).eip712Domain();emit log_named_bytes(nm,bytes(ver));
  bytes32 dom=keccak256(abi.encode(keccak256("EIP712Domain(string name,string version,uint256 chainId,address verifyingContract)"),keccak256(bytes(nm)),keccak256(bytes(ver)),block.chainid,P));
  address a=vm.addr(G1);address b=vm.addr(G2);
  bytes32 h=keccak256(abi.encodePacked(hex"1901",dom,keccak256(abi.encode(keccak256("Enroll(address wallet,address first,address second,address hana,bool allowHana,uint256 nonce,uint48 deadline)"),W,a,b,POL(P).hana(),false,SAFE(W).nonce(),d))));
  (k,r)=ex(P,0,abi.encodeCall(POL.enroll,(a,b,false,d,sg(G1,h),sg(G2,h))));show("before: enroll two guardians",k,r);emit log_named_address("guardian1",POL(P).guardian1());
  vm.etch(hans,hex"6000");
  (k,r)=ex(P,0,abi.encodeCall(POL.enroll,(a,b,false,d,sg(G1,h),sg(G2,h))));show("hans has code on Base: any wallet transaction",k,r);
  address c=vm.addr(N1);address e=vm.addr(N2);h=POL(P).recoveryDigest(c,e,d);
  bytes memory q=sg(G1,h);
  vm.etch(a,hex"6000");(k,r)=P.call(abi.encodeCall(POL.requestRecovery,(c,e,d,q,sg(G2,h),sg(N1,h),sg(N2,h))));show("guardian 1 has code, today's ecrecover: request a recovery",k,r);
  vm.etch(a,hex"");
  vm.etch(a,hex"631626ba7e60e01b5f5260205ff3");(k,r)=P.call(abi.encodeCall(POL.requestRecovery,(c,e,d,hex"",sg(G2,h),sg(N1,h),sg(N2,h))));show("guardian 1 is a contract that approves by ERC-1271, empty signature",k,r);
  vm.etch(a,hex"");
  vm.prank(a);(k,r)=P.call(abi.encodeCall(POL.requestRecovery,(c,e,d,hex"",sg(G2,h),sg(N1,h),sg(N2,h))));show("guardian 1 sends the call itself, no signature",k,r);
  q[5]^=0x01;(k,r)=P.call(abi.encodeCall(POL.requestRecovery,(c,e,d,q,sg(G2,h),sg(N1,h),sg(N2,h))));show("guardian 1's signature recovers to another address",k,r);

  (k,r)=P.call(abi.encodeCall(POL.requestRecovery,(c,e,d,sg(G1,h),sg(G2,h),sg(N1,h),sg(N2,h))));show("hans has code: guardians request a recovery",k,r);
  (k,r)=P.call(abi.encodeCall(POL.finalizeRecovery,()));show("finalize at once",k,r);
  vm.warp(uint256(d)+7 days+1);
  (k,r)=P.call(abi.encodeCall(POL.finalizeRecovery,()));show("finalize after seven days",k,r);
  address[] memory o=SAFE(W).getOwners();emit log_named_address("owner",o[0]);emit log_named_address("owner",o[1]);emit log_named_uint("exited",POL(P).exited()?1:0);
 }
}
