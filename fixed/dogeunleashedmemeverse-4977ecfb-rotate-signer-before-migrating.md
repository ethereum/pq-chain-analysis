---
id: dogeunleashedmemeverse-4977ecfb-rotate-signer-before-migrating
format: 2
title: Presale minting stops if its signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Presale minting stops if the signer moves to real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4977ecfb3f4e8699e8b4a102be67b7ca46147124'
  name: DogeUnleashedMemeverse
  code: verified
  code_url: https://etherscan.io/address/0x4977ecfb3f4e8699e8b4a102be67b7ca46147124#code
  copies: 2
  family: c53b231beed4b378eadcd997f774c5bf
  upgradeable: 'no'
  admin: '0xdbc3b772a84136affc28f5efe3094ba351586d51'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have the owner call setPresaleSignerAddress with a new key before the presale signer's account moves to
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x4977ecfb3f4e8699e8b4a102be67b7ca46147124'
  file: DogeUnleashedMemeverse.sol
  says: the presale signature is recovered with ECDSA and compared with the stored presale signer
  line: 561
  has: _messageHash.toEthSignedMessageHash().recover(_signature);
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x4977ecfb3f4e8699e8b4a102be67b7ca46147124'
  file: DogeUnleashedMemeverse.sol
  says: presaleMint requires that signature check to pass before it mints
  line: 611
  has: verifySignerAddress(_messageHash, _signature),
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x4977ecfb3f4e8699e8b4a102be67b7ca46147124'
  file: DogeUnleashedMemeverse.sol
  says: setPresaleSignerAddress replaces the stored presale signer
  lines:
  - 444
  - 448
  has: presaleSignerAddress = _presaleSignerAddress;
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-owner
  source: '0x4977ecfb3f4e8699e8b4a102be67b7ca46147124'
  file: DogeUnleashedMemeverse.sol
  says: setPresaleSignerAddress can be called by the owner
  lines:
  - 444
  - 446
  has: ) external onlyOwner {
  for:
  - action
  - evidence-2
  - justification
  - what
- id: switch
  source: '0x4977ecfb3f4e8699e8b4a102be67b7ca46147124'
  file: DogeUnleashedMemeverse.sol
  says: the owner switches the presale of a token id on or off
  lines:
  - 454
  - 457
  has: ) external onlyOwner {
  for:
  - what
- id: owner-call
  call: '0x4977ecfb3f4e8699e8b4a102be67b7ca46147124'
  fn: owner()(address)
  is: '0xdbc3b772a84136affc28f5efe3094ba351586d51'
  says: the owner is this account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xdbc3b772a84136affc28f5efe3094ba351586d51'
  min: 1
  says: the owner account has sent transactions, so it is in use
  for:
  - action
  - evidence-2
  - justification
- id: signer-slot
  storage: '0x4977ecfb3f4e8699e8b4a102be67b7ca46147124'
  slot: '0x9'
  is: '0x0000000000000000000000008121ac16fac005e49c3a364e0771990a1ca706a3'
  says: the stored presale signer is this address
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x8121ac16fac005e49c3a364e0771990a1ca706a3'
  is: empty
  says: the presale signer account has no code at the block
  for:
  - what
- id: off1
  call: '0x4977ecfb3f4e8699e8b4a102be67b7ca46147124'
  fn: tokenPresaleSaleActive(uint256)(bool)
  args:
  - 1
  is: false
  says: the presale of token id 1 is off
  for:
  - what
- id: off2
  call: '0x4977ecfb3f4e8699e8b4a102be67b7ca46147124'
  fn: tokenPresaleSaleActive(uint256)(bool)
  args:
  - 2
  is: false
  says: the presale of token id 2 is off
  for:
  - what
- id: off3
  call: '0x4977ecfb3f4e8699e8b4a102be67b7ca46147124'
  fn: tokenPresaleSaleActive(uint256)(bool)
  args:
  - 3
  is: false
  says: the presale of token id 3 is off
  for:
  - what
- id: off4
  call: '0x4977ecfb3f4e8699e8b4a102be67b7ca46147124'
  fn: tokenPresaleSaleActive(uint256)(bool)
  args:
  - 4
  is: false
  says: the presale of token id 4 is off
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-4977ecfb, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Presale minting stops if its signer''s account moves to real code. Its presale mint works only for
    a minter whose message the stored presale signer key signed with ECDSA. If that signer''s account moves to real
    code it stops counting; an EIP-7702 delegation keeps working. The presale is off for token ids 1 to 4 now; the
    owner can switch it on and replace the signer. Have the owner call setPresaleSignerAddress with a new key before
    the presale signer''s account moves to INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.
    Reader (overnight rule): whose set to null (no check shows whose money it is).'
related: []
---

## What happens

Its presale mint works only for a minter whose message the stored presale signer key signed with ECDSA. If that signer's account moves to real code it stops counting; an EIP-7702 delegation keeps working. The presale is off for token ids 1 to 4 now; the owner can switch it on and replace the signer.

## Evidence

- [verifySignerAddress](https://etherscan.io/address/0x4977ecfb3f4e8699e8b4a102be67b7ca46147124#code) recovers the presale signature with ECDSA and compares it with the stored signer.
- [setPresaleSignerAddress](https://etherscan.io/address/0x4977ecfb3f4e8699e8b4a102be67b7ca46147124#code) lets the owner, an account in use, replace the signer key.

## Reviewer notes

### Mechanism

presaleMint (lines 567-625) requires verifySignerAddress (555-562), which recovers the signature with OpenZeppelin ECDSA over the eth-signed hash and compares it with presaleSignerAddress (slot 9, declared line 29, 0x8121...). setPresaleSignerAddress (444-449) is onlyOwner and replaces it; the owner is an EOA with 17 transactions. Presale is gated by tokenPresaleSaleActive, set by the owner (setTokenPresaleState, 454-457).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 path: verifySignerAddress has none (lines 555-562), the recovered address is compared directly.
- Ruled out: key unset: slot 9 holds 0x8121...; that EOA has no code and nonce 0 at the block, so it is a live key that never sent a transaction.
- Ruled out: path closed for good: presale is off for token ids 1 to 4 but the owner is a live EOA and setTokenPresaleState can switch it on.
- Ruled out: direct path: mintToken (347+) needs no signature but is off for token ids 1 to 4 too.
- Ruled out: breaks by itself: the code gives ecrecover no fixed gas (OpenZeppelin ECDSA.recover); no replay in the dossier.
- Ruled out: holder of the signer key is not shown by any read; the action goes to the owner who can replace it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
