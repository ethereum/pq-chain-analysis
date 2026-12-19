---
id: xyzimplementation-cabb6024-signed-shortcut-lost
format: 2
title: Paused token's signed transfers stop for holders moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses signed transfers; direct transfers stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcabb6024b77d50e0250b750c1f1dc049e7ed6020'
  name: XYZImplementation
  code: verified
  code_url: https://etherscan.io/address/0xcabb6024b77d50e0250b750c1f1dc049e7ed6020#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0644bd0248d5f89e4f6e845a91d15c23591e5d33'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before unpausing, tell holders that signed transfers stop once their accounts take real code; direct transfers
  keep working.
evidence_level: source
checks:
- id: name
  call: '0xcabb6024b77d50e0250b750c1f1dc049e7ed6020'
  fn: name()(string)
  is: Hopper USD
  says: the token's name is Hopper USD
  for:
  - what
- id: ecdsa
  source: '0xcabb6024b77d50e0250b750c1f1dc049e7ed6020'
  file: XYZImplementation.sol
  lines:
  - 603
  - 604
  has: address _from = ecrecover(hash, v, r, s);
  says: the payer of a delegated transfer is recovered with ecrecover from its signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonzero
  source: '0xcabb6024b77d50e0250b750c1f1dc049e7ed6020'
  file: XYZImplementation.sol
  line: 606
  has: require(_from != address(0), "error determining from address from signature");
  says: an empty recovery reverts the delegated transfer
  for:
  - evidence-1
  - justification
  - what
- id: relayer
  source: '0xcabb6024b77d50e0250b750c1f1dc049e7ed6020'
  file: XYZImplementation.sol
  lines:
  - 589
  - 592
  has: require(betaDelegateWhitelist[msg.sender], "Beta feature only accepts whitelisted delegates");
  says: only a whitelisted delegate may submit a signed transfer, and it is whenNotPaused
  for:
  - what
- id: direct
  source: '0xcabb6024b77d50e0250b750c1f1dc049e7ed6020'
  file: XYZImplementation.sol
  lines:
  - 227
  - 233
  has: balances[msg.sender] = balances[msg.sender].sub(_value);
  says: transfer moves the caller's own tokens without a signature
  for:
  - action
  - justification
  - what
- id: paused
  call: '0xcabb6024b77d50e0250b750c1f1dc049e7ed6020'
  fn: paused()(bool)
  is: true
  says: the token is paused at the block
  for:
  - action
  - evidence-2
  - what
- id: pause-deploy
  logs: '0xcabb6024b77d50e0250b750c1f1dc049e7ed6020'
  topic: '0x6985a02210a168e66602d3235cb6db0e70f92b3ba4d376a33c0f3d9434bff625'
  from: 17836837
  to: 17836837
  count: 1
  says: the Pause event is emitted in the creation block, by the constructor
  for:
  - notes
- id: pause-ctor
  source: '0xcabb6024b77d50e0250b750c1f1dc049e7ed6020'
  file: XYZImplementation.sol
  lines:
  - 195
  - 198
  has: initialize(); pause();
  says: the constructor initializes and pauses the contract
  for:
  - what
- id: supply
  call: '0xcabb6024b77d50e0250b750c1f1dc049e7ed6020'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at the block
  for:
  - evidence-2
  - what
- id: whitelister
  call: '0xcabb6024b77d50e0250b750c1f1dc049e7ed6020'
  fn: betaDelegateWhitelister()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no address can whitelist relayers at the block
  for:
  - what
- id: owner
  call: '0xcabb6024b77d50e0250b750c1f1dc049e7ed6020'
  fn: owner()(address)
  is: '0x0644bd0248d5f89e4f6e845a91d15c23591e5d33'
  says: the owner is 0x0644bd02
  for:
  - what
- id: owner-live
  call: '0x0644bd0248d5f89e4f6e845a91d15c23591e5d33'
  fn: nonce()(uint256)
  is: 855
  says: the owner multisig has executed 855 transactions
  for:
  - what
- id: owner-claim
  logs: '0xcabb6024b77d50e0250b750c1f1dc049e7ed6020'
  topic: '0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0'
  from: 17836837
  to: 17838836
  count: 1
  has: 0644bd0248d5f89e4f6e845a91d15c23591e5d33
  says: ownership passed to the multisig shortly after deployment
  for:
  - notes
