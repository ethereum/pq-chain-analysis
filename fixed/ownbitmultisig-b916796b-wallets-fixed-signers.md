---
id: ownbitmultisig-b916796b-wallets-fixed-signers
format: 2
title: Ownbit 2-of-3 wallet holding 9,845 USDT locks once all fixed owners take code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless owners migrate; owners are fixed at deployment, so funds must move first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057'
  name: OwnbitMultiSig
  code: verified
  code_url: https://etherscan.io/address/0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057#code
  copies: 6
  family: 2ea7385b391bc907b04dfd08870f6b0d
  upgradeable: 'no'
value:
  usd: 10053
  whose: users
  basis: held
activity:
  txs_90d: 5
impact: funds-locked
action: Before a second owner takes real code, move this wallet's funds to one whose owners can be changed.
evidence_level: source
checks:
- id: ctor
  source: '0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057'
  file: OwnbitMultiSig.sol
  lines:
  - 59
  - 69
  has: owners = _owners;
  says: the constructor stores the owners and the required count
  for:
  - action
  - justification
  - what
- id: spend
  source: '0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057'
  file: OwnbitMultiSig.sol
  lines:
  - 118
  - 120
  has: require(_validSignature(destination, value, vs, rs, ss, data), "invalid signatures");
  says: spend moves funds only after the signature check
  for:
  - evidence-1
- id: rec
  source: '0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057'
  file: OwnbitMultiSig.sol
  line: 167
  has: addrs[i] = ecrecover(message, vs[i]+27, rs[i], ss[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057'
  file: OwnbitMultiSig.sol
  line: 185
  has: if (ownerBlockMap[addrs[i]] == 0) {
  says: a recovered address that is not a stored owner fails the check
  for:
  - evidence-1
  - justification
  - what
- id: need
  source: '0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057'
  file: OwnbitMultiSig.sol
  line: 162
  has: require(vs.length >= getRequiredWithoutInactive());
  says: a spend needs as many signatures as the active threshold
  for:
  - what
- id: inactive
  source: '0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057'
  file: OwnbitMultiSig.sol
  line: 140
  has: if (ownerBlockMap[owners[i]] + MAX_INACTIVE_BLOCKNUMBER >= block.number) {
  says: only owners active within MAX_INACTIVE_BLOCKNUMBER count
  for:
  - what
- id: fewer
  source: '0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057'
  file: OwnbitMultiSig.sol
  lines:
  - 149
  - 153
  has: return activeOwner;
  says: with fewer active owners than required, only the active ones (at least one) must sign
  for:
  - what
- id: maxinact
  call: '0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057'
  fn: MAX_INACTIVE_BLOCKNUMBER()(uint256)
  is: '3000000'
  says: an owner counts as inactive after 3,000,000 blocks
  for:
  - notes
- id: required
  call: '0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057'
  fn: getRequired()(uint256)
  is: '2'
  says: two signatures are required
  for:
  - action
  - what
- id: owners
  call: '0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057'
  fn: getOwners()(address[])
  is:
  - '0xe243013a6d50a68c97150172447ed481d801d237'
  - '0xf95cdd428fb62fe619743991f6bc6064de25f7a4'
  - '0x8d90dc3a151f14109b94e7bb23d8818a69882be6'
  says: the wallet has three owners
  for:
  - action
  - what
  - whose
- id: c1
  code: '0xe243013a6d50a68c97150172447ed481d801d237'
  is: empty
  says: owner 1 holds no code
  for:
  - evidence-2
- id: c2
  code: '0xf95cdd428fb62fe619743991f6bc6064de25f7a4'
  is: empty
  says: owner 2 holds no code
  for:
  - evidence-2
- id: c3
  code: '0x8d90dc3a151f14109b94e7bb23d8818a69882be6'
  is: empty
  says: owner 3 holds no code
  for:
  - evidence-2
- id: n1
  nonce: '0xe243013a6d50a68c97150172447ed481d801d237'
  is: 0
  says: owner 1 has never sent a transaction
  for:
  - evidence-2
- id: n2
  nonce: '0xf95cdd428fb62fe619743991f6bc6064de25f7a4'
  is: 0
  says: owner 2 has never sent a transaction
  for:
  - evidence-2
- id: n3
  nonce: '0x8d90dc3a151f14109b94e7bb23d8818a69882be6'
  is: 0
  says: owner 3 has never sent a transaction
  for:
  - evidence-2
- id: bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057'
  is: '9844987094'
  says: the wallet holds 9,844.99 USDT
  for:
  - evidence-3
  - whose
- id: tx1
  tx: '0x5357b2a13a5aca0a8b8e9155702d2eff18a995149eb2e94933827f4ff7b18c52'
  to: '0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057'
  ok: true
  says: a real spend on this wallet succeeded
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-b916796b, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ownbit 2-of-3 multisig: owners fixed at deployment, spends only by owners'' ECDSA signatures;
    an inactivity rule (3,000,000 blocks) lowers the threshold toward one, so 9,845 USDT lock only once enough owners
    have real code and none stays inactive long enough. Re-rated HIGH to INFORMATIONAL, PQ-17. Refuter agreed with
    no objection.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This wallet spends when 2 of its 3 fixed owners sign with ECDSA. An owner whose account takes real code no longer counts; an EIP-7702 delegation still does. Two such owners stop spends until they are inactive 3,000,000 blocks (about 416 days); all three lock the funds.

## Evidence

- [spend](https://etherscan.io/address/0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057#code) recovers each signature with ecrecover and requires distinct stored owners.
- [A relayed spend](https://etherscan.io/tx/0x5357b2a13a5aca0a8b8e9155702d2eff18a995149eb2e94933827f4ff7b18c52) succeeded; none of the three owners has sent a transaction or holds code.
- [The wallet](https://etherscan.io/address/0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057) holds 9,844.99 USDT.

## Reviewer notes

### Mechanism

The constructor (lines 59-69) stores the owners and the required count; no other function writes owners or required. spend (line 118) calls _validSignature (lines 158-176): it requires at least getRequiredWithoutInactive() signatures (line 162), recovers each with ecrecover (line 167) and requires every recovered address to be a distinct stored owner (_distinctOwners, lines 179-196), then refreshes the signers' activity and checks the count again. getRequiredWithoutInactive (lines 136-154) counts owners active within the last 3,000,000 blocks; when fewer than required are active, it asks only for the active ones (at least one). Nothing checks msg.sender, so anyone relays. An owner with real code recovers to nothing and fails _distinctOwners; once it has been inactive for 3,000,000 blocks the threshold drops, so the wallet locks for good only when no owner can still sign with ECDSA.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: a direct path for an owner with code: active() (lines 131-134) is a caller check but only refreshes the owner's activity block; it cannot spend.
- Ruled out: an ERC-1271 path: _validSignature only compares recovered addresses with stored owners (lines 158-176).
- Ruled out: a function that replaces owners or the threshold: only the constructor writes them (lines 59-69).
- Ruled out: breaks under the change alone: the recovery uses Solidity's ecrecover, which forwards all remaining gas.
- Ruled out: that this card speaks for every copy: the 5 other addresses running this code have their own owners and balances.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
