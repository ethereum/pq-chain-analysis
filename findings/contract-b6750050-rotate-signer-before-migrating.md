---
id: contract-b6750050-rotate-signer-before-migrating
format: 2
title: Vault claims stop if its claim signer moves to real code first
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the claim signer's account takes real code; the owner can add a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6750050f56fbc1aea3a1bbf85855e3c730c16b9'
  code: bytecode
  code_url: https://etherscan.io/address/0xb6750050f56fbc1aea3a1bbf85855e3c730c16b9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x965fd5fbac3656312a668d768cb3b5a85fac4822'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Add a new claim authority with setClaimAuthority before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: claimtx
  tx: '0x5516aadcb888b9490435956d9753b71eadc12e71d3f25c258a18637eac71423c'
  to: '0xb6750050f56fbc1aea3a1bbf85855e3c730c16b9'
  ok: true
  says: a claim call to the vault succeeded at block 25,894,412
  for:
  - evidence-1
  - what
- id: recover
  call: '0x0000000000000000000000000000000000000001'
  data: '0xdb099e3f089d3c8747999bee4e113301875228ea30e69ebdc005624c5a2f963c000000000000000000000000000000000000000000000000000000000000001b182ff54db551aeb7e65b990cceb205be9bb3633562377c8fbc8088eb15e023904979551ecf299b2d6e162a57153eff7f6c9f27eecd2ee27d6d4a7b608debfdcd'
  is: '0x000000000000000000000000943d8973e4b1b357c30bd54113eeac5eb5ae2be4'
  says: the claim's signature over the vault's claimDigest recovers 0x943d...2be4
  for:
  - evidence-1
  - justification
  - what
- id: digest
  call: '0xb6750050f56fbc1aea3a1bbf85855e3c730c16b9'
  fn: claimDigest(address,uint256,bytes32,uint256)(bytes32)
  args:
  - '0x54bec102e3530139fc7db0956c68dcaa8ed53a69'
  - 18253434000526
  - '0xa447e5377c587374147824af240a0188a8d431c4d90a22fe807d07d7c08dcb5c'
  - 1788411741
  is: '0xdb099e3f089d3c8747999bee4e113301875228ea30e69ebdc005624c5a2f963c'
  says: the digest recovered above is the vault's own digest for that claim
  for:
  - notes
- id: auth
  call: '0xb6750050f56fbc1aea3a1bbf85855e3c730c16b9'
  fn: isClaimAuthority(address)(bool)
  args:
  - '0x943d8973e4b1b357c30bd54113eeac5eb5ae2be4'
  is: true
  says: the recovered signer is a claim authority at the block
  for:
  - evidence-1
  - what
- id: authcode
  code: '0x943d8973e4b1b357c30bd54113eeac5eb5ae2be4'
  is: empty
  says: the claim authority's account has no code at the block
  for:
  - notes
- id: noauth
  call: '0xb6750050f56fbc1aea3a1bbf85855e3c730c16b9'
  from: '0x54bec102e3530139fc7db0956c68dcaa8ed53a69'
  at: 25894411
  data: '0x1aa59e1100000000000000000000000000000000000000000000000000001099f573148ea447e5377c587374147824af240a0188a8d431c4d90a22fe807d07d7c08dcb5c000000000000000000000000000000000000000000000000000000006a98ff5d00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041182ff54db551aeb7e65b990cceb205be9bb3633562377c8fbc8088eb15e023904979551ecf299b2d6e162a57153eff7f6c9f27eecd2ee27d6d4a7b608debfdcd1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xb6750050f56fbc1aea3a1bbf85855e3c730c16b9':
      stateDiff:
        '0x913b6f438569557da85e7c4300f761f5f256575b39d36cecf87d1b50f8ea2c1e': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x6d67dbd6'
  says: the same claim reverts when the recovered signer is not a claim authority
  for:
  - justification
  - what
- id: claimok
  call: '0xb6750050f56fbc1aea3a1bbf85855e3c730c16b9'
  from: '0x54bec102e3530139fc7db0956c68dcaa8ed53a69'
  at: 25894411
  data: '0x1aa59e1100000000000000000000000000000000000000000000000000001099f573148ea447e5377c587374147824af240a0188a8d431c4d90a22fe807d07d7c08dcb5c000000000000000000000000000000000000000000000000000000006a98ff5d00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041182ff54db551aeb7e65b990cceb205be9bb3633562377c8fbc8088eb15e023904979551ecf299b2d6e162a57153eff7f6c9f27eecd2ee27d6d4a7b608debfdcd1b00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: without the override the same claim succeeds one block before it was mined
  for:
  - notes
- id: balbefore
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb6750050f56fbc1aea3a1bbf85855e3c730c16b9'
  at: 25894411
  is: 81247621992840
  says: the vault held 81,247,621,992,840 wei before the claim
  for:
  - evidence-1
  - what
- id: balafter
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb6750050f56fbc1aea3a1bbf85855e3c730c16b9'
  at: 25894412
  is: 62994187992314
  says: after the claim the vault held 18,253,434,000,526 wei less, the claimed amount
  for:
  - evidence-1
  - what
