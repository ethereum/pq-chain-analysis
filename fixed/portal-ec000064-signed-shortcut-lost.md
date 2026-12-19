---
id: portal-ec000064-signed-shortcut-lost
format: 2
title: Portal users whose accounts take real code lose gasless openFor, keep open
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a user moves its account to real code; that user can still open intents directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec000064576f9c95a8623bc0eff3db6d296ea6df'
  name: Portal
  code: verified
  code_url: https://etherscan.io/address/0xec000064576f9c95a8623bc0eff3db6d296ea6df#code
  copies: 7
  family: c5f652cd48cf6b4d21da35f148c31b46
value:
  usd: 0
  basis: held
activity:
  txs_90d: 64343
impact: liveness
action: Tell users whose accounts will take real code to use open, publishAndFund or a relayer's publishAndFundFor,
  not signed orders.
evidence_level: source
checks:
- id: openfor
  source: '0xec000064576f9c95a8623bc0eff3db6d296ea6df'
  file: contracts/ERC7683/OriginSettler.sol
  lines:
  - 99
  - 101
  has: if (!_validateOrderSig(order, signature)) {
  says: openFor reverts unless the order's signature checks out
  for:
  - evidence-1
  - what
- id: funder
  source: '0xec000064576f9c95a8623bc0eff3db6d296ea6df'
  file: contracts/ERC7683/OriginSettler.sol
  lines:
  - 109
  - 115
  has: order.user
  says: openFor publishes and funds the intent from the user named in the order
  for:
  - what
- id: validate
  source: '0xec000064576f9c95a8623bc0eff3db6d296ea6df'
  file: contracts/ERC7683/OriginSettler.sol
  lines:
  - 171
  - 174
  has: return signer == order.user;
  says: the recovered signer must equal the user named in the order
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xec000064576f9c95a8623bc0eff3db6d296ea6df'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the precompile with no fixed gas amount
  for:
  - evidence-1
  - what
- id: open
  source: '0xec000064576f9c95a8623bc0eff3db6d296ea6df'
  file: contracts/ERC7683/OriginSettler.sol
  lines:
  - 48
  - 62
  has: msg.sender
  says: open publishes and funds an intent from the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: publish
  source: '0xec000064576f9c95a8623bc0eff3db6d296ea6df'
  file: contracts/IntentSource.sol
  lines:
  - 285
  - 298
  has: msg.sender
  says: publishAndFund publishes and funds an intent from the caller with no signature
  for:
  - action
  - evidence-2
  - justification
- id: sel-openfor
  selector: '0xec000064576f9c95a8623bc0eff3db6d296ea6df'
  fn: openFor((address,address,uint256,uint256,uint32,uint32,bytes32,bytes),bytes,bytes)
  says: openFor is in the deployed code
  for:
  - what
- id: no-1271
  bytecode: '0xec000064576f9c95a8623bc0eff3db6d296ea6df'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xec000064576f9c95a8623bc0eff3db6d296ea6df'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: fundfor-nosig
  source: '0xec000064576f9c95a8623bc0eff3db6d296ea6df'
  file: contracts/vault/Vault.sol
  lines:
  - 53
  - 74
  has: _fundFrom(funder, token, remaining);
  says: fundFor pulls from the funder's allowances with no signature
  for:
  - action
- id: openfor-deadline-only
  source: '0xec000064576f9c95a8623bc0eff3db6d296ea6df'
  file: contracts/ERC7683/OriginSettler.sol
  lines:
  - 83
  - 85
  has: if (block.timestamp > order.openDeadline) {
  says: openFor's only time gate is each order's own deadline
  for:
  - notes
- id: open-topic-in-code
  bytecode: '0xec000064576f9c95a8623bc0eff3db6d296ea6df'
  has: 3448bbc2203c608599ad448eeb1007cea04b788ac631f9f558e8dd01a3c27b3d
  says: the Open event emitted by open and openFor has this topic in the deployed code
  for:
  - what
- id: deployed
  code: '0xec000064576f9c95a8623bc0eff3db6d296ea6df'
  is: empty
  at: 25369328
  says: no code before block 25,369,329
  for:
  - what
- id: last-event
  logs: '0xec000064576f9c95a8623bc0eff3db6d296ea6df'
  topic: '0xc471de166a60c0b81727dfa2f57d4fc3ad1b45b057c1f034b7058365613bde8d'
  from: 26091852
  to: 26091852
  min: 1
  says: an event at block 26,091,852, the last found
  for:
  - what
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xec000064576f9c95a8623bc0eff3db6d296ea6df'
  is: '0'
  says: the Portal holds no ETH
  for:
  - notes
- id: open-never-1
  logs: '0xec000064576f9c95a8623bc0eff3db6d296ea6df'
  topic: '0x3448bbc2203c608599ad448eeb1007cea04b788ac631f9f558e8dd01a3c27b3d'
  from: 25650000
  to: 25651999
  count: 0
  says: no Open event in blocks 25,650,000-25,651,999 (a sample; every 2,000-block range since deployment read alike)
  for:
  - what
- id: published-seen-1
  logs: '0xec000064576f9c95a8623bc0eff3db6d296ea6df'
  topic: '0x43974895be1bcec7344337863fa7de24a0d1c315c0a994f663fe0ee220ddc8e4'
  from: 25650000
  to: 25651999
  min: 19
  says: in the same range intents were published through publish/publishAndFund
  for:
  - what
- id: open-never-2
  logs: '0xec000064576f9c95a8623bc0eff3db6d296ea6df'
  topic: '0x3448bbc2203c608599ad448eeb1007cea04b788ac631f9f558e8dd01a3c27b3d'
  from: 25900000
  to: 25901999
  count: 0
  says: no Open event in blocks 25,900,000-25,901,999 (a sample; every 2,000-block range since deployment read alike)
  for:
  - what
- id: published-seen-2
  logs: '0xec000064576f9c95a8623bc0eff3db6d296ea6df'
  topic: '0x43974895be1bcec7344337863fa7de24a0d1c315c0a994f663fe0ee220ddc8e4'
  from: 25900000
  to: 25901999
  min: 19
  says: in the same range intents were published through publish/publishAndFund
  for:
  - what
- id: open-never-3
  logs: '0xec000064576f9c95a8623bc0eff3db6d296ea6df'
  topic: '0x3448bbc2203c608599ad448eeb1007cea04b788ac631f9f558e8dd01a3c27b3d'
  from: 26090000
  to: 26091999
  count: 0
  says: no Open event in blocks 26,090,000-26,091,999 (a sample; every 2,000-block range since deployment read alike)
  for:
  - what
- id: published-seen-3
  logs: '0xec000064576f9c95a8623bc0eff3db6d296ea6df'
  topic: '0x43974895be1bcec7344337863fa7de24a0d1c315c0a994f663fe0ee220ddc8e4'
  from: 26090000
  to: 26091999
  min: 19
  says: in the same range intents were published through publish/publishAndFund
  for:
  - what
- id: idle-after-1
  logs: '0xec000064576f9c95a8623bc0eff3db6d296ea6df'
  topic: '0xc471de166a60c0b81727dfa2f57d4fc3ad1b45b057c1f034b7058365613bde8d'
  from: 26092000
  to: 26093999
  count: 0
  says: 'no event in blocks 26,092,000-26,093,999 (a sample; every range 26,092,000-26,538,999 read: no log)'
  for:
  - what
- id: idle-pub-1
  logs: '0xec000064576f9c95a8623bc0eff3db6d296ea6df'
  topic: '0x43974895be1bcec7344337863fa7de24a0d1c315c0a994f663fe0ee220ddc8e4'
  from: 26092000
  to: 26093999
  count: 0
  says: no intent published in blocks 26,092,000-26,093,999
  for:
  - what
- id: idle-after-2
  logs: '0xec000064576f9c95a8623bc0eff3db6d296ea6df'
  topic: '0xc471de166a60c0b81727dfa2f57d4fc3ad1b45b057c1f034b7058365613bde8d'
  from: 26436999
  to: 26438999
  count: 0
  says: 'no event in blocks 26,436,999-26,438,999 (a sample; every range 26,092,000-26,538,999 read: no log)'
  for:
  - what
- id: idle-pub-2
  logs: '0xec000064576f9c95a8623bc0eff3db6d296ea6df'
  topic: '0x43974895be1bcec7344337863fa7de24a0d1c315c0a994f663fe0ee220ddc8e4'
  from: 26436999
  to: 26438999
  count: 0
  says: no intent published in blocks 26,436,999-26,438,999
  for:
  - what
- id: idle-after-3
  logs: '0xec000064576f9c95a8623bc0eff3db6d296ea6df'
  topic: '0xc471de166a60c0b81727dfa2f57d4fc3ad1b45b057c1f034b7058365613bde8d'
  from: 26536999
  to: 26538999
  count: 0
  says: 'no event in blocks 26,536,999-26,538,999 (a sample; every range 26,092,000-26,538,999 read: no log)'
  for:
  - what
- id: idle-pub-3
  logs: '0xec000064576f9c95a8623bc0eff3db6d296ea6df'
  topic: '0x43974895be1bcec7344337863fa7de24a0d1c315c0a994f663fe0ee220ddc8e4'
  from: 26536999
  to: 26538999
  count: 0
  says: no intent published in blocks 26,536,999-26,538,999
  for:
  - what
- id: last-date
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  at: 26091852
  is: '1790790047'
  says: block 26,091,852, the last event found, is dated 2026-09-30
  for:
  - what
- id: no-caller-check
  source: '0xec000064576f9c95a8623bc0eff3db6d296ea6df'
  file: contracts/ERC7683/OriginSettler.sol
  lines:
  - 78
  - 82
  has: ) external payable {
  says: 'openFor is external with no caller check: anyone holding the signed order can send it'
  for:
  - what
- id: publish-for
  source: '0xec000064576f9c95a8623bc0eff3db6d296ea6df'
  file: contracts/IntentSource.sol
  lines:
  - 392
  - 408
  has: funder,
  says: publishAndFundFor publishes and funds an intent from a named funder's allowance, no signature
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ec000064-b, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Portal: openFor opens a user''s ECDSA-signed order (no ERC-1271; anyone holding it can open)
    beside direct open/publishAndFund and a relayer''s publishAndFundFor; openFor and open never opened an intent
    here; last event found 2026-09-30 but calls in the 90-day window, so in use. LOW -> INFORMATIONAL PQ-19, liveness.
    Redone with the refuter''s dormancy and wording points; the same refuter agreed.'
related: []
---

## What happens

Anyone holding a user's ECDSA-signed order can open its intent here (openFor), or the user opens it itself; neither path has ever opened one here (no Open event found). Last event found 2026-09-30. A user whose account takes real code loses openFor, keeps open; an EIP-7702 delegation keeps openFor.

## Evidence

- [openFor](https://etherscan.io/address/0xec000064576f9c95a8623bc0eff3db6d296ea6df#code) recovers the order's signer with ECDSA and reverts unless it equals the user named in the order.
- [open and publishAndFund](https://etherscan.io/address/0xec000064576f9c95a8623bc0eff3db6d296ea6df#code) publish and fund the same intent from the caller, with no signature.

## Reviewer notes

### Mechanism

Portal inherits IntentSource, which implements OriginSettler. openFor (OriginSettler.sol lines 78-118) checks the open deadline, the settler address, the chain and the order type, then _validateOrderSig (lines 154-175) builds the EIP-712 hash of the gasless order, recovers the signer with OpenZeppelin ECDSA.recover (plain ecrecover, ECDSA.sol line 142, no fixed gas amount) and returns signer == order.user; on false openFor reverts (lines 99-101). It then calls _publishAndFund with order.user as the funder (lines 109-115), which pulls the reward tokens from that user's allowance (IntentSource.sol lines 674-695). open (OriginSettler.sol lines 48-66) and publishAndFund (IntentSource.sol lines 285-299) run the same _publishAndFund with msg.sender as the funder, with no signature. Under EIP-8151 the recovery returns nothing for an account with real code, so openFor reverts for that user; an EIP-7702 delegation still recovers. Neither isValidSignature selector is in the runtime code. openFor has no caller check. No Open event (emitted by open and openFor) since deployment; intents came through publish and publishAndFund.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for users with code: neither selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a break with nobody migrating: ECDSA.recover calls ecrecover with no fixed gas amount.
- Ruled out: another signed path in this code: fundFor and publishAndFundFor use a Permit2-like contract's allowance and recover nothing here; Inbox, Executor and the vaults recover nothing.
- Ruled out: a locked balance: a user with real code keeps open, publishAndFund and fund by direct calls; the Portal itself holds no ETH or priced token at the block.
- Ruled out: the old LOW rating: a user must move its own account to real code first, so this is a migration notice.
- Ruled out: retirement: the Portal had calls in the 90-day window, so it counts as in use; its last event found is at block 26,091,852 (2026-09-30), with no log of any kind from 26,092,000 to 26,538,999 (every 2,000-block range read), and no Open event since deployment at 25,369,329.
- Ruled out: a gas row: openFor has never opened an intent here, so no real sender has a tight limit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
