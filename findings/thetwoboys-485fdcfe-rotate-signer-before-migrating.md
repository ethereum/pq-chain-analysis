---
id: thetwoboys-485fdcfe-rotate-signer-before-migrating
format: 2
title: TheTwoBoys mint key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: The mint is sold out; if an upgrade reopens it, it breaks only if its key takes real code, which the owner can replace.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x485fdcfe14d4a62044dc7b772b6cf5092a87b85f"
  name: "TheTwoBoys"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x485fdcfe14d4a62044dc7b772b6cf5092a87b85f#code
  proxy_of: "0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x35f9158c7fce393f7ff100a03b0cdaaa79fc456b"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Replace the mint signing key with setSignatureVerifier before its account moves to real code, if an upgrade reopens the mint.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x485fdcfe14d4a62044dc7b772b6cf5092a87b85f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000053172d4e4d53e3b6f021cc3213bf1f0f24ed131'
  says: the proxy runs the TheTwoBoys implementation
  for:
  - what
  - notes
- id: recover
  source: '0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131'
  file: contracts/TheTwoBoys.sol
  line: 102
  has: if(messageHash.recover(_signature) != signatureVerifier) revert UnrecognizeableHash();
  says: the mint reverts unless the ECDSA signature recovers to the stored signatureVerifier
  for:
  - evidence-1
  - justification
  - what
- id: freemint
  source: '0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131'
  file: contracts/TheTwoBoys.sol
  lines:
  - 84
  - 107
  has: _mint(msg.sender, _quantity, "", false);
  says: freeMint goes through the signed check and mints to the caller
  for:
  - what
- id: cap
  source: '0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131'
  file: contracts/TheTwoBoys.sol
  line: 26
  has: uint256 public constant TOTAL_MAX_SUPPLY = 4500 + 1;
  says: the supply cap constant is 4,501, so mints stop once 4,500 exist
  for:
  - evidence-2
  - justification
  - what
- id: cap-guard
  source: '0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131'
  file: contracts/TheTwoBoys.sol
  line: 70
  has: if(!(_totalMinted() + _quantity < TOTAL_MAX_SUPPLY)) revert PurchaseWouldExceedMaxSupply();
  says: every mint reverts once 4,500 tokens have been minted
  for:
  - evidence-2
  - justification
  - what
- id: owner-cap
  source: '0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131'
  file: contracts/TheTwoBoys.sol
  line: 189
  has: underMaxSupply(_numberToMint)
  says: the owner's own mint function is under the same cap
  for:
  - notes
- id: supply
  call: '0x485fdcfe14d4a62044dc7b772b6cf5092a87b85f'
  fn: totalSupply()(uint256)
  args: []
  is: '4500'
  says: 4,500 tokens exist at the block, so at least 4,500 were minted
  for:
  - evidence-3
  - justification
  - what
- id: upgrade
  source: '0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131'
  file: contracts/TheTwoBoys.sol
  line: 224
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: the owner can upgrade the proxy, the only way to reopen the mint
  for:
  - justification
  - what
- id: setter
  source: '0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131'
  file: contracts/TheTwoBoys.sol
  lines:
  - 206
  - 211
  has: signatureVerifier = _signatureVerifier;
  says: setSignatureVerifier, owner only, replaces the signing key
  for:
  - action
  - justification
  - what
- id: verifier
  call: '0x485fdcfe14d4a62044dc7b772b6cf5092a87b85f'
  fn: signatureVerifier()(address)
  args: []
  is: '0x7e7c14a0707f8b17a9838066c897997d43cdf843'
  says: a signing key is set at the block
  for:
  - what
  - notes
- id: verifier-code
  code: '0x7e7c14a0707f8b17a9838066c897997d43cdf843'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - what
  - notes
- id: verifier-nonce
  nonce: '0x7e7c14a0707f8b17a9838066c897997d43cdf843'
  is: 0
  says: the signing key has never sent a transaction
  for:
  - notes
