---
id: contract-b8a4deb1-fabric-robo-airdrop-signer
format: 2
title: Token airdrop trusts one ECDSA signer key to approve every claim
status: candidate
severity: MEDIUM
justification: "One forged key pays out any of its token sent here; a new signer is ECDSA too, so the fix is a new airdrop."
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb8a4deb1c30404555ffeaf30e65b24339abbc2d8'
  code: bytecode
  code_url: https://etherscan.io/address/0xb8a4deb1c30404555ffeaf30e65b24339abbc2d8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1e63183fb2123f0674582a5a2d251e72de0bd8bf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Keep the token out of this contract, or set its trusted signer to an address whose key nobody holds.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xb8a4deb1c30404555ffeaf30e65b24339abbc2d8'
  has: 82805260015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xb8a4deb1c30404555ffeaf30e65b24339abbc2d8'
  has: 5b8580600154169116036106d557
  says: the recovered address is compared with the address in storage slot 1 and the claim jumps to a revert when
    they differ
  for:
  - evidence-1
  - justification
  - what
- id: reject
  bytecode: '0xb8a4deb1c30404555ffeaf30e65b24339abbc2d8'
  has: 5b8587517f8baa579f
  says: the mismatch branch reverts with InvalidSignature()
  for:
  - evidence-1
- id: no-1271
  bytecode: '0xb8a4deb1c30404555ffeaf30e65b24339abbc2d8'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
- id: no-1271-shifted
  bytecode: '0xb8a4deb1c30404555ffeaf30e65b24339abbc2d8'
  has: 0b135d3f
  absent: true
  says: nor through the shifted form of the ERC-1271 selector
  for:
  - evidence-1
- id: message
  bytecode: '0xb8a4deb1c30404555ffeaf30e65b24339abbc2d8'
  has: 3360601b81528560348401528c60548401527fffffffffffffffffffffffffffffffffffffffff0000000000000000000000008960601b166074840152466088840152
  says: the signed message packs the caller, two numbers, the recipient and the chain id
  for:
  - what
- id: root
  bytecode: '0xb8a4deb1c30404555ffeaf30e65b24339abbc2d8'
  has: 7ff44be381119d4505a0a8d929f8fdfe6b6362922485ced85f278889ea8734f30e
  says: the Merkle root is a constant in the code
  for:
  - what
- id: leaf
  bytecode: '0xb8a4deb1c30404555ffeaf30e65b24339abbc2d8'
  has: 3582526024358782015286815261051d
  says: the leaf is abi.encode of the first two calldata words only, hashed in the code the claim shares; the caller
    is not in it
  for:
  - what
- id: claimed-by-caller
  bytecode: '0xb8a4deb1c30404555ffeaf30e65b24339abbc2d8'
  has: 335f5260209d8e5260ff8a5f20541661072957
  says: the already-claimed flag is read from mapping slot 2 keyed by the caller
  for:
  - what
- id: token-transfer
  bytecode: '0xb8a4deb1c30404555ffeaf30e65b24339abbc2d8'
  has: 7f00000000000000000000000032b4d049fe4c888d2b92eecaf729f44df6b1f36e165af1
  says: the claim calls transfer on the token fixed in the code
  for:
  - justification
  - what
- id: setter
  bytecode: '0xb8a4deb1c30404555ffeaf30e65b24339abbc2d8'
  has: 610eb8565b73ffffffffffffffffffffffffffffffffffffffff80921692831561085d575050600154827fffffffffffffffffffffffff0000000000000000000000000000000000000000821617600155
  says: updateTrustedSigner passes the owner check and writes a nonzero address into slot 1
  for:
  - action
  - evidence-2
  - justification
- id: only-owner
  bytecode: '0xb8a4deb1c30404555ffeaf30e65b24339abbc2d8'
  has: 5b73ffffffffffffffffffffffffffffffffffffffff5f54163303610ed857
  says: the owner check compares the caller with storage slot 0
  for:
  - evidence-2
- id: sel-setter
  selector: '0xb8a4deb1c30404555ffeaf30e65b24339abbc2d8'
  fn: updateTrustedSigner(address)
  says: the code exposes updateTrustedSigner
  for:
  - evidence-2
- id: sel-withdraw
  selector: '0xb8a4deb1c30404555ffeaf30e65b24339abbc2d8'
  fn: withdrawRemainingTokens(address)
  says: the code exposes withdrawRemainingTokens
  for:
  - evidence-2
