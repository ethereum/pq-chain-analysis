---
id: feralfileexhibitionv3-a29a5824-signed-shortcut-lost
format: 2
title: Feral File token holders with real code lose signed transfers
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner or trustee sends and earns nothing, so no-vouch stays.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa29a5824e2a52d15836f1780277d7218b0ca244b'
  name: FeralfileExhibitionV3
  project: feral-file
  code: verified
  code_url: https://etherscan.io/address/0xa29a5824e2a52d15836f1780277d7218b0ca244b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2033606be146405870f92ea3144ef5057b9dea48'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell holders, before their accounts take real code, to call transferFrom directly instead of signing transfers.
evidence_level: source
checks:
- id: auth
  source: '0xa29a5824e2a52d15836f1780277d7218b0ca244b'
  file: FeralfileExhibitionV3.sol
  lines:
  - 124
  - 127
  has: require(trustees[msg.sender] || msg.sender == owner());
  says: the caller must be a trustee or the contract's owner
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xa29a5824e2a52d15836f1780277d7218b0ca244b'
  file: FeralfileExhibitionV3.sol
  lines:
  - 1924
  - 1931
  has: onlyAuthorized
  says: authorizedTransfer carries that caller check
  for:
  - evidence-1
  - justification
  - what
- id: trustee-set
  source: '0xa29a5824e2a52d15836f1780277d7218b0ca244b'
  file: FeralfileExhibitionV3.sol
  lines:
  - 129
  - 131
  has: function addTrustee(address _trustee) public onlyOwner
  says: the contract's owner adds trustees
  for:
  - notes
- id: match
  source: '0xa29a5824e2a52d15836f1780277d7218b0ca244b'
  file: FeralfileExhibitionV3.sol
  lines:
  - 1913
  - 1919
  has: return signer == owner_;
  says: the signer recovered with ECDSA must equal the account named as from; there is no other branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: request
  source: '0xa29a5824e2a52d15836f1780277d7218b0ca244b'
  file: FeralfileExhibitionV3.sol
  lines:
  - 1960
  - 1969
  has: transferParam_.from,
  says: the signature is checked against the from address of the request
  for:
  - evidence-1
  - what
