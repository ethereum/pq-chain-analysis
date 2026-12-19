---
id: relayhub-d216153c-signature-rechecked
format: 2
title: GSN v1 RelayHub stops slashing cheating relays whose accounts take real code
status: confirmed
severity: MEDIUM
justification: The fraud proof dies for relays with real code and the hub cannot be upgraded; nothing is locked
  or lost.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  name: RelayHub
  project: opengsn
  code: verified
  code_url: https://etherscan.io/address/0xd216153c06e857cd7f72665e0af1d7d82172f494#code
  copies: 3
  family: b356a0502cd82b95df81dd3568b41aa1
  upgradeable: 'no'
value:
  usd: 18361
  whose: mixed
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: 'Retire this hub: ask recipients to withdraw their deposits and relays to unstake, since its fraud proof
  cannot slash relays with real code.'
evidence_level: source
checks:
- id: pen-repeated
  source: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  file: RelayHub.sol
  lines:
  - 1789
  - 1792
  has: require(addr1 == addr2, "Different signer");
  says: penalizeRepeatedNonce recovers the signers of two raw transactions and requires them to match
  for:
  - evidence-1
  - justification
  - what
- id: pen-illegal
  source: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  file: RelayHub.sol
  lines:
  - 1816
  - 1818
  has: address relay = keccak256(abi.encodePacked(unsignedTx)).recover(signature);
  says: penalizeIllegalTransaction recovers the relay from its signed transaction and penalizes it
  for:
  - justification
  - what
- id: recover
  source: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  file: RelayHub.sol
  line: 1289
  has: return ecrecover(hash, v, r, s);
  says: recover returns ecrecover's answer
  for:
  - what
- id: pen-states
  source: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  file: RelayHub.sol
  lines:
  - 1822
  - 1824
  has: '"Unstaked relay");'
  says: penalize reverts unless the address is a Staked, Registered or Removed relay
  for:
  - action
  - evidence-1
  - justification
  - what
- id: reward
  source: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  file: RelayHub.sol
  lines:
  - 1827
  - 1841
  has: reporter.transfer(reward);
  says: half the stake is burned and the rest paid to the reporter
  for:
  - what
- id: withdraw
  source: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  file: RelayHub.sol
  lines:
  - 1482
  - 1487
  has: dest.transfer(amount);
  says: a recipient or relay owner withdraws its balance by a direct call
  for:
  - action
  - justification
- id: unstake
  source: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  file: RelayHub.sol
  lines:
  - 1433
  - 1442
  has: owner.transfer(amount);
  says: a relay owner unstakes by a direct call after the delay
  for:
  - action
  - justification
- id: deposit
  source: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  file: RelayHub.sol
  lines:
  - 1461
  - 1465
  has: balances[target] = SafeMath.add(balances[target], amount);
  says: the hub holds recipients' deposits
  for:
  - whose
