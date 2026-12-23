---
id: adminupgradeabilityproxy-4fabb145-signed-shortcut-lost
format: 2
title: BUSD's never-used delegated transfer would refuse holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Only if the owner opens the signed transfer would a holder with real code lose it; transfer still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4fabb145d64652a948d72533023f6e7a623c7c53'
  name: BUSDImplementation
  code: verified
  code_url: https://etherscan.io/address/0x2a3f1a37c04f82aa274f5353834b2d002db91015#code
  proxy_of: '0x2a3f1a37c04f82aa274f5353834b2d002db91015'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc94bcf6e1d8b3558e3b62e743630d50497e3851c'
value:
  usd: 70062
  basis: held
activity: {}
impact: liveness
action: Before opening delegated transfers, tell holders whose accounts take real code to use transfer instead.
evidence_level: source
checks:
- id: impl
  storage: '0x4fabb145d64652a948d72533023f6e7a623c7c53'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x0000000000000000000000002a3f1a37c04f82aa274f5353834b2d002db91015'
  says: the proxy's implementation slot points at BUSDImplementation 0x2a3f...1015
  for:
  - proxy_of
- id: adminslot
  storage: '0x4fabb145d64652a948d72533023f6e7a623c7c53'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: '0x000000000000000000000000c94bcf6e1d8b3558e3b62e743630d50497e3851c'
  says: the proxy's admin slot holds 0xc94bcf6e...851c
  for:
  - admin
  - upgradeable
- id: upgrade
  source: '0x4fabb145d64652a948d72533023f6e7a623c7c53'
  file: AdminUpgradeabilityProxy.sol
  line: 256
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy admin can replace the implementation
  for:
  - admin
  - upgradeable
- id: adminnonce
  nonce: '0xc94bcf6e1d8b3558e3b62e743630d50497e3851c'
  is: 5
  says: the proxy admin is a live account with nonce 5
  for:
  - admin
- id: transfer
  source: '0x2a3f1a37c04f82aa274f5353834b2d002db91015'
  file: BUSDImplementation.sol
  lines:
  - 227
  - 236
  has: balances[msg.sender] = balances[msg.sender].sub(_value);
  says: transfer moves the caller's own balance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: gate
  source: '0x2a3f1a37c04f82aa274f5353834b2d002db91015'
  file: BUSDImplementation.sol
  line: 558
  has: require(betaDelegateWhitelist[msg.sender], "Beta feature only accepts whitelisted delegates");
  says: a signed transfer must be submitted by a whitelisted delegate
  for:
  - evidence-1
  - what
- id: plain
  call: '0x4fabb145d64652a948d72533023f6e7a623c7c53'
  fn: betaDelegatedTransfer(bytes,address,uint256,uint256,uint256,uint256)(bool)
  args:
  - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '0'
  - '0'
  - '99999999'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Beta feature only accepts whitelisted delegates
  says: a caller that is not a whitelisted delegate is refused at the block
  for:
  - what
- id: ecrec
  source: '0x2a3f1a37c04f82aa274f5353834b2d002db91015'
  file: BUSDImplementation.sol
  line: 570
  has: address _from = ecrecover(hash, v, r, s);
  says: the signed transfer's sender is the address ecrecover returns
  for:
  - action
  - evidence-1
  - justification
  - what
- id: debit
  source: '0x2a3f1a37c04f82aa274f5353834b2d002db91015'
  file: BUSDImplementation.sol
  line: 579
  has: balances[_from] = balances[_from].sub(value.add(fee));
  says: the signed transfer debits the recovered holder's balance
  for:
  - evidence-1
- id: setwl
  source: '0x2a3f1a37c04f82aa274f5353834b2d002db91015'
  file: BUSDImplementation.sol
  lines:
  - 635
  - 638
  has: require(msg.sender == betaDelegateWhitelister || msg.sender == owner, "only Whitelister or Owner");
  says: the owner or the whitelister can set a new whitelister
  for:
  - action
  - evidence-3
  - justification
  - what
