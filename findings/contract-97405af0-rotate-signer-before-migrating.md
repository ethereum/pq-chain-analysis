---
id: contract-97405af0-rotate-signer-before-migrating
format: 2
title: Token sale claims stop if its signing key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signing key's account takes real code; the owner multisig can then install a new
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x97405af0b849b5ef2d04f464b53480037b214eae'
  code: bytecode
  code_url: https://etherscan.io/address/0x97405af0b849b5ef2d04f464b53480037b214eae#code
  copies: 6
  family: b49b28c5fc617c2fe191e314610e2895
  upgradeable: 'no'
  admin: '0x77cc5c8f73dc5f9d4d4b43a3844557c1c9065b72'
value:
  usd: 356
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setNewSigner from the owner multisig before the signing key's account moves to real
  code.
evidence_level: bytecode
checks:
- id: cmp-claim
  bytecode: '0x97405af0b849b5ef2d04f464b53480037b214eae'
  has: 6004549091506001600160a01b0316612ecc82866135cd565b6001600160a01b031614
  says: the address recovered from the signature is compared with the signer stored in slot 4
  for:
  - evidence-2
  - justification
  - what
- id: setter
  bytecode: '0x97405af0b849b5ef2d04f464b53480037b214eae'
  has: 600480546001600160a01b0319166001600160a01b0392909216919091179055
  says: setNewSigner writes the new signer into slot 4 after checking it is new and non-zero
  for:
  - action
  - evidence-2
  - justification
- id: only-owner
  bytecode: '0x97405af0b849b5ef2d04f464b53480037b214eae'
  has: 5b610ce4612e02565b6001600160a01b0316610cf5611d9a565b6001600160a01b031614
  says: setNewSigner first requires the caller to be the owner stored in slot 0
  for:
  - action
  - justification
- id: sel-setter
  selector: '0x97405af0b849b5ef2d04f464b53480037b214eae'
  fn: setNewSigner(address)
  says: the code has setNewSigner
  for:
  - action
  - evidence-2
- id: no-1271
  bytecode: '0x97405af0b849b5ef2d04f464b53480037b214eae'
  has: 631626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: signer
  call: '0x97405af0b849b5ef2d04f464b53480037b214eae'
  fn: signer()(address)
  is: '0x59cd0470d6600e2a7ff79f4714fa61424bf9a485'
  says: the stored signer key
  for:
  - what
- id: signer-code
  code: '0x59cd0470d6600e2a7ff79f4714fa61424bf9a485'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: owner
  call: '0x97405af0b849b5ef2d04f464b53480037b214eae'
  fn: owner()(address)
  is: '0x77cc5c8f73dc5f9d4d4b43a3844557c1c9065b72'
  says: the owner who can call setNewSigner
  for:
  - action
  - justification
- id: owner-safe
  call: '0x77cc5c8f73dc5f9d4d4b43a3844557c1c9065b72'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner is a multisig that needs three signatures
  for:
  - action
  - justification
- id: close-time
  call: '0x97405af0b849b5ef2d04f464b53480037b214eae'
  fn: closeTime()(uint256)
  is: '1712091600'
  says: the sale closed on 2024-04-02
  for:
  - what
- id: finalized
  call: '0x97405af0b849b5ef2d04f464b53480037b214eae'
  fn: isFinalized()(bool)
  is: 'true'
  says: the sale is finalized
  for:
  - what
- id: unclaimed
  call: '0x97405af0b849b5ef2d04f464b53480037b214eae'
  fn: totalUnclaimed()(uint256)
  is: '11864173833000000000000000'
  says: 11.86 million tokens bought are not yet claimed
  for:
  - what
- id: flash-held
  call: '0xca95a6b21a8101d8e34c153d31dc563ff897ebef'
  fn: balanceOf(address)(uint256)
  args:
  - '0x97405af0b849b5ef2d04f464b53480037b214eae'
  is: '11864173833000000000000000'
  says: the contract holds exactly the unclaimed FLASH tokens
  for:
  - what
- id: claim-tx
  tx: '0xd91a0e38b3fe37aebb80643136009253155214e6ef9d68b3585d41fac621da07'
  to: '0x97405af0b849b5ef2d04f464b53480037b214eae'
  ok: true
  says: a claim succeeded on 2026-10-17
  for:
  - evidence-1
