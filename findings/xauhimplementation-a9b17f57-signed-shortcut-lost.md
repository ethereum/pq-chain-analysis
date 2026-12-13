---
id: xauhimplementation-a9b17f57-signed-shortcut-lost
format: 2
title: XAUH holders whose accounts take real code lose signed delegated transfers
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed transfer; it can still call transfer
  itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa9b17f572341219703bc951725bdb3ca756b1a65'
  name: XAUHImplementation
  code: verified
  code_url: https://etherscan.io/address/0xcafe1ebf45f32b6302ff15e1e9c2026b54c0ec45#code
  proxy_of: '0xcafe1ebf45f32b6302ff15e1e9c2026b54c0ec45'
  copies: 2
  family: 27febc1266c5681e35df36ab3e490eaf
  upgradeable: 'yes'
  admin: '0xd12cff3d5585bec5144c0da442d84156db13ec54'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1448
impact: liveness
action: Send XAUH with a direct transfer, not a signed delegated transfer, from any holder account before it takes
  real code.
evidence_level: source
checks:
- id: impl
  storage: '0xa9b17f572341219703bc951725bdb3ca756b1a65'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x000000000000000000000000cafe1ebf45f32b6302ff15e1e9c2026b54c0ec45'
  says: the ZeppelinOS implementation slot points to XAUHImplementation
  for:
  - name
  - proxy_of
  - upgradeable
- id: proxy-admin
  storage: '0xa9b17f572341219703bc951725bdb3ca756b1a65'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: '0x000000000000000000000000d12cff3d5585bec5144c0da442d84156db13ec54'
  says: the proxy admin slot holds a set address
  for:
  - admin
  - upgradeable
- id: upgrade
  source: '0xa9b17f572341219703bc951725bdb3ca756b1a65'
  file: AdminUpgradeabilityProxy.sol
  lines:
  - 262
  - 264
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy admin can replace the implementation
  for:
  - admin
  - upgradeable
- id: recover
  source: '0xcafe1ebf45f32b6302ff15e1e9c2026b54c0ec45'
  file: .sol
  line: 641
  has: address _from = ecrecover(hash, v, r, s);
  says: the payer of a delegated transfer is recovered with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: from-pays
  source: '0xcafe1ebf45f32b6302ff15e1e9c2026b54c0ec45'
  file: .sol
  lines:
  - 645
  - 651
  has: uint256 _principle = _transfer(_from, to, value);
  says: the recovered address is the one whose balance pays
  for:
  - evidence-1
  - justification
  - what
- id: relayer
  source: '0xcafe1ebf45f32b6302ff15e1e9c2026b54c0ec45'
  file: .sol
  line: 630
  has: require(betaDelegateWhitelist[msg.sender], "Beta feature only accepts whitelisted delegates");
  says: only a whitelisted delegate may submit a signed transfer
  for:
  - what
- id: direct
  source: '0xcafe1ebf45f32b6302ff15e1e9c2026b54c0ec45'
  file: .sol
  lines:
  - 287
  - 293
  has: _transfer(msg.sender, _to, _value);
  says: a holder can send its own tokens by calling transfer
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: debit
  source: '0xcafe1ebf45f32b6302ff15e1e9c2026b54c0ec45'
  file: .sol
  line: 369
  has: balances[_from] = balances[_from].sub(_value);
  says: transfers move holders' own balances
  for:
  - evidence-2
  - whose
- id: whitelister
  call: '0xa9b17f572341219703bc951725bdb3ca756b1a65'
  fn: betaDelegateWhitelister()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no delegate whitelister is set at the block
  for:
  - what
- id: set-whitelister
  source: '0xcafe1ebf45f32b6302ff15e1e9c2026b54c0ec45'
  file: .sol
  lines:
  - 705
  - 707
  has: require(msg.sender == betaDelegateWhitelister || msg.sender == owner, "only Whitelister or Owner");
  says: the owner can set a new whitelister
  for:
  - what
- id: owner
  call: '0xa9b17f572341219703bc951725bdb3ca756b1a65'
  fn: owner()(address)
  is: '0xcfdb103596d55a9c896093ea5c49280c2e3e123b'
  says: the token's owner at the block
  for:
  - what
