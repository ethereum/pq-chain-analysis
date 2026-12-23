---
id: nft808club-dc9449e0-fixed-signer
format: 2
title: 808 Club presale mints fail if reopened after the fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Fails only if the presale reopens and the signer has real code; the key is fixed and minters cannot
  make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdc9449e0e302ef1848c5e1c94595a760f0ed4ad2'
  name: NFT808Club
  code: verified
  code_url: https://etherscan.io/address/0xdc9449e0e302ef1848c5e1c94595a760f0ed4ad2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x164a08a26f2a7f06387dda1b7fe2bcb2fb1599c2'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Run any new presale before the signer's account takes real code; the public mint is open at the same price.
evidence_level: source
checks:
- id: pre
  source: '0xdc9449e0e302ef1848c5e1c94595a760f0ed4ad2'
  file: contracts/NFT808Club.sol
  lines:
  - 55
  - 71
  has: _mint(msg.sender, _mintQty);
  says: the minter sends the presale mint and gets the tokens
  for:
  - evidence-1
  - what
- id: compare
  source: '0xdc9449e0e302ef1848c5e1c94595a760f0ed4ad2'
  file: contracts/NFT808Club.sol
  line: 66
  has: require(_validMint(presaleSigner, digest, r, s, v), "Invalid mint signature");
  says: the signature must be of presaleSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: valid
  source: '0xdc9449e0e302ef1848c5e1c94595a760f0ed4ad2'
  file: contracts/NFT808Club.sol
  lines:
  - 89
  - 101
  has: return signer == administrator;
  says: the recovered address is compared, nothing else
  for:
  - evidence-1
  - what
- id: ctor
  source: '0xdc9449e0e302ef1848c5e1c94595a760f0ed4ad2'
  file: contracts/NFT808Club.sol
  lines:
  - 27
  - 33
  has: presaleSigner = presaleSigner_;
  says: the constructor sets the key, the one write to it in the source
  for:
  - justification
  - what
- id: name
  source: '0xdc9449e0e302ef1848c5e1c94595a760f0ed4ad2'
  file: contracts/NFT808Club.sol
  line: 27
  has: ERC721A("808Club", "808Club")
  says: the collection is 808Club
  for:
  - what
- id: dates
  source: '0xdc9449e0e302ef1848c5e1c94595a760f0ed4ad2'
  file: contracts/NFT808Club.sol
  line: 62
  has: require(block.timestamp < launchAt, "Presale has ended");
  says: a presale mint must come before launchAt
  for:
  - justification
  - what
- id: public
  source: '0xdc9449e0e302ef1848c5e1c94595a760f0ed4ad2'
  file: contracts/NFT808Club.sol
  lines:
  - 73
  - 79
  has: require(block.timestamp >= launchAt, "Public sale has not begun");
  says: the public mint takes no signature
  for:
  - action
  - what
