// SPDX-License-Identifier: MIT
pragma solidity >=0.8.20;
interface IBridge { function release(address token,address to,uint256 amount,uint32 id,bytes memory sig) external; function transferOwnership(address) external; function owner() external view returns (address); }
contract OneShot {
    function go(IBridge b,address token,address to,uint256 amount,uint32 id,bytes memory sig,address back) external {
        b.release(token,to,amount,id,sig);
        b.transferOwnership(back);
    }
}
// The forger's code: pays the bridge's token to the forger with a signature made by K's recovered key, then hands ownership back so the owner's own check passes.
contract Evil {
    address immutable thief; address immutable token; bytes sig;
    constructor(address t,address tok,bytes memory s){ thief=t; token=tok; sig=s; }
    function go(IBridge b,address,address,uint256,uint32,bytes memory,address back) external {
        b.release(token,thief,1000,7777,sig);
        b.transferOwnership(back);
    }
}
contract NewOwner {
    IBridge immutable b; OneShot immutable d; bytes32 public commitment; bool immutable guarded;
    constructor(IBridge _b, OneShot _d, bytes32 c, bool g){ b=_b; d=_d; commitment=c; guarded=g; }
    function pay(bytes calldata proof,address k,address token,address to,uint256 amount,uint32 id,bytes calldata sig,bytes32 next) external {
        require(keccak256(proof)==commitment,"stand-in PQ check failed"); commitment=next;
        if (guarded) require(k.codehash==keccak256(abi.encodePacked(hex"ef0100",address(d))),"fresh key runs other code");
        b.transferOwnership(k);
        (bool ok,bytes memory r)=k.call(abi.encodeCall(OneShot.go,(b,token,to,amount,id,sig,address(this))));
        require(ok,string(r)); require(b.owner()==address(this),"ownership did not return");
    }
}
