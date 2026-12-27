// SPDX-License-Identifier: MIT
pragma solidity >=0.8.20;
struct SigData { uint8 v; bytes32 r; bytes32 s; }
interface IFomo {
    function addSigner(address) external;
    function renounceSigner() external;
    function isSigner(address) external view returns (bool);
    function withdraw(address token, uint256 amount, uint256 fromChain, bytes32 txhash, SigData calldata signature) external;
}
interface IERC20 { function transfer(address to, uint256 amount) external returns (bool); }
// D: the code the fresh signer K delegates to for one transaction (EIP-7702). Every call K makes then has msg.sender == K,
// which is what the signature names and what the signer-role gates check.
contract OneShot {
    function go(IFomo b, address token, uint256 amount, uint256 fromChain, bytes32 txhash, uint8 v, bytes32 r, bytes32 s, address to) external {
        b.withdraw(token, amount, fromChain, txhash, SigData(v, r, s)); // pays msg.sender == K
        require(IERC20(token).transfer(to, amount), "forward failed");   // K's balance, forwarded to the payee
        b.renounceSigner();                                              // gated on msg.sender == K: K leaves the set
    }
}
// C: the new signer-set member. Its check stands in for a post-quantum verifier: a commitment it opens with a preimage.
contract NewSigner {
    IFomo immutable b; bytes32 public commitment;
    constructor(IFomo _b, bytes32 c) { b = _b; commitment = c; }
    function pay(bytes calldata proof, address k, bytes calldata goData, bytes32 next) external {
        require(keccak256(proof) == commitment, "stand-in PQ check failed"); commitment = next;
        b.addSigner(k);                                   // gated on msg.sender being a signer: C is one
        (bool ok, bytes memory r) = k.call(goData);
        require(ok, string(r));
        require(!b.isSigner(k), "fresh key still a signer");
    }
}
