---
id: launchpadcurve-b65b67e9-signed-shortcut-lost
format: 2
title: LaunchpadCurve creators whose accounts take real code lose signed launches
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a creator's account takes real code; that creator can still launch by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb65b67e986d7b097652920d72202f2c78319bc2c'
  name: LaunchpadCurve
  code: verified
  code_url: https://etherscan.io/address/0xbd0b76c22cb7e918a826d59a80faf366552b0a2c#code
  proxy_of: '0xbd0b76c22cb7e918a826d59a80faf366552b0a2c'
  copies: 2
  family: 1af951f76578f2f9850d3710bcd6f9f4
  upgradeable: 'yes'
  admin: '0x94386bf0482106aa08b121a5828904023de9efbc'
value:
  usd: 2221
  whose: users
  basis: held
activity:
  txs_90d: 18696
impact: liveness
action: Tell creators whose accounts will take real code to launch by calling launch themselves instead of signing
  an intent.
evidence_level: source
checks:
- id: impl
  storage: '0xb65b67e986d7b097652920d72202f2c78319bc2c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000bd0b76c22cb7e918a826d59a80faf366552b0a2c'
  says: the proxy runs LaunchpadCurve 0xbd0b76c2…0a2c
  for:
  - what
- id: intent-recover
  source: '0xbd0b76c22cb7e918a826d59a80faf366552b0a2c'
  file: src/LaunchpadCurve.sol
  line: 965
  has: if (ECDSA.recover(launchIntentDigest(intent), signature) != intent.creator) revert BadIntentSignature();
  says: buyWithIntent requires the recovered signer to be the creator named in the intent
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xbd0b76c22cb7e918a826d59a80faf366552b0a2c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the precompile with no fixed gas amount
  for:
  - evidence-1
  - justification
  - what
- id: launch-direct
  source: '0xbd0b76c22cb7e918a826d59a80faf366552b0a2c'
  file: src/LaunchpadCurve.sol
  line: 852
  has: token = _materialize(msg.sender, name, symbol, metadataHash, salt, feeRecipient);
  says: launch creates the token with the caller as creator and no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: same-salt
  source: '0xbd0b76c22cb7e918a826d59a80faf366552b0a2c'
  file: src/LaunchpadCurve.sol
  line: 994
  has: token = Clones.cloneDeterministic(address(tokenImplementation), keccak256(abi.encode(creator, salt)));
  says: the token's address depends only on the creator and the salt, whichever path creates it
  for:
  - evidence-2
  - justification
  - what
- id: paused-gate
  source: '0xbd0b76c22cb7e918a826d59a80faf366552b0a2c'
  file: src/LaunchpadCurve.sol
  line: 981
  has: if (launchesPaused) revert LaunchesArePaused();
  says: both launch paths stop while launches are paused
  for:
  - what
- id: not-paused
  call: '0xb65b67e986d7b097652920d72202f2c78319bc2c'
  fn: launchesPaused()(bool)
  is: false
  says: launches are not paused
  for:
  - action
  - what
- id: owner
  call: '0xb65b67e986d7b097652920d72202f2c78319bc2c'
  fn: owner()(address)
  is: '0x94386bf0482106aa08b121a5828904023de9efbc'
  says: the owner is 0x94386bf0…efbc
  for:
  - notes
- id: upgrade-auth
  call: '0xb65b67e986d7b097652920d72202f2c78319bc2c'
  fn: upgradeAuthority()(address)
  is: '0x94386bf0482106aa08b121a5828904023de9efbc'
  says: the upgrade authority is the same address
  for:
  - notes
- id: sel-intent
  selector: '0xbd0b76c22cb7e918a826d59a80faf366552b0a2c'
  fn: buyWithIntent((address,address,string,string,bytes32,uint256,uint256,uint256,address),bytes,uint256)
  says: the implementation's code holds buyWithIntent
  for:
  - what
- id: sel-launch
  selector: '0xbd0b76c22cb7e918a826d59a80faf366552b0a2c'
  fn: launch(string,string,bytes32,uint256,uint256,address)
  says: the implementation's code holds launch
  for:
  - what
- id: no-1271
  bytecode: '0xbd0b76c22cb7e918a826d59a80faf366552b0a2c'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xbd0b76c22cb7e918a826d59a80faf366552b0a2c'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
- id: last-launch
  logs: '0xb65b67e986d7b097652920d72202f2c78319bc2c'
  topic: '0x6223a619ba904a9914dac4461d25f8f27e372c0a030791c3a5c012768765ef45'
  from: 26192958
  to: 26192958
  count: 1
  says: a TokenCreated was logged at block 26,192,958 (2026-10-14)
  for:
  - what
- id: intent-tx
  tx: '0x0ee23aa3bead1890a15a214d2a45e68bbd8ef8abd3713c64526b9f5d1854463b'
  to: '0xb65b67e986d7b097652920d72202f2c78319bc2c'
  ok: true
  says: a buyWithIntent launch at block 26,129,921 (2026-10-06) succeeded
  for:
  - evidence-3
