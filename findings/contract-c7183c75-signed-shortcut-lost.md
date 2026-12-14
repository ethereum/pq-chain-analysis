---
id: contract-c7183c75-signed-shortcut-lost
format: 2
title: Yong token holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve still works, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc7183c7588fd6256178a25b867e2371d9f1df0d1'
  code: bytecode
  code_url: https://etherscan.io/address/0xc7183c7588fd6256178a25b867e2371d9f1df0d1#code
  copies: 2
  family: 7302cda1693cf6bf287f35c45c4eed07
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Use approve from the holder's own account to set allowances once that account takes real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xc7183c7588fd6256178a25b867e2371d9f1df0d1'
  has: 60015afa
  says: the code calls precompile 1 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xc7183c7588fd6256178a25b867e2371d9f1df0d1'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 magic value is not in the code
  for:
  - evidence-1
  - what
- id: no-1271-sel
  selector: '0xc7183c7588fd6256178a25b867e2371d9f1df0d1'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code never calls or offers isValidSignature
  for:
  - evidence-1
- id: permit-ok
  call: '0xc7183c7588fd6256178a25b867e2371d9f1df0d1'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001cb9b8528293f1633618ac7f1abde9ddc6c584a010d4a83f018296ae6cc4621b6320db7cfeded81dd42e2cfe5503f1add83608438a9653d60f4fe2816e536e42ab'
  is: 0x
  says: a permit signed with ECDSA by its holder (private key 1) is accepted at the block
  for:
  - justification
  - what
- id: permit-wrong-owner
  call: '0xc7183c7588fd6256178a25b867e2371d9f1df0d1'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001cb9b8528293f1633618ac7f1abde9ddc6c584a010d4a83f018296ae6cc4621b6320db7cfeded81dd42e2cfe5503f1add83608438a9653d60f4fe2816e536e42ab'
  reverts_with: '0x4d1d0a07'
  says: 'the same signature for another owner is refused: the recovered address must equal the owner'
  for:
  - what
- id: permit-1271
  call: '0xc7183c7588fd6256178a25b867e2371d9f1df0d1'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001cb9b8528293f1633618ac7f1abde9ddc6c584a010d4a83f018296ae6cc4621b6320db7cfeded81dd42e2cfe5503f1add83608438a9653d60f4fe2816e536e42ab'
  override:
    '0x000000000000000000000000000000000000dead':
      code: '0x631626ba7e60e01b5f5260205ff3'
  reverts_with: '0x4d1d0a07'
  says: 'an owner whose code answers the ERC-1271 magic value for any call is still refused: permit never asks the
    owner''s code'
  for:
  - action
  - evidence-1
  - what
- id: approve-direct
  call: '0xc7183c7588fd6256178a25b867e2371d9f1df0d1'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  from: '0x1a83c95e809f0745703ae664494eb155303b2ecb'
  is: true
  says: a holder sets an allowance by calling approve itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tx-approve
  tx: '0xbddd3bf7c968a31028f13d5b682f1b00295a221dd3f7ed2cf02d7ad87bef885f'
  to: '0xc7183c7588fd6256178a25b867e2371d9f1df0d1'
  ok: true
  says: the deployer's approve call to this token succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c7183c75, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified Yong (YONG) token, judged from bytecode and calls: permit accepts only an ECDSA signature
    recovering to the holder, no ERC-1271 (refused even when the owner''s code returns the magic value); a holder
    whose account takes real code loses permit and keeps approve. INFORMATIONAL PQ-19 candidate; live (no pause,
    owner or setter). Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok, permit-wrong-owner and permit-1271 show an ECDSA-only permit live at the block with no 1271 path; approve-direct and the tx show the direct approve twin (PQ-19)"
  claims: "3a6d0e8520d7b2572b618eb60ad14096184cbc181fd509f536513563e4b2683f"
related: []
---

## What happens

Yong (YONG) is a token whose permit sets an allowance when an ECDSA signature recovers to the holder; it never asks a holder's account code. Permit is live at the block. A holder whose account takes real code loses it; approve by the holder still works, and an EIP-7702 delegation keeps permit.

## Evidence

- [Its code](https://etherscan.io/address/0xc7183c7588fd6256178a25b867e2371d9f1df0d1#code) is unverified; permit recovers the signer with ecrecover and has no ERC-1271 call.
- [This transaction](https://etherscan.io/tx/0xbddd3bf7c968a31028f13d5b682f1b00295a221dd3f7ed2cf02d7ad87bef885f) sets an allowance by a direct approve call from the deployer.

## Reviewer notes

### Mechanism

Unverified code, 3,738 bytes, 14 selectors: the ERC-20 functions, nonces, DOMAIN_SEPARATOR, permit and two views. permit (0xd505accf) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with a STATICCALL to precompile 1 forwarding all gas, and reverts with 0x4d1d0a07 when the result is zero or differs from the owner argument; on a match it bumps the nonce, writes the allowance and emits Approval. No flag, pause or owner setting guards permit. approve (0x095ea7b3) sets the caller's allowance directly. Calls at the block: a permit signed by private key 1 for its own address succeeds; the same signature with another owner reverts with 0x4d1d0a07, also when that owner's code is replaced by code that answers the ERC-1271 magic value for any call, so a holder with real code is never asked.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither 1626ba7e nor isValidSignature is in the code, and a permit for an owner whose stubbed code answers the magic value still reverts.
- Ruled out: a gas fault: the recovery forwards all gas; the only fixed-gas call (40,000) in transfer goes to another contract, not the precompile.
- Ruled out: a closed path: a valid permit succeeds at the block and the code has no pause or switch for it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
