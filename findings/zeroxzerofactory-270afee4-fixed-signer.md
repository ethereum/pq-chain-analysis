---
id: zeroxzerofactory-270afee4-fixed-signer
format: 2
title: NFT presale stops if its fixed ticket signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; no function replaces it, but the owner can open
  an unsigned sale.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x270afee4922823f705cd23831822541cf1e3bf29'
  name: ZeroXZeroFactory
  code: verified
  code_url: https://etherscan.io/address/0x270afee4922823f705cd23831822541cf1e3bf29#code
  copies: 1
  upgradeable: 'no'
  admin: '0x74ad7279710cd3d08649776e9a2be5c32a13cd70'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Open the public sale with setSaleActive before the ticket signer's account takes real code.
evidence_level: source
checks:
- id: name
  call: '0x270afee4922823f705cd23831822541cf1e3bf29'
  fn: name()(string)
  is: 0x0WEIRDOS
  says: the collection's name on chain is 0x0WEIRDOS
  for:
  - what
- id: decl
  source: '0x270afee4922823f705cd23831822541cf1e3bf29'
  file: contracts/ZeroXZeroFactory.sol
  line: 24
  has: address public signerAddress = 0x82078e077526409D7057d533bD9eb722ea8Da2F2;
  says: the signer is set at its declaration
  for:
  - evidence-2
  - justification
  - what
- id: slot16
  storage: '0x270afee4922823f705cd23831822541cf1e3bf29'
  slot: '0x10'
  is: '0x00000000000000000000000082078e077526409d7057d533bd9eb722ea8da2f2'
  says: the stored signer at the block is still the declared key
  for:
  - evidence-2
  - justification
  - what
- id: presale
  source: '0x270afee4922823f705cd23831822541cf1e3bf29'
  file: contracts/ZeroXZeroFactory.sol
  lines:
  - 114
  - 139
  has: _create(_msgSender(), qty);
  says: presale takes the caller's payment and mints to the caller after the ticket check
  for:
  - evidence-1
  - what
- id: sender
  source: '0x270afee4922823f705cd23831822541cf1e3bf29'
  file: contracts/ZeroXZeroFactory.sol
  lines:
  - 121
  - 129
  has: msg.sender,
  says: the ticket is checked for the buyer who sends the call, and a failed check reverts
  for:
  - evidence-1
  - what
- id: compare
  source: '0x270afee4922823f705cd23831822541cf1e3bf29'
  file: contracts/ZeroXZeroFactory.sol
  lines:
  - 147
  - 149
  has: return _signerAddress == ethSignedHash.recover(signature);
  says: the recovered address must equal the signer, with no other way to accept a ticket
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x270afee4922823f705cd23831822541cf1e3bf29'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: nosetter1
  selector: '0x270afee4922823f705cd23831822541cf1e3bf29'
  fn: setSigner(address)
  absent: true
  says: no setSigner function in the runtime code
  for:
  - justification
- id: nosetter2
  selector: '0x270afee4922823f705cd23831822541cf1e3bf29'
  fn: setSignerAddress(address)
  absent: true
  says: no setSignerAddress function in the runtime code
  for:
  - justification
- id: preon
  call: '0x270afee4922823f705cd23831822541cf1e3bf29'
  fn: presaleActive()(bool)
  is: true
  says: the presale is switched on at the block
  for:
  - evidence-3
  - what
- id: saleoff
  call: '0x270afee4922823f705cd23831822541cf1e3bf29'
  fn: saleActive()(bool)
  is: false
  says: the public sale is switched off at the block
  for:
  - action
  - evidence-3
  - what
- id: supplyleft
  call: '0x270afee4922823f705cd23831822541cf1e3bf29'
  fn: mintSupply()(uint256)
  is: '8500'
  says: 8,500 tokens are left for the presale and public sale
  for:
  - what
- id: count
  call: '0x270afee4922823f705cd23831822541cf1e3bf29'
  fn: nonce()(uint256)
  is: '28'
  says: the token counter is at 28
  for:
  - what
- id: cap
  call: '0x270afee4922823f705cd23831822541cf1e3bf29'
  fn: totalSupply()(uint256)
  is: '10000'
  says: the cap on the counter is 10,000
  for:
  - what
- id: nextfree
  call: '0x270afee4922823f705cd23831822541cf1e3bf29'
  fn: ownerOf(uint256)(address)
  args:
  - '29'
  reverts_with: 'ERC721: owner query for nonexistent token'
  says: the next token id does not exist yet, so it can be minted
  for:
  - notes
- id: buy
  source: '0x270afee4922823f705cd23831822541cf1e3bf29'
  file: contracts/ZeroXZeroFactory.sol
  lines:
  - 152
  - 161
  has: require(saleActive, 'Sale is not active');
  says: buy mints for a payment without a ticket when the public sale is on
  for:
  - action
  - justification
  - what
