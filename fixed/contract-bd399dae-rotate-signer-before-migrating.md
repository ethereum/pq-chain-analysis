---
id: contract-bd399dae-rotate-signer-before-migrating
format: 2
title: Vault token's co-signer stops working if two signers' accounts take code
status: confirmed
severity: INFORMATIONAL
justification: Moves need two of three stored signers; the set re-keys itself only with its own quorum, so it must rotate first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xbd399daed129fb4aa4c39953822af8af856821e0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Re-key the signer list with 0xcab80044, signed by the current quorum, before any signer's account takes code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile in the OZ try-recover layout, with a second precompile call site beside it
  for: [what, evidence-1]
- id: signer-list
  call: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  data: "0xd24df893"
  is: "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000002d9adbe827b8501dfb71e1b740f443cf38337b830000000000000000000000005b1ea69c8d8e909d6bed3e2363cae89614c1f78f0000000000000000000000008972724215d38e6b8bd3b82b4737221f9945af34"
  says: the stored signer list holds three addresses at the block
  for: [what, evidence-2]
- id: threshold
  call: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  fn: threshold()(uint256)
  is: "0x0000000000000000000000000000000000000000000000000000000000000002"
  says: two of the three signers must approve each vault operation
  for: [what, justification]
- id: signers-plain
  code: "0x2d9adbe827b8501dfb71e1b740f443cf38337b83"
  is: empty
  says: the first signer's account is a plain key today, as are the other two
  for: [justification]
- id: epoch
  call: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  fn: epoch()(uint256)
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the spending epoch has not started at the block
  for: [what]
- id: guardian
  call: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  fn: guardian()(address)
  is: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
  says: the guardian that manages limits at the block
  for: [admin, justification]
- id: move-ok
  call: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  data: "0x07a1d61de4eaa7da7b8b409b50dedf2898c0019c7a87833a35fd5b8a0c27430a982c46130000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c4e5bb484f97a99169732931fcc0b5ab503a798d000000000000000000000000000000000000000000000000006a94d74f430000000000000000000000000000000000000000000000000000000000006b0625ea000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000004141f7b519f6232b599a2b571a8c0532683454ea40755908da04d5b363fd257c7661ec1a6901292dc9aa08754a654a2087513c490ea57f231a214b18f85f586b3c1c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004188868de171bf80f4c26a31ee312783095c5fc9d2b3d553f6c7d4b9fe2043b91b2512aef901c17e5d4301d72445fe3fcc429c1a5845ed5a6fdb3ca2ef237b479c1b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004197a1581f9569f3d0c49a7a803b005abdd395d103b442b0e5136e5ec6f9d21d47675fb128f2e9150b797a347acbe5dce9af875377485898b44c2c8291a588569d1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0xa0542ebbbfa315f806abff2f0f394144b7affba0"
  at: 26488188
  is: "0x"
  says: a real signed move (selector 0x07a1d61d, tx 0xa7529666 at block 26,488,189) runs when replayed a block earlier
  for: [notes]
- id: move-badsig
  call: "0xbd399daed129fb4aa4c39953822af8af856821e0"
  data: "0x07a1d61de4eaa7da7b8b409b50dedf2898c0019c7a87833a35fd5b8a0c27430a982c46130000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c4e5bb484f97a99169732931fcc0b5ab503a798d000000000000000000000000000000000000000000000000006a94d74f430000000000000000000000000000000000000000000000000000000000006b0625ea000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111161ec1a6901292dc9aa08754a654a2087513c490ea57f231a214b18f85f586b3c1c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004188868de171bf80f4c26a31ee312783095c5fc9d2b3d553f6c7d4b9fe2043b91b2512aef901c17e5d4301d72445fe3fcc429c1a5845ed5a6fdb3ca2ef237b479c1b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004197a1581f9569f3d0c49a7a803b005abdd395d103b442b0e5136e5ec6f9d21d47675fb128f2e9150b797a347acbe5dce9af875377485898b44c2c8291a588569d1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0xa0542ebbbfa315f806abff2f0f394144b7affba0"
  at: 26488188
  reverts_with: "0xf645eedf"
  says: the same move with one signature's r changed reverts ECDSAInvalidSignature(), so 0x07a1d61d consumes the signer list's signatures
  for: [notes]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L494
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: rekey-entry
  bytecode: '0xbd399daed129fb4aa4c39953822af8af856821e0'
  has: '63cab80044'
  says: the dispatcher carries 0xcab80044, the entry that replaces the signer list and threshold and advances the epoch
  for: [justification, action, notes]
- id: guardian-limits-only
  call: '0xbd399daed129fb4aa4c39953822af8af856821e0'
  fn: setLimits(address,uint256,uint256)()
  args: ['0x000000000000000000000000000000000000beef', 1, 1]
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xef6d0f02'
  says: the guardian's functions set limits and refuse other callers; none of them writes the signer list
  for: [justification, notes]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: a real move runs and a changed signature reverts (move-ok, move-badsig); the re-key entry 0xcab80044 is in the dispatcher; the guardian's setter refuses others; three plain-key signers, threshold 2"
  claims: "15e056bf4f804acf66f037ef47c457f00de9901aa8b1a6bc9dd799bd4c652f67"
related: []
---

## What happens

An unverified vault token credits deposits and moves them only on operations approved by two of three stored signers, recovered with the ecrecover precompile against the stored list. The three signers are plain keys at the block and the epoch has not started.

## Evidence

- The [code](https://etherscan.io/address/0xbd399daed129fb4aa4c39953822af8af856821e0#code) carries `signerList()`, `threshold()`, `deposit`, `sweep`, unnamed selectors for its signed moves and re-key (0x07a1d61d, 0xcab80044) and an ecrecover callsite.
- `signerList()` reads three plain-key addresses and `threshold()` reads 2 at block 26,590,000 ([the account](https://etherscan.io/address/0xbd399daed129fb4aa4c39953822af8af856821e0)).

## Reviewer notes

### Mechanism

A fourth deployment of the same vault-token design as 0x4d8710f7, 0x561426b8 and 0x4dd1cfb0: deposits credit deposited/assets per depositor, and moves (0x07a1d61d and the other order entries) carry an order id and need signatures from threshold() of the stored signerList() addresses, recovered with ecrecover by a shared quorum check, with per-address daily limits and an epoch guard. The only runtime writer of the signer list is 0xcab80044: it takes a new list, a threshold, a deadline and signatures, runs the same quorum check over a digest of the chain, the contract, the new list and the threshold, then stores the list (non-zero, distinct, threshold between 1 and its length) and advances the epoch. The guardian 0xc4e5bb48, fixed in the code, only proposes and sets limits. The same three plain-key signers serve all four deployments. Under EIP-8151, once two signers' accounts take real code, nothing moves and the list can no longer change.

### Checks

- eth_getCode at block 26,590,000: 17,629 bytes; no EIP-7702 designator; not a proxy; Sourcify and Blockscout hold no verified source.
- deposited() and extensions() read 0; paused() false; value $0.
- The move entry point 0x07a1d61d consumes the signatures: a real move replayed a block earlier runs, and the same call with a changed signature reverts ECDSAInvalidSignature().
- The re-key entry and its quorum check come from the bytecode; the guardian's limit setter refuses other callers on the node.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode and calls (task #536, rows 421 to 500).
- 2026-12-12: checked by casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1 (task #2006): the re-key entry is 0xcab80044, signed by the current quorum (not the guardian); the shared signer set is a fact, not a question; question closed.
