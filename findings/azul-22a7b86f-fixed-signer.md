---
id: azul-22a7b86f-fixed-signer
format: 2
title: Azul's listed mints fail if reopened after the fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Listed mints are over; if reopened, minters submit a fixed key's signature and cannot make that key
  vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22a7b86fa7638d4d9cd52bd178e5db92f52c7906'
  name: Azul
  code: verified
  code_url: https://etherscan.io/address/0x22a7b86fa7638d4d9cd52bd178e5db92f52c7906#code
  copies: 1
  upgradeable: 'no'
  admin: '0x603ce3bf73afd838f519090098d33ed5a7c9e3fd'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Sell any further tokens through the public sale, which needs no signature, once the signer's account takes
  real code.
evidence_level: source
checks:
- id: immutable
  source: '0x22a7b86fa7638d4d9cd52bd178e5db92f52c7906'
  file: Azul.sol
  line: 1716
  has: address private immutable _signer;
  says: the signer is an immutable
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x22a7b86fa7638d4d9cd52bd178e5db92f52c7906'
  file: Azul.sol
  lines:
  - 1729
  - 1732
  has: _signer = signer;
  says: the constructor sets it once
  for:
  - what
- id: wl
  source: '0x22a7b86fa7638d4d9cd52bd178e5db92f52c7906'
  file: Azul.sol
  lines:
  - 1734
  - 1753
  has: if (!_whitelistActive) revert PhaseInactive();
  says: the buyer sends the whitelist mint with the signature, while its switch is on
  for:
  - evidence-1
  - justification
  - what
- id: waitl
  source: '0x22a7b86fa7638d4d9cd52bd178e5db92f52c7906'
  file: Azul.sol
  lines:
  - 1755
  - 1774
  has: if (!_waitlistActive) revert PhaseInactive();
  says: the waitlist mint works the same way
  for:
  - evidence-1
- id: compare
  source: '0x22a7b86fa7638d4d9cd52bd178e5db92f52c7906'
  file: Azul.sol
  line: 1749
  has: if (_signer == ECDSA.recover(data, signature)) _mint(msg.sender, _maxMint);
  says: the recovered signer must be the fixed key; the token goes to the caller
  for:
  - evidence-1
  - justification
  - what
- id: soldout
  source: '0x22a7b86fa7638d4d9cd52bd178e5db92f52c7906'
  file: Azul.sol
  line: 1737
  has: if (totalSupply() == _maxSupply) revert MintedOut();
  says: a mint reverts while the supply equals the cap
  for:
  - justification
  - what
- id: public
  source: '0x22a7b86fa7638d4d9cd52bd178e5db92f52c7906'
  file: Azul.sol
  lines:
  - 1776
  - 1782
  has: if (quantity == _maxMint) _mint(msg.sender, _maxMint);
  says: the public sale takes no signature
  for:
  - action
- id: raise
  source: '0x22a7b86fa7638d4d9cd52bd178e5db92f52c7906'
  file: Azul.sol
  lines:
  - 1851
  - 1854
  has: _maxSupply = _newAmount;
  says: the owner can raise the cap
  for:
  - action
  - evidence-2
  - what
- id: switch
  source: '0x22a7b86fa7638d4d9cd52bd178e5db92f52c7906'
  file: Azul.sol
  lines:
  - 1826
  - 1832
  has: _whitelistActive = !_whitelistActive;
  says: the owner can switch the listed sales on
  for:
  - action
  - what
- id: withdraw
  source: '0x22a7b86fa7638d4d9cd52bd178e5db92f52c7906'
  file: Azul.sol
  lines:
  - 1838
  - 1840
  has: payable(_deployer).transfer(address(this).balance);
  says: the sales' ETH goes to the deployer
  for:
  - whose
- id: signer
  bytecode: '0x22a7b86fa7638d4d9cd52bd178e5db92f52c7906'
  has: '0x7f00000000000000000000000024839b19402ed00dd9aa9e3fb3101600eb9957c7'
  says: the signer in the runtime code
  for:
  - notes
- id: signercode
  code: '0x24839b19402ed00dd9aa9e3fb3101600eb9957c7'
  is: empty
  says: the signer has no code
  for:
  - notes
- id: owner
  call: '0x22a7b86fa7638d4d9cd52bd178e5db92f52c7906'
  fn: owner()(address)
  is: '0x603ce3bf73afd838f519090098d33ed5a7c9e3fd'
  says: the owner at the block
  for:
  - notes
- id: ownercode
  code: '0x603ce3bf73afd838f519090098d33ed5a7c9e3fd'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: supply
  call: '0x22a7b86fa7638d4d9cd52bd178e5db92f52c7906'
  fn: totalSupply()(uint256)
  is: 100
  says: 100 tokens exist
  for:
  - evidence-2
  - what