- id: sale
  call: '0x485fdcfe14d4a62044dc7b772b6cf5092a87b85f'
  fn: saleState()(uint8)
  args: []
  is: '0'
  says: the sale is INACTIVE at the block
  for:
  - what
  - notes
- id: owner
  call: '0x485fdcfe14d4a62044dc7b772b6cf5092a87b85f'
  fn: owner()(address)
  args: []
  is: '0x35f9158c7fce393f7ff100a03b0cdaaa79fc456b'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-eoa
  nonce: '0x35f9158c7fce393f7ff100a03b0cdaaa79fc456b'
  min: 1295
  says: the owner is a live account that has sent 1,295 transactions
  for:
  - action
  - justification
- id: no1271
  bytecode: '0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 path
  for:
  - what
- id: no1271oz
  bytecode: '0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131'
  has: 0b135d3f
  absent: true
  says: the code has no shifted ERC-1271 selector either
  for:
  - what
sources:
- study: eip-8151-impact
  who: "skylenet:T-01a262f8"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks read line 102 (recover != signatureVerifier), cap line 26/70 on every mint path, totalSupply 4500, saleState 0, setSignatureVerifier onlyOwner; state stated closed."
  claims: "17e1b2b448efe5109ea61b1f022c5d292d7b443380a02d13a65194518ee27873"
related:
- thetwoboys-053172d4-rotate-signer-before-migrating
---

## What happens

TheTwoBoys gives a free NFT mint only to callers whose request is signed with ECDSA by one stored key. All 4,500 tokens are minted, so the mint stays closed unless the owner upgrades the code. If reopened and the key's account takes real code, mints stop; an EIP-7702 delegation keeps working.

## Evidence

- [_froopyMint](https://etherscan.io/address/0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131#code) reverts unless the signature recovers to the stored signatureVerifier.
- [underMaxSupply](https://etherscan.io/address/0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131#code) caps every mint at a constant 4,500 tokens.
- [totalSupply](https://etherscan.io/address/0x485fdcfe14d4a62044dc7b772b6cf5092a87b85f#readProxyContract) is already 4,500 at the block.

## Reviewer notes

### Mechanism

freeMint (TheTwoBoys.sol, lines 84-92) requires saleState PUBLIC_MINT, a direct call and one mint per wallet, then _froopyMint checks the supply cap (line 70), recovers the signature over (sender, nonce, mint type) with OpenZeppelin ECDSA and reverts unless it equals signatureVerifier (line 102), and mints to the caller. Read through the proxy at block 26,438,999: signatureVerifier is 0x7e7c14a0707f8b17a9838066c897997d43cdf843 (no code, no transaction sent, presumed live), saleState is 0 (INACTIVE) and totalSupply is 4,500. ERC721A's _totalMinted never decreases and is at least totalSupply, so the constant cap TOTAL_MAX_SUPPLY = 4501 (line 26) refuses every mint, the owner's included. The owner (no code, 1,295 transactions) can reopen the sale (setSaleActive, line 214) and replace the key (setSignatureVerifier, lines 206-211), but only an upgrade (_authorizeUpgrade, onlyOwner, line 224) can lift the cap.

### Checks

- Header facts at block 26,438,999: the proxy's EIP-1967 implementation slot holds 0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131, its admin slot is empty (UUPS), and its owner() is 0x35f9158c7fce393f7ff100a03b0cdaaa79fc456b; it holds $0.
- Ruled out: an ERC-1271 path for a key with real code: the implementation code has neither 0x1626ba7e nor its shifted form 0b135d3f.
- Ruled out: a rated issue: the recovery forwards all gas through Solidity's ecrecover; nothing breaks unless the key holder moves to real code.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-11: judgment written from checks re-read at the proxy, modeled on the card of its implementation.
- 2026-12-12: #1971: re-read at the proxy; added the check that the owner's mint is under the same cap; cap check worded as 4,501 constant.
- 2026-12-12: #1971: second reader confirmed after an independent reviewer pass.