- id: total
  call: '0xb6750050f56fbc1aea3a1bbf85855e3c730c16b9'
  fn: totalClaimed()(uint256)
  is: 18253434000526
  says: the total claimed at the block equals that one claim
  for:
  - evidence-1
- id: no1271
  bytecode: '0xb6750050f56fbc1aea3a1bbf85855e3c730c16b9'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-2
  - what
- id: allgas
  bytecode: '0xb6750050f56fbc1aea3a1bbf85855e3c730c16b9'
  has: 5afa
  says: the precompile call passes all remaining gas (GAS then STATICCALL)
  for:
  - notes
- id: setter
  call: '0xb6750050f56fbc1aea3a1bbf85855e3c730c16b9'
  from: '0x965fd5fbac3656312a668d768cb3b5a85fac4822'
  data: '0x3cb3f99300000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the owner can mark a new claim authority with setClaimAuthority
  for:
  - action
  - evidence-2
  - justification
  - what
- id: notowner
  call: '0xb6750050f56fbc1aea3a1bbf85855e3c730c16b9'
  from: '0x54bec102e3530139fc7db0956c68dcaa8ed53a69'
  data: '0x3cb3f99300000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x30cd7471'
  says: anyone else calling setClaimAuthority is refused with NotOwner
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xb6750050f56fbc1aea3a1bbf85855e3c730c16b9'
  fn: owner()(address)
  is: '0x965fd5fbac3656312a668d768cb3b5a85fac4822'
  says: the vault's owner at the block
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x965fd5fbac3656312a668d768cb3b5a85fac4822'
  is: empty
  says: the owner is an ordinary account with no code
  for:
  - justification
  - what
- id: ownernonce
  nonce: '0x965fd5fbac3656312a668d768cb3b5a85fac4822'
  is: 3
  says: the owner account has sent transactions
  for:
  - notes
- id: paused
  call: '0xb6750050f56fbc1aea3a1bbf85855e3c730c16b9'
  fn: paused()(bool)
  is: false
  says: claims are not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b6750050, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: kept
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by state and simulated calls: the real claim's signature recovers to the vault's own digest signer, which is a claim authority without code; the same claim reverts when that signer is not an authority and succeeds without the override; the balance drop equals the claimed amount; setClaimAuthority works for the owner (a live account without code) and refuses others; no ERC-1271 selector is present. It stays a candidate on unverified code with open questions."
  claims: "42da12854643a450cdcd4ed1d5ba17171ac6fc2121aef63e52164818d8be3014"
related: []
---

## What happens

This vault pays ETH to a caller who presents a claim signed by a stored claim authority. If that signer's account takes real code, its signatures stop counting and claims fail; an EIP-7702 delegation keeps working. The owner, an ordinary account, can add or remove claim authorities.

## Evidence

- [A claim](https://etherscan.io/tx/0x5516aadcb888b9490435956d9753b71eadc12e71d3f25c258a18637eac71423c) paid 0.0000183 ETH on a signature from a claim authority.
- The [code](https://etherscan.io/address/0xb6750050f56fbc1aea3a1bbf85855e3c730c16b9#code) has no ERC-1271 call, and its owner can call setClaimAuthority.

## Reviewer notes

### Mechanism

The code is unverified; the selectors resolve to claim(uint256,bytes32,uint256,bytes), setClaimAuthority(address,bool), isClaimAuthority(address), sweep, rescueToken, closeClaims, pause. claim builds an EIP-712 digest (claimDigest), recovers the 65-byte signature through the ecrecover precompile with all remaining gas, and requires the recovered address to be marked in the claim-authority mapping (storage slot 9). The real claim of block 25,894,412 recovers 0x943d...2be4, which isClaimAuthority returns true for; replayed one block earlier with that mapping entry zeroed, the same call reverts with 0x6d67dbd6. On success the vault pays the caller in ETH (the vault's balance fell by exactly the claimed amount, which equals totalClaimed at the block). setClaimAuthority succeeds from the owner 0x965f...4822, an account with no code, and reverts NotOwner from anyone else. At the block claims are open: not paused, maxClaimWei 0.05 ETH, dailyCapWei 0.2 ETH; the vault holds about 0.000063 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the precompile call is GAS followed by STATICCALL, so it forwards all remaining gas; the one real claim used 110,701 of a 200,000 limit.
- Ruled out: an ERC-1271 path for an authority with code: the selector 0x1626ba7e is absent from the bytecode.
- Ruled out: a key already gone: the authority 0x943d...2be4 has no code and isClaimAuthority is true at the block.
- Ruled out: an unreachable setter: the owner is an account with no code and a nonce of 3, and setClaimAuthority succeeds when it calls.

### Questions

- Who holds the claim authority key 0x943d...2be4 (the vault's team or a separate service) is not shown on chain.
- Which tokens, if any, the vault has received is not read: no transfer list was available, so the card makes no claim about token holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
