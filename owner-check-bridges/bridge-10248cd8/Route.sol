// SPDX-License-Identifier: MIT
pragma solidity >=0.8.20;
interface IBridge { function release(address token,address to,uint256 amount,uint32 id,bytes memory sig) external; function transferOwnership(address) external; function owner() external view returns (address); }
// D: the code the fresh signer K delegates to for one transaction (EIP-7702). Every call to the bridge then has msg.sender == K.
contract OneShot {
    function go(IBridge b,address token,address to,uint256 amount,uint32 id,bytes memory sig,address back) external {
        b.release(token,to,amount,id,sig);
        b.transferOwnership(back);
    }
}
// C: the new owner of the bridge. Its check stands in for a post-quantum verifier: a commitment it opens with a preimage.
contract NewOwner {
    IBridge immutable b; OneShot immutable d; bytes32 public commitment;
    constructor(IBridge _b, OneShot _d, bytes32 c){ b=_b; d=_d; commitment=c; }
    function pay(bytes calldata proof,address k,address token,address to,uint256 amount,uint32 id,bytes calldata sig,bytes32 next) external {
        require(keccak256(proof)==commitment,"stand-in PQ check failed"); commitment=next;
        b.transferOwnership(k);
        (bool ok,bytes memory r)=k.call(abi.encodeCall(OneShot.go,(b,token,to,amount,id,sig,address(this))));
        require(ok,string(r)); require(b.owner()==address(this),"ownership did not return");
    }
}
