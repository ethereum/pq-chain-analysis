---
id: contract-11bb50da-rotate-signer-before-migrating
format: 2
title: Red-packet claims stop if the signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop only if the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x11bb50da1ff33cac58844bd13d1d966428c207b0'
  code: bytecode
  code_url: https://etherscan.io/address/0x11bb50da1ff33cac58844bd13d1d966428c207b0#code
  proxy_of: '0xbf6e4c68112ff2070b0c6293976900a1d68a489d'
  copies: 2
  family: efb463bb97589cf80a101ab8b1c30b53
  upgradeable: 'yes'
  admin: '0x9548251949b08521f4397cdfafbb58b50571a2e6'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigner before the signer's account takes real code.
evidence_level: bytecode
checks:
- id: claim-fn
  selector: '0xbf6e4c68112ff2070b0c6293976900a1d68a489d'
  fn: claimRedPacket(bytes32,bytes)
  says: the code has claimRedPacket(bytes32,bytes)
  for:
  - evidence-1
  - what
- id: prefix
  bytecode: '0xbf6e4c68112ff2070b0c6293976900a1d68a489d'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code builds an Ethereum signed-message hash, as ECDSA recovery of a signature does
  for:
  - evidence-1
  - what
- id: invalid
  bytecode: '0xbf6e4c68112ff2070b0c6293976900a1d68a489d'
  has: 496e76616c6964207369676e6174757265
  says: the code has the revert text 'Invalid signature'
  for:
  - evidence-1
  - what
- id: verify-seq
  bytecode: '0xbf6e4c68112ff2070b0c6293976900a1d68a489d'
  has: 5f603860069054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16611d2b611d25856124e7565b8461251a565b73ffffffffffffffffffffffffffffffffffffffff1614
  says: one function loads the stored signer (slot 56, offset 6), recovers an address, and compares them with EQ
  for:
  - evidence-1
  - what
- id: signer
  call: '0x11bb50da1ff33cac58844bd13d1d966428c207b0'
  fn: signer()(address)
  is: '0x973a66e653fe16197994e15bbff9b8ecad30cb7c'
  says: the stored signer
  for:
  - evidence-2
  - justification
  - what
- id: signer-eoa
  code: '0x973a66e653fe16197994e15bbff9b8ecad30cb7c'
  is: empty
  says: the signer's account has no code
  for:
  - evidence-2
- id: no1271
  selector: '0xbf6e4c68112ff2070b0c6293976900a1d68a489d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer contract through ERC-1271
  for:
  - justification
  - what
- id: setter
  selector: '0xbf6e4c68112ff2070b0c6293976900a1d68a489d'
  fn: updateSigner(address)
  says: the code has updateSigner(address)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-only
  call: '0x11bb50da1ff33cac58844bd13d1d966428c207b0'
  fn: updateSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7'
  says: an account that is not the owner is refused by updateSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-ok
  call: '0x11bb50da1ff33cac58844bd13d1d966428c207b0'
  data: '0xa7ecd37e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x9548251949b08521f4397cdfafbb58b50571a2e6'
  is: 0x
  says: the owner's updateSigner call succeeds
  for:
  - action
  - justification
  - what
- id: owner-eoa
  nonce: '0x9548251949b08521f4397cdfafbb58b50571a2e6'
  min: 1
  says: the owner has sent transactions
  for:
  - action
  - what
- id: create-open
  call: '0x11bb50da1ff33cac58844bd13d1d966428c207b0'
  fn: createRedPacket(bytes32,address,uint256,uint32,uint8)(bytes32)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0xEeeeeEeeeEeEeeEeEeEeeEEEeeeeEeeeeeeeEEeE'
  - 1000
  - 1
  - 0
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Incorrect ETH amount
  says: a call from any account reaches the payment check of createRedPacket, not an access check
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
- who: r-11bb50da, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the card does not say the contract looks dormant (0 calls in 90 days, last recovery at
    block 23,625,765 about a year earlier, about $0.76 held); a dormant contract that a live owner could restart
    must state the dormancy (the card was edited after this answer)'
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Red-packet claims stop if the signer''s account takes real code. Anyone can fund a red packet here;
    claiming one needs a signature that the contract recovers with ECDSA and matches to one stored signer key. If
    that key''s account takes real code, claims revert; an EIP-7702 delegation keeps working. The owner can replace
    the key. Replace the signer with updateSigner before the signer''s account takes real code. INFORMATIONAL PQ-17
    (candidate), kept from the old entry. Refuter disagree, objections kept as the reader''s notes, none a failing
    part: what-2: the card does not say the contract looks dormant (0 calls in 90 days, last recovery at block 23,625,765
    about a year earlier, about $0.76 held); a dormant contract that a live owner could restart must state the dormancy.
    Reader (overnight rule): whose set to null (no check shows whose money it is).'
related: []
---

## What happens

Anyone can fund a red packet here; claiming one needs a signature that the contract recovers with ECDSA and matches to one stored signer key. If that key's account takes real code, claims revert; an EIP-7702 delegation keeps working. The owner can replace the key.

## Evidence

- [Code behind the proxy](https://etherscan.io/address/0xbf6e4c68112ff2070b0c6293976900a1d68a489d#code) has claimRedPacket, the signed-message prefix and an "Invalid signature" revert.
- [The proxy](https://etherscan.io/address/0x11bb50da1ff33cac58844bd13d1d966428c207b0#readProxyContract) stores one signer, an account with no code; updateSigner is owner-only.

## Reviewer notes

### Mechanism

Source is unverified; read from bytecode. claimRedPacket (selector 0x64719d54) checks the packet is unexpired and unclaimed, builds a hash over the caller, the packet id and the chain id, and reverts 'Invalid signature' unless the address recovered from the signature (ECDSA with the Ethereum signed-message prefix) equals the signer stored in slot 56, byte offset 6. updateSigner(address) is onlyOwner (OwnableUnauthorizedAccount) and rejects the zero address. The signer is an account with no code that has sent no transaction. Under EIP-8151 ecrecover returns nothing for an account with real code, so every claim would revert until the owner replaces the key.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: the code never asks the signer contract; isValidSignature is absent from the selectors (checked).
- Ruled out: A direct path without a signature: refundExpiredPackets needs no signature but only returns expired funds; not a claim path.
- Ruled out: Gas: the recovery gets all gas (GAS before STATICCALL), so no fixed-gas fault.
- Ruled out: Use: the study's tables show no call in the 90 days to the block; a claim in May 2025 recovered the signer. Not re-checkable here.
- Ruled out: Copies: one more address runs the same code; not read.

### Questions

- The source is unverified and the comparison of the recovered address with the stored signer was traced by hand in bytecode; a second reader should confirm it from a decompile.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
