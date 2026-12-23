---
id: accesscontrolledoffchainaggregator-0bdde46b-rotate-signer-before-migrating
format: 2
title: Price feed rejects a report signed by an oracle that moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until a signer moves its account to real code; the owner can then replace that signer
  with setConfig.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0bdde46b81c093b02a35591ade8d277cc68b6d69'
  name: AccessControlledOffchainAggregator
  code: verified
  code_url: https://etherscan.io/address/0x0bdde46b81c093b02a35591ade8d277cc68b6d69#code
  copies: 3
  family: 6e45cb0384f841ef634fd4256bb0123c
  upgradeable: 'no'
  admin: '0xbfc7301735c0391ef404c4961b3cb51c5d3676c5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 166
impact: liveness
action: Replace any signer key with setConfig before moving that signer's account to real code.
evidence_level: executed
checks:
- id: description
  call: '0x0bdde46b81c093b02a35591ade8d277cc68b6d69'
  fn: description()(string)
  is: ENZOBTC/USD
  says: the feed reports the ENZOBTC/USD price
  for:
  - what
- id: enough
  source: '0x0bdde46b81c093b02a35591ade8d277cc68b6d69'
  file: contracts/offchain-aggregator/OffchainAggregator.sol
  line: 625
  has: require(_rs.length > r.hotVars.threshold, "not enough signatures");
  says: a report is accepted only with more signatures than the fault threshold
  for:
  - what
- id: ecdsa
  source: '0x0bdde46b81c093b02a35591ade8d277cc68b6d69'
  file: contracts/offchain-aggregator/OffchainAggregator.sol
  line: 666
  has: address signer = ecrecover(h, uint8(r.vs[i])+27, _rs[i], _ss[i]);
  says: each signature in the report is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: role
  source: '0x0bdde46b81c093b02a35591ade8d277cc68b6d69'
  file: contracts/offchain-aggregator/OffchainAggregator.sol
  lines:
  - 667
  - 668
  has: require(o.role == Role.Signer, "address not authorized to sign");
  says: the recovered address must hold the signer role in the stored set
  for:
  - evidence-1
  - what
- id: setconfig
  source: '0x0bdde46b81c093b02a35591ade8d277cc68b6d69'
  file: contracts/offchain-aggregator/OffchainAggregator.sol
  lines:
  - 161
  - 170
  has: onlyOwner()
  says: setConfig, the function that installs the signer set, is restricted to the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: writes
  source: '0x0bdde46b81c093b02a35591ade8d277cc68b6d69'
  file: contracts/offchain-aggregator/OffchainAggregator.sol
  lines:
  - 185
  - 194
  has: s_oracles[_signers[i]] = Oracle(uint8(i), Role.Signer);
  says: setConfig stores each new address with the signer role
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x0bdde46b81c093b02a35591ade8d277cc68b6d69'
  fn: owner()(address)
  is: '0xbfc7301735c0391ef404c4961b3cb51c5d3676c5'
  says: the owner account that can replace the signer set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: live
  call: '0x0bdde46b81c093b02a35591ade8d277cc68b6d69'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - 1145
  - 6448557322600
  - 1794884435
  - 1794884435
  - 1145
  says: 'the feed is live: round 1,145, updated 2026-11-17'
  for:
  - notes
- id: signers
  storage: '0x0bdde46b81c093b02a35591ade8d277cc68b6d69'
  slot: '0x29'
  is: '0x7'
  says: the stored signer array holds seven addresses
  for:
  - what
- id: hotvars
  storage: '0x0bdde46b81c093b02a35591ade8d277cc68b6d69'
  slot: '0x2b'
  is: '0x00000000000000000479020001c0f805fbb6e724b017a046c36e97a30fec89ab'
  says: the hot storage holds the config digest, threshold 2 and round 1,145
  for:
  - notes
- id: role0
  storage: '0x0bdde46b81c093b02a35591ade8d277cc68b6d69'
  slot: '0x51fbb9250ee69aa9c9020b74d2f873ba5dd15a8709fbf4fdfaf166fd38dd89f9'
  is: '0x100'
  says: 0x1e892f59c95ff6bea8d0102518941a55fb17775a is stored as signer 0
  for:
  - evidence-3
- id: signer-code
  code: '0x1e892f59c95ff6bea8d0102518941a55fb17775a'
  is: empty
  bytes: 0
  says: that signer's account has no code at the block
  for:
  - evidence-3
- id: txok
  tx: '0x7bb9fc0a205af2f79a4aaa5092d627cf820a5524cddf809bc8629378414dd511'
  to: '0x0bdde46b81c093b02a35591ade8d277cc68b6d69'
  ok: true
  says: a real report sent to this aggregator succeeds
  for:
  - evidence-3
- id: replay-code
  replay: '0x7bb9fc0a205af2f79a4aaa5092d627cf820a5524cddf809bc8629378414dd511'
  run: eip8151_signer_code
  ok: false
  says: with code at that signer, the same report reverts
  for:
  - evidence-3
  - what
- id: replay-deleg
  replay: '0x7bb9fc0a205af2f79a4aaa5092d627cf820a5524cddf809bc8629378414dd511'
  run: eip8151_signer_delegated
  ok: true
  says: an EIP-7702 delegation at the signer still recovers
  for:
  - what