- id: cap
  call: '0x22a7b86fa7638d4d9cd52bd178e5db92f52c7906'
  fn: maxSupply()(uint256)
  is: 100
  says: the cap is 100
  for:
  - evidence-2
  - what
- id: switches
  call: '0x22a7b86fa7638d4d9cd52bd178e5db92f52c7906'
  fn: mintState()(bool,bool,bool,bool)
  is:
  - false
  - false
  - true
  - true
  says: both listed sales are off, the public sale is on, and the collection is sold out
  for:
  - what
- id: raisecall
  call: '0x22a7b86fa7638d4d9cd52bd178e5db92f52c7906'
  data: '0x6bd080490000000000000000000000000000000000000000000000000000000000000065'
  from: '0x603ce3bf73afd838f519090098d33ed5a7c9e3fd'
  is: 0x
  says: the owner's call that raises the cap to 101 succeeds
  for:
  - evidence-2
  - what
- id: switchcall
  call: '0x22a7b86fa7638d4d9cd52bd178e5db92f52c7906'
  data: '0xbcd25ee5'
  from: '0x603ce3bf73afd838f519090098d33ed5a7c9e3fd'
  is: 0x
  says: the owner's call that switches the whitelist sale on succeeds
  for:
  - what
- id: used
  tx: '0x9de46bc1cf9a8ef6179b069fad28e4c4ff5e78c5f8c9d3412d80e9467717fa50'
  to: '0x22a7b86fa7638d4d9cd52bd178e5db92f52c7906'
  ok: true
  says: a listed mint of October 2022 went through
  for:
  - evidence-3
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
- who: r-22a7b86f, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: ''cannot reopen'' is wrong and contradicts What happens: the owner can reopen the listed
    mints whatever the signer''s account holds; it is the mints that then fail. Say for example: "Azul''s listed
    mints fail if reopened after the fixed signer takes real code" (75 characters). (the card was edited after this
    answer)'
- who: reader-191, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: Azul: listed mints need a signature of one key fixed at deployment, and buyers submit it. PQ-17
    INFORMATIONAL, liveness, unfixed third-party (owner''s 2026-12-19 ruling). Dormant: 100 of 100 are minted and
    the listed sales are off, but the owner can raise the cap and reopen them. Refuter disagreed on the title; corrected.'
- who: "reader-191"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: Azul: listed mints need a signature of one key fixed at deployment, and buyers submit it. PQ-17 INFORMATIONAL, liveness, unfixed third-party (own"
  claims: "9a18c4423a1642c46f6e0d14b2bff6994727d9b74567f46507d940b44a797b94"
related: []
---

## What happens

Azul sold NFTs to listed buyers who sent a signature of one key, fixed at deployment. It is dormant: all 100 tokens are minted and the listed sales are off, but the owner can raise the supply and reopen them. If the key's account has real code then, listed mints fail: buyers cannot make it vouch.

## Evidence

- [whitelistMint and waitlistMint](https://etherscan.io/address/0x22a7b86fa7638d4d9cd52bd178e5db92f52c7906#code) revert unless the signature over the caller recovers to the immutable signer.
- [updateSupply](https://etherscan.io/address/0x22a7b86fa7638d4d9cd52bd178e5db92f52c7906#code) lets the owner raise the cap, now 100 of 100 minted.
- [A listed mint](https://etherscan.io/tx/0x9de46bc1cf9a8ef6179b069fad28e4c4ff5e78c5f8c9d3412d80e9467717fa50) went through in October 2022.

## Reviewer notes

### Mechanism

whitelistMint (lines 1734-1753) and waitlistMint (1755-1774) need their switch on, the supply below _maxSupply, the price and no earlier mint by the caller. They hash the caller's address, recover the signer with OpenZeppelin ECDSA and compare it with _signer, an immutable set in the constructor (1716, 1730). An empty recovery reverts. The buyer is the caller, so the signer cannot send the mint for it, and the buyer cannot make the signer's account vouch: third-party.

State: dormant. totalSupply and _maxSupply are both 100, and slot 11 shows the public sale on and both listed sales off. The owner, an account without code, can raise the cap with updateSupply (1851-1854) and switch the listed sales on (1826-1832); both calls succeed from it at the block. publicMint (1776-1782) needs no signature. The last listed mint is in block 15,847,143 (a lead from XATU).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the recovered address alone is compared.
- Ruled out: a setter or upgrade for the key: _signer is immutable and the address is not a proxy.
- Ruled out: closed for good: the cap is stored and the owner can raise it.
- Ruled out: a signature relied on earlier and checked later: it is checked in the call that pays and mints.
- Ruled out: locked funds: withdraw needs no signature, and the ETH balance is 0. Other tokens were not read.
- Ruled out: a fixed gas amount: ECDSA.recover forwards all gas.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
