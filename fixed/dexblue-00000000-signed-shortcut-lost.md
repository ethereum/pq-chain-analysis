---
id: dexblue-00000000-signed-shortcut-lost
format: 2
title: dex.blue depositors moving to real code lose signed withdrawals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a depositor moves its account to real code; tokens still leave by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x000000000000541e251335090ac5b47176af4f7e'
  name: dexBlue
  code: verified
  code_url: https://etherscan.io/address/0x000000000000541e251335090ac5b47176af4f7e#code
  copies: 2
  family: 955f52416e5620de3d9ba64d6b15991e
value:
  usd: 24207
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Withdraw your balance with initiateSingleSigWithdrawal before moving your account to real code.
evidence_level: source
checks:
- id: name
  source: '0x000000000000541e251335090ac5b47176af4f7e'
  file: dexBlue.sol
  line: 2450
  has: 'name              : "dex.blue",'
  says: the contract's EIP-712 domain names it dex.blue
  for:
  - what
- id: usersig
  source: '0x000000000000541e251335090ac5b47176af4f7e'
  file: dexBlue.sol
  lines:
  - 1667
  - 1676
  has: address payable account = address(uint160(ecrecover(hash, v, r, s)));
  says: userSigWithdrawal recovers the depositor with ECDSA, needs an arbiter sender and debits that depositor's
    balance
  for:
  - evidence-1
  - justification
  - what
- id: usersig-pay
  source: '0x000000000000541e251335090ac5b47176af4f7e'
  file: dexBlue.sol
  lines:
  - 1674
  - 1682
  has: balances[token][account]      -= amount;
  says: the signed withdrawal pays out of the depositor's own balance
  for:
  - what
  - whose
- id: single
  source: '0x000000000000541e251335090ac5b47176af4f7e'
  file: dexBlue.sol
  lines:
  - 1726
  - 1737
  has: balances[token][msg.sender] -= amount;
  says: initiateSingleSigWithdrawal pays the caller its own balance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: single-pay
  source: '0x000000000000541e251335090ac5b47176af4f7e'
  file: dexBlue.sol
  lines:
  - 1743
  - 1746
  has: msg.sender.send(amount),
  says: the direct withdrawal pays ETH with send, 2,300 gas
  for:
  - evidence-2
  - justification
  - what
- id: wait-zero
  storage: '0x000000000000541e251335090ac5b47176af4f7e'
  slot: '0x10'
  is: 0
  says: the single-signature waiting period is 0, so the direct withdrawal needs no wait
  for:
  - action
- id: paused
  storage: '0x000000000000541e251335090ac5b47176af4f7e'
  slot: '0xf'
  is: '0x0000000000000000000000070fb50bd1987b64aa3d85845ca5dad3e2324f4f00'
  says: 'marketActive (lowest byte) is false: the market is paused'
  for:
  - what
- id: was-active
  storage: '0x000000000000541e251335090ac5b47176af4f7e'
  slot: '0xf'
  at: 11900000
  is: '0x0000000000000000000000070fb50bd1987b64aa3d85845ca5dad3e2324f4f01'
  says: the market was active at block 11,900,000
  for:
  - what
- id: msigsend-any-receiver
  source: '0x000000000000541e251335090ac5b47176af4f7e'
  file: dexBlue.sol
  lines:
  - 1530
  - 1553
  has: receiving_address.send(amount),
  says: multiSigSend debits msg.sender's balance and sends the ETH to a receiving address the caller names
  for:
  - what
- id: msigsend-arbiter-sig
  source: '0x000000000000541e251335090ac5b47176af4f7e'
  file: dexBlue.sol
  line: 1543
  has: '&& arbiters[ecrecover(hash, v,r,s)]'
  says: the signature multiSigSend needs is an arbiter's, not the depositor's
  for:
  - what
- id: arbiter-live
  storage: '0x000000000000541e251335090ac5b47176af4f7e'
  slot: '0x52d33c265fde91327c351a1a112ca8c6d3658c35d0c04abb7a8d18458697c00d'
  is: 1
  says: 0x004dc6cb71104f64098fe70825516d2075cfa030 is still an arbiter (arbiters mapping, slot 14)
  for:
  - what
