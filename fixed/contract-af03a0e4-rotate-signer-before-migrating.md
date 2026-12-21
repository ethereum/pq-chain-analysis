---
id: contract-af03a0e4-rotate-signer-before-migrating
format: 2
title: Oshar Genesis claim signer must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop only if the signer's account moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaf03a0e4f22c15b7710cc002bac0f44b51568456'
  code: bytecode
  code_url: https://etherscan.io/address/0xaf03a0e4f22c15b7710cc002bac0f44b51568456#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb3805fb4afa5d6a00f1f15f2831c073f7a936130'
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setAuthorizedSigner before moving the owner account to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xaf03a0e4f22c15b7710cc002bac0f44b51568456'
  fn: name()(string)
  is: Oshar Genesis Real Estate
  says: the token's on-chain name
  for:
  - what
- id: signer
  call: '0xaf03a0e4f22c15b7710cc002bac0f44b51568456'
  data: '0xc771909c'
  is: '0x000000000000000000000000b3805fb4afa5d6a00f1f15f2831c073f7a936130'
  says: authorizedSigner() is 0xb3805fb4afa5d6a00f1f15f2831c073f7a936130
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xaf03a0e4f22c15b7710cc002bac0f44b51568456'
  fn: owner()(address)
  is: '0xb3805fb4afa5d6a00f1f15f2831c073f7a936130'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
  - what
- id: owner-code
  code: '0xb3805fb4afa5d6a00f1f15f2831c073f7a936130'
  is: empty
  says: the signer and owner account has no code today
  for:
  - action
  - evidence-2
- id: claim-sel
  bytecode: '0xaf03a0e4f22c15b7710cc002bac0f44b51568456'
  has: 637518674c
  says: the claim function 0x7518674c is in the dispatcher
  for:
  - evidence-1
  - what
- id: claim-bad
  call: '0xaf03a0e4f22c15b7710cc002bac0f44b51568456'
  data: '0x7518674c00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000030d4000000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041e1a48a34de894de3d77ec2fd09f2f6d338be9df3d642b1deec1f3640e93aa1662f68a4b5e192c45b920e2dffc569365bdc082b9a8dc3ce8572829445453153c51b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x815e1d64'
  says: a valid signature from another key is refused with InvalidSigner()
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xaf03a0e4f22c15b7710cc002bac0f44b51568456'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a staticcall to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xaf03a0e4f22c15b7710cc002bac0f44b51568456'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: rotate-owner
  call: '0xaf03a0e4f22c15b7710cc002bac0f44b51568456'
  fn: setAuthorizedSigner(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0xb3805fb4afa5d6a00f1f15f2831c073f7a936130'
  is: []
  says: the owner can call setAuthorizedSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-other
  call: '0xaf03a0e4f22c15b7710cc002bac0f44b51568456'
  fn: setAuthorizedSigner(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
  says: anyone else is refused with OwnableUnauthorizedAccount
  for:
  - action
  - evidence-2
  - justification
- id: paused
  call: '0xaf03a0e4f22c15b7710cc002bac0f44b51568456'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaf03a0e4f22c15b7710cc002bac0f44b51568456'
  is: '1000000000000000'
  says: the contract holds 0.001 ETH
  for:
  - whose
- id: withdraw-owner
  call: '0xaf03a0e4f22c15b7710cc002bac0f44b51568456'
  fn: withdrawETH(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0xb3805fb4afa5d6a00f1f15f2831c073f7a936130'
  is: []
  says: the owner can withdraw the ETH it holds
  for:
  - whose
- id: withdraw-other
  call: '0xaf03a0e4f22c15b7710cc002bac0f44b51568456'
  fn: withdrawETH(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
  says: nobody else can withdraw it
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-af03a0e4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. The unverified NFT contract 0xaf03a0e4 lets a claim (0x7518674c) through
    only when ecrecover returns authorizedSigner in slot 12, which is the owner (no code, at least 119 transactions),
    reverting InvalidSigner otherwise, with no ERC-1271 and all gas forwarded; the owner can set a new signer with
    setAuthorizedSigner: PQ-17 migration notice, INFORMATIONAL. The claim path is open (no pause, per-claim deadline).
    The 0.001 ETH is the operator''s (owner-only withdrawal). Bytecode evidence only, so it stays a candidate. The
    refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node reads settle it: authorizedSigner and owner are the same codeless EOA, claims from another key revert InvalidSigner(), no ERC-1271, and only the owner can call setAuthorizedSigner"
  claims: "877f19a981ed9def2b08fd8277f0387d9d9dd5002828e0eb4c85ec60698fce7f"
related: []
---

## What happens

This Oshar Genesis Real Estate token takes claims signed by one stored signer key, now the owner's account; other signatures are refused. If that account moves to real code, claims stop until the owner sets a new signer. An EIP-7702 delegation keeps working.

## Evidence

- The [contract](https://etherscan.io/address/0xaf03a0e4f22c15b7710cc002bac0f44b51568456#code) refuses a claim whose signature is not the stored signer's with InvalidSigner().
- The [stored signer](https://etherscan.io/address/0xaf03a0e4f22c15b7710cc002bac0f44b51568456#code) is the owner's account, which has no code; only the owner can replace it.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompiler. Function 0x7518674c(address to, uint256 tokenId, uint256 deadline, uint256 claimId, bytes signature) checks the deadline and that claimId is unused, builds an EIP-712 digest (domain OsharGenesisRealEstate, version 1), recovers it with OpenZeppelin ECDSA (65-byte signature, low-s bound) through a staticcall to the precompile at address 1 that forwards all gas, and reverts InvalidSigner() unless the result equals authorizedSigner (0xc771909c). The decompiler reads it as then marking claimId used and minting tokenId to the named address. setAuthorizedSigner (0xd279b0ca) replaces the signer; it is owner-only (Ownable, OwnableUnauthorizedAccount for anyone else). At the block authorizedSigner and owner are both the EOA 0xb3805fb4afa5d6a00f1f15f2831c073f7a936130 (no code), and the contract is not paused. Because owner functions check the caller, the owner can still call setAuthorizedSigner after its account takes real code; claims fail in between.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor the legacy 0x20c13b0b appears in the bytecode.
- Ruled out: a fixed gas amount for the recovery: the staticcall to address 1 is preceded by GAS (forwards all gas), so nothing fails under EIP-8151 with nobody migrating.
- Ruled out: a closed path: paused() is false at the block and the signer key is set to a live EOA.
- Ruled out: a direct path for the same act: the owner-only safeMint (0x40d097c3) mints the next token id, not a signer-chosen id to a claimer; the signed claim has no direct equivalent for the claimer, so this stays a stored-key notice.
- Ruled out: the dossier lead of no calls in the 90 days before the block was not re-read here; the card does not state activity.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