- id: replay-change
  replay: '0x7bb9fc0a205af2f79a4aaa5092d627cf820a5524cddf809bc8629378414dd511'
  run: eip8151
  ok: true
  says: the change alone does not break the report
  for:
  - notes
- id: config
  call: '0x0bdde46b81c093b02a35591ade8d277cc68b6d69'
  fn: latestConfigDetails()(uint32,uint32,bytes16)
  is:
  - 2
  - 24869508
  - '0xfbb6e724b017a046c36e97a30fec89ab'
  says: the current signer set was posted in block 24,869,508
  for:
  - evidence-2
- id: no1271
  selector: '0x0bdde46b81c093b02a35591ade8d277cc68b6d69'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 signature check
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0bdde46b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17, INFORMATIONAL: this live ENZOBTC/USD Chainlink OCR aggregator recovers each transmit signature
    and requires it to be one of the stored signers (the OCR set), and the owner can replace a signer through setConfig,
    so a signer whose account takes real code only has to be rotated before it migrates. The owner is a single account,
    0xbFC7301735c0391Ef404C4961B3CB51C5D3676C5, with no code and nonce 21, so one live key does the rotation. The
    card is exact about what breaks: a real report (0x7bb9...d511) whose three signatures recover stored signers
    succeeds today and reverts when replayed with real code at signer 0x1e89...775a, while a report that omits that
    signature can still pass if enough of the six others sign, so the card claims only that a report carrying its
    signature reverts, not that the feed dies. The refuter agreed with no objection and re-read the replay, the
    owner and the threshold itself. It stands for 3 addresses with the same code; the card is this address alone.'
- who: "reader-63"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transmit recovers each signature with ecrecover and requires the stored signer role (OffchainAggregator.sol 666-668), setConfig is onlyOwner (161-170) and the owner is a live account, so a migrated signer can be replaced."
  claims: "f0e33979b8d62ef3fc7f076b4f00f448bdfa48ef2a8086ab0af42a4f3a401bf0"
related: []
---

## What happens

Each report this feed accepts carries ECDSA signatures recovered and checked against a stored set of seven signers. A signer whose account takes real code is not recovered, so a report carrying its signature reverts; the owner replaces it with setConfig. An EIP-7702 delegation still recovers.

## Evidence

- [transmit](https://etherscan.io/address/0x0bdde46b81c093b02a35591ade8d277cc68b6d69#code) recovers every signature with ecrecover and requires the recovered address to be a stored signer.
- The [owner](https://etherscan.io/address/0xbFC7301735c0391Ef404C4961B3CB51C5D3676C5) replaces signers with setConfig; the current set was posted in block 24,869,508.
- A [real report](https://etherscan.io/tx/0x7bb9fc0a205af2f79a4aaa5092d627cf820a5524cddf809bc8629378414dd511) succeeds today and reverts when replayed with code at 0x1e89…775a.

## Reviewer notes

### Mechanism

transmit (OffchainAggregator.sol, lines 576-712) checks the report's config digest, epoch and round and the sender's transmitter role, then loops over the signatures (lines 665-669): address signer = ecrecover(h, uint8(r.vs[i])+27, _rs[i], _ss[i]); o = s_oracles[signer]; require(o.role == Role.Signer, "address not authorized to sign"). setConfig (lines 161-224, onlyOwner) deletes every old signer and transmitter and writes s_oracles[new signer] = Oracle(i, Role.Signer). At block 26,438,999 s_signers holds seven addresses (slot 41), all accounts with no code; s_hotVars (slot 43) holds the current config digest, threshold 2 and round 1,145; s_oracles[0x1e892f59c95ff6bea8d0102518941a55fb17775a] is 0x0100 (index 0, role Signer); the owner is 0xbFC7301735c0391Ef404C4961B3CB51C5D3676C5, an account with no code and nonce 21; setConfig has run twice, the latest in block 24,869,508. EIP-8151 makes ecrecover return nothing for an account with real code, so s_oracles[address(0)].role is Unset and transmit reverts for a report that carries that signer's signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: No ERC-1271 path: the runtime code has no isValidSignature selector, so a signer with real code is only ever seen through ecrecover (lines 665-669).
- Ruled out: No second setter: setConfig is the only function in the verified source that assigns s_oracles (lines 177-194); the rest read it. The owner is an account with no code and nonce 21, so the rotation is open.
- Ruled out: Not a gas finding: the same report succeeds under EIP-8151 alone (run eip8151: 112,545 gas against the sender's 500,000 limit), and transmit hands ecrecover all remaining gas.
- Ruled out: Not an unused implementation: the feed is live at the block (round 1,145, updated 2026-11-17) and took 166 calls in 90 days. The 3 addresses that run this code are each their own row; this card is this address alone.
- Ruled out: The signer set was posted twice (configCount 2, latest in block 24,869,508), so setConfig has already run on this contract since deployment.
- Ruled out: A report that leaves the migrated signature out can still go through if another of the six remaining signers signs: transmit needs more signatures than the threshold of two.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
