// SPDX-License-Identifier: MIT
pragma solidity >=0.8.20;
interface IBM { function pullFromBridge(address collection,uint256 tokenId,string memory srcChain,string memory srcAddress,bytes memory signature,bool takeFee) external payable; function transferOwnership(address) external; function owner() external view returns (address); }
interface INFT { function transferFrom(address from,address to,uint256 id) external; }
// D: the code the fresh signer K delegates to for one transaction (EIP-7702). Every call from K then has msg.sender == K,
// which is what the signatures name. It pulls the held NFTs, forwards them, and hands ownership back.
contract OneShot {
    function go(IBM b,address[] calldata cols,address[] calldata nfts,uint256[] calldata ids,bytes[] calldata sigs,address to,address back) external {
        for (uint i; i < ids.length; i++) {
            b.pullFromBridge(cols[i], ids[i], "", "", sigs[i], false);
            INFT(nfts[i]).transferFrom(address(this), to, ids[i]);
        }
        b.transferOwnership(back);
    }
}
// C: the new owner of the manager. Its check stands in for a post-quantum verifier: a commitment it opens with a preimage.
contract NewOwner {
    IBM immutable b; bytes32 public commitment;
    constructor(IBM _b, bytes32 c){ b=_b; commitment=c; }
    function pay(bytes calldata proof,address k,bytes calldata goData,bytes32 next) external {
        require(keccak256(proof)==commitment,"stand-in PQ check failed"); commitment=next;
        b.transferOwnership(k);
        (bool ok,bytes memory r)=k.call(goData);
        require(ok,string(r)); require(b.owner()==address(this),"ownership did not return");
    }
}
