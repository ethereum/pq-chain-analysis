---
id: contract-5dcb5f7b-signer-upgrade-only
format: 2
title: 'A bridge''s money locks if enough committee members take real code'
status: confirmed
severity: HIGH
justification: 'Users can''t make a member vouch; if enough move, the bridge''s money locks unless the members sign an upgrade first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5dcb5f7becaa169377bf08e8a95c8b57d2c47b49'
  code: bytecode
  code_url: https://etherscan.io/address/0x5dcb5f7becaa169377bf08e8a95c8b57d2c47b49#code
  proxy_of: '0x7579581472a50a7bc74be958029140e12935a087'
  copies: 2
  family: e8b3dec0a6edc9c871fea87919925ffd
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 401
impact: funds-locked
unfixed: third-party
action: Replace a member's key through a committee-signed upgrade before that member's account takes real code.
evidence_level: bytecode
checks:
- id: bridge
  call: '0xa5b1f063134d75fa1a292d3a60eb81fc6f51e768'
  fn: committee()(address)
  is: '0x5dcb5f7becaa169377bf08e8a95c8b57d2c47b49'
  says: the bridge names this address as its committee
  for:
  - evidence-1
  - what
  - whose
- id: vault-owner
  call: '0x8e9dd3e31209c7908ad46f02e3b09c73af193db2'
  fn: owner()(address)
  is: '0xa5b1f063134d75fa1a292d3a60eb81fc6f51e768'
  says: the vault belongs to the bridge
  for:
  - evidence-1
  - whose
- id: vault-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8e9dd3e31209c7908ad46f02e3b09c73af193db2'
  is: 853646869495
  says: the vault holds 853,646 USDT
  for:
  - evidence-1
  - whose
- id: vault-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8e9dd3e31209c7908ad46f02e3b09c73af193db2'
  is: 14457294872
  says: the vault holds 14,457 USDC
  for:
  - evidence-1
- id: vault-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8e9dd3e31209c7908ad46f02e3b09c73af193db2'
  is: 4515196298370446833
  says: the vault holds 4.5 WETH
  for:
  - evidence-1
- id: sel-verify
  selector: '0x7579581472a50a7bc74be958029140e12935a087'
  fn: verifySignatures(bytes[],(uint8,uint8,uint64,uint8,bytes))
  says: the code has the committee's signature check
  for:
  - evidence-2
  - what
- id: sel-blocklist
  selector: '0x7579581472a50a7bc74be958029140e12935a087'
  fn: updateBlocklistWithSignatures(bytes[],(uint8,uint8,uint64,uint8,bytes))
  says: the code has the signed blocklist update
  for:
  - evidence-2
  - what
- id: sel-upgrade
  selector: '0x7579581472a50a7bc74be958029140e12935a087'
  fn: upgradeWithSignatures(bytes[],(uint8,uint8,uint64,uint8,bytes))
  says: the code has the committee-signed upgrade
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init
  storage: '0x5dcb5f7becaa169377bf08e8a95c8b57d2c47b49'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 1
  says: initialize, the only setter of members, has run and is locked
  for:
  - what
- id: stake-a
  call: '0x5dcb5f7becaa169377bf08e8a95c8b57d2c47b49'
  fn: committeeStake(address)(uint16)
  args:
  - '0x06a3a15017930d99cd93a047f3390742a5029c32'
  is: 1000
  says: a recently recovered signer is a member with stake 1,000
  for:
  - what
- id: code-a
  code: '0x06a3a15017930d99cd93a047f3390742a5029c32'
  is: empty
  says: that member's account has no code
  for:
  - what
- id: ref-recover
  ref: https://github.com/MystenLabs/sui/blob/b4176b6e7109ccd56c59218802a5b860899d4243/bridge/evm/contracts/BridgeCommittee.sol#L75-L106
  says: verifySignatures recovers each signer with ECDSA.tryRecover and sums the stake of members
  for:
  - evidence-2
  - justification
  - what
- id: ref-stake
  ref: https://github.com/MystenLabs/sui/blob/b4176b6e7109ccd56c59218802a5b860899d4243/bridge/evm/contracts/BridgeCommittee.sol#L30-L57
  says: members and their stake are set only in initialize; updateBlocklistWithSignatures (lines 111-140) only flags
    them
  for:
  - what
- id: ref-upgrade
  ref: https://github.com/MystenLabs/sui/blob/b4176b6e7109ccd56c59218802a5b860899d4243/bridge/evm/contracts/utils/CommitteeUpgradeable.sol#L45-L73
  says: an upgrade needs committee signatures through upgradeWithSignatures
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5dcb5f7b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''Nothing breaks until a member''s account takes real code'' is false; a real
    bridge release reverts under EIP-8151 alone (replay), so drop it and file the activation failure as its own
    rated finding (likely PQ-18); what-2: a member with code does not just stop counting; including its signature
    reverts the whole check, so relayers must leave it out (the card was edited after this answer)'
