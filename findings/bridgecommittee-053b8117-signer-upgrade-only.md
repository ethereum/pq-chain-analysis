---
id: bridgecommittee-053b8117-signer-upgrade-only
format: 2
title: 'Bridge releases stop for good if the main committee member takes real code'
status: confirmed
severity: HIGH
justification: 'Users can''t make a member vouch; if enough move, the bridge''s money locks unless the members sign an upgrade first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x053b8117e1c05d78741479a8a0f6ceeb9e975598'
  name: BridgeCommittee
  code: verified
  code_url: https://etherscan.io/address/0xb4b74b55943e6e42159e9cecc48a9b39457fe93e#code
  proxy_of: '0xb4b74b55943e6e42159e9cecc48a9b39457fe93e'
  copies: 2
  family: 172cda69f22a2862e6c514ff0de6495b
  upgradeable: 'yes'
  admin: none
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: funds-locked
unfixed: third-party
action: Sign an upgrade that lets the committee replace its members before any member's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xb4b74b55943e6e42159e9cecc48a9b39457fe93e'
  file: contracts/BridgeCommittee.sol
  line: 13
  has: contract BridgeCommittee is IBridgeCommittee, CommitteeUpgradeable {
  says: the code that runs here declares the contract BridgeCommittee
  for:
  - name
- id: proxy
  storage: '0x053b8117e1c05d78741479a8a0f6ceeb9e975598'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b4b74b55943e6e42159e9cecc48a9b39457fe93e'
  says: the address is a proxy whose implementation slot holds the verified implementation
  for:
  - proxy_of
  - upgradeable
- id: recover
  source: '0xb4b74b55943e6e42159e9cecc48a9b39457fe93e'
  file: contracts/BridgeCommittee.sol
  line: 92
  has: (signer,,) = ECDSA.tryRecover(BridgeUtils.computeHash(message), v, r, s);
  says: each signature is recovered with ECDSA, with no other branch on that line
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xb4b74b55943e6e42159e9cecc48a9b39457fe93e'
  file: dependencies/@openzeppelin-contracts-5.0.1/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers with the ecrecover precompile
  for:
  - justification
  - what
- id: stake
  source: '0xb4b74b55943e6e42159e9cecc48a9b39457fe93e'
  file: contracts/BridgeCommittee.sol
  line: 95
  has: 'require(committeeStake[signer] > 0, "BridgeCommittee: Signer has no stake");'
  says: a recovered signer must have stake above zero
  for:
  - evidence-1
  - what
- id: sum
  source: '0xb4b74b55943e6e42159e9cecc48a9b39457fe93e'
  file: contracts/BridgeCommittee.sol
  line: 102
  has: approvalStake += committeeStake[signer];
  says: the stake of each recovered signer is added up
  for:
  - what
- id: setup
  source: '0xb4b74b55943e6e42159e9cecc48a9b39457fe93e'
  file: contracts/BridgeCommittee.sol
  line: 51
  has: committeeStake[committee[i]] = stake[i];
  says: stake is written in the setup function, in the loop over the committee
  for:
  - justification
  - what
- id: init
  source: '0xb4b74b55943e6e42159e9cecc48a9b39457fe93e'
  file: contracts/BridgeCommittee.sol
  lines:
  - 30
  - 32
  has: initializer
  says: that setup function carries the initializer modifier
  for:
  - what
- id: blk
  source: '0xb4b74b55943e6e42159e9cecc48a9b39457fe93e'
  file: contracts/BridgeCommittee.sol
  lines:
  - 134
  - 139
  has: blocklist[_blocklist[i]] = isBlocklisted;
  says: a blocklist update only sets a flag per address and writes no stake
  for:
  - what
- id: authz
  source: '0xb4b74b55943e6e42159e9cecc48a9b39457fe93e'
  file: contracts/utils/CommitteeUpgradeable.sol
  line: 81
  has: 'require(_upgradeAuthorized, "CommitteeUpgradeable: Unauthorized upgrade");'
  says: an upgrade is authorised only while the upgrade flag is set
  for:
  - action
  - admin
  - evidence-2
  - justification
  - upgradeable
  - what
- id: flag
  source: '0xb4b74b55943e6e42159e9cecc48a9b39457fe93e'
  file: contracts/utils/CommitteeUpgradeable.sol
  line: 68
  has: _upgradeAuthorized = true;
  says: the upgrade flag is set in the signed upgrade function
  for:
  - action
  - admin
  - evidence-2
  - justification
  - upgradeable
  - what
- id: signedup
  source: '0xb4b74b55943e6e42159e9cecc48a9b39457fe93e'
  file: contracts/utils/CommitteeUpgradeable.sol
  line: 58
  has: verifyMessageAndSignatures(message, signatures, BridgeUtils.UPGRADE)
  says: that function runs only after the committee's signatures on an upgrade message are verified
  for:
  - action
  - evidence-2
  - what
- id: need
  source: '0xb4b74b55943e6e42159e9cecc48a9b39457fe93e'
  file: contracts/utils/BridgeUtils.sol
  line: 59
  has: uint32 public constant UPGRADE_STAKE_REQUIRED = 5001;
  says: an upgrade message needs 5001 of 10000 stake
  for:
  - action
- id: mstake
  call: '0x053b8117e1c05d78741479a8a0f6ceeb9e975598'
  fn: committeeStake(address)(uint16)
  args:
  - '0x3a2da75b23968b4eae2afe481e4b9e498e416b1e'
  is: 10000
  says: one committee member holds a stake of 10000
  for:
  - what
- id: mblk
  call: '0x053b8117e1c05d78741479a8a0f6ceeb9e975598'
  fn: blocklist(address)(bool)
  args:
  - '0x3a2da75b23968b4eae2afe481e4b9e498e416b1e'
  is: false
  says: that member is not blocklisted
  for:
  - what
- id: mcode
  code: '0x3a2da75b23968b4eae2afe481e4b9e498e416b1e'
  is: empty
  says: that member's account holds no code
  for:
  - what
- id: mnonce
  nonce: '0x3a2da75b23968b4eae2afe481e4b9e498e416b1e'
  is: 0
  says: that member's account has sent no transaction
  for:
  - what
- id: cfg
  call: '0xb3ef723ddef98a543e9e1079d193820381f8cb17'
  fn: committee()(address)
  is: '0x053b8117e1c05d78741479a8a0f6ceeb9e975598'
  says: a config contract names this contract as its committee
  for:
  - what
- id: bridge
  call: "0xdff2aa095e4384b2a0824b37f660eed8d3726045"
  fn: committee()(address)
  is: "0x053b8117e1c05d78741479a8a0f6ceeb9e975598"
  says: "a bridge names this contract as its committee"
  for: [what, justification, notes]
- id: bridge-vault
  call: "0xdff2aa095e4384b2a0824b37f660eed8d3726045"
  fn: vault()(address)
  is: "0xe06a0602cbabd63a4922d563d6b020fb825f0b27"
  says: "the vault that bridge pays from"
  for: [what, justification, notes]
- id: vault-owner
  call: "0xe06a0602cbabd63a4922d563d6b020fb825f0b27"
  fn: owner()(address)
  is: "0xdff2aa095e4384b2a0824b37f660eed8d3726045"
  says: "the vault belongs to that bridge"
  for: [justification, notes]
- id: unpaused
  call: "0xdff2aa095e4384b2a0824b37f660eed8d3726045"
  fn: paused()(bool)
  is: false
  says: "that bridge is not paused"
  for: [what, notes]
- id: vault-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0xe06a0602cbabd63a4922d563d6b020fb825f0b27"]
  is: 0
  says: "the vault holds no USDC"
  for: [notes]
- id: vault-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0xe06a0602cbabd63a4922d563d6b020fb825f0b27"]
  is: 0
  says: "the vault holds no USDT"
  for: [notes]
- id: vault-weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: balanceOf(address)(uint256)
  args: ["0xe06a0602cbabd63a4922d563d6b020fb825f0b27"]
  is: 0
  says: "the vault holds no WETH"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-053b8117, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-86, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-settled after the lead''s correction (#2282): whose describes value.usd by its basis; this
    address holds nothing, so whose is empty and the supply read no longer backs it; the text and the other checks
    are as the earlier accepted draft; a new reviewer verdict is recorded.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Stake is written only at BridgeCommittee.sol:51 in initialize; upgrade needs committee signatures (CommitteeUpgradeable.sol:58,68,81); live member state read at the block."
  claims: "5b66793393e12aef6b0a31b7b90f7c1d97d61779a1f4a1b192f0216b85727f1a"
- who: "skylenet:T-01a2bf91-a1bd-751a-b94e-e060b4bf555c, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignatures recovers ECDSA signers and sums stake; one member holds 10,000; upgrade needs 5,001 signed stake; all checks match."
  claims: "ec40ad145360040171c09037f0f44483e7cfcffb9c45314aaf77557728b6d7e2"
related: []
---

## What happens

This committee's ECDSA signatures release a bridge's tokens. One member read holds 10,000 stake. If members with enough stake take real code, no release passes, and the upgrade that could replace them needs their signatures too. Users can't make a member vouch; a 7702 delegation still works.

## Evidence

- [verifySignatures](https://etherscan.io/address/0xb4b74b55943e6e42159e9cecc48a9b39457fe93e#code) recovers each signer with ECDSA and needs stake above zero.
- [upgradeWithSignatures](https://etherscan.io/address/0xb4b74b55943e6e42159e9cecc48a9b39457fe93e#code) authorises an upgrade once the committee has signed it.

## Reviewer notes

### Mechanism

recover and ecrecover: each signature goes through ECDSA tryRecover. stake and sum: a recovered address needs stake above zero and its stake is added. setup and init: stake is written only in the initializer. blk: a blocklist update sets only a flag. authz, flag and signedup: an upgrade passes only after the committee's signed upgrade message, which needs the stake of need. mstake, mblk, mcode, mnonce and cfg: the state at the block. Relayers bring the members' signatures, and users of the bridge lose when too few count. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). Like bridgeimplementation-3ee18b22, rated HIGH: users' funds would lock for good, and only an upgrade the members sign first prevents it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: blk: updateBlocklistWithSignatures only sets a flag per address; it cannot add a member or give stake.
- Ruled out: authz and flag: no unsigned path authorises an upgrade.
- Who relies on it: the bridge 0xdff2aa09, made in the same block and open. Its vault 0xe06a0602 holds no USDC, USDT or WETH at the block, which doesn't set the rating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to HIGH: someone other than the signer loses and can't make it vouch (#6011).
- 2026-12-28: a search result no check showed is dropped (#6034).
- 2026-12-29: the bridge and the vault behind this committee were read (batch 24, #6034).