- id: claim-ok
  call: '0x97405af0b849b5ef2d04f464b53480037b214eae'
  from: '0x423d9cf0199bc63fea248b3723fb2ca7dd4e904a'
  data: '0x49e80422000000000000000000000000423d9cf0199bc63fea248b3723fb2ca7dd4e904a0000000000000000000000000000000000000000000006ded8d34f05ccd40000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000412ab970bf9ac7aafa62a615a90f86458ffeec5c59f41e812bfe03a3fa846c3420526172daa07a2e09f558ff9e4dd8dbba36ccd21832138e7864dccc2c4d3506271b00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: that claim's signature is still accepted at the block
  for:
  - evidence-1
  - what
- id: claim-refused
  call: '0x97405af0b849b5ef2d04f464b53480037b214eae'
  from: '0x423d9cf0199bc63fea248b3723fb2ca7dd4e904a'
  data: '0x49e80422000000000000000000000000423d9cf0199bc63fea248b3723fb2ca7dd4e904a0000000000000000000000000000000000000000000006ded8d34f05ccd40000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000412ab970bf9ac7aafa62a615a90f86458ffeec5c59f41e812bfe03a3fa846c3420526172daa07a2e09f558ff9e4dd8dbba36ccd21832138e7864dccc2c4d3506271c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: POOL::NOT_ALLOW_TO_CLAIM
  says: the same claim with a signature that recovers another address is refused
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-97405af0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified FLASH sale claim contract: buyers claim with a signature that must recover to one
    stored signer key; the owner, a 3-of-5 Safe, can put in a new key with setNewSigner: migration notice, INFORMATIONAL
    (PQ-17), down from the study''s LOW. The 11.86M FLASH held equals totalUnclaimed. Bytecode evidence, a candidate;
    the refuter agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim-ok/claim-refused show claims need the stored signer; bytecode shows owner-only setNewSigner; owner is a threshold-3 Safe; closeTime 1712091600 is 2024-04-02"
  claims: "bfb1a277b262df7c0c0f7bef76ed92f886e129a33baf63fd96e1a6201a413724"
related: []
---

## What happens

This token sale closed in April 2024 and still holds its buyers' unclaimed FLASH tokens. A buyer claims with a signature that must recover to one stored signer key. If that key's account takes real code, claims stop until the key is replaced; an EIP-7702 delegation keeps working.

## Evidence

- A [claim on 2026-10-17](https://etherscan.io/tx/0xd91a0e38b3fe37aebb80643136009253155214e6ef9d68b3585d41fac621da07) passes with the signer's signature; the same claim with another signature is refused.
- The [contract's code](https://etherscan.io/address/0x97405af0b849b5ef2d04f464b53480037b214eae#code) compares the recovered address with the stored signer, which setNewSigner replaces.

## Reviewer notes

### Mechanism

The code is unverified; this reading is from its bytecode. claimTokens (0x49e80422) builds a hash of the claim, turns it into an eth_sign message hash (helper at 0x357c), recovers it with OpenZeppelin-style ECDSA (helper at 0x35cd, which calls precompile 0x1 forwarding all gas and reverts with 'ECDSA: invalid signature' on bad s or v), and compares the result with storage slot 4, which signer() returns (bytecode at 0x2eb4 and a second copy of the check at 0x3285 for the other signed paths). A mismatch reverts with POOL::NOT_ALLOW_TO_CLAIM. setNewSigner (0x0f9c5d9e) jumps to 0x0cdc: it requires msg.sender to equal slot 0 (owner), requires the new signer to differ from the current one and be non-zero (POOL::SIGNER_INVALID), and writes slot 4. The owner is a 3-of-5 Safe 1.3.0. The signer 0x59cd…a485 has no code and has never sent a transaction; it is presumed live. The sale window (openTime 2024-04-01, closeTime 2024-04-02) is over and the pool is finalized, but claims continue: the latest, on 2026-10-17, succeeded.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither the final (0x1626ba7e) nor the legacy (0x20c13b0b) isValidSignature selector is pushed anywhere in the code.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile forwards all remaining gas (GAS STATICCALL at 0x38f7), so nothing breaks with nobody migrating.
- Ruled out: a signer already with code: the signer has no code and nonce 0 at the block.
- Ruled out: an unset or unreachable owner: owner() is a live 3-of-5 Safe, so the key can be replaced.
- Ruled out: copies: five other addresses run this code; each has its own signer and state and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