- who: reader-61, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Bridge committee proxy named by bridge 0xa5b1f063: it checks committee ECDSA signatures and sums
    stake; member keys change only through a committee-signed upgrade, so the issue moves from rotate-signer-before-migrating
    to signer-upgrade-only, INFORMATIONAL PQ-17 candidate (unverified implementation, logic matched to MystenLabs''
    BridgeCommittee by selectors). Refuter objected that a real release reverts under EIP-8151 alone and that a
    migrated member''s signature reverts the whole check. Resolved by the reader: that release is sent to the bridge
    0xa5b1f063, which now has its own sender-gas-limits row; justification now scopes to the key set and names relayer
    gas as separate; what-2 now says such a signature reverts the check and must be left out; title rewritten.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks pass; implementation selectors match Sui BridgeCommittee, whose verifySignatures needs tryRecover to return a staked signer and has no setter for members besides the locked initialize"
  claims: "715785beaa976a301b5fb031610aeb69e89dde2e530e9709c4ad10af77d3d765"
- who: "skylenet:T-01a2bf16-6f09-7421-9abd-d8b79264237a, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bridge committee, vault balances, selector and open-source committee checks match."
  claims: "ea3c261987afda41b26979595335ad45fb569476249560975e345ee366020d61"
related: []
---

## What happens

A bridge pays out of its vault, 853,646 USDT among other tokens, only when this committee's members with enough stake sign with ECDSA. If enough of them take real code, nothing pays out, and the upgrade that could replace them needs their signatures too. Users can't make a member vouch.

## Evidence

- [The bridge](https://etherscan.io/address/0xa5b1f063134d75fa1a292d3a60eb81fc6f51e768) checks its signatures here; its vault holds USDT, USDC and WETH.
- The [unverified code](https://etherscan.io/address/0x7579581472a50a7bc74be958029140e12935a087#code) has the entry points of the Sui bridge's open-source committee, which recovers each signer with ECDSA.

## Reviewer notes

### Mechanism

The proxy runs implementation 0x7579…a087, unverified. Its dispatcher has the selectors of MystenLabs' BridgeCommittee (verifySignatures, updateBlocklistWithSignatures, upgradeWithSignatures with the bridge Message struct, committeeStake, committeeIndex, blocklist, config, initialize, initializeConfig, upgradeToAndCall), so that open source is the lead for the logic. verifySignatures recovers each signature with ECDSA.tryRecover, refuses a blocklisted signer or one with no stake, and sums stake against the message's required stake. The bridge at 0xa5b1…e768 names this address as its committee. Members are set only by initialize, which is locked (initializer slot is 1); updateBlocklistWithSignatures only blocks or unblocks members; a new key needs upgradeWithSignatures, signed by the committee, which installs new code. Under EIP-8151 a member whose account has real code recovers nothing, so its signature makes the whole set revert until it is left out; enough such members stop transfers. Relayers bring the members' signatures, and users of the bridge lose when too few count. Unfixed: third-party. Like bridgeimplementation-3ee18b22, rated HIGH: users' funds would lock for good, and only an upgrade the members sign first prevents it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a member with code: the source's verifySignatures has none (lines 75-106); the deployed code is unverified, so this rests on the matching selectors.
- Ruled out: a function that adds or replaces a member: the dispatcher's selectors are those listed in the mechanism and none writes the stake mapping except initialize, which is locked.
- Ruled out: a fixed gas amount for the recovery: the scan found no constant (ec_gas_const empty), and tryRecover forwards all gas.
- Ruled out: the replay of 0xdf403e8225d6c97e71884bbc98af9da53304f458d045df55a84d1230d10dd9db fails under EIP-8151 alone; it is a call to the bridge 0xa5b1…e768 with a gas limit of 409,446, so a sender-gas-limits card belongs to that bridge, not here.
- Ruled out: the members seen in recent recoveries (0x06a3…9c32, 0x000d…7bf0, 0x1f58…20f8) have no code, hold stake (1,000, 921, 1,000) and are not blocklisted at the block.
- Ruled out: the official Sui bridge 0xda3b…92fd names another committee (0xee2d…416f), not this address.
- Not established: which team runs this bridge and committee. The code uses Sui's message prefix, but Sui's documentation names another bridge. It does not change the rating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to HIGH: someone other than the signer loses and can't make it vouch (#6011).
- 2026-12-28: the open questions were answered or stated as not established, so the card can be confirmed (#6034).