- id: open
  source: '0x270afee4922823f705cd23831822541cf1e3bf29'
  file: contracts/ZeroXZeroFactory.sol
  lines:
  - 98
  - 100
  has: function setSaleActive(bool val) public onlyOwner {
  says: the owner switches the public sale on or off
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x270afee4922823f705cd23831822541cf1e3bf29'
  fn: owner()(address)
  is: '0x74ad7279710cd3d08649776e9a2be5c32a13cd70'
  says: the contract has a live owner, not the zero address
  for:
  - action
  - justification
  - what
  - whose
- id: ownernonce
  nonce: '0x74ad7279710cd3d08649776e9a2be5c32a13cd70'
  is: 163
  says: the owner's account has sent 163 transactions
  for:
  - notes
- id: ownercode
  code: '0x74ad7279710cd3d08649776e9a2be5c32a13cd70'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: withdraw
  source: '0x270afee4922823f705cd23831822541cf1e3bf29'
  file: contracts/ZeroXZeroFactory.sol
  lines:
  - 196
  - 202
  has: function withdraw() external onlyOwner {
  says: the sale's ETH goes to the owner or to a fixed team address, on the owner's call
  for:
  - whose
- id: signercode
  code: '0x82078e077526409d7057d533bd9eb722ea8da2f2'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns empty for an account with real code unless that account's own code vouched in the same
    transaction
  for:
  - what
- id: notyet
  code: '0x270afee4922823f705cd23831822541cf1e3bf29'
  is: empty
  at: 17362337
  says: the address has no code at block 17,362,337
  for:
  - notes
- id: deployed
  code: '0x270afee4922823f705cd23831822541cf1e3bf29'
  is: contract
  at: 17362338
  says: the contract exists from block 17,362,338
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-270afee4, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: "sells presale NFTs to buyers" implies sales, but all 28 tokens were given away by the
    owner and none was bought, and the card does not say that tokens exist; say "offers presale NFTs to buyers with
    a ticket signed by one fixed key" and "28 tokens exist, all given away by the owner" (the card was edited after
    this answer)'
- who: reader-191, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: 0x0WEIRDOS: presale mints need a ticket signed by one key fixed in the code, and buyers submit
    it. PQ-17 INFORMATIONAL, liveness, unfixed third-party (owner''s 2026-12-19 ruling). The presale is open; no
    presale mint was found. Refuter disagreed on one sentence; corrected.'
- who: "reader-191"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: 0x0WEIRDOS: presale mints need a ticket signed by one key fixed in the code, and buyers submit it. PQ-17 INFORMATIONAL, liveness, unfixed third-p"
  claims: "ffaf68f5517eb4431ec99e0f88bdf1252b16c87787bef02a1bee9f717bf4c266"
related: []
---

## What happens

0x0WEIRDOS offers presale NFTs to buyers who submit a ticket signed by one fixed key. The presale is open; the token counter is at 28. If the signer's account takes real code, tickets fail and buyers cannot make it vouch. The public sale needs no ticket but is off; the owner can open it.

## Evidence

- [presale](https://etherscan.io/address/0x270afee4922823f705cd23831822541cf1e3bf29#code) requires a ticket for the caller whose ECDSA signature recovers to signerAddress.
- [The signer](https://etherscan.io/address/0x82078e077526409d7057d533bd9eb722ea8da2f2) is set at its declaration, is unchanged and has no code.
- [The contract](https://etherscan.io/address/0x270afee4922823f705cd23831822541cf1e3bf29#readContract) has its presale switched on and its public sale switched off.

## Reviewer notes

### Mechanism

presale (ZeroXZeroFactory.sol, lines 114-139) is public and payable. It calls isAuthorized (141-150), which hashes the ticket with msg.sender, adds the eth_sign prefix, recovers the signer with OpenZeppelin ECDSA (ecrecover, ECDSA.sol line 173) and compares it with signerAddress; a mismatch, or a failed recovery, reverts. signerAddress is a storage variable (slot 16) initialised at line 24; the source has no other write to it, and the contract is not a proxy. The buyer sends the call, so a signer whose account has real code does not run there to vouch. Paths without a signature: buy (152-161) once the owner calls setSaleActive (98-100); claim (169-177) for addresses the owner lists with addHolders (163-167); giveaway and safeMint by the owner. buy uses the same mintSupply as the presale. At the block presaleActive is true, saleActive is false, nonce is 28 of totalSupply 10,000 and mintSupply is 8,500, its initial value. The owner is an account without code that has sent 163 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: isAuthorized (lines 141-150) has none.
- Ruled out: a setter for signerAddress: the source names it only at lines 24 and 126, and setSigner and setSignerAddress are absent from the runtime code.
- Ruled out: a closed path: presaleActive is true, 28 of 10,000 tokens are numbered, mintSupply is 8,500, and the next token id, 29, does not exist yet.
- Ruled out: a signature relied on earlier and checked later: the ticket is checked in the same call that takes the payment and mints.
- Ruled out: a fixed gas amount: ecrecover is the Solidity built-in, which forwards the remaining gas.
- Ruled out: the census's traced recoveries as evidence of use here: the last is at block 14,932,073, and this address has no code before block 17,362,338. They belong to another address, so the card does not cite them.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
