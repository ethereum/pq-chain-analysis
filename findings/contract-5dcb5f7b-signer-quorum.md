---
id: contract-5dcb5f7b-signer-quorum
format: 2
title: "A bridge committee approves vault releases with ECDSA signatures"
status: confirmed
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
  usd: 341846
  whose: users
  basis: escrow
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
  - whose
- id: "vault-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8e9dd3e31209c7908ad46f02e3b09c73af193db2"]
  is: 11280360741
  says: "0x8e9dd3e3 holds 11,280.36 FiatTokenProxy -> 0x43506849d7c04f9138d1a2050bbf3a0c054402dd FiatTokenV2_2 at the block"
  for:
  - evidence-1
- id: "vault-weth"
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8e9dd3e31209c7908ad46f02e3b09c73af193db2"]
  is: 4515196298370446833
  says: "the vault holds 4.52 WETH at the block"
  for:
  - evidence-1
- id: "eth-usd"
  call: "0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419"
  fn: "latestAnswer()(int256)"
  is: 155935806288
  says: "the ETH / USD feed gives 1,559.36 at the block"
  for:
  - notes
- id: "bridge-live"
  call: "0xa5b1f063134d75fa1a292d3a60eb81fc6f51e768"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused at the block"
  for:
  - what
- id: "bridge-release"
  selector: "0xcf8c3711071e5b0ca99466cd3e927bacc2e0f72d"
  fn: "transferBridgedTokensWithSignatures(bytes[],(uint8,uint8,uint64,uint8,bytes))"
  says: "the bridge's code has the signed release"
  for:
  - what
- id: "limiter-committee"
  call: "0xf989d52bfe127a75131ec15012d8f3483bcc79c1"
  fn: "committee()(address)"
  is: "0x5dcb5f7becaa169377bf08e8a95c8b57d2c47b49"
  says: "the bridge's rate limiter trusts the same committee"
  for:
  - notes
- id: "limiter-signed-update"
  selector: "0xf8e7bb96d68cc622ec51fd980bcacdc74287c3de"
  fn: "updateLimitWithSignatures(bytes[],(uint8,uint8,uint64,uint8,bytes))"
  says: "the limiter's code has a committee-signed limit update"
  for:
  - notes
- id: "other-committee"
  call: "0xda3bd1fe1973470312db04551b65f401bc8a92fd"
  fn: "committee()(address)"
  is: "0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f"
  says: "another bridge, 0xda3bd1fe, trusts a different committee"
  for:
  - notes
- id: "upgrade-tx"
  tx: "0xdaf5ad514fa3ed40369cbbbd6be76fd24af14d086457c099c9dbdf61b3bddea5"
  to: "0x5dcb5f7becaa169377bf08e8a95c8b57d2c47b49"
  ok: true
  says: "the transaction of that upgrade was sent to this proxy and succeeded"
  for:
  - notes
- id: "signed-upgrade"
  logs: "0x5dcb5f7becaa169377bf08e8a95c8b57d2c47b49"
  topic: "0xbc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b"
  from: 26524881
  to: 26524881
  has: "8880af11c30353afd604cb43f9ef8875fc3f7c21"
  says: "the committee installed the current code in block 26,524,881"
  for:
  - justification
  - action
  - notes
- id: "sel-verify"
  selector: "0x8880af11c30353afd604cb43f9ef8875fc3f7c21"
  fn: "verifySignatures(bytes[],(uint8,uint8,uint64,uint8,bytes))"
  says: "the code has the committee's signature check"
  for:
  - evidence-2
  - what
- id: "sel-blocklist"
  selector: "0x8880af11c30353afd604cb43f9ef8875fc3f7c21"
  fn: "updateBlocklistWithSignatures(bytes[],(uint8,uint8,uint64,uint8,bytes))"
  says: "the code has the signed blocklist update"
  for:
  - evidence-2
- id: "sel-upgrade"
  selector: "0x8880af11c30353afd604cb43f9ef8875fc3f7c21"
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
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bridge committee() names this proxy, the vault's owner is the bridge and its balances read as stated; the committee-signed upgrade is logged in block 26,524,881"
  claims: "16daa63137a6beca52c9df9b21a3fb425b376b1d5449154c9d8ebd55e2812a4b"
related:
- contract-5dcb5f7b-signer-upgrade-only
---

## What happens

This contract checks the committee signatures that a bridge running the Sui bridge's open-source code needs to release tokens from its vault. It recovers each signer with ECDSA and adds up their stake. A quantum attacker who derives enough members' keys can sign releases and empty the vault.

## Evidence

- [The bridge](https://etherscan.io/address/0xa5b1f063134d75fa1a292d3a60eb81fc6f51e768) checks its signatures here; its vault holds about $342,000 in USDT, USDC and WETH.
- The [unverified code](https://etherscan.io/address/0x8880af11c30353afd604cb43f9ef8875fc3f7c21#code) it runs has the entry points of the Sui bridge's open-source committee, which recovers each signer with ECDSA.

## Reviewer notes

### Mechanism

The proxy runs 0x8880af11, unverified code whose dispatcher has the selectors of MystenLabs' BridgeCommittee: verifySignatures, updateBlocklistWithSignatures and upgradeWithSignatures. In that source each signature is recovered with ECDSA and the signer's stake is added; members are set once, by initialize, and an upgrade needs committee signatures. The bridge 0xa5b1f063 asks this address to check each signed release from its vault 0x8e9dd3e3; it is not paused, and its rate limiter trusts the same committee for limit updates. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade that the committee signs, and it signed one in block 26,524,881.

### Checks

- Header facts: this address alone, at block 26,700,000.
- Upgrade path: the logged upgrade to 0x8880af11 in block 26,524,881 came from transaction 0xdaf5ad51 to this proxy, whose input starts with the selector of upgradeWithSignatures (0xfa72a6d0), so the committee still signs upgrades.
- Value: escrow, $341,846: the vault's USDT, USDC and WETH at block 26,700,000 at the tools/tokens.json prices (ETH at $1,559.36). The vault has also received unpriced tokens (Xatu transfers to it), left out. This address holds nothing itself.
- Whose: users. The vault keeps what users lock to bridge out; the bridge owns it.
- Team: not named. The bridge 0xda3bd1fe1973470312db04551b65f401bc8a92fd trusts another committee (0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f), so this deployment is not that one; who runs it is not established.
- Ruled out: a way to pass the check without the key: each path compares the recovered address with a member's stake.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader; the open question on the upgrade path settled by the logged committee-signed upgrade, value read as escrow, and the title no longer names the official Sui bridge.
