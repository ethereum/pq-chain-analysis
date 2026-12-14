---
id: boredstrategy-0ebb7b41-signed-shortcut-lost
format: 2
title: BoredStrategy holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still set the allowance with
  approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ebb7b413e55f6b56a457dc2e939f2815baf8aae'
  name: BoredStrategy
  code: bytecode
  code_url: https://etherscan.io/address/0x0ebb7b413e55f6b56a457dc2e939f2815baf8aae#code
  copies: 4
  family: 5849b40fa9d638d40833a237c04ec1c0
  upgradeable: 'no'
  admin: '0x0b0ea894536ebce7621c0c4ee73e6034529d74ab'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve directly instead of signing a permit.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x0ebb7b413e55f6b56a457dc2e939f2815baf8aae'
  has: 5f60015afa8c3d51146138535763ddafbaef
  says: the code calls the ecrecover precompile with all gas and reverts with InvalidPermit (0xddafbaef) when the
    result differs from a stack value
  for:
  - evidence-1
  - justification
  - what
- id: permitsel
  selector: '0x0ebb7b413e55f6b56a457dc2e939f2815baf8aae'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit selector
  for:
  - evidence-1
  - what
- id: permitslot
  bytecode: '0x0ebb7b413e55f6b56a457dc2e939f2815baf8aae'
  has: 6303faf4f960a51b
  says: the code builds an allowance slot key from seed 0x03faf4f9 shifted by 165 bits
  for:
  - what
- id: approve
  bytecode: '0x0ebb7b413e55f6b56a457dc2e939f2815baf8aae'
  has: 82602052637f5e9f20600c52335f52816034600c2055
  says: the code stores a value in an allowance slot keyed by the caller (seed 0x7f5e9f20)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approvesel
  selector: '0x0ebb7b413e55f6b56a457dc2e939f2815baf8aae'
  fn: approve(address,uint256)
  says: the code has the approve selector
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0x0ebb7b413e55f6b56a457dc2e939f2815baf8aae'
  fn: name()(string)
  args: []
  is: BoredStrategy
  says: name() returns BoredStrategy
  for:
  - name
- id: quiet
  logs: '0x0ebb7b413e55f6b56a457dc2e939f2815baf8aae'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26437000
  to: 26438999
  count: 0
  says: the address emitted no Transfer event in blocks 26,437,000 to 26,438,999
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0ebb7b41, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: BoredStrategy permit is ECDSA-only, approve open. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "7788399be219774c19fd4fa21c21e611672f97098012dff0b7cba3c0797f99ee"
related: []
---

## What happens

BoredStrategy's permit sets an allowance only when an ECDSA signature recovers to the holder named in the call. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. It logged no transfer in the 2,000 blocks before the block read.

## Evidence

- [permit](https://etherscan.io/address/0x0ebb7b413e55f6b56a457dc2e939f2815baf8aae#code) recovers the signer with ecrecover and reverts with InvalidPermit unless it is the holder named in the call.
- [approve](https://etherscan.io/address/0x0ebb7b413e55f6b56a457dc2e939f2815baf8aae#code) writes the caller's allowance for the spender without a signature.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode (code hash 0xe4977a038cd9c60bc96fed12c69bfe9223ee24a8612ec34b8b5db8c115571583, as in the dossier). permit (0xd505accf) first refuses a non-maximal allowance for Permit2, then the deadline (PermitExpired), builds the EIP-712 digest with the holder's nonce (slot seed 0x383775081901), calls the ecrecover precompile with all remaining gas, and reverts with InvalidPermit (0xddafbaef) unless the recovered address equals the holder argument. On success it writes the allowance slot (seed 0x03faf4f9 shifted by 165 bits, the same slot as approve's 0x7f5e9f20 seed shifted by 160) and emits Approval. approve (0x095ea7b3) writes the same allowance keyed by CALLER and emits Approval, with no signature. Under EIP-8151 a holder whose account has real code no longer recovers, so permit reverts for it; approve from that account is unaffected.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: after the recovery permit compares and reverts with InvalidPermit, with no call to the holder; isValidSignature here answers for the contract's own Seaport listings, not for holders.
- Ruled out: a fixed gas amount: the recovery passes GAS to the precompile (5f60015afa).
- Ruled out: a rated issue: permit checks the signature in the same call that uses it, so no other party holds a signature checked later; the dossier lists no replays.
- Ruled out: other copies: the dossier names three more addresses with this code but lists none; this card covers only this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