- id: price
  source: '0xdc9449e0e302ef1848c5e1c94595a760f0ed4ad2'
  file: contracts/NFT808Club.sol
  lines:
  - 35
  - 45
  has: require(msg.value == _mintQty * PRICE
  says: both mints cost the same price, paid by the minter
  for:
  - action
  - whose
- id: cap
  source: '0xdc9449e0e302ef1848c5e1c94595a760f0ed4ad2'
  file: contracts/NFT808Club.sol
  line: 11
  has: uint256 public constant MAX_SUPPLY = 808;
  says: the cap is 808
  for:
  - evidence-2
- id: setl
  source: '0xdc9449e0e302ef1848c5e1c94595a760f0ed4ad2'
  file: contracts/NFT808Club.sol
  lines:
  - 107
  - 109
  has: launchAt = value;
  says: the owner sets the launch date
  for:
  - action
  - what
- id: wd
  source: '0xdc9449e0e302ef1848c5e1c94595a760f0ed4ad2'
  file: contracts/NFT808Club.sol
  lines:
  - 127
  - 130
  has: function withdraw() external onlyOwner
  says: the owner takes the proceeds out
  for:
  - whose
- id: launchat
  call: '0xdc9449e0e302ef1848c5e1c94595a760f0ed4ad2'
  fn: launchAt()(uint256)
  is: 1669252080
  says: the presale ended on 24 November 2022
  for:
  - justification
  - what
- id: oper
  call: '0xdc9449e0e302ef1848c5e1c94595a760f0ed4ad2'
  fn: operational()(bool)
  is: true
  says: minting is not paused
  for:
  - what
- id: sup
  call: '0xdc9449e0e302ef1848c5e1c94595a760f0ed4ad2'
  fn: totalSupply()(uint256)
  is: 168
  says: 168 tokens exist
  for:
  - evidence-2
- id: setcall
  call: '0xdc9449e0e302ef1848c5e1c94595a760f0ed4ad2'
  data: '0x92d7eacd00000000000000000000000000000000000000000000000000000000713070c0'
  from: '0x164a08a26f2a7f06387dda1b7fe2bcb2fb1599c2'
  is: 0x
  says: the owner's call that moves the launch into the future succeeds
  for:
  - what
- id: key
  call: '0xdc9449e0e302ef1848c5e1c94595a760f0ed4ad2'
  fn: presaleSigner()(address)
  is: '0x9549d656974ce252f6a5c2bff93729c05b740ee4'
  says: the signer at the block
  for:
  - notes
- id: keycode
  code: '0x9549d656974ce252f6a5c2bff93729c05b740ee4'
  is: empty
  says: the signer has no code
  for:
  - notes
- id: used
  tx: '0xbd64be8f16a37efd38197361ece8c0b17be91c5344c2503fdc41385c6ec3b5bd'
  to: '0xdc9449e0e302ef1848c5e1c94595a760f0ed4ad2'
  ok: true
  says: a presale mint of November 2022 went through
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
- who: r-dc9449e0, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''nothing can … make vouch'' is wrong: the signer''s own account can vouch; it
    is the minters who cannot make it. It should also say the mints fail only if the signer migrates. Suggested:
    ''Dormant; fails only if the signer migrates. The key has no setter, and minters cannot make its account vouch.''
    (the card was edited after this answer)'
- who: reader-201, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter disagreed on the justification''s wording; corrected'
- who: "reader-201"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Refuter disagreed on the justification's wording; corrected"
  claims: "a0d55c46549f68566f2e1d4c0a1a8e244d19f7e8d26d36ec41cbf001cadea214"
related: []
---

## What happens

808 Club sells presale NFTs to callers who submit a signature of one key, set at deployment. The presale is dormant: it ended in November 2022 and the public mint is open, but the owner can move the dates. If the key has real code then, presale mints fail: minters cannot make it vouch.

## Evidence

- [presaleMint](https://etherscan.io/address/0xdc9449e0e302ef1848c5e1c94595a760f0ed4ad2#code) reverts unless the signature over the caller recovers to presaleSigner.
- [A presale mint](https://etherscan.io/tx/0xbd64be8f16a37efd38197361ece8c0b17be91c5344c2503fdc41385c6ec3b5bd) went through in November 2022; 168 of 808 tokens exist.

## Reviewer notes

### Mechanism

presaleMint (NFT808Club.sol lines 55-71) runs between presaleAt and launchAt. It recovers the signer of the caller's address with ecrecover in _validMint (89-101) and requires presaleSigner (66), written in the constructor (32) and by no function. The minter is the caller, so the signer cannot send the mint for it, and the minter cannot make the signer vouch: third-party.

State: dormant. launchAt was 24 November 2022, and launchMint (73-79) has been open since, at the same 0.12 ETH, without a signature. The owner, an account without code that has sent 60 transactions, can move launchAt into the future with setLaunchAt (107-109); the call succeeds from it at the block, and the presale then runs again while the public mint waits.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: only the recovered address is compared.
- Ruled out: a setter or upgrade for the key: presaleSigner has one write, in the constructor; not a proxy.
- Ruled out: closed for good: the dates are the owner's to change and 640 tokens are left.
- Ruled out: a signature relied on earlier and checked later: it is checked in the call that uses it.
- Ruled out: a fixed gas amount: the recovery forwards all gas.
- Ruled out: locked funds: withdraw is the owner's and needs no signature; the balance is 0.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
