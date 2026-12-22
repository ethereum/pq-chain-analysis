---
id: burnking-24369854-fixed-signer
format: 2
title: Burn King mints stop if the fixed price signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; no function replaces the key and users cannot
  make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x243698545359827125773e30d598254d0534d261'
  name: BurnKing
  code: verified
  code_url: https://etherscan.io/address/0x243698545359827125773e30d598254d0534d261#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd23e4e64c025b3299772fc735631e0feb2b9cf0e'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Before the signer's account takes real code, deploy a new contract with another signer; this one cannot
  replace it.
evidence_level: source
checks:
- id: ctor
  source: '0x243698545359827125773e30d598254d0534d261'
  file: contracts/BurnKing.sol
  lines:
  - 22
  - 24
  has: publicKey = _publicKey;
  says: the constructor sets the key, the one write to it in the source
  for:
  - action
  - justification
  - what
- id: nosetter
  selector: '0x243698545359827125773e30d598254d0534d261'
  fn: setPublicKey(address)
  absent: true
  says: the code has no setPublicKey
  for:
  - action
  - justification
- id: eth
  source: '0x243698545359827125773e30d598254d0534d261'
  file: contracts/BurnKing.sol
  lines:
  - 26
  - 46
  has: checkParamsVerification(_signature, concatParamsEth(_tokenCount, _expiredDateInSeconds, _usdCost));
  says: the user sends the burn of ETH, and the signature is checked before it
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: erc
  source: '0x243698545359827125773e30d598254d0534d261'
  file: contracts/BurnKing.sol
  lines:
  - 48
  - 70
  has: IERC20Burnable(_tokenContractAddress).transferFrom(msg.sender, address(this), _tokenCount);
  says: the burn of tokens checks the signature first, then takes the tokens from the user
  for:
  - evidence-1
  - what
  - whose
- id: compare
  source: '0x243698545359827125773e30d598254d0534d261'
  file: contracts/BurnKing.sol
  lines:
  - 90
  - 93
  has: require(verifyMessage(_concatenatedParams, v, r, s) == publicKey, 'Your signature is not valid');
  says: the recovered signer must be the stored key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x243698545359827125773e30d598254d0534d261'
  file: contracts/BurnKing.sol
  lines:
  - 72
  - 79
  has: _mint(msg.sender, 1, '', true);
  says: the NFT goes to the caller
  for:
  - what
- id: cap
  source: '0x243698545359827125773e30d598254d0534d261'
  file: contracts/BurnKing.sol
  line: 13
  has: uint256 maxSupply = 10000;
  says: the cap is 10,000
  for:
  - what
- id: supply
  call: '0x243698545359827125773e30d598254d0534d261'
  fn: totalSupply()(uint256)
  is: 9
  says: 9 NFTs exist
  for:
  - what
- id: name
  call: '0x243698545359827125773e30d598254d0534d261'
  fn: name()(string)
  is: Burn King
  says: the collection is Burn King
  for:
  - what
- id: signer
  call: '0x243698545359827125773e30d598254d0534d261'
  fn: publicKey()(address)
  is: '0xce26ce7b50c23268e7a45988c70086a86dda1f37'
  says: the key at the block
  for:
  - notes
- id: signercode
  code: '0xce26ce7b50c23268e7a45988c70086a86dda1f37'
  is: delegation
  says: the key holds an EIP-7702 delegation, not real code
  for:
  - notes
- id: used
  tx: '0x9231f6084917f13b367f635a2079c9c2ffdfa49a01facafc551d442cac5b5171'
  to: '0x243698545359827125773e30d598254d0534d261'
  ok: true
  says: a burn of June 2022 went through
  for:
  - evidence-2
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
- who: r-24369854, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-191, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: Burn King: burns that mint an NFT need a price signed by a key set at deployment, and users
    submit it. PQ-17 INFORMATIONAL, liveness, unfixed third-party (owner''s 2026-12-19 ruling). The path is open;
    the last mint was in June 2022. Refuter agreed.'
- who: "reader-191"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: Burn King: burns that mint an NFT need a price signed by a key set at deployment, and users submit it. PQ-17 INFORMATIONAL, liveness, unfixed thi"
  claims: "bf24ffdd3bd0c1262e5c0ef5d6b768b7c116a17e3f7907ce16107ea4eaf995e0"
related: []
---

## What happens

Burn King mints an NFT to users who burn ETH or tokens at a price signed by one key, set at deployment. Burning is open; 9 of 10,000 NFTs are minted. If the key's account takes real code, these calls revert before anything is burned: users send them and cannot make the key vouch.

## Evidence

- [burnEther and burnERC20](https://etherscan.io/address/0x243698545359827125773e30d598254d0534d261#code) revert unless the signature over the price recovers to the stored key.
- [This burn](https://etherscan.io/tx/0x9231f6084917f13b367f635a2079c9c2ffdfa49a01facafc551d442cac5b5171) went through in June 2022.

## Reviewer notes

### Mechanism

burnEther (lines 26-46) and burnERC20 (48-70) call checkParamsVerification (90-93) on the amount, an expiry time and the dollar value, before they burn anything. verifyMessage (112-131) recovers the signer with ecrecover and line 92 requires it to equal publicKey. publicKey is written in the constructor (23) and nowhere else; the address is not a proxy. The user who burns sends the call and cannot make the key's account vouch: third-party.

State: open. There is no pause or date, and 9 of 10,000 NFTs are minted, one for each burn worth 10 dollars or more. The key holds an EIP-7702 delegation, not real code. The last burn found is of 3 June 2022 (a lead from XATU), so whether prices are still signed was not established.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the recovered address alone is compared (line 92).
- Ruled out: a setter or upgrade for the key: publicKey has one write, in the constructor.
- Ruled out: a loss of the user's money: the check comes before the burn, so a refused call burns nothing.
- Ruled out: a signature relied on earlier and checked later: it is checked in the call that burns and mints.
- Ruled out: a fixed gas amount: ecrecover is Solidity's built-in, which forwards all gas.
- Ruled out: tokens held here were not read; the card claims nothing about them.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
