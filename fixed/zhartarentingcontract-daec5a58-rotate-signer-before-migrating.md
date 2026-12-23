---
id: zhartarentingcontract-daec5a58-rotate-signer-before-migrating
format: 2
title: Zharta renting stops if its admin's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the admin's account moves to real code; the admin can name a new admin first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdaec5a585a53774c78db966173481d6591f08123'
  name: ZhartaRentingContract
  project: zharta
  code: verified
  code_url: https://etherscan.io/address/0xdaec5a585a53774c78db966173481d6591f08123#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Hand the admin role to another signing key with propose_admin and claim_ownership before the admin's account
  takes real code.
evidence_level: source
checks:
- id: adminrec
  source: '0xdaec5a585a53774c78db966173481d6591f08123'
  file: ZhartaRentingContract.vy
  line: 1251
  has: return ecrecover(
  says: the admin signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: admincmp
  source: '0xdaec5a585a53774c78db966173481d6591f08123'
  file: ZhartaRentingContract.vy
  line: 1263
  has: ) == self.protocol_admin
  says: the recovered address must equal the stored admin
  for:
  - action
  - evidence-1
  - justification
  - what
- id: valid
  source: '0xdaec5a585a53774c78db966173481d6591f08123'
  file: ZhartaRentingContract.vy
  line: 1221
  has: assert self._is_listing_signed_by_admin(signed_listing, signature_timestamp), "invalid admin signature"
  says: a listing is valid only with the admin signature
  for:
  - evidence-1
  - what
- id: startcall
  source: '0xdaec5a585a53774c78db966173481d6591f08123'
  file: ZhartaRentingContract.vy
  line: 509
  has: self._check_valid_listing(
  says: start_rentals checks the listing
  for:
  - evidence-1
  - what
- id: extendcall
  source: '0xdaec5a585a53774c78db966173481d6591f08123'
  file: ZhartaRentingContract.vy
  line: 636
  has: self._check_valid_listing(
  says: extend_rentals checks the listing
  for:
  - evidence-1
  - what
- id: propose
  source: '0xdaec5a585a53774c78db966173481d6591f08123'
  file: ZhartaRentingContract.vy
  line: 1030
  has: assert msg.sender == self.protocol_admin, "not the admin"
  says: the admin can propose a new admin
  for:
  - action
  - evidence-2
  - justification
- id: claim
  source: '0xdaec5a585a53774c78db966173481d6591f08123'
  file: ZhartaRentingContract.vy
  line: 1048
  has: self.protocol_admin = self.proposed_admin
  says: the proposed address installs itself as admin
  for:
  - action
  - evidence-2
  - justification
- id: pausecall
  source: '0xdaec5a585a53774c78db966173481d6591f08123'
  file: ZhartaRentingContract.vy
  line: 493
  has: self._check_not_paused()
  says: start_rentals stops while paused
  for:
  - what
- id: setpaused
  source: '0xdaec5a585a53774c78db966173481d6591f08123'
  file: ZhartaRentingContract.vy
  has: assert msg.sender == self.protocol_admin, "not protocol admin"
  says: the line in set_paused that lets only the admin change the flag
  line: 1000
  for:
  - what
- id: paused
  call: '0xdaec5a585a53774c78db966173481d6591f08123'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - what
- id: adminis
  call: '0xdaec5a585a53774c78db966173481d6591f08123'
  fn: protocol_admin()(address)
  is: '0x5723759d679662cf931d686f129e3296d9545190'
  says: the stored admin at the block
  for:
  - evidence-2
  - what
- id: adminnocode
  code: '0x5723759d679662cf931d686f129e3296d9545190'
  is: empty
  says: the admin account has no code
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdaec5a585a53774c78db966173481d6591f08123'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: tok
  call: '0x4d224452801aced8b2f0aebe155379bb5d594381'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdaec5a585a53774c78db966173481d6591f08123'
  is: '0'
  says: the contract holds none of its payment token
  for:
  - what
- id: team
  source: '0xdaec5a585a53774c78db966173481d6591f08123'
  file: ZhartaRentingContract.vy
  line: 5
  has: '@author [Zharta](https://zharta.io/)'
  says: the source names Zharta as its author
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-daec5a58, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Zharta renting stops if its admin''s account moves to real code. Starting or extending a rental needs
    a listing that the protocol admin signed with ECDSA. If the admin''s account moves to real code, those calls
    fail; an EIP-7702 delegation keeps working. The contract is paused and holds no ETH or payment tokens; the admin
    can unpause it. Hand the admin role to another signing key with propose_admin and claim_ownership before the
    admin''s account INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: line 5 of ZhartaRentingContract.vy in the verified source reads \"@author [Zharta](https://zharta.io/)\"."
  claims: "a3faae0ecdf1fd09cc91860b09346f8c80cb114849431313dd09842fd776e58e"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: zharta: ZhartaRentingContract.vy:5 reads \"@author [Zharta](https://zharta.io/)\"; all 15 checks and the header facts hold on the node"
  claims: "ed2bd1bc6bc073e72a4ebc3751178ce5c68200b672ecc218020cd87351a51bdb"
related: []
---

## What happens

Starting or extending a rental needs a listing that the protocol admin signed with ECDSA. If the admin's account moves to real code, those calls fail; an EIP-7702 delegation keeps working. The contract is paused and holds no ETH or payment tokens; the admin can unpause it.

## Evidence

- [Verified source](https://etherscan.io/address/0xdaec5a585a53774c78db966173481d6591f08123#code) recovers the admin's signature with ECDSA and compares it with the stored admin; start_rentals and extend_rentals require it.
- [propose_admin and claim_ownership](https://etherscan.io/address/0xdaec5a585a53774c78db966173481d6591f08123#code) hand the role to a new key; the [admin](https://etherscan.io/address/0x5723759d679662cf931d686f129e3296d9545190) is an account without code.

## Reviewer notes

### Mechanism

start_rentals and extend_rentals call _check_valid_listing, which needs the NFT owner's EIP-712 signature and the protocol admin's signature over it. _is_listing_signed_by_admin recovers the admin signature with ecrecover and compares it with the stored protocol_admin. propose_admin (admin only) sets proposed_admin; claim_ownership (the proposed address) installs it. If the admin account takes real code under EIP-8151, ecrecover returns nothing for it, so no listing validates until a new admin is installed. A new admin must be an address whose ECDSA key signs listings. At the block the contract is paused: start_rentals stops, extend_rentals has no pause check; the admin can unpause with set_paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for the admin: _is_listing_signed_by_admin (lines 1250-1263) only compares the ecrecover result.
- Ruled out: A direct call instead of the admin signature: start_rentals and extend_rentals have no unsigned path (lines 509, 636).
- Ruled out: The NFT owner's signature (_is_listing_signed_by_owner, lines 1232-1247) compares with the owner in the token context, not a stored key. An owner whose account takes real code cannot list, but keeps deposit, withdraw and revoke_listing, which need no signature: not part of this card.
- Ruled out: A key already at a contract or unset: the admin has no code at the block.
- Ruled out: The contract is not a proxy and has no copies in the dossier.
- Team: line 5 of ZhartaRentingContract.vy in the verified source reads "@author [Zharta](https://zharta.io/)".

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team name checked for #582.
