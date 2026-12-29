---
id: thetwoboys-053172d4-rotate-signer-before-migrating
format: 2
title: TheTwoBoys mint key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: The mint is dormant; if reopened, it breaks only when its key takes real code, and the owner can
  replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131'
  name: TheTwoBoys
  code: verified
  code_url: https://etherscan.io/address/0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131#code
  copies: 2
  family: 2752e7b82f0df8ef05289adb03a66013
  admin: '0x35f9158c7fce393f7ff100a03b0cdaaa79fc456b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the mint signing key with setSignatureVerifier before its account moves to real code, if the mint
  is reopened.
evidence_level: source
checks:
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
  - evidence-2
  - justification
  - what
- id: reopen
  source: '0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131'
  file: contracts/TheTwoBoys.sol
  lines:
  - 214
  - 216
  has: saleState = MintType.PUBLIC_MINT;
  says: setSaleActive, owner only, opens the sale again
  for:
  - what
- id: verifier
  call: '0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131'
  fn: signatureVerifier()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: no signing key is set at the block
  for:
  - justification
  - what
- id: sale
  call: '0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131'
  fn: saleState()(uint8)
  args: []
  is: '0'
  says: the sale is INACTIVE at the block
  for:
  - justification
  - what
- id: owner
  call: '0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131'
  fn: owner()(address)
  args: []
  is: '0x35f9158c7fce393f7ff100a03b0cdaaa79fc456b'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  nonce: '0x35f9158c7fce393f7ff100a03b0cdaaa79fc456b'
  min: 1295
  says: the owner is a live account that has sent 1,295 transactions
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131'
  fn: isValidSignature(bytes32,bytes)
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
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-053172d4, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TheTwoBoys (verified): the free mint requires an ECDSA signature from signatureVerifier (line
    102), OpenZeppelin ECDSA rejects a zero recovery, no ERC-1271 selector in either form. Dormant at the block
    (verifier zero, sale inactive, 1 of 4,500 minted), but the owner (no code, 1,295 transactions) can set a key
    and reopen the sale. UUPS implementation code, but initialized and used at its own address. Migration notice
    under PQ-17, INFORMATIONAL (re-rated from the study''s LOW). The refuter agreed on every part.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _froopyMint requires recover == signatureVerifier (TheTwoBoys.sol:102), owner-only setSignatureVerifier/setSaleActive; verifier 0 and saleState 0 at block, stated as dormant"
  claims: "9a4c001807eed7e9b0c817ee083e0f000c0431df6cfabed5b661419b9e70878a"
related: []
---

## What happens

TheTwoBoys gives a free NFT mint only to callers whose request is signed with ECDSA by one stored key. The mint is dormant: no key is set and the sale is off, but the owner can set both again. If a key is set and its account later takes real code, mints stop; an EIP-7702 delegation keeps working.

## Evidence

- [_froopyMint](https://etherscan.io/address/0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131#code) reverts unless the signature recovers to the stored signatureVerifier.
- [setSignatureVerifier](https://etherscan.io/address/0x053172d4e4d53e3b6f021cc3213bf1f0f24ed131#code) lets the owner replace the key at any time.

## Reviewer notes

### Mechanism

freeMint (TheTwoBoys.sol, lines 84-92) requires saleState PUBLIC_MINT and calls _froopyMint, which recovers the signature over (sender, nonce, mint type) with OpenZeppelin ECDSA and reverts unless it equals signatureVerifier (line 102), then mints to the caller. At block 26,438,999 signatureVerifier is the zero address and saleState is 0 (INACTIVE); OpenZeppelin's recover reverts on a zero result (ECDSAUpgradeable lines 153-154, 26-27), so no signature mints today. The owner, an EOA with 1,295 transactions, can set a key (setSignatureVerifier, lines 206-211) and reopen the sale (setSaleActive, line 214); the owner can also mint directly without any signature (ownerMint).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a key with real code: the runtime code has neither 0x1626ba7e, its shifted form 0b135d3f, nor 0x20c13b0b.
- Ruled out: an implementation never used on its own: this address was initialized itself (owner set, name THETWOBOYS, token 0 minted to the owner); its EIP-1967 slot is empty, so it is not a proxy.
- Ruled out: a rated issue: the recovery forwards all gas through Solidity's ecrecover; nothing breaks unless a key holder moves to real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
