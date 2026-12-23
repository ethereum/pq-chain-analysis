---
id: contract-36849e80-rotate-signer-before-migrating
format: 2
title: Token swap stops if its signing key moves to real code without rotation
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x36849e8091f7c9fd23c274bb21ae2e76d8ad4d92'
  code: bytecode
  code_url: https://etherscan.io/address/0x36849e8091f7c9fd23c274bb21ae2e76d8ad4d92#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before the signer's account takes real code.
evidence_level: bytecode
checks:
- id: badsig
  call: '0x36849e8091f7c9fd23c274bb21ae2e76d8ad4d92'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xb4759669000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Signer does not match
  says: a swap whose signature does not recover the stored signer reverts at the signer check
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x36849e8091f7c9fd23c274bb21ae2e76d8ad4d92'
  fn: getSigner()(address)
  is: '0x9f43c89a231935d60ffb8c62a41da217e8f7f4cb'
  says: the stored signer key
  for:
  - evidence-1
  - justification
  - what
- id: slot2
  storage: '0x36849e8091f7c9fd23c274bb21ae2e76d8ad4d92'
  slot: 2
  is: '0x0000000000000000000000009f43c89a231935d60ffb8c62a41da217e8f7f4cb'
  says: 'slot 2 holds the signer with the hold and reentrancy flags clear: swaps are open'
  for:
  - what
- id: signer-code
  code: '0x9f43c89a231935d60ffb8c62a41da217e8f7f4cb'
  is: empty
  says: the signer is an account without code
  for:
  - evidence-1
- id: owner
  call: '0x36849e8091f7c9fd23c274bb21ae2e76d8ad4d92'
  fn: getOwner()(address)
  is: '0x21b67a6ffa77c80db4d3f00b4dc595b8d5bdb569'
  says: the owner, who can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: owner-code
  code: '0x21b67a6ffa77c80db4d3f00b4dc595b8d5bdb569'
  is: empty
  says: the owner is an account without code, presumed live
  for:
  - justification
- id: rotate-owner
  call: '0x36849e8091f7c9fd23c274bb21ae2e76d8ad4d92'
  from: '0x21b67a6ffa77c80db4d3f00b4dc595b8d5bdb569'
  data: '0xaad2b723000000000000000000000000000000000000000000000000000000000000dead'
  is: 0x
  says: changeSigner succeeds when the owner calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-other
  call: '0x36849e8091f7c9fd23c274bb21ae2e76d8ad4d92'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xaad2b723000000000000000000000000000000000000000000000000000000000000dead'
  reverts_with: Caller must be Owner
  says: changeSigner is owner-only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-change
  selector: '0x36849e8091f7c9fd23c274bb21ae2e76d8ad4d92'
  fn: changeSigner(address)
  says: the code has changeSigner
  for:
  - evidence-2
- id: nonerc1271
  selector: '0x36849e8091f7c9fd23c274bb21ae2e76d8ad4d92'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer with code through ERC-1271
  for:
  - what
- id: withdraw-owner
  call: '0x36849e8091f7c9fd23c274bb21ae2e76d8ad4d92'
  from: '0x21b67a6ffa77c80db4d3f00b4dc595b8d5bdb569'
  data: '0x4782f779000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the owner can withdraw the contract's ETH
  for:
  - whose
- id: withdraw-other
  call: '0x36849e8091f7c9fd23c274bb21ae2e76d8ad4d92'
  from: '0x000000000000000000000000000000000000dead'
  data: '0x4782f779000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Caller must be Owner
  says: nobody else can withdraw the ETH
  for:
  - whose
- id: swap-tx
  tx: '0xdedb1637ae32967f6ed5bd802a4bb1a24c8ed38ac7da2ee7a73b65adf7aaf77d'
  to: '0x36849e8091f7c9fd23c274bb21ae2e76d8ad4d92'
  ok: true
  says: a real signed swap (selector 0xb4759669) succeeded on this contract
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-36849e80, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. The unverified swap contract 0x36849e80 pays out every swap (ORA to
    ETH, ETH to ORA and two token swaps) only when the recovered ECDSA signer equals its stored signer 0x9f43..f4cb,
    with no ERC-1271 and all gas forwarded; the owner 0x21b6..b569 (no code, presumed live) can replace it with
    changeSigner: PQ-17 migration notice, INFORMATIONAL. Swaps are open at the block; it holds 0.00115 ETH (owner-withdrawable)
    and some unpriced ORA. Bytecode evidence only, so it stays a candidate. The refuter agreed with no objections.
    No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle it: a bad signature reverts 'Signer does not match' against getSigner (slot 2, no code); changeSigner works for the owner only; a real signed swap succeeded; no ERC-1271."
  claims: "49b1f429ea8a0008c63471e83aedc25a07995aa73e27bb2b596af9cbfdcad8a2"
related: []
---

## What happens

This swap contract pays out only when a stored signer key approves the swap with an ECDSA signature. If that signer's account takes real code, swaps stop until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- A swap [on this contract](https://etherscan.io/address/0x36849e8091f7c9fd23c274bb21ae2e76d8ad4d92#code) with a wrong signature reverts with "Signer does not match"; the stored signer has no code.
- The [owner](https://etherscan.io/address/0x21b67a6ffa77c80db4d3f00b4dc595b8d5bdb569) can replace the signer with changeSigner; any other caller gets "Caller must be Owner".
- A [real signed swap](https://etherscan.io/tx/0xdedb1637ae32967f6ed5bd802a4bb1a24c8ed38ac7da2ee7a73b65adf7aaf77d) succeeded on this contract.

## Reviewer notes

### Mechanism

Unverified code, read from its bytecode and a decompiler's output. The swap functions (selectors 0xb4759669, 0x3ce32e46, 0xf398cd25, 0xa3465cb6) check a hold flag and a deadline, hash the swap terms, refuse a used hash, recover the signer with ecrecover (the precompile gets all remaining gas, no fixed amount) and require it to equal the address in storage slot 2 (getSigner), else revert 'Signer does not match'; then they mark the hash used and pay out tokens or ETH. changeSigner (0xaad2b723) overwrites the signer and requires the caller to be getOwner (slot 0). At the block slot 2 holds the signer with the hold and reentrancy flag bytes clear, so swaps are open. The signer and owner are accounts with no code and nonce 0. The study's tables show one recovery, in June 2024, of the stored signer, and no call in the 90 days to the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the selector isValidSignature(bytes32,bytes) is absent from the code.
- Ruled out: a fixed gas amount for the recovery: the ecrecover call at offset 0x6f1 forwards GAS, so the higher recovery cost breaks nothing by itself.
- Ruled out: a paused or closed path: slot 2 holds the signer with the hold flag clear, and a call with a wrong signature reaches the signature check.
- Ruled out: a direct path for users without a signature: the other value-moving functions (withdrawETH, depositeToken, changeSigner) are owner-only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
