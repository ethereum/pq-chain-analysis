---
id: bridge-f4404070-rotate-signer-before-migrating
format: 2
title: Everscale bridge relays must rotate keys before moving accounts to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a relay moves its account to real code; the owner's Safe can set new relays first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4404070f63a7e19be0b1dd89a5fb88e12c0173a'
  name: Bridge
  project: broxus
  code: verified
  code_url: https://etherscan.io/address/0x103b5edd21d0ac63ccf6ac6753c01ef7f7bc3011#code
  proxy_of: '0x103b5edd21d0ac63ccf6ac6753c01ef7f7bc3011'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5889d26ad270540e315b028dd39ae0ecb3de6179'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new relay round with forceRoundRelays before any relay moves its account to real code, leaving that
  relay's key out.
evidence_level: source
checks:
- id: name
  source: '0x103b5edd21d0ac63ccf6ac6753c01ef7f7bc3011'
  file: contracts/bridge/Bridge.sol
  line: 17
  has: contract Bridge is OwnableUpgradeable, PausableUpgradeable, Cache, IBridge {
  says: the code behind the proxy is the contract Bridge
  for:
  - name
- id: team
  source: '0x103b5edd21d0ac63ccf6ac6753c01ef7f7bc3011'
  file: contracts/bridge/Bridge.sol
  line: 15
  has: /// @author https://github.com/broxus
  says: the verified source names Broxus as its author
  for:
  - project
- id: recover
  source: '0x103b5edd21d0ac63ccf6ac6753c01ef7f7bc3011'
  file: contracts/bridge/Bridge.sol
  lines:
  - 400
  - 406
  has: if (isRelay(round, signer) && !isBanned(signer)) {
  says: each recovered signer counts only if it is a relay of the round and not banned
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x103b5edd21d0ac63ccf6ac6753c01ef7f7bc3011'
  file: contracts/libraries/ECDSA.sol
  line: 42
  has: return ecrecover(hash, v, r, s);
  says: the signature is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: required
  source: '0x103b5edd21d0ac63ccf6ac6753c01ef7f7bc3011'
  file: contracts/bridge/Bridge.sol
  line: 225
  has: if (count < rounds[round].requiredSignatures) return 3;
  says: verification fails below the round's required signatures
  for:
  - what
- id: rottencheck
  source: '0x103b5edd21d0ac63ccf6ac6753c01ef7f7bc3011'
  file: contracts/bridge/Bridge.sol
  line: 228
  has: if (isRoundRotten(round)) return 4;
  says: verification fails for a rotten round
  for:
  - what
- id: setround
  source: '0x103b5edd21d0ac63ccf6ac6753c01ef7f7bc3011'
  file: contracts/bridge/Bridge.sol
  lines:
  - 290
  - 295
  has: verifySignedEverscaleEvent(
  says: setRoundRelays needs an event the current relays signed
  for:
  - what
- id: force
  source: '0x103b5edd21d0ac63ccf6ac6753c01ef7f7bc3011'
  file: contracts/bridge/Bridge.sol
  lines:
  - 257
  - 265
  has: 'require(msg.sender == roundSubmitter, "Bridge: sender not round submitter");'
  says: forceRoundRelays lets the round submitter set the next round's relays without signatures
  for:
  - action
  - evidence-2
  - justification
  - what
- id: round241
  call: '0xf4404070f63a7e19be0b1dd89a5fb88e12c0173a'
  fn: rounds(uint32)(uint32,uint32,uint32,uint32)
  args:
  - 241
  is:
  - 1791289526
  - 1792499126
  - 13
  - 9
  says: round 241 has 13 relays, needs 9 signatures and its ttl is 1792499126
  for:
  - what
- id: lastround
  call: '0xf4404070f63a7e19be0b1dd89a5fb88e12c0173a'
  fn: lastRound()(uint32)
  is: 241
  says: the latest round is 241
  for:
  - what
- id: rotten241
  call: '0xf4404070f63a7e19be0b1dd89a5fb88e12c0173a'
  fn: isRoundRotten(uint32)(bool)
  args:
  - 241
  is: true
  says: round 241 has expired at the block
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's timestamp is past round 241's ttl
  for:
  - what
- id: submitter
  call: '0xf4404070f63a7e19be0b1dd89a5fb88e12c0173a'
  fn: roundSubmitter()(address)
  is: '0xe29b04b9c6712080f79b2dac5211b18b279d5de0'
  says: the round submitter is the Safe 0xe29b…5de0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xf4404070f63a7e19be0b1dd89a5fb88e12c0173a'
  fn: owner()(address)
  is: '0xe29b04b9c6712080f79b2dac5211b18b279d5de0'
  says: the bridge's owner is the same Safe
  for:
  - evidence-2
  - what
- id: safe-threshold
  call: '0xe29b04b9c6712080f79b2dac5211b18b279d5de0'
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe needs 2 signatures
  for:
  - action
  - evidence-2
- id: safe-owners
  call: '0xe29b04b9c6712080f79b2dac5211b18b279d5de0'
  fn: getOwners()(address[])
  is:
  - '0x43137648a18925c73e0905005a96462daef684c9'
  - '0x0d81da239447cba30d48fe36df0ee1a986ebae16'
  - '0xcaf85d68c63c34ca4acf6f9e3e0b1dc143ca6284'
  says: the Safe has 3 owners
  for:
  - notes
- id: proxyadmin
  call: '0x5889d26ad270540e315b028dd39ae0ecb3de6179'
  fn: owner()(address)
  is: '0xe29b04b9c6712080f79b2dac5211b18b279d5de0'
  says: the same Safe owns the ProxyAdmin that can upgrade the bridge
  for:
  - notes
- id: paused
  call: '0xf4404070f63a7e19be0b1dd89a5fb88e12c0173a'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused
  for:
  - notes
- id: multivault
  call: '0x54c55369a6900731d22eacb0df7c0253cf19dfff'
  fn: bridge()(address)
  is: '0xf4404070f63a7e19be0b1dd89a5fb88e12c0173a'
  says: the MultiVault names this proxy as its bridge
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f4404070, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Everscale bridge proxy (Broxus): the MultiVault withdraws only with 9 of 13 relays'' ECDSA signatures;
    dormant (every round expired), only the owner 2-of-3 Safe can open a new round. PQ-17 INFORMATIONAL candidate
    (whose open). Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Everscale bridge proxy (Broxus): relays' ECDSA signatures counted; dormant (every round expired), only the owner Safe can open a new round. Checks back each part; whose open, stays candidate. PQ-17 INFORMATIONAL."
  claims: "6fdaf1aad7c395fb2895ed7bf550d19e59448bf32dff42bbe76a94263078e22c"
related: []
---

## What happens

The MultiVault takes Everscale events this bridge verifies: 9 of a round's 13 relays sign with ECDSA. A relay whose account takes real code stops counting. The path is dormant: the latest round, 241, has expired. The owner's Safe can set new relays.

## Evidence

- [_countRelaySignatures](https://etherscan.io/address/0x103b5edd21d0ac63ccf6ac6753c01ef7f7bc3011#code) recovers each signature with ecrecover and counts it only for a relay of the round.
- [forceRoundRelays](https://etherscan.io/address/0x103b5edd21d0ac63ccf6ac6753c01ef7f7bc3011#code) lets the round submitter, the owner's 2-of-3 Safe, set the next round's relays without signatures.

## Reviewer notes

### Mechanism

verifySignedEverscaleEvent (Bridge.sol 203-234) decodes the event's round, counts signatures with _countRelaySignatures (391-411), which recovers each with ecrecover (ECDSA.sol 42) and counts it when the signer is a relay of that round and not banned, then requires the round's requiredSignatures (9 of 13 for round 241), that the round is not rotten (now <= ttl) and that the bridge is not paused. The MultiVault at 0x54c5…dfff names this proxy as bridge(). Relays rotate by setRoundRelays (286-313), which needs a verified event from the current relays, or by forceRoundRelays (257-266), callable only by roundSubmitter. At the block roundSubmitter, owner() and the ProxyAdmin's owner are all the Safe 0xe29b…5de0 (1.3.0, 2 of 3). The owner can also replace the submitter (setRoundSubmitter), ban relays and pause. lastRound is 241 and round 241's ttl 1792499126 is below the block's timestamp 1794969479, so every verification returns 4 and setRoundRelays cannot run: only the round submitter or an upgrade can restart the path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for relays with code: _countRelaySignatures has none (lines 391-411).
- Ruled out: a closed path: forceRoundRelays by the live 2-of-3 Safe opens a new round, so the path is dormant, not closed.
- Ruled out: an older round still valid: rounds(0) to rounds(240) were read one by one at the block; every ttl is below 1792499126, round 241's.
- Ruled out: a failure with nobody migrating: the dossier lists no replays and the recovery forwards all gas through Solidity's ecrecover.

### Questions

- What does the MultiVault 0x54c55369a6900731d22eacb0df7c0253cf19dfff hold at the block, and whose is it? It holds no USDT, USDC, DAI, WBTC, WETH or ETH; its token list needs logs.
- Who holds the 13 relay keys of round 241? They are set by events (RoundRelay), which need logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
