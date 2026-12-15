# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Cuties sale refuses rate-signed bids if its signer takes real code

Contract: Sale 0x18fc009c58e765f2fc07a9a7a23738bfcd2a2363 · project blockchain-cuties
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x18fc009c58e765f2fc07a9a7a23738bfcd2a2363#code)

Why this severity: Breaks only if the signer moves to real code; an owner can replace the key with setSigner first.

What happens: For a rate-priced lot, the buyer sends a rate signed by the stored signer key, checked with ECDSA. If that key's account takes real code, those bids fail until an owner replaces it. The sale is dormant: the lots read are closed, and an owner can open one with setLot.

What the team can do: Replace the signer with setSigner before moving the signer's account to real code.

Evidence:
- [bid](https://etherscan.io/address/0x18fc009c58e765f2fc07a9a7a23738bfcd2a2363#code) accepts a rate only when ecrecover returns the stored signerAddress; setSigner lets an owner replace it.

# Sentences of What happens

- what-1: This sale sells lots; for a rate-priced lot the buyer sends a rate signed by the stored signer key, checked with ECDSA.  (checks: bid, recover, compare)
- what-2: If the signer's account takes real code, those bids fail until an owner replaces the key; an EIP-7702 delegation keeps working.  (checks: compare, setsigner, owner)

# Other parts and their checks

- evidence-1: checks bid, recover, compare, setsigner
- justification: checks compare, setsigner, owner
- action: checks setsigner, owner, signer
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "blockchain-cuties"}

# The author's checks, as run

- [ok] bid: bid requires the signed rate to be valid
    {"source": "0x18fc009c58e765f2fc07a9a7a23738bfcd2a2363", "file": "Sale.sol", "line": 538, "has": "require(isValidSignature(rate, expireAt, _v, _r, _s));"}
    found: Sale.sol lines 538-538: require(isValidSignature(rate, expireAt, _v, _r, _s));
- [ok] compare: the recovered address must equal the stored signerAddress
    {"source": "0x18fc009c58e765f2fc07a9a7a23738bfcd2a2363", "file": "Sale.sol", "line": 554, "has": "return getSigner(rate, expireAt, _v, _r, _s) == signerAddress;"}
    found: Sale.sol lines 554-554: return getSigner(rate, expireAt, _v, _r, _s) == signerAddress;
- [ok] recover: the signer is recovered with ecrecover
    {"source": "0x18fc009c58e765f2fc07a9a7a23738bfcd2a2363", "file": "Sale.sol", "line": 560, "has": "return ecrecover(msgHash, _v, _r, _s);"}
    found: Sale.sol lines 560-560: return ecrecover(msgHash, _v, _r, _s);
- [ok] setsigner: an owner can replace the signer
    {"source": "0x18fc009c58e765f2fc07a9a7a23738bfcd2a2363", "file": "Sale.sol", "lines": [548, 549], "has": "signerAddress = _newSigner;"}
    found: Sale.sol lines 548-549: function setSigner(address _newSigner) public onlyOwner { signerAddress = _newSigner;
- [ok] owner: the deployer is still an owner at the block
    {"call": "0x18fc009c58e765f2fc07a9a7a23738bfcd2a2363", "fn": "isOwner(address)(bool)", "args": ["0x45f254fd3fef54f3a5a8d601d291f2a5bf9d8d67"], "is": true}
    found: True
- [ok] ownercode: the owner is an account without code
    {"code": "0x45f254fd3fef54f3a5a8d601d291f2a5bf9d8d67", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer: the stored signer at the block
    {"call": "0x18fc009c58e765f2fc07a9a7a23738bfcd2a2363", "fn": "signerAddress()(address)", "is": "0x04ff7c9dcc4b711f5991350b7ca92223f9b148e8"}
    found: 0x04ff7c9dcc4b711f5991350b7ca92223f9b148e8
- [ok] signercode: the signer has no code today
    {"code": "0x04ff7c9dcc4b711f5991350b7ca92223f9b148e8", "is": "empty"}
    found: empty, 0 bytes
- [ok] paused: the sale is not paused
    {"call": "0x18fc009c58e765f2fc07a9a7a23738bfcd2a2363", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] team: the verified source names Blockchain Cuties as the token it sells
    {"source": "0x18fc009c58e765f2fc07a9a7a23738bfcd2a2363", "file": "Sale.sol", "line": 5, "has": "interface BlockchainCutiesERC1155Interface"}
    found: Sale.sol lines 5-5: interface BlockchainCutiesERC1155Interface