- id: sel-emergency
  selector: '0xb8a4deb1c30404555ffeaf30e65b24339abbc2d8'
  fn: emergencyWithdraw(address,address)
  says: the code exposes emergencyWithdraw for any token
  for:
  - evidence-2
- id: signer
  call: '0xb8a4deb1c30404555ffeaf30e65b24339abbc2d8'
  fn: trustedSigner()(address)
  is: '0x10f0ccfdcf78a4cbbe7580e0427c23b7c8abcf19'
  says: the stored signer at the block
  for:
  - what
- id: signer-code
  code: '0x10f0ccfdcf78a4cbbe7580e0427c23b7c8abcf19'
  is: empty
  says: the signer account has no code, so its key signs claims today
  for:
  - what
- id: owner
  call: '0xb8a4deb1c30404555ffeaf30e65b24339abbc2d8'
  fn: owner()(address)
  is: '0x1e63183fb2123f0674582a5a2d251e72de0bd8bf'
  says: the owner at the block, who can replace the signer and withdraw tokens
  for:
  - action
  - evidence-2
  - justification
- id: balance
  call: '0x32b4d049fe4c888d2b92eecaf729f44df6b1f36e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb8a4deb1c30404555ffeaf30e65b24339abbc2d8'
  is: 0
  says: the contract holds none of the token the claim pays, so a claim's transfer cannot pay at the block
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review07 (registry review)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: r-b8a4deb1, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Kept at LOW PQ-4 (candidate): Airdrop claims trust one signer key the owner can replace; dormant
    at the block (the contract holds 0 of its token). The refuter agreed; after its answer (kept as refute-before-edit.json)
    the row''s issue was set to the existing card''s id so it files over the first-study candidate at the same block;
    the card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ecrecover against slot-1 signer with no ERC-1271, owner-only setter; node reads give an EOA signer and 0 token balance, so the path is dormant as stated"
  claims: "46d291cd22d68a75f53ac7d4d33bba3addb46dfbecd0c5077f753848f6f55e61"
related: []
---

## What happens

This contract pays out a token airdrop: a claim needs a Merkle proof against a fixed list and an ECDSA signature from one stored signer key. A quantum attacker who forges that key could pay out all of the token it holds; it holds none at the block, so claims are dormant until some is sent.

## Evidence

- The [code](https://etherscan.io/address/0xb8a4deb1c30404555ffeaf30e65b24339abbc2d8#code) (unverified) recovers the claim signature with ECDSA, requires the stored signer, and has no ERC-1271 path.
- It holds 0 of the [token](https://etherscan.io/token/0x32b4d049fe4c888d2b92eecaf729f44df6b1f36e?a=0xb8a4deb1c30404555ffeaf30e65b24339abbc2d8) it pays; the owner can replace the signer and withdraw.

## Reviewer notes

### Mechanism

The claim function (selector 0x877634db; args: a number, an amount, a recipient, a proof, a signature) takes a reentrancy lock, requires a nonzero recipient and that the caller has not claimed, then hashes abi.encodePacked(caller, number, amount, recipient, chainid) with the eth_sign prefix, recovers it with ECDSA (65-byte signatures, low s) through the precompile and reverts with InvalidSignature unless it equals slot 1 (trustedSigner). The Merkle leaf is keccak256(abi.encode(number, amount)), checked against a root fixed in the code; the caller is not in the leaf and claimed is keyed by caller. It then marks the caller, transfers the amount of the token fixed in the code to the recipient, and emits Claimed. updateTrustedSigner (owner only, nonzero) replaces slot 1; withdrawRemainingTokens and emergencyWithdraw (owner only) send a token balance out. No pause, deadline or cap: the token balance is the only limit. Rated MEDIUM (exposure rubric, step 3): the code can't change, so claims need a new deployment. The owner naming a dead signer or withdrawing the tokens stops the claims too.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: neither 0x1626ba7e nor its shifted form is in the code.
- Ruled out: a proxy: the code has no delegatecall and the address runs it itself, with its own owner and signer set.
- Ruled out: under EIP-8151, claims would also stop if the signer key holder moved to real code (an EIP-7702 delegation keeps working); that is a migration notice, not this card.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: LOW to MEDIUM at step 3 (#5908): LOW had rested on holding no tokens at the block.