- id: empty
  source: '0xa29a5824e2a52d15836f1780277d7218b0ca244b'
  file: FeralfileExhibitionV3.sol
  lines:
  - 1540
  - 1543
  has: if (signer == address(0)) {
  says: an empty recovery is an invalid signature
  for:
  - justification
  - what
- id: move
  source: '0xa29a5824e2a52d15836f1780277d7218b0ca244b'
  file: FeralfileExhibitionV3.sol
  lines:
  - 1971
  - 1976
  has: _safeTransfer(
  says: an accepted request moves the token from the signer to the recipient and pays the sender nothing
  for:
  - justification
  - what
- id: holds
  source: '0xa29a5824e2a52d15836f1780277d7218b0ca244b'
  file: FeralfileExhibitionV3.sol
  lines:
  - 1097
  - 1097
  has: require(ERC721.ownerOf(tokenId) == from
  says: the account named as from must hold the token
  for:
  - what
- id: direct
  source: '0xa29a5824e2a52d15836f1780277d7218b0ca244b'
  file: FeralfileExhibitionV3.sol
  lines:
  - 912
  - 921
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts the token's holder as the caller and takes no signature
  for:
  - action
  - evidence-2
  - justification
- id: supply
  call: '0xa29a5824e2a52d15836f1780277d7218b0ca244b'
  fn: totalSupply()(uint256)
  args: []
  is: '31'
  says: 31 tokens exist at the block
  for:
  - what
- id: holder
  call: '0xa29a5824e2a52d15836f1780277d7218b0ca244b'
  fn: ownerOf(uint256)(address)
  args:
  - '48254053535232695465975491631193342993463969128096835740202304168414666332469'
  is: '0xbc426342801247d0312aab8b70c419eb9a890dd7'
  says: this account holds the token used in the calls below
  for:
  - notes
- id: holder-no-trustee
  call: '0xa29a5824e2a52d15836f1780277d7218b0ca244b'
  fn: trustees(address)(bool)
  args:
  - '0xbc426342801247d0312aab8b70c419eb9a890dd7'
  is: false
  says: that holder is not a trustee
  for:
  - what
- id: trustee
  call: '0xa29a5824e2a52d15836f1780277d7218b0ca244b'
  fn: trustees(address)(bool)
  args:
  - '0xbeb9f810862c40a144925f568b1853d72acc492f'
  is: true
  says: this account is a trustee at the block
  for:
  - what
- id: trustee-eoa
  code: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  is: empty
  says: the trustee is an account without code
  for:
  - what
- id: trustee-used
  nonce: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  min: 1
  says: the trustee has sent transactions
  for:
  - notes
- id: trustee-holds
  call: '0xa29a5824e2a52d15836f1780277d7218b0ca244b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbeb9f810862c40a144925f568b1853d72acc492f'
  is: '15'
  says: the trustee itself holds 15 of the 31 tokens
  for:
  - notes
- id: owner
  call: '0xa29a5824e2a52d15836f1780277d7218b0ca244b'
  fn: owner()(address)
  args: []
  is: '0x2033606be146405870f92ea3144ef5057b9dea48'
  says: the contract's owner at the block
  for:
  - notes
- id: open
  call: '0xa29a5824e2a52d15836f1780277d7218b0ca244b'
  data: '0x9fbf39cd00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000bc426342801247d0312aab8b70c419eb9a890dd7000000000000000000000000000000000000000000000000000000000000dead6aaed391af5279f79e631c15cbca9fe3284f62d134e00178438b959e827c9935000000000000000000000000000000000000000000000000000000174876e7ff11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000001b'
  from: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  reverts_with: 'ECDSA: invalid signature'
  says: sent by the trustee with a made-up signature, the call passes every earlier check and stops at the signature
  for:
  - what
- id: holder-refused
  call: '0xa29a5824e2a52d15836f1780277d7218b0ca244b'
  data: '0x9fbf39cd00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000bc426342801247d0312aab8b70c419eb9a890dd7000000000000000000000000000000000000000000000000000000000000dead6aaed391af5279f79e631c15cbca9fe3284f62d134e00178438b959e827c9935000000000000000000000000000000000000000000000000000000174876e7ff11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000001b'
  from: '0xbc426342801247d0312aab8b70c419eb9a890dd7'
  reverts: true
  says: the same call sent by the token's holder reverts
  for:
  - what
- id: direct-now
  call: '0xa29a5824e2a52d15836f1780277d7218b0ca244b'
  data: '0x23b872dd000000000000000000000000bc426342801247d0312aab8b70c419eb9a890dd7000000000000000000000000000000000000000000000000000000000000dead6aaed391af5279f79e631c15cbca9fe3284f62d134e00178438b959e827c9935'
  from: '0xbc426342801247d0312aab8b70c419eb9a890dd7'
  is: 0x
  says: a simulated direct transfer by that holder succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0xa29a5824e2a52d15836f1780277d7218b0ca244b'
  fn: name()(string)
  args: []
  is: FFV3 - Test 1
  says: the collection's name on chain
  for:
  - notes
- id: wallet
  code: '0xa741d850b8b4e684c6f78e9615bd5b33b37acfcf'
  is: contract
  says: one holder is a contract, so it has no ECDSA key and no signed path today
  for:
  - notes
- id: used
  tx: '0x8b00afbd62392aa809d2ee09fbe8b318fcef69fb54ce767056ad2192bbb03ae3'
  to: '0xa29a5824e2a52d15836f1780277d7218b0ca244b'
  ok: true
  says: a signed transfer sent by the trustee on 2024-08-30 succeeded
  for:
  - notes
- id: team
  source: '0xa29a5824e2a52d15836f1780277d7218b0ca244b'
  file: FeralfileExhibitionV3.sol
  line: 113
  has: bitmark-inc/feralfile-exhibition-smart-contract
  says: the verified source comes from Feral File's exhibition contract repository
  for:
  - project
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the recovery is empty for an account with real code unless its own code vouched in that transaction; an
    EIP-7702 delegation still recovers
  for:
  - what
- id: owner-passes
  call: '0xa29a5824e2a52d15836f1780277d7218b0ca244b'
  data: '0x9fbf39cd00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000bc426342801247d0312aab8b70c419eb9a890dd7000000000000000000000000000000000000000000000000000000000000dead6aaed391af5279f79e631c15cbca9fe3284f62d134e00178438b959e827c9935000000000000000000000000000000000000000000000000000000174876e7ff11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000001b'
  from: '0x2033606be146405870f92ea3144ef5057b9dea48'
  reverts_with: 'ECDSA: invalid signature'
  says: sent by the contract's owner, the call passes the caller check and stops at the signature
  for:
  - what
- id: owner-not-trustee
  call: '0xa29a5824e2a52d15836f1780277d7218b0ca244b'
  fn: trustees(address)(bool)
  args:
  - '0x2033606be146405870f92ea3144ef5057b9dea48'
  is: false
  says: the contract's owner is not a trustee
  for:
  - notes
- id: owner-holds-none
  call: '0xa29a5824e2a52d15836f1780277d7218b0ca244b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2033606be146405870f92ea3144ef5057b9dea48'
  is: '0'
  says: the contract's owner holds no token at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a29a5824, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the contract''s owner can also send the call without being a trustee; say ''A holder
    who is neither the contract''s owner nor a trustee cannot send the call'' (or ''Other holders cannot send the
    call'') (the card was edited after this answer)'
- who: reader-205, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A Feral File exhibition (named a test on chain): the holder signs a transfer, only the owner or a
    trustee sends it, and transferFrom does the same directly: PQ-19, INFORMATIONAL, liveness, no-vouch. One trustee
    holds 15 of the 31 tokens and can send its own signed call; the notes say so. Mine after the refuter''s objection:
    the contract''s owner can send too, so the sentence now says ''other holders''.'
- who: "reader-205"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. A Feral File exhibition (named a test on chain): the holder signs a transfer, only the owner or a trustee sends it, and transferFrom does the same dire"
  claims: "feac68d9eb9479ea33799107b4f43e3682fab6d225880a017f245954eb7c862a"
- who: "skylenet:T-01a2a622-2f92-7672-9f07-5663d8ed09a0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims hold: the owner or a trustee sends authorizedTransfer and earns nothing, so no-vouch stays; direct transfers stay open; checks ok on node"
  claims: "1c460f302bcb0bfc2806af278bdda4bc495bbe63d25204b961ff31499d6e33b3"
related: []
---

## What happens

The contract's owner or a trustee can move a token when its holder signs. The sender is a set party that earns nothing, so a holder whose account takes real code cannot vouch and that signature is refused. The path is open; direct transfers still work.

## Evidence

- [authorizedTransfer](https://etherscan.io/address/0xa29a5824e2a52d15836f1780277d7218b0ca244b#code) admits the contract's owner and its trustees, and requires the recovered signer to be the account named in the request.
- [transferFrom](https://etherscan.io/address/0xa29a5824e2a52d15836f1780277d7218b0ca244b#code) lets a token's holder move it with no signature.

## Reviewer notes

### Mechanism

authorizedTransfer (lines 1924-1931) is onlyAuthorized: a trustee or owner() (lines 124-127); the owner adds trustees. For each request _authorizedTransfer (lines 1933-1977) requires that the token exists, that `from` is its holder or approved, and that the request has not expired. isValidRequest then requires ECDSA.recover to return `from` (lines 1906-1920), and _safeTransfer requires `from` to hold the token (line 1097). A `from` with real code recovers to nothing and the call reverts with 'ECDSA: invalid signature'. The holder signs and loses the signed path; a trustee or the owner sends and earns nothing (an accepted request moves the token from the signer to the recipient and pays the sender nothing (checks move, auth)), so under the owner's sender ruling it is a set party that loses nothing if the check fails and no-vouch stays; the holder's code has not run when the signature is checked. transferFrom and safeTransferFrom stay open to the holder (lines 912-945). An EIP-7702 delegation still recovers. At the block 31 tokens exist, a trustee without code is set, and its call reaches the signature check. The exception: that trustee holds 15 of the 31 tokens; for those it can send the signed call itself and vouch in it. The collection's name on chain is 'FFV3 - Test 1'.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: isValidRequest compares the ECDSA result and has no other branch (lines 1906-1920).
- Ruled out: a holder sending the signed call itself: the call from a current holder who is not a trustee reverts, while the same call from the trustee reaches the signature check. The owner would have to make that holder a trustee.
- Stays no-vouch: the owner or a trustee sends authorizedTransfer and earns nothing (checks auth, gate, move).
- Ruled out: a closed path: the trustee's call stops only at the made-up signature; the function has no pause, sale window or cap.
- Ruled out: an address not in use: 31 tokens exist, and a transaction sent by the trustee on 2024-08-30 called authorizedTransfer here and succeeded. The name on chain says it is a test; the tokens are held by ten accounts at the block.
- Ruled out: a locked token: the simulated transferFrom by a current holder succeeds without a signature.
- Ruled out: a fixed gas amount: the recovery uses Solidity's ecrecover, which forwards the remaining gas (line 1540).
- Ruled out: a holder that already has code: one of the ten is a contract; it has no signed path today, so it loses nothing by the change.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged under the owner's sender ruling: the owner or a trustee sends and earns nothing; stays no-vouch.
