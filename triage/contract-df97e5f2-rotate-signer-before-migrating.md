---
id: contract-df97e5f2-rotate-signer-before-migrating
format: 2
title: Payout signers must replace their keys before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; the signers can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb'
  code: bytecode
  code_url: https://etherscan.io/address/0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb#code
  copies: 6
  family: 903c0ac4f22380bc9886420782c88a18
  upgradeable: 'no'
value:
  usd: 129
  whose: operator
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Replace a signer's key through the signed signer update before that signer's account moves to real code.
evidence_level: bytecode
checks:
- id: funded-1
  tx: '0x0ac0f571f88666368be684e9fa225b771659ec96243994ad3caa4a04caaf0094'
  to: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  ok: true
  says: "the contract's deployer sends 40 USDC to a deposit address, which passes it on here"
  for: [whose, notes]
- id: funded-2
  tx: '0xd869b25a52d7bf5cb93198f7d4ebb1eca84c31384063ee810e507ef8ba4b1806'
  to: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  ok: true
  says: "the contract's deployer sends 40 USDT to a deposit address, which passes it on here"
  for: [whose, notes]
- id: funded-3
  tx: '0xf1c1a8de0156e036cf57c9a799c6245a1d4d8fa49f5cab66aca7d07ff5c08ea3'
  to: '0xe343167631d89b6ffc58b88d6b7fb0228795491d'
  ok: true
  says: "the contract's deployer sends 40 USDG to a deposit address, which passes it on here"
  for: [whose, notes]
- id: funded-4
  tx: '0x79ddf0541f6de38b68cdb615ed05911efbf23aec2b3b2ecd48e865f7cd346bce'
  to: '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  ok: true
  says: "the contract's deployer sends 40 USD1 to a deposit address, which passes it on here"
  for: [whose, notes]
- id: paid-back
  tx: '0x7f3aa43144cb5ba0efca8c2a41d8b990a3bbcde059facb68f27a7f6d664ebf4b'
  to: '0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb'
  ok: true
  says: "a signed payout sends the 40 USDC back to the deployer the next day"
  for: [whose, notes]
- id: pay-entry
  bytecode: '0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb'
  has: 6307a1d61d146101d357
  says: the dispatcher routes selector 0x07a1d61d, the signed payout
  for:
  - what
- id: pay-verify
  bytecode: '0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb'
  has: 5b6106ab6106a346
  says: the payout builds its digest with the chain id and then runs the signer check before paying
  for:
  - what
- id: verify
  bytecode: '0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb'
  has: 5b8585856115dd56
  says: the digest goes to the shared signer check
  for:
  - what
- id: pay-eth
  bytecode: '0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb'
  has: 5b866060013560405180602001604052805f8152506117ac56
  says: for the zero token the payout sends ETH with an empty call
  for:
  - what
- id: pay-token
  bytecode: '0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb'
  has: 5b306107b26060890160408a016131c9565b886060013561183556
  says: otherwise the payout transfers the token from this contract
  for:
  - what
- id: token-transfer
  bytecode: '0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb'
  has: 63a9059cbb
  says: the token path calls the ERC-20 transfer function
  for:
  - what
- id: recover
  bytecode: '0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb'
  has: 60019060a0016020604051602081039080840390855afa
  says: signatures are recovered by the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb'
  has: 5b60015483811c15
  says: the signer check reads the stored signer list (slot 1) and rejects a bitmap beyond it, then compares each
    recovered address with signers[i]
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  bytecode: '0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb'
  has: 5b50808314801561170057505f54610100900460ff16811015
  says: every signature must count and the count must reach the stored threshold
  for:
  - evidence-1
  - what
- id: threshold
  call: '0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb'
  fn: threshold()(uint256)
  is: 2
  says: two signatures are needed at the block
  for:
  - evidence-1
  - what
- id: signer-list
  call: '0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb'
  fn: signerList()(address[])
  is:
  - '0x2d9adbe827b8501dfb71e1b740f443cf38337b83'
  - '0x5b1ea69c8d8e909d6bed3e2363cae89614c1f78f'
  - '0x8972724215d38e6b8bd3b82b4737221f9945af34'
  says: three signers are stored at the block
  for:
  - evidence-1
  - what
- id: signers-eoa-1
  code: '0x2d9adbe827b8501dfb71e1b740f443cf38337b83'
  is: empty
  says: the first signer has no code yet
  for:
  - action
- id: signers-eoa-2
  code: '0x5b1ea69c8d8e909d6bed3e2363cae89614c1f78f'
  is: empty
  says: the second signer has no code yet
  for:
  - action
- id: signers-eoa-3
  code: '0x8972724215d38e6b8bd3b82b4737221f9945af34'
  is: empty
  says: the third signer has no code yet
  for:
  - action