- id: wlfn
  source: '0x2a3f1a37c04f82aa274f5353834b2d002db91015'
  file: BUSDImplementation.sol
  line: 650
  has: function whitelistBetaDelegate(address _addr) public onlyBetaDelegateWhitelister {
  says: the whitelister adds delegates to the whitelist
  for:
  - what
- id: whitelister
  call: '0x4fabb145d64652a948d72533023f6e7a623c7c53'
  fn: betaDelegateWhitelister()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no whitelister is set at the block
  for:
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x4fabb145d64652a948d72533023f6e7a623c7c53'
  fn: owner()(address)
  is: '0x3af3e85f4f97de7ad0f000b724fb77fe5ffc024b'
  says: BUSD's owner at the block
  for:
  - what
- id: ownercode
  nonce: '0x3af3e85f4f97de7ad0f000b724fb77fe5ffc024b'
  is: 547
  says: the owner is a live account with nonce 547
  for:
  - what
- id: ownerempty
  code: '0x3af3e85f4f97de7ad0f000b724fb77fe5ffc024b'
  is: empty
  says: the owner has no code at the block
  for:
  - what
- id: paused
  call: '0x4fabb145d64652a948d72533023f6e7a623c7c53'
  fn: paused()(bool)
  is: 'false'
  says: BUSD is not paused at the block
  for:
  - notes
- id: supply
  call: '0x4fabb145d64652a948d72533023f6e7a623c7c53'
  fn: totalSupply()(uint256)
  is: '34415903505945520000000000'
  says: the BUSD supply at the block is 34,415,903.51
  for:
  - notes
- id: reclaim
  source: '0x2a3f1a37c04f82aa274f5353834b2d002db91015'
  file: BUSDImplementation.sol
  lines:
  - 357
  - 362
  has: balances[owner] = balances[owner].add(_balance);
  says: reclaimBUSD pays the proxy's own BUSD balance to the owner
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4fabb145-2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: BUSD proxy (impl 0x2a3f...1015; admin slot 0xc94b...851c). betaDelegatedTransfer
    recovers the holder by ECDSA (line 570) but accepts only whitelisted delegates (line 558); no whitelister is
    set and no delegate or signed transfer was found in the proxy''s life (author''s and refuter''s 2,000-block
    log scans); the owner 0x3af3...024b can set a whitelister. transfer does the same act directly; no permit, no
    ERC-1271. Dormant INFORMATIONAL PQ-19 notice, liveness; whose not established (the proxy''s own BUSD goes to
    the owner via reclaimBUSD). First refuter objected (presented as open; admin fact; whose); the author redid;
    the same refuter agreed.'
related: []
---

## What happens

BUSD has a signed transfer only a whitelisted delegate may submit; no whitelister is set, and no delegate or signed transfer was found. The owner can set a whitelister, who can whitelist delegates. A holder with real code would then lose it; transfer still works, as does an EIP-7702 delegation.

## Evidence

- [_betaDelegatedTransfer](https://etherscan.io/address/0x2a3f1a37c04f82aa274f5353834b2d002db91015#code) needs a whitelisted delegate, takes the sender from `ecrecover(hash, v, r, s)` and debits that balance.
- [transfer](https://etherscan.io/address/0x2a3f1a37c04f82aa274f5353834b2d002db91015#code) moves the caller's own balance with no signature.
- [setBetaDelegateWhitelister](https://etherscan.io/address/0x2a3f1a37c04f82aa274f5353834b2d002db91015#code) lets the owner set the whitelister, which is zero at the block.

## Reviewer notes

### Mechanism

The address is a zeppelinos AdminUpgradeabilityProxy whose implementation slot holds BUSDImplementation 0x2a3f1a37c04f82aa274f5353834b2d002db91015; its admin slot holds 0xc94bcf6e1d8b3558e3b62e743630d50497e3851c, which can call upgradeTo. betaDelegatedTransfer and betaDelegatedTransferBatch call _betaDelegatedTransfer (lines 555-591), which is whenNotPaused, requires the caller to be a whitelisted delegate (line 558), recovers _from = ecrecover(hash, v, r, s) (line 570) and moves value plus fee out of _from's balance (lines 575-587). transfer (lines 227-236) moves the caller's own balance with no signature, so a holder keeps the same act. The whitelist is changed only by betaDelegateWhitelister (line 650), which is zero at the block; setBetaDelegateWhitelister (lines 635-638) lets the owner 0x3af3e85f4f97de7ad0f000b724fb77fe5ffc024b, an account without code and with nonce 547, set one. The proxy is not paused; the supply is 34,415,903.51 BUSD. The proxy's own 175,508.96 BUSD goes to the owner by reclaimBUSD (lines 357-362); the makeup of the value the tool priced at this address is not established, so whose is left empty. The implementation has no permit and no other recovery.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: _betaDelegatedTransfer has none; the signer is whatever ecrecover returns (line 570).
- Ruled out: path closed for good: no whitelister is set, but the owner, a live account with nonce 547, can set one with setBetaDelegateWhitelister, which can then whitelist delegates.
- Ruled out: use of the signed path, a read the tool cannot re-run (its log check asks 10,000-block windows, the gateway allows 2,000): a scan of this proxy's logs from block 8,493,105 (its deployment) to 26,438,999 in 2,000-block windows for BetaDelegatedTransfer, BetaDelegateWhitelisterSet, BetaDelegateWhitelisted and BetaDelegateUnwhitelisted returned no log: no delegate was ever whitelisted and no signed transfer ran.
- Ruled out: a break with nobody migrating: the recovery is Solidity's ecrecover with no fixed gas amount in the source.
- Ruled out: the implementation 0x2a3f1a37c04f82aa274f5353834b2d002db91015 is removed for this issue as code used only behind this proxy.
- Ruled out: not-affected: the path is not closed for good, since the owner can set a whitelister; the card states the dormancy instead.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-07: header facts re-read after the tool learned the ZeppelinOS proxy slots: name is the implementation's (was the proxy's).
