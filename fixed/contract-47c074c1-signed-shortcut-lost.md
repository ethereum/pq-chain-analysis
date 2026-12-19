---
id: contract-47c074c1-signed-shortcut-lost
format: 2
title: Owner's gasless signed call is lost if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The owner's signed relayed call stops counting once its account has real code; the direct owner call
  remains.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x47c074c1fb0851542c3b727d355e8a3e88a276ca'
  code: bytecode
  code_url: https://etherscan.io/address/0x47c074c1fb0851542c3b727d355e8a3e88a276ca#code
  copies: 2
  family: db5ab20da0067160f5a6e6a12b8056de
  upgradeable: 'no'
  admin: '0x47f724eb0dc1288a3e1ba852a8f067ad8705d113'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call deployAndSweep from the owner account, not the signed path, once that account takes real code.
evidence_level: bytecode
checks:
- id: owner
  call: '0x47c074c1fb0851542c3b727d355e8a3e88a276ca'
  fn: owner()(address)
  is: '0x47f724eb0dc1288a3e1ba852a8f067ad8705d113'
  says: the stored owner is this EOA
  for:
  - justification
  - what
- id: owner-eoa
  code: '0x47f724eb0dc1288a3e1ba852a8f067ad8705d113'
  is: empty
  says: the owner account holds no code at the block, so it signs today
  for:
  - what
- id: paused
  call: '0x47c074c1fb0851542c3b727d355e8a3e88a276ca'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: direct-gate
  call: '0x47c074c1fb0851542c3b727d355e8a3e88a276ca'
  fn: deployAndSweep(bytes32,address,address,uint256,address,uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  - 0
  - '0x0000000000000000000000000000000000000001'
  - 0
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa7'
  says: a direct call from a non-owner reverts OwnableUnauthorizedAccount, so the direct function is owner-gated
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-tx
  tx: '0xfde5403caf825c8ef4b78f989cd710661fcaf26a0dd441fa1f27e89e7dfa39fa'
  to: '0x47c074c1fb0851542c3b727d355e8a3e88a276ca'
  ok: true
  says: the owner sent deployAndSweep (0x41a16936) itself and it succeeded
  for:
  - action
  - evidence-1
- id: bad-sig
  call: '0x47c074c1fb0851542c3b727d355e8a3e88a276ca'
  fn: deployAndSweepRelayed(bytes32,address,address,uint256,address,uint256,bytes)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  - 0
  - '0x0000000000000000000000000000000000000001'
  - 0
  - '0x6673ffad2147741f04772b6f921f0ba6af0c1e77fc439e65c36dedf4092e88984c1a971652e0ada880120ef8025e709fff2080c4a39aae068d12eed009b68c891c'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x8baa579f'
  says: a valid ECDSA signature from another key recovers an address that is not the owner and reverts InvalidSignature
  for:
  - evidence-2
  - justification
  - what
- id: recover
  bytecode: '0x47c074c1fb0851542c3b727d355e8a3e88a276ca'
  has: 019060a0016020604051602081039080840390855afa158015610a70573d
  says: the signature is recovered with a staticcall to the precompile that forwards all gas
  for:
  - evidence-2
  - justification
  - what
- id: clone
  bytecode: '0x47c074c1fb0851542c3b727d355e8a3e88a276ca'
  has: 3d602d80600a3d3981f3363d3d373d3d3d363d73
  says: the code builds a minimal-proxy clone
  for:
  - what
- id: sweep
  selector: '0x47c074c1fb0851542c3b727d355e8a3e88a276ca'
  fn: sweep(address,address,uint256)
  says: the code calls sweep(address,address,uint256) on the clone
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
- who: r-47c074c1, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Owner''s gasless signed call is lost if its account takes real code. This contract deploys a clone
    and calls its sweep function, on the owner''s direct call or on the owner''s ECDSA signature. If the owner''s
    account takes real code, the signed path stops counting; the direct call stays. An EIP-7702 delegation keeps
    both. It is not paused. Call deployAndSweep from the owner account, not the signed path, once that account takes
    real code. INFORMATIONAL PQ-19 (candidate), moved from the old entry. Refuter agree. Reader (overnight rule):
    whose set to null (no check shows whose money it is).'
related: []
---

## What happens

This contract deploys a clone and calls its sweep function, on the owner's direct call or on the owner's ECDSA signature. If the owner's account takes real code, the signed path stops counting; the direct call stays. An EIP-7702 delegation keeps both. It is not paused.

## Evidence

- [The owner's own transaction](https://etherscan.io/tx/0xfde5403caf825c8ef4b78f989cd710661fcaf26a0dd441fa1f27e89e7dfa39fa) calls deployAndSweep directly, with no signature.
- [The relayed function](https://etherscan.io/address/0x47c074c1fb0851542c3b727d355e8a3e88a276ca#code) recovers an ECDSA signature; another signer reverts InvalidSignature.

## Reviewer notes

### Mechanism

Bytecode read, no verified source. deployAndSweep(bytes32,address,address,uint256,address,uint256) (0x41a16936) runs an onlyOwner check (stored owner, slot 0, compared with the caller; else OwnableUnauthorizedAccount), then whenNotPaused, then an internal step that CREATE2-deploys a minimal-proxy clone of an immutable implementation, calls initialize() on it and sweep(address,address,uint256). deployAndSweepRelayed(...,bytes) (0x4a6635d4) runs whenNotPaused, hashes its arguments with chain id and this address under the Ethereum signed-message prefix, recovers with ECDSA (GAS forwarded to the precompile, no fixed amount), requires the result to equal the stored owner (else InvalidSignature) and runs the same internal step. The owner is an EOA at the block, so the signed path is live today.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: fixed gas: the recovery staticcall forwards GAS, not a constant.
- Ruled out: ERC-1271 path: none seen, the recovered address is compared with the stored owner only.
- Ruled out: rotation: owner is Ownable2Step (transferOwnership/acceptOwnership), but the direct onlyOwner path means the act stays open to the owner, so the notice is PQ-19 not PQ-17.
- Ruled out: another address runs the same code (study data); this card is about this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