- id: stake
  source: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  file: RelayHub.sol
  line: 1376
  has: function stake(address relay, uint256 unstakeDelay) external payable {
  says: the hub holds relays' stakes
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  is: '10169385814178602675'
  says: the hub holds 10.169 ETH
  for:
  - what
  - whose
- id: tx1
  tx: '0xb827947931486a01201877ca7317b1e8b190e7fbf2372841972fb5b2327e47da'
  to: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  ok: true
  says: 0x0be12414 withdrew from the hub at block 26,141,611
  for:
  - evidence-2
- id: r1
  call: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  fn: getRelay(address)(uint256,uint256,uint256,address,uint8)
  args:
  - '0x0be1241468df7e9d3b74a84869ddf05c36fd7e50'
  is:
  - '0'
  - '0'
  - '0'
  - '0x0000000000000000000000000000000000000000'
  - '0'
  says: 0x0be12414, sender of the latest withdraw, has no relay entry
  for:
  - evidence-2
  - what
- id: r2
  call: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  fn: getRelay(address)(uint256,uint256,uint256,address,uint8)
  args:
  - '0xb342a81d57bb9ba8b81111523cd10ea550df67f8'
  is:
  - '0'
  - '0'
  - '0'
  - '0x0000000000000000000000000000000000000000'
  - '0'
  says: 0xb342a81d, sender of a withdraw at block 26,046,995, has no relay entry
  for:
  - what
- id: r3
  call: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  fn: getRelay(address)(uint256,uint256,uint256,address,uint8)
  args:
  - '0x7a6d8b5b5cf3773cb518271e24aee626d9f6ff91'
  is:
  - '0'
  - '0'
  - '0'
  - '0x0000000000000000000000000000000000000000'
  - '0'
  says: 0x7a6d8b5b, the relay named in a traced unstake call at block 26,084,232, has no relay entry here
  for:
  - what
- id: relay-removed
  call: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  fn: getRelay(address)(uint256,uint256,uint256,address,uint8)
  args:
  - '0x67bf84801903fc6245ee314908d0fea7cbd1d5d5'
  is:
  - 1100000000000000000
  - 604800
  - 1629189273
  - '0x0be1241468df7e9d3b74a84869ddf05c36fd7e50'
  - 3
  says: relay 0x67bf8480 is Removed with a 1.1 ETH stake still held, so penalize still applies to it
  for:
  - notes
- id: relay-reg1
  call: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  fn: getRelay(address)(uint256,uint256,uint256,address,uint8)
  args:
  - '0x505b9e13656393c5606e7ddae0ec5e24706f2e0c'
  is:
  - 1000000000000000000
  - 604800
  - 0
  - '0xded37301806a3d5b106ddd8d700bc89a8f5a1833'
  - 2
  says: relay 0x505b9e13 is Registered with a 1 ETH stake
  for:
  - notes
- id: relay-reg2
  call: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  fn: getRelay(address)(uint256,uint256,uint256,address,uint8)
  args:
  - '0x45aac3d870e3f93f2dba3083d52fef59acbde256'
  is:
  - 1000000000000000000
  - 604800
  - 0
  - '0x9d9c46aca6a2c5ff6824a92d521b6381f9f8f1a9'
  - 2
  says: relay 0x45aac3d8 is Registered with a 1 ETH stake
  for:
  - notes
- id: relay-nocode
  code: '0x505b9e13656393c5606e7ddae0ec5e24706f2e0c'
  is: empty
  says: that relay's account has no code, so its signatures recover today
  for:
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: r-d216153c-q, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 're-rated: the study lead (2026-12-01): MEDIUM PQ-15, liveness. GSN v1 RelayHub: penalizeRepeatedNonce and penalizeIllegalTransaction
    recover a relay from its own signed transactions; a cheating relay with real code escapes the slash (''Unstaked
    relay'') and the reporter gets nothing; withdraw and unstake still work, nothing is locked; no upgrade path;
    the hub holds 10.169 ETH of deposits and stakes together. Whether any relay is staked now stays a question on
    the card. Refuter agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: "tools/verify_card.py, another model, from --prepare: Source re-read at 26,438,999: penalizeRepeatedNonce/penalizeIllegalTransaction recover the relay with ecrecover and slash half its stake to the reporter; a relay with real code escapes. Open question answered: two Registered relays (1 ETH each) and one Removed (1.1 ETH) hold stakes, none with code."
  claims: "b3238fa46353c36acf3d784baaadc1363b08a911050dda4e223f501f4804288b"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: penalize (1821-1824) reverts for address(0) once a relay has code; the reporter loses and cannot make the relay vouch; r1 and relay-removed back the reworded evidence-2"
  claims: "d693b99f58741d838f5cd0df370c226cdfdcf543eda84fb6f26755c8f4d33bf7"
related: []
---

## What happens

Anyone can report a relay's conflicting or illegal transaction and earn half its stake; real code at the relay's account makes the report fail. Only the relay's own code could vouch, which the reporter cannot make it do. It holds 10.17 ETH; no account in its latest transactions is itself a relay.

## Evidence

- [penalizeRepeatedNonce](https://etherscan.io/address/0xd216153c06e857cd7f72665e0af1d7d82172f494#code) recovers both signed transactions and requires one signer; penalize then reverts for an address that is not a relay.
- [The latest withdraw](https://etherscan.io/tx/0xb827947931486a01201877ca7317b1e8b190e7fbf2372841972fb5b2327e47da) came from 0x0be12414, which is not itself a relay.

## Reviewer notes

### Mechanism

penalizeRepeatedNonce (RelayHub.sol 1782-1806) recovers the signer of two raw transactions with ECDSA.recover (ecrecover, line 1289), requires the same signer, the same nonce and different contents, then calls penalize(addr1). penalizeIllegalTransaction (1808-1819) recovers the signer of a raw transaction that is not a relayCall or registerRelay to the hub and calls penalize. penalize (1821-1844) requires the address to be Staked, Registered or Removed, deletes the relay, burns half its stake and sends the other half to the reporter. A relay must be the transaction origin when it registers (line 1411), but nothing keeps its account free of code later. The reporter holds transactions the relay already signed and broadcast; under EIP-8151, once the relay's account has real code, both recoveries return the zero address, the signer check passes trivially, and penalize(address(0)) reverts with 'Unstaked relay'. The relay escapes the slash, its owner can still unstake after the delay (1433-1444), and the reporter gets nothing. Recipients' deposits (depositFor/withdraw) and relays' stakes are untouched, so nothing is locked. The hub has no proxy and no admin.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: relayCall's client signature (canRelay, line 1520): it is checked in the same call that relays, so a failure only refuses that call; not this issue.
- Ruled out: funds locked: withdraw (1482-1490) and unstake (1433-1444) need no signature.
- Relays at stake: getRelay shows two relays Registered with 1 ETH each (0x505b9e13, 0x45aac3d8) and one Removed holding 1.1 ETH (0x67bf8480); 0x505b9e13 has no code, so it can still be reported and slashed today.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
