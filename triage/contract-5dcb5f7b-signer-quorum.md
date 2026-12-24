---
id: contract-5dcb5f7b-signer-quorum
format: 2
title: "Sui bridge committee approves releases with ECDSA signatures"
status: candidate
severity: MEDIUM
justification: "Forged committee keys release the vault's USDT, USDC and WETH; only the committee can sign in an upgrade."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x5dcb5f7becaa169377bf08e8a95c8b57d2c47b49"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x5dcb5f7becaa169377bf08e8a95c8b57d2c47b49#code
  proxy_of: "0x8880af11c30353afd604cb43f9ef8875fc3f7c21"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have the committee sign an upgrade that checks post-quantum signatures."
evidence_level: bytecode
checks:
- id: "bridge"
  call: "0xa5b1f063134d75fa1a292d3a60eb81fc6f51e768"
  fn: "committee()(address)"
  is: "0x5dcb5f7becaa169377bf08e8a95c8b57d2c47b49"
  says: "the bridge names this address as its committee"
  for:
  - evidence-1
  - what
- id: "vault-owner"
  call: "0x8e9dd3e31209c7908ad46f02e3b09c73af193db2"
  fn: "owner()(address)"
  is: "0xa5b1f063134d75fa1a292d3a60eb81fc6f51e768"
  says: "the vault belongs to the bridge"
  for:
  - evidence-1
  - justification
  - action
- id: "vault-usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8e9dd3e31209c7908ad46f02e3b09c73af193db2"]
  is: 323926229011
  says: "0x8e9dd3e3 holds 323,926.23 TetherToken at the block"
  for:
  - evidence-1
  - what
- id: "vault-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8e9dd3e31209c7908ad46f02e3b09c73af193db2"]
  is: 11280360741
  says: "0x8e9dd3e3 holds 11,280.36 FiatTokenProxy -> 0x43506849d7c04f9138d1a2050bbf3a0c054402dd FiatTokenV2_2 at the block"
  for:
  - evidence-1
- id: "sel-verify"
  selector: "0x7579581472a50a7bc74be958029140e12935a087"
  fn: "verifySignatures(bytes[],(uint8,uint8,uint64,uint8,bytes))"
  says: "the code has the committee's signature check"
  for:
  - evidence-2
  - what
- id: "sel-blocklist"
  selector: "0x7579581472a50a7bc74be958029140e12935a087"
  fn: "updateBlocklistWithSignatures(bytes[],(uint8,uint8,uint64,uint8,bytes))"
  says: "the code has the signed blocklist update"
  for:
  - evidence-2
- id: "sel-upgrade"
  selector: "0x7579581472a50a7bc74be958029140e12935a087"
  fn: "upgradeWithSignatures(bytes[],(uint8,uint8,uint64,uint8,bytes))"
  says: "the code has the committee-signed upgrade"
  for:
  - evidence-2
  - justification
  - action
- id: "stake-a"
  call: "0x5dcb5f7becaa169377bf08e8a95c8b57d2c47b49"
  fn: "committeeStake(address)(uint16)"
  args: ["0x06a3a15017930d99cd93a047f3390742a5029c32"]
  is: 1000
  says: "a recently recovered signer is a member with stake 1,000"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-5dcb5f7b-signer-upgrade-only
---

## What happens

This contract checks the committee signatures that the Sui bridge needs to release tokens from its vault. It recovers each signer with ECDSA and adds up their stake. A quantum attacker who derives enough members' keys can empty the vault.

## Evidence

- [The bridge](https://etherscan.io/address/0xa5b1f063134d75fa1a292d3a60eb81fc6f51e768) checks its signatures here; its vault holds USDT, USDC and WETH.
- The [unverified code](https://etherscan.io/address/0x7579581472a50a7bc74be958029140e12935a087#code) has the entry points of the Sui bridge's open-source committee, which recovers each signer with ECDSA.

## Reviewer notes

### Mechanism

The proxy runs implementation 0x7579…a087, unverified. Its dispatcher has the selectors of MystenLabs' BridgeCommittee (verifySignatures, updateBlocklistWithSignatures, upgradeWithSignatures with the bridge Message struct, committeeStake, committeeIndex, blocklist, config, initialize, initializeConfig, upgradeToAndCall), so that open source is the lead for the logic. verifySignatures recovers each signature with ECDSA.tryRecover, refuses a blocklisted signer or one with no stake, and sums stake against the message's required stake. The bridge at 0xa5b1…e768 names this address as its committee. Members are set only by initialize, which is locked (initializer slot is 1); updateBlocklistWithSignatures only blocks or unblocks members; a new key needs upgradeWithSignatures, signed by the committee, which installs new code. Rated MEDIUM (exposure rubric, step 3): an upgrade that the committee signs.

### Checks

- eth_getCode at block 26,700,000: 170 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x8880af11c30353afd604cb43f9ef8875fc3f7c21
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x5dcb5f7becaa169377bf08e8a95c8b57d2c47b49: not verified; Etherscan shows only a Similar Match of 0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f, a lead
- Sourcify and Etherscan for 0x8880af11c30353afd604cb43f9ef8875fc3f7c21: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

### Questions

- Is the implementation 0x8880af11c30353afd604cb43f9ef8875fc3f7c21 upgradeable? The tool did not follow its upgrade path (its source is not verified); upgradeable says yes until a person reads it.