- id: no-1271
  selector: '0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 form
  for:
  - what
- id: rotate-entry
  bytecode: '0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb'
  has: 63cab800441461054857
  says: the dispatcher routes selector 0xcab80044 to its entry at 0x0548
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-stub
  bytecode: '0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb'
  has: 5b348015610553575f5ffd5b506101cd6105623660046132a7565b610d2856
  says: the entry at 0x0548 decodes the arguments and jumps to the signer update at 0x0d28
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-verify
  bytecode: '0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb'
  has: 5b9050610d8b6106a346
  says: the signer update hashes the new list with the chain id and runs the same signer check
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-call
  bytecode: '0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb'
  has: '89925061235291505056'
  says: after the check passes, the update calls the routine that stores the signer list
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-store
  bytecode: '0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb'
  has: 5b5060016124698382613b3d565b505f805460ff9092166101000261ff00199092169190911790555056
  says: the update writes the new signer list to slot 1 and the new threshold
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-df97e5f2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-38, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified multisig-style payout contract read from bytecode: payouts of ETH or tokens need ECDSA
    signatures from 2 of 3 stored signers, none with code at the block, and no ERC-1271 path; a signer update signed
    by 2 current signers replaces the list and threshold. A signer whose account takes real code stops counting
    until rotated: PQ-17, INFORMATIONAL (was LOW), liveness. Fix: rotate that signer first through the signed update.
    sweep moves listed assets to a fixed contract without a signature, so the card avoids ''only''. Candidate on
    bytecode evidence; whose left empty. The family''s replay was on a copy and is not cited. Refuter agreed, no
    objection; no correction.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show payouts and the signer update both need 2 of 3 stored signers recovered by ecrecover, with no ERC-1271 path; the signed update rotates the set"
  claims: "a30dc7a99926a75871a86acb84ca839b47ffe88f19943b8e7f55a348a2bb9832"
related: []
---

## What happens

This contract sends out ETH or tokens when 2 of its 3 stored signers approve with ECDSA signatures. A signer whose account moves to real code no longer counts; an EIP-7702 delegation keeps working. The signers can replace the set with a call that 2 of them sign.

## Evidence

- The [code](https://etherscan.io/address/0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb#code) recovers each signature with ECDSA and counts it only if it equals a stored signer; 2 of 3 must sign.
- Its [signer update](https://etherscan.io/address/0xdf97e5f22f7f1f457bc08600ea365b65b6b39bdb#code) checks the same signatures, then stores the new signer list and threshold.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. The signed payout (selector 0x07a1d61d) builds a digest over the chain id, this address and the request, then the shared check (offset 0x15dd) walks a bitmap of signer indexes: for each set bit it loads signers[i] from the stored list (slot 1) and requires it to equal the address recovered from the matching signature by OpenZeppelin-style ECDSA (precompile 1 with all remaining gas, offset 0x3001; a failed recovery reverts). The number of signatures must equal the counted ones and reach the stored threshold (slot 0, byte 1). It then sends ETH with a plain call or tokens with transfer. Selector 0xcab80044 runs the same check over a digest of the new signer list, then stores the new list and threshold (offset 0x2352, the only call site, 0x0dc1), increments the epoch and emits an event. There is no ERC-1271 path. At the block the threshold is 2 and the three signers are accounts without code.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: neither isValidSignature selector is in the code, and the check compares the recovered address directly.
- Ruled out: a break with nobody migrating: the recovery forwards all remaining gas; the family's replay (0xc61a9b90..., a payout on the copy 0x24d4890f84a205f43002f7dfb390261d4fde932a, not this address, so not cited) succeeds under EIP-8151 alone and fails only with code at the signer.
- Ruled out: the address being unused: its signer list and threshold are set, and it was called 13 times in the 90 days to the block (the dossier's lead).
- Ruled out: a second way to change signers: the code that stores the signer list is reached from one place only, the signed update. A guardian fixed in the code (0xc4e5bb484f97a99169732931fcc0b5ab503a798d) can only pause; sweep(bytes32,address) moves a listed asset's balance to the fixed contract 0x7df48e6e84e5729b81955d839aaf5fb666db7099 without signatures, so the card does not claim signed payouts are the only way funds leave.

### Questions

- Is this service for customers? All the money here at the block is the deployer's own: it sent four deposits of 40, through deposit addresses, and signed payouts returned them to it the next day. The decompile shows no sender check on the payout, and only two of the three signers' signatures change the set, so customers' deposits would lock when two signers migrate.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for #6132: only signatures of the signers themselves change the set, and the signed payout takes a call from any sender. Moved from `fixed/` to `triage/`.
- 2026-12-28: `whose` is filled from the transfers (the census on #6181).