- id: unpause-owner
  call: '0xcabb6024b77d50e0250b750c1f1dc049e7ed6020'
  data: '0x3f4ba83a'
  from: '0x0644bd0248d5f89e4f6e845a91d15c23591e5d33'
  is: ''
  says: the owner can unpause the token at the block
  for:
  - what
- id: whitelister-owner
  call: '0xcabb6024b77d50e0250b750c1f1dc049e7ed6020'
  data: '0x97d60d560000000000000000000000000644bd0248d5f89e4f6e845a91d15c23591e5d33'
  from: '0x0644bd0248d5f89e4f6e845a91d15c23591e5d33'
  is: ''
  says: the owner can appoint a relayer manager at the block
  for:
  - what
- id: signed-now
  call: '0xcabb6024b77d50e0250b750c1f1dc049e7ed6020'
  data: '0x21ab11f700000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005f5e0ff0000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: whenNotPaused
  says: a signed transfer reverts on the pause at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-cabb6024-2, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: the pause and zero supply are not final; a live owner multisig (3-of-N, nonce 855)
    can unpause and set a delegate whitelister, and the supply controller can mint without the pause, so the row
    should stay a PQ-19 notice that states the dormancy; disproof: ''written to run only behind a proxy'' does not
    make the address unused: owner differs from supplyController although the constructor sets both to the deployer,
    so this address has been administered directly (the card was edited after this answer)'
- who: reader-155, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Hopper USD lets a whitelisted relayer move a holder''s tokens on the holder''s ECDSA signature,
    beside direct transfers: a migration notice, INFORMATIONAL (was LOW). The first refuter argued for removal as
    an implementation no proxy runs, and the reader drafted that removal. The second refuter showed the address
    was administered on its own after deployment (its supply controller differs from the owner the constructor set),
    and its live multisig owner can unpause it and mint, so the reader restored the card. Reader correction: ''paused
    since deployment'' became ''paused at the block'', and the reopening is backed by the owner''s calls.'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "b4e4c8d2810752175da978a4a765ccf1fea902b483581a007f495160624a98eb"
related: []
---

## What happens

Hopper USD lets a whitelisted relayer move a holder's tokens on the holder's ECDSA signature. A holder whose account takes real code loses it but can still transfer directly; an EIP-7702 delegation keeps working. It is paused and has no supply at the block; its owner, a live multisig, can unpause.

## Evidence

- [_betaDelegatedTransfer](https://etherscan.io/address/0xcabb6024b77d50e0250b750c1f1dc049e7ed6020#code) recovers the payer with ecrecover and reverts when it comes back empty.
- The [contract](https://etherscan.io/address/0xcabb6024b77d50e0250b750c1f1dc049e7ed6020#readContract) reads paused, with a total supply of 0.

## Reviewer notes

### Mechanism

betaDelegatedTransfer and betaDelegatedTransferBatch call _betaDelegatedTransfer (lines 589-631), which is whenNotPaused, requires a whitelisted caller (line 592), a deadline and low-s, then recovers _from with ecrecover over an EIP-712 hash (line 604) and requires it non-zero (line 606) before moving value plus fee from _from. Under EIP-8151 ecrecover returns nothing for a signer with real code, so the call reverts. transfer (line 227), approve and transferFrom need no signature. State at the block: paused() is true (the constructor pauses it, line 197, and a Pause log sits in the creation block), totalSupply() is 0, betaDelegateWhitelister() is zero, owner() is a 3-of-n multisig with nonce 855 that took ownership in block 17,837,197; an eth_call of unpause() and of setBetaDelegateWhitelister from that owner succeeds, so the owner can reopen the signed path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: _betaDelegatedTransfer has none (lines 589-631).
- Ruled out: a closed path: the pause is not final, unpause() called from the owner succeeds at the block.
- Ruled out: a rated issue: ecrecover is a plain Solidity call that forwards all gas, so the gas price change breaks nothing by itself.
- Ruled out: proxies running this code: the study's run and copy tables list none for this address; that is a lead, not proof (see Questions).
- Ruled out: a proxy running this code: an index of mainnet Upgraded logs, deployed code and delegatecalls (XATU, a lead read by the reader) shows none pointing at or embedding this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
