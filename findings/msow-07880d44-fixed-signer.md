---
id: msow-07880d44-fixed-signer
format: 2
title: A reopened whitelist mint fails if the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The whitelist is over; if reopened, minters submit a fixed key's signature and cannot make that key
  vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x07880d44b0f7b75464ad18fc2b980049c40a8bc3'
  name: MSOW
  code: verified
  code_url: https://etherscan.io/address/0x07880d44b0f7b75464ad18fc2b980049c40a8bc3#code
  copies: 1
  admin: '0xd8e80144882d414e7769e9eda23294531b752c17'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: 'Leave the whitelist closed once the signer''s account takes real code: open minting needs no signature.'
evidence_level: source
checks:
- id: signer
  source: '0x07880d44b0f7b75464ad18fc2b980049c40a8bc3'
  file: MSOW.sol
  line: 71
  has: address public constant WHITELIST_SIGNER = 0xd8E80144882d414E7769e9eDA23294531b752C17;
  says: the whitelist signer is a constant in the code
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x07880d44b0f7b75464ad18fc2b980049c40a8bc3'
  file: MSOW.sol
  line: 160
  has: return recoverSigner(ethSignedMessageHash, signature) == WHITELIST_SIGNER;
  says: the recovered signer must be that constant; there is no other check
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x07880d44b0f7b75464ad18fc2b980049c40a8bc3'
  file: MSOW.sol
  line: 176
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - what
- id: mint
  source: '0x07880d44b0f7b75464ad18fc2b980049c40a8bc3'
  file: MSOW.sol
  lines:
  - 352
  - 359
  has: require(isWhitelisted(msg.sender, signature), "Address not whitelisted");
  says: the minter sends the call with a signature over its own address
  for:
  - justification
  - what
- id: window
  source: '0x07880d44b0f7b75464ad18fc2b980049c40a8bc3'
  file: MSOW.sol
  line: 357
  has: if(block.timestamp < disableWhitelistTimestamp) {
  says: the signature is checked only before the end of the whitelist
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x07880d44b0f7b75464ad18fc2b980049c40a8bc3'
  file: MSOW.sol
  lines:
  - 323
  - 326
  has: function changeDisableWhitelistTimestamp(uint256 _disableWhitelistTimestamp) onlyOwner external {
  says: the owner can move the end of the whitelist
  for:
  - evidence-3
  - what
- id: over
  call: '0x07880d44b0f7b75464ad18fc2b980049c40a8bc3'
  fn: disableWhitelistTimestamp()(uint256)
  is: 1635721200
  says: the whitelist ended on 31 October 2021, 23:00 UTC
  for:
  - action
  - evidence-2
  - justification
  - what
- id: open-mint
  call: '0x07880d44b0f7b75464ad18fc2b980049c40a8bc3'
  data: '0x52c253c000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000a11c'
  is: 0x
  says: a mint with an empty signature succeeds at the block
  for:
  - action
  - evidence-2
  - what
- id: reopen
  call: '0x07880d44b0f7b75464ad18fc2b980049c40a8bc3'
  data: '0x6428283a00000000000000000000000000000000000000000000000000000000f4865700'
  from: '0xd8e80144882d414e7769e9eda23294531b752c17'
  is: 0x
  says: the owner's call that sets a later end succeeds at the block
  for:
  - action
  - evidence-3
  - what
- id: owner
  call: '0x07880d44b0f7b75464ad18fc2b980049c40a8bc3'
  fn: owner()(address)
  is: '0xd8e80144882d414e7769e9eda23294531b752c17'
  says: the owner is the same address as the fixed signer
  for:
  - evidence-3
  - what
- id: ownercode
  code: '0xd8e80144882d414e7769e9eda23294531b752c17'
  is: empty
  says: that account has no code at the block
  for:
  - notes
- id: ownernonce
  nonce: '0xd8e80144882d414e7769e9eda23294531b752c17'
  is: 9
  says: that account has sent 9 transactions
  for:
  - what
- id: supply
  call: '0x07880d44b0f7b75464ad18fc2b980049c40a8bc3'
  fn: totalSupply()(uint256)
  is: 0
  says: no token has been minted
  for:
  - what
- id: zero
  call: '0x07880d44b0f7b75464ad18fc2b980049c40a8bc3'
  fn: isWhitelisted(address,bytes)(bool)
  args:
  - '0x000000000000000000000000000000000000a11c'
  - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  is: false
  says: a signature that does not recover the fixed signer is not accepted
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-07880d44, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the contract never minted anything (supply 0, no mint time for token 0). Say instead
    that while its whitelist ran, a mint needed the signature of one key fixed in its code, and that no token has
    been minted. (the card was edited after this answer)'
- who: reader-189, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: MSOW: the whitelist mint needs a signature of one constant key, and minters submit it. PQ-17
    INFORMATIONAL, liveness, unfixed third-party (owner''s 2026-12-19 ruling). Dormant: the whitelist ended in 2021
    and the owner can reopen it; no token was ever minted. Refuter disagreed on one sentence; corrected.'
- who: "reader-189"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: MSOW: the whitelist mint needs a signature of one constant key, and minters submit it. PQ-17 INFORMATIONAL, liveness, unfixed third-party (owner'"
  claims: "972755d97cab58a09eac94ea5832632d582da3159493bedef7847ed914831df3"
related: []
---

## What happens

While its whitelist ran, minting needed a signature of one key fixed in the code; no token exists. The whitelist ended in 2021 and anyone can mint now, but the owner can reopen it. If the key's account has real code then, whitelist mints fail: minters send the call and cannot make the key vouch.

## Evidence

- [mintNFT](https://etherscan.io/address/0x07880d44b0f7b75464ad18fc2b980049c40a8bc3#code) asks for the signature of one constant address while the whitelist runs.
- [The whitelist](https://etherscan.io/address/0x07880d44b0f7b75464ad18fc2b980049c40a8bc3#readContract) ended on 31 October 2021; a mint without a signature passes today.
- [changeDisableWhitelistTimestamp](https://etherscan.io/address/0x07880d44b0f7b75464ad18fc2b980049c40a8bc3#code) lets the owner set a later end, which turns the signature check on again.

## Reviewer notes

### Mechanism

mintNFT (lines 352-377) requires isWhitelisted(msg.sender, signature) only while block.timestamp < disableWhitelistTimestamp (357-359). isWhitelisted (156-161) recovers the signer of the minter's address with ecrecover and compares it with the constant WHITELIST_SIGNER (71). There is no setter for the constant and the address is not a proxy. The signature names the minter and the minter sends the call, so the key's account does not run in it.

State: disableWhitelistTimestamp is 1635721200 (31 October 2021, 23:00 UTC), so the check is skipped: a mint with an empty signature succeeds at the block. No token exists of 8,888. The path is dormant, not closed: changeDisableWhitelistTimestamp (323-326) sets a later end, and the call succeeds from the owner. The owner is the same address as the fixed signer, an account without code whose nonce is 9; it can end a reopened whitelist with the same function, after which nobody needs its signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: isWhitelisted compares the recovered address alone (line 160).
- Ruled out: a setter or upgrade for the key: WHITELIST_SIGNER is a constant and the EIP-1967 slots are empty.
- Ruled out: closed for good: the end of the whitelist is a stored value the owner can move, and no token of 8,888 is minted.
- Ruled out: a signature relied on earlier and checked later: minting is free and the signature is checked in the call that uses it.
- Ruled out: a fixed gas amount: ecrecover is Solidity's built-in, which forwards all gas.
- Ruled out: not read: unpriced tokens or NFTs sent to the address; the card claims nothing about them.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
