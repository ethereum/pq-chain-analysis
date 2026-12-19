---
id: genai-c3f78f50-rotate-signer-before-migrating
format: 2
title: GEN AI presale signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Presale mints stop if the signer moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3f78f50222b3cab2ed2f73d07ed28131d1ebaa3'
  name: GenAI
  label: 'GEN AI: GENAI Token'
  code: verified
  code_url: https://etherscan.io/address/0xc3f78f50222b3cab2ed2f73d07ed28131d1ebaa3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb8c2a8ca44e96d970802dfd9261662c81c17f47d'
value:
  usd: 3429
  whose: operator
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Set a new signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: compare
  source: '0xc3f78f50222b3cab2ed2f73d07ed28131d1ebaa3'
  file: contracts/GenAI.sol
  line: 27
  has: require(_signerAddress == recoverAddress(msg.sender, freeMint, signature), "user cannot mint");
  says: presale mints require the recovered address to be the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xc3f78f50222b3cab2ed2f73d07ed28131d1ebaa3'
  file: contracts/GenAI.sol
  line: 103
  has: return ECDSA.recover(_hash(account, freeMint), signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc3f78f50222b3cab2ed2f73d07ed28131d1ebaa3'
  file: contracts/GenAI.sol
  lines:
  - 131
  - 133
  has: function setSignerAddress(address signerAddress) external onlyOwner {
  says: the owner can store a new signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0xc3f78f50222b3cab2ed2f73d07ed28131d1ebaa3'
  file: contracts/GenAI.sol
  lines:
  - 135
  - 136
  has: function withdrawAll() external onlyOwner {
  says: the contract's ETH is withdrawn by the owner alone
  for:
  - whose
- id: owner
  call: '0xc3f78f50222b3cab2ed2f73d07ed28131d1ebaa3'
  fn: owner()(address)
  is: '0xb8c2a8ca44e96d970802dfd9261662c81c17f47d'
  says: the owner, who can replace the signer, is a live address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0xc3f78f50222b3cab2ed2f73d07ed28131d1ebaa3'
  slot: 11
  is: '0x0000000000000000000000003115fef0931af890bd4e600fd5f19591430663c1'
  says: the stored signer is 0x3115fef0931af890bd4e600fd5f19591430663c1
  for:
  - what
- id: presale
  call: '0xc3f78f50222b3cab2ed2f73d07ed28131d1ebaa3'
  fn: hasPreSaleStarted()(bool)
  is: true
  says: the signed presale is open at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c3f78f50, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GEN AI (verified): both presale mints need a voucher signed by the signer in slot 11 (plain ecrecover,
    no ERC-1271); the owner (no code) can replace it with setSignerAddress. Presale open, public sale closed. Re-rated
    from LOW to INFORMATIONAL PQ-17; the 1.9 ETH only the owner withdraws (operator). The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Presale mints require ECDSA recovery to equal the owner-replaceable stored signer (lines 27, 103, 131-133), all checks pass at the block, and INFORMATIONAL PQ-17 migration-notice with liveness impact and a rotate-first action follows the rules."
  claims: "93733e9940f74f8e7c71062096d383929d376c14ba6fbaa96c52c70fb2a30db9"
related: []
---

## What happens

This NFT's presale mints need a voucher signed by one stored signer key, checked with ECDSA; the presale is open at this block. If that signer's account moves to real code, every voucher is refused; an EIP-7702 delegation keeps working. The owner can replace the signer.

## Evidence

- [validSignature](https://etherscan.io/address/0xc3f78f50222b3cab2ed2f73d07ed28131d1ebaa3#code) requires the ECDSA-recovered address to equal the stored signer.
- [setSignerAddress](https://etherscan.io/address/0xc3f78f50222b3cab2ed2f73d07ed28131d1ebaa3#code) lets the owner store a new signer.

## Reviewer notes

### Mechanism

freePreSaleMint and preSaleMint (GenAI.sol lines 65-87) carry the validSignature modifier (line 27), which requires _signerAddress to equal recoverAddress(msg.sender, freeMint, signature); recoverAddress (line 103) calls OpenZeppelin 3.4 ECDSA.recover, a plain ecrecover with all gas (ECDSA.sol line 67). _signerAddress is storage slot 11, 0x3115fef0931af890bd4e600fd5f19591430663c1, an account with no code at the block. setSignerAddress (lines 131-133) is onlyOwner; the owner is 0xb8c2a8ca44e96d970802dfd9261662c81c17f47d, an account with no code. hasPreSaleStarted is true at the block; hasSaleStarted is false, so the public mint is closed until the owner toggles it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: validSignature compares the ECDSA-recovered address only (line 27, ECDSA.sol line 67).
- Ruled out: a fixed gas amount: the recovery is the ecrecover builtin with all gas.
- Ruled out: a direct path for the buyer: the voucher is the signer's, not the buyer's; the public mint(quantity) is closed while hasSaleStarted is false, and the owner can mint directly (lines 33-35).
- Ruled out: the owner's ETH exit: withdrawAll sends the balance to the owner with send (2,300 gas, line 136), but the owner can transferOwnership to another address before migrating, so it is not locked by itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