- id: arbiter-eoa
  nonce: '0x004dc6cb71104f64098fe70825516d2075cfa030'
  min: 14438
  says: the arbiter is a key that has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00000000, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ETH does not stay locked: the depositor can call multiSigSend itself and have its ETH
    sent to any address it names once an arbiter signs, and arbiter 0x004dc6cb… is still nominated; the card should
    say ETH then leaves only with an arbiter''s signature (multiSigSend to another address, or multiSigTransfer).;
    impact: funds-locked does not follow, since the remaining ETH exit needs an arbiter''s signature, not the holder''s;
    it should be liveness (signed withdrawals lost), with the ETH caveat  (the card was edited after this answer)'
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: dex.blue (verified): userSigWithdrawal pays a depositor on its ECDSA-signed request submitted
    by an arbiter, while initiateSingleSigWithdrawal lets the depositor withdraw directly (waiting period 0 at the
    block); signed orders settle only while the market is active, and it is paused at the block (active at block
    11,900,000). A depositor whose account takes real code loses only the signed paths: a migration notice (PQ-19),
    re-rated from the old LOW to INFORMATIONAL. The refuter objected to impact funds-locked: besides the 2,300-gas
    sends, multiSigSend lets the depositor send its own ETH to any address with an arbiter''s signature, and the
    arbiter 0x004dc6cb is live, so the other path needs the arbiter''s signature, not the holder''s (AGENTS.md''s
    funds-locked rule needs every other path to need the holder''s own). The reader agreed: impact liveness, the
    title no longer says ETH exits are lost, the second sentence names the arbiter path, with the refuter''s checks.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: userSigWithdrawal recovers the depositor via ecrecover (dexBlue.sol:1667); initiateSingleSigWithdrawal pays the caller directly, waiting period slot 16 is 0; market paused (slot 15)"
  claims: "0590a5566d1135901bff579ae2bdab755b76a17cc0721535e1c1b8ed667615f7"
related: []
---

## What happens

The dex.blue exchange pays a depositor's withdrawal when the depositor signs it with ECDSA and an arbiter submits it; a depositor can also withdraw by a direct call. Its market is paused. Direct ETH withdrawals are 2,300-gas sends; an arbiter can also co-sign sending a depositor's ETH elsewhere.

## Evidence

- [userSigWithdrawal](https://etherscan.io/address/0x000000000000541e251335090ac5b47176af4f7e#code) recovers the depositor with ecrecover; initiateSingleSigWithdrawal pays the caller with no signature.
- [ETH withdrawals](https://etherscan.io/address/0x000000000000541e251335090ac5b47176af4f7e#code) use send, which forwards 2,300 gas.

## Reviewer notes

### Mechanism

userSigWithdrawal (lines 1621-1700) rebuilds the withdrawal hash, recovers the account with ecrecover (line 1667), requires an arbiter as msg.sender and debits balances[token][account], paying ETH with account.send. Signed orders (orderFromInput, line 299) recover the trader or its delegate the same way, but settlement needs marketActive, which is false at the block (slot 15 low byte 0; it was 1 at block 11,900,000). initiateSingleSigWithdrawal (lines 1726-1758) lets the depositor withdraw its own balance with no signature; the waiting period (slot 16) is 0 at the block, so no blocking step is needed. Every ETH exit to a depositor uses send (2,300 gas), but multiSigSend (lines 1530-1553) debits the caller's own balance and sends ETH to any address it names with an arbiter's signature (line 1543), and the arbiter 0x004dc6cb is live, so a depositor whose code refuses a send is not locked out while an arbiter cooperates. No ERC-1271 path. The owner (slot 13) is an EOA with nonce 8 and could unpause or set arbiters.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: direct path: initiateSingleSigWithdrawal pays the caller's own balance without a signature, so this is a notice (PQ-19), not PQ-16.
- Ruled out: ERC-1271: no isValidSignature call in the source.
- Ruled out: fixed gas: ecrecover is called through Solidity's builtin, which forwards all gas.
- Ruled out: settlement module 0x9e3d5c6ffaca00caf136609680b536dc0eb20c66 runs order checks by delegatecall; it is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