- id: owner-safe
  call: '0xcfdb103596d55a9c896093ea5c49280c2e3e123b'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner is a live Safe with a threshold of 3
  for:
  - what
- id: not-paused
  call: '0xa9b17f572341219703bc951725bdb3ca756b1a65'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: implname
  source: '0xcafe1ebf45f32b6302ff15e1e9c2026b54c0ec45'
  file: .sol
  line: 80
  has: contract XAUHImplementation {
  says: the implementation the proxy runs is XAUHImplementation
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-58, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: XAUH token proxy: delegated transfer by raw ecrecover through a whitelisted relayer, transfer
    stays; PQ-19 INFORMATIONAL, candidate. Refuter unsure only on whether any relayer is whitelisted, which the
    card leaves as an open question; XATU logs show no BetaDelegateWhitelisted event since deployment (a lead).
    After the refuter, the contract name was set to XAUHImplementation with a source check; no claim changed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The XAUH proxy runs XAUHImplementation (name backed by impl and implname); _betaDelegatedTransfer recovers the holder with raw ecrecover, no ERC-1271; transfer stays open. Guards named: pause off, relayer whitelist, owner Safe that can appoint a whitelister. PQ-19 INFORMATIONAL; whitelist question keeps it a candidate."
  claims: "7b93e6a4752a5123e9b39c9f8ef604f4b54f52ac90eb861db780d177046bad1c"
related: []
---

## What happens

This token lets a whitelisted relayer move a holder's XAUH on the holder's ECDSA signature. A holder whose account takes real code can no longer sign it; an EIP-7702 delegation keeps working, and transfer stays open. The token is not paused; no whitelister is set, and the owner Safe can appoint one.

## Evidence

- [_betaDelegatedTransfer](https://eth.blockscout.com/address/0xcafe1ebf45f32b6302ff15e1e9c2026b54c0ec45?tab=contract) recovers the payer with ecrecover and debits that address.
- [transfer](https://eth.blockscout.com/address/0xcafe1ebf45f32b6302ff15e1e9c2026b54c0ec45?tab=contract) lets a holder send its tokens by a direct call.

## Reviewer notes

### Mechanism

The address is a ZeppelinOS AdminUpgradeabilityProxy whose implementation slot holds XAUHImplementation (Herculis Gold Coin, Solidity 0.4.24, verified on Blockscout). betaDelegatedTransfer and betaDelegatedTransferBatch call _betaDelegatedTransfer (lines 627-662): it requires not paused, msg.sender in betaDelegateWhitelist, a deadline, low s and v 27/28, then recovers _from with the raw ecrecover precompile (line 641), checks frozen flags, balance and nextSeqs[_from] == seq, and moves value from _from with a fee and an optional service fee to the relayer. There is no ERC-1271 or code-size branch and no signature checker library: raw ecrecover only. A holder whose account takes real code recovers to nothing under EIP-8151, so its signed transfers fail; transfer (lines 287-294) still moves the caller's own balance. At the block the token is not paused, betaDelegateWhitelister is zero, and the owner (a Safe 1.4.1, 3 of 4) can set a whitelister (lines 705-709), who can whitelist relayers (lines 720-724). The proxy admin, a second Safe 1.4.1, can upgrade the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: _betaDelegatedTransfer (lines 627-662) has none; it recovers with ecrecover only.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas.
- Ruled out: the implementation 0xcafe1ebf45f32b6302ff15e1e9c2026b54c0ec45 used alone: its constructor initializes and pauses it; this card is about the proxy in use.
- Ruled out: a rated finding: the signature is checked in the same call that uses it, so no other party relies on it later.

### Questions

- Is any relayer whitelisted at block 26,438,999? betaDelegateWhitelister is zero now, but whitelisted relayers stay whitelisted. Read BetaDelegateWhitelisted (topic 0x8a22e0d8ecb02260464e9a55b7d82b17482735ae1f765de59dee573dfec5b36d) and BetaDelegateUnwhitelisted logs of the proxy from its deployment at block 25,547,158; Blockscout's index (a lead) shows none and no betaDelegatedTransfer call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