- id: intent-log
  logs: '0xb65b67e986d7b097652920d72202f2c78319bc2c'
  topic: '0x6223a619ba904a9914dac4461d25f8f27e372c0a030791c3a5c012768765ef45'
  from: 26129921
  to: 26129921
  count: 1
  says: that transaction logged a TokenCreated
  for:
  - evidence-3
- id: creator-of
  call: '0xb65b67e986d7b097652920d72202f2c78319bc2c'
  fn: creatorOf(address)(address)
  args:
  - '0x76eb812e992169477063d79b69e87289ed843f70'
  is: '0x0c4ce2944f7e907e26ae3b376bf8f21d409b0913'
  says: the token from that intent launch belongs to creator 0x0c4ce294…0913
  for:
  - evidence-3
  - whose
- id: curve-last
  call: '0xb65b67e986d7b097652920d72202f2c78319bc2c'
  fn: curves(address)(uint112,uint112,uint8,bool,uint16)
  args:
  - '0xb33496060429c598b4d136ee4739d1470db2618c'
  is:
  - '3912475314647674'
  - '996879177353478174645197385'
  - '1'
  - false
  - '0'
  says: the last launched token's curve is trading and holds buyers' ETH
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb65b67e986d7b097652920d72202f2c78319bc2c'
  is: '1230605625155912977'
  says: the curve holds 1.23 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b65b67e9, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''which anyone may submit'' is not true of every intent. An intent can name its submitter,
    and then only that account may submit it (line 942). An intent that carries ETH must name one (line 963). Write:
    ''LaunchpadCurve creates a creator''s token from the creator''s ECDSA-signed intent, sent by anyone or by the
    submitter the intent names, or from the creator''s own launch call.'' (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LaunchpadCurve proxy (2 addresses), re-filed under signed-shortcut-lost: buyWithIntent needs
    the creator''s ECDSA signature (no ERC-1271), but launch makes the same token at the same CREATE2 address with
    the creator''s own first buy, so only the relayed launch is lost; last launch found 2026-10-14; 1.2306 ETH is
    buyers'' curve reserves (users). LOW -> INFORMATIONAL PQ-19, liveness. Refuter objected only to ''which anyone
    may submit''; the reader applied its fix and resubmitted ACCEPTED.'
related: []
---

## What happens

LaunchpadCurve makes a creator's token from the creator's ECDSA-signed intent, sent by anyone or the submitter it names, or from the creator's launch call. A creator whose account takes real code loses the signed way; a 7702 delegation keeps it. Launches are open; the last found was on 2026-10-14.

## Evidence

- [buyWithIntent](https://etherscan.io/address/0xbd0b76c22cb7e918a826d59a80faf366552b0a2c#code) recovers the signer with ECDSA and reverts unless it equals the creator named in the intent.
- [launch](https://etherscan.io/address/0xbd0b76c22cb7e918a826d59a80faf366552b0a2c#code) creates the same token for the caller as creator, at the same address, with no signature.
- [The last intent launch found](https://etherscan.io/tx/0x0ee23aa3bead1890a15a214d2a45e68bbd8ef8abd3713c64526b9f5d1854463b) (2026-10-06) succeeded.

## Reviewer notes

### Mechanism

The EIP-1967 proxy runs LaunchpadCurve 0xbd0b76c2. buyWithIntent (LaunchpadCurve.sol 935-971) checks the deadline, the optional submitter, the creator's nonce, then requires ECDSA.recover(launchIntentDigest(intent), signature) == intent.creator (line 965; plain ecrecover, ECDSA.sol line 190, no fixed gas amount) and calls _materialize(intent.creator, ...). launch (842-889) calls _materialize(msg.sender, ...) with no signature. _materialize clones the token at CREATE2 salt keccak256(creator, salt) (line 994) and records creatorOf (1072), so a creator who calls launch gets the same token at the same address. Under EIP-8151 the recovery returns nothing for an account with real code, so buyWithIntent reverts for that creator; an EIP-7702 delegation still recovers. Only the gasless, relayed launch is lost. Neither isValidSignature selector is in the implementation. Both paths stop when the owner sets launchesPaused (line 981); it is false at the block. Launches: the TokenCreated logs from the proxy's deployment (block 26,075,451) to the study block, read in 2,000-block ranges, hold 83 launches; the last is block 26,192,958 (2026-10-14, a launch call). Of those checked, buyWithIntent launched at 26,113,900 and 26,129,921 (2026-10-06), both sent by the creator itself. The calls in the 90-day window are mostly pokePriceCheckpoint (0xab6f46fd).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: entry only by the creator's own signature (the old root issue): launch registers the caller as creator with no signature, so the act stays open by a direct call.
- Ruled out: an ERC-1271 path for creators with code: buyWithIntent uses ECDSA.recover only, and neither selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code.
- Ruled out: a break with nobody migrating: ECDSA.recover uses plain ecrecover with no fixed gas amount; the dossier lists no replays.
- Ruled out: the implementation 0xbd0b76c22cb7e918a826d59a80faf366552b0a2c as its own row: it runs behind this proxy; no other proxy of this code is known to the dossier.
- Ruled out: a path closed for good: launchesPaused is false, and the owner can set it either way.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
