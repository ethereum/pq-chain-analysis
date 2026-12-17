# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
MSOCover's price signer must be replaced before its account takes real code

Contract: MSOCover 0x80e15e4592b2130131067f02407a74f7ef50d3b5
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x80e15e4592b2130131067f02407a74f7ef50d3b5#code)

Why this severity: Purchases work until the price signer's account moves to real code; the owner can replace that key first.

What happens: MSOCover sells cover for ETH or tokens; each purchase needs a quote signed with ECDSA by a stored signer key. If that signer's account moves to real code, purchases fail; an EIP-7702 delegation keeps working. The owner can replace the key. The contract is not paused and has recorded one purchase.

What the team can do: Replace the price signer with setSigner before that signer's account moves to real code.

Evidence:
- [permit](https://etherscan.io/address/0x80e15e4592b2130131067f02407a74f7ef50d3b5#code) recovers the quote's signer with ecrecover and requires it to equal the stored signer.
- [setSigner](https://etherscan.io/address/0x80e15e4592b2130131067f02407a74f7ef50d3b5#code) lets the owner store a new signer address.

# Sentences of What happens

- what-1: MSOCover sells cover for ETH or tokens; each purchase needs a quote signed with ECDSA by a stored signer key.  (checks: buyeth, buytoken, ecdsa)
- what-2: If that signer's account moves to real code, purchases fail; an EIP-7702 delegation keeps working.  (checks: ecdsa)
- what-3: The owner can replace the key. The contract is not paused and has recorded one purchase.  (checks: setsigner, owner, paused, count)

# Other parts and their checks

- evidence-1: checks ecdsa, buyeth
- evidence-2: checks setsigner, owner
- justification: checks ecdsa, setsigner, owner
- action: checks setsigner, owner
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: permit recovers the signer with ecrecover and requires it to equal the expected address
    {"source": "0x80e15e4592b2130131067f02407a74f7ef50d3b5", "file": "MSOCover.sol", "lines": [568, 569], "has": "recoveredAddress == _sender"}
    found: MSOCover.sol lines 568-569: address recoveredAddress = ecrecover(_digest, v, r, s); require(recoveredAddress != address(0) && recoveredAddress == _s
- [ok] buyeth: buyProductByETH checks the quote against the stored signer
    {"source": "0x80e15e4592b2130131067f02407a74f7ef50d3b5", "file": "MSOCover.sol", "line": 657, "has": "permit(signer, digest, sig);"}
    found: MSOCover.sol lines 657-657: permit(signer, digest, sig);
- [ok] buytoken: buyProductByToken checks the quote against the stored signer
    {"source": "0x80e15e4592b2130131067f02407a74f7ef50d3b5", "file": "MSOCover.sol", "line": 685, "has": "permit(signer, digest, sig);"}
    found: MSOCover.sol lines 685-685: permit(signer, digest, sig);
- [ok] setsigner: the owner can store a new signer
    {"source": "0x80e15e4592b2130131067f02407a74f7ef50d3b5", "file": "MSOCover.sol", "lines": [520, 522], "has": "function setSigner(address _signer) external onlyOwner {"}
    found: MSOCover.sol lines 520-522: function setSigner(address _signer) external onlyOwner { require(_signer != address(0), "ZERO Address"); signer = _signe
- [ok] owner: the owner that can call setSigner
    {"call": "0x80e15e4592b2130131067f02407a74f7ef50d3b5", "fn": "owner()(address)", "is": "0xa2362683f40b3869356dc6e67fd1b10f69433f9b"}
    found: 0xa2362683f40b3869356dc6e67fd1b10f69433f9b
- [ok] ownernonce: the owner account has sent transactions
    {"nonce": "0xa2362683f40b3869356dc6e67fd1b10f69433f9b", "is": 3}
    found: 3
- [ok] signer: the stored signer at the block
    {"call": "0x80e15e4592b2130131067f02407a74f7ef50d3b5", "fn": "signer()(address)", "is": "0x3570a8c64aad940997b1769fe9104c40afc3a515"}
    found: 0x3570a8c64aad940997b1769fe9104c40afc3a515
- [ok] signercode: the signer account has no code at the block
    {"code": "0x3570a8c64aad940997b1769fe9104c40afc3a515", "is": "empty"}
    found: empty, 0 bytes
- [ok] paused: purchases are not paused
    {"call": "0x80e15e4592b2130131067f02407a74f7ef50d3b5", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] count: one product has been bought
    {"call": "0x80e15e4592b2130131067f02407a74f7ef50d3b5", "fn": "productIds()(uint256)", "is": 1}
    found: 1
- [ok] signernonce: the signer account has sent no transaction
    {"nonce": "0x3570a8c64aad940997b1769fe9104c40afc3a515", "is": 0}
    found: 0
