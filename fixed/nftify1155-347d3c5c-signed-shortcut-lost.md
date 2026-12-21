---
id: nftify1155-347d3c5c-signed-shortcut-lost
format: 2
title: Alpha Music permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Direct approval still works, so a holder moving to real code loses only the signature shortcut.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x347d3c5c3b60df8b6000a9cb7c3ab35fdcc90f0a'
  name: NFTify1155
  code: verified
  code_url: https://etherscan.io/address/0x347d3c5c3b60df8b6000a9cb7c3ab35fdcc90f0a#code
  copies: 54
  family: 6a323c3c6002e5c51260777380db27c7
  upgradeable: 'no'
  admin: '0xfa584da794006ddba4759778883191f8a1dce2c2'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve operators with setApprovalForAll rather than permit before moving an account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x347d3c5c3b60df8b6000a9cb7c3ab35fdcc90f0a'
  file: NFTify1155.sol
  line: 1662
  has: ECDSA.tryRecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA only
  for:
  - evidence-1
  - what
  - whose
- id: cmp
  source: '0x347d3c5c3b60df8b6000a9cb7c3ab35fdcc90f0a'
  file: NFTify1155.sol
  line: 1665
  has: recoveredAddress == owner,
  says: the recovered address must equal the owner argument
  for:
  - evidence-1
  - what
  - whose
- id: approve
  source: '0x347d3c5c3b60df8b6000a9cb7c3ab35fdcc90f0a'
  file: NFTify1155.sol
  line: 1671
  has: _setApprovalForAll(owner, spender, true);
  says: a valid permit approves the spender for all the owner's tokens
  for:
  - what
  - whose
- id: direct
  source: '0x347d3c5c3b60df8b6000a9cb7c3ab35fdcc90f0a'
  file: NFTify1155.sol
  lines:
  - 1153
  - 1154
  has: function setApprovalForAll(address operator, bool approved) public virtual override { _setApprovalForAll(_msgSender(),
    operator, approved);
  says: a holder approves an operator by calling setApprovalForAll itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0x347d3c5c3b60df8b6000a9cb7c3ab35fdcc90f0a'
  fn: name()(string)
  is: Alpha Music
  says: the contract's name
  for:
  - what
- id: live
  call: '0x347d3c5c3b60df8b6000a9cb7c3ab35fdcc90f0a'
  data: '0x48613c280000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c4d25f3c4aa9428172e6942d00d15e065b35c73fdb91ff377960ec75bb3f84087709a256bde5e7e13d3aa99cd1ee27fc868d01d2f7c823dd271195122a0ab4516'
  is: 0x
  says: permit succeeds for a valid signature of a throwaway key over its own digest (nonce 0, far deadline)
  for:
  - what
- id: bad
  call: '0x347d3c5c3b60df8b6000a9cb7c3ab35fdcc90f0a'
  data: '0x48613c280000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c709a256bde5e7e13d3aa99cd1ee27fc868d01d2f7c823dd271195122a0ab45164d25f3c4aa9428172e6942d00d15e065b35c73fdb91ff377960ec75bb3f84087'
  reverts_with: invalid permit signature
  says: the same call with a wrong signature reverts, so the live check passes only for the right signer
  for:
  - what
- id: stub
  call: '0x347d3c5c3b60df8b6000a9cb7c3ab35fdcc90f0a'
  data: '0x48613c280000000000000000000000005555555555555555555555555555555555555555000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bbc5387dca0cf4d9a48f02d895d7032158c66ec5d8f39077745cc9ee1ba1be1981bbbd4245dde837f23cc0fc6e16fb7da9d08c0fca9127474f982fad9b7294d66'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: invalid permit signature
  says: 'an owner that has code and answers the ERC-1271 magic value to every call is still refused: permit never
    asks it'
  for:
  - justification
  - what
- id: directcall
  call: '0x347d3c5c3b60df8b6000a9cb7c3ab35fdcc90f0a'
  data: '0xa22cb46500000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 0x
  says: setApprovalForAll from a holder's own address succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-347d3c5c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): permit recovers with ECDSA only (no ERC-1271 branch)
    and requires the owner; live as read; a direct setApprovalForAll works.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (NFTify1155.sol:1662-1671) uses ECDSA.tryRecover == owner with no ERC-1271 path; stub refuses; live permit runs; direct setApprovalForAll succeeds (PQ-19)."
  claims: "d88b132e2cd84933b700354a5e99c00435077e6fe63d33c0ae0fa8926f225be9"
related: []
---

## What happens

Alpha Music's permit approves an operator for a holder's tokens from the holder's ECDSA signature. It never asks an account with real code through ERC-1271, so a holder who moves to real code loses permit. Direct setApprovalForAll still works; permit runs for a valid signature today.

## Evidence

- [permit](https://etherscan.io/address/0x347d3c5c3b60df8b6000a9cb7c3ab35fdcc90f0a#code) recovers the signer with ECDSA and requires it to equal the owner.
- [setApprovalForAll](https://etherscan.io/address/0x347d3c5c3b60df8b6000a9cb7c3ab35fdcc90f0a#code) lets the holder approve directly, with no signature.

## Reviewer notes

### Mechanism

recover and cmp: permit recovers with ECDSA and compares the result to the owner argument; approve: a match approves the spender. stub shows an owner with code that answers the ERC-1271 magic value is refused. live and bad show permit executes for the right signature only. direct and directcall show the unsigned path.

### Checks

- Header facts: this address alone, at block 26,438,999; 54 addresses run this code.
- Ruled out: An ERC-1271 path for owners with real code: stub shows none.
- Ruled out: A closed permit: live shows it executes for a valid signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
