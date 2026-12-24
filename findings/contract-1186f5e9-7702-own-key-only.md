---
id: contract-1186f5e9-7702-own-key-only
format: 2
title: Account's ETH locks if it takes its batch-call logic as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1186f5e9fa9c4f53a2359318990adf1622012662'
  code: decompiled
  code_url: code/0x6aad216f81cdff32b2875fef66cadfc2037be700b79bf4314af94619c40a78f1.sol
  copies: 12
  family: '0x0b866796a947157d57ed029fad04a1efcb7344cb6c7bffc670c7801b5e38870f'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x1186f5e9fa9c4f53a2359318990adf1622012662'
  is: delegation
  target: '0xa982c92cbc7be6e8f5c66045f0257f40ca076f1c'
  says: the account's code is an EIP-7702 delegation to the batch-call logic
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x1186f5e9fa9c4f53a2359318990adf1622012662'
  is: 3
  says: 'the account has sent 3 transactions: an EOA in use, its own money'
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1186f5e9fa9c4f53a2359318990adf1622012662'
  is: '14480700317803'
  says: the account holds 0.0000145 ETH
  for:
  - evidence-3
  - what
- id: bnonce
  call: '0x1186f5e9fa9c4f53a2359318990adf1622012662'
  fn: nonce()(uint256)
  is: '1'
  says: one batch has run through the logic at this account
  for:
  - evidence-3
- id: ownkey
  bytecode: '0xa982c92cbc7be6e8f5c66045f0257f40ca076f1c'
  has: 6001600160a01b03811630146101b357604051638baa579f
  says: the recovered address is compared with ADDRESS, the account itself, else InvalidSignature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: badsig
  call: '0x1186f5e9fa9c4f53a2359318990adf1622012662'
  data: '0x6171d1c9000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179822222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x8baa579f'
  says: a signed batch whose signature recovers to another address reverts InvalidSignature
  for:
  - evidence-1
  - what
- id: self
  bytecode: '0xa982c92cbc7be6e8f5c66045f0257f40ca076f1c'
  has: 5b3330146100af57604051636f6a1b8760e11b
  says: the unsigned batch requires CALLER == ADDRESS, the account calling itself
  for:
  - action
  - evidence-2
  - what
- id: plain
  call: '0x1186f5e9fa9c4f53a2359318990adf1622012662'
  fn: execute((address,uint256,bytes)[])()
  args:
  - []
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xded4370e'
  says: an unsigned batch from another caller reverts
  for:
  - evidence-2
  - what
- id: ecall
  bytecode: '0xa982c92cbc7be6e8f5c66045f0257f40ca076f1c'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to 0x01 with all remaining gas
  for:
  - notes
- id: no1271
  selector: '0xa982c92cbc7be6e8f5c66045f0257f40ca076f1c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic answers no ERC-1271 request
  for:
  - action
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1186f5e9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. 0x1186f5e9 is an EOA in use (3 transactions) delegated by EIP-7702 to
    unverified batch-call logic 0xa982..6f1c whose execute(calls,signature) runs only when the signature recovers
    to the account itself and execute(calls) only when the account calls itself, with no isValidSignature and all
    gas forwarded: as real code the account could not sign or send, so its ETH (about 0.0000145) would lock: PQ-20,
    INFORMATIONAL, funds-locked; the delegation keeps working. Bytecode evidence only, so it stays a candidate.
    The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node confirms 7702 delegation to 0xa982\u20266f1c, recovered==ADDRESS check (InvalidSignature on foreign sig), CALLER==ADDRESS for unsigned batch, no isValidSignature; fits PQ-20"
  claims: "5328e509f293e78ef75690773449cdfb199dee4126d5c97dfcbdc8d639f77fa3"
- who: "skylenet:T-01a2620f-4d64-73ce-a407-8278e81861d8, Z.ai GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signed and unsigned batches both require the account itself (ownkey, badsig, self, plain executed), no ERC-1271 path (no1271), so with real code the held balance has no mover left (eip, eip3607)"
  claims: "5328e509f293e78ef75690773449cdfb199dee4126d5c97dfcbdc8d639f77fa3"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (10 ok, 2 written records); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness."
  claims: "d37d52567f9801c45f1bf16b5fea7ae3f662161593617d65a943336917b2b342"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 12, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "bb41dfbd858ce1ef14c33cf8c0840f921ce8c04c45c9fc1a15c32c83b7f425b9"
related: []
---

## What happens

This account runs a batch-call logic through an EIP-7702 delegation, which keeps working. A batch runs only if its signature recovers to the account itself, or if the account calls itself. As real code it could not sign, and EIP-3607 blocks it from sending: its ETH locks.

## Evidence

- The [logic](https://etherscan.io/address/0xa982c92cbc7be6e8f5c66045f0257f40ca076f1c#code) runs a signed batch only when the recovered address equals the account's own address.
- Its [unsigned batch](https://etherscan.io/address/0xa982c92cbc7be6e8f5c66045f0257f40ca076f1c#code) runs only when the caller is the account itself, and it answers no ERC-1271 request.
- The [account](https://etherscan.io/address/0x1186f5e9fa9c4f53a2359318990adf1622012662) delegates to it, holds 0.0000145 ETH and has run one batch through it.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 3) whose code is the EIP-7702 indicator to unverified logic 0xa982...6f1c (2,348 bytes). The dispatcher knows three selectors: execute((address,uint256,bytes)[]) 0x3f707e6b, execute((address,uint256,bytes)[],bytes) 0x6171d1c9 and nonce() 0xaffed0e0; empty calldata stops (accepts ETH), anything else reverts. execute(calls) requires CALLER == ADDRESS (offset 0x90) or reverts 0xded4370e. execute(calls, signature) hashes the calls with the nonce, recovers through a STATICCALL to 0x01 with all remaining gas (offset 0x50e), reverts with OpenZeppelin ECDSA errors for a malformed signature, and requires the recovered address to equal ADDRESS (offset 0x195) or reverts InvalidSignature 0x8baa579f; it then bumps the nonce (slot 0, 1 at the block) and runs each call. No stored key, no isValidSignature, no validateUserOp. Under EIP-8151 the delegation still recovers. If the account took this logic as real code, ecrecover would return nothing for its key, the signed batch would always revert, and EIP-3607 would stop it from sending, so it could no longer call itself: its ETH would be locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 accounts delegate to this code.
- Ruled out: fixed-gas-recovery: the STATICCALL to the precompile forwards GAS (all remaining gas), not a constant.
- Ruled out: breaks-by-itself: the dossier lists no replays and no recoveries for this family; nothing here fails under EIP-8151 with nobody migrating.
- Ruled out: an ERC-1271 or user-operation route, or a stored key: isValidSignature is absent, the code has only three selectors, and the only storage read is the nonce slot.
- Ruled out: unused-implementation: this address is a live EOA (nonce 3) with its own nonce slot, not the logic; the 12 other addresses running this code are their own rows.
- Ruled out: token holdings: the scaffold found no priced tokens at this address; token allowances were not read (they need logs).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 13 -> 12, every account on the delegate at block 26,438,999 (#3670).
