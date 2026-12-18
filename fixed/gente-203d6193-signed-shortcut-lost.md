---
id: gente-203d6193-signed-shortcut-lost
format: 2
title: Signed meta-transactions stop for owners whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Signed calls recover with ecrecover only; the holder's direct call needs no signature.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x203d619354d9050c8a9890010981eed460f860ea'
  name: Gente
  code: verified
  code_url: https://etherscan.io/address/0x203d619354d9050c8a9890010981eed460f860ea#code
  copies: 1
  upgradeable: 'no'
  admin: '0x900d6e85fee91024de28758794220d96bbcc1bf4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Send approve and transfer calls directly from the account instead of by signed meta-transaction before moving
  it to real code.
evidence_level: source
checks:
- id: exec
  source: '0x203d619354d9050c8a9890010981eed460f860ea'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  says: the whole executeMetaTransaction function
  has: function executeMetaTransaction(
  lines:
  - 33
  - 67
  for:
  - evidence-1
  - what
- id: rec
  source: '0x203d619354d9050c8a9890010981eed460f860ea'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  says: verify recovers the signer with ecrecover
  has: ecrecover(
  lines:
  - 89
  - 105
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x203d619354d9050c8a9890010981eed460f860ea'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  says: the recovered address is compared with the signer argument
  has: signer ==
  line: 98
  for:
  - evidence-1
  - what
- id: req
  source: '0x203d619354d9050c8a9890010981eed460f860ea'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  says: executeMetaTransaction requires verify to pass for userAddress
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  lines:
  - 46
  - 49
  for:
  - what
- id: self
  source: '0x203d619354d9050c8a9890010981eed460f860ea'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  says: the signed call is made by the contract on itself with the user address appended
  has: address(this).call(
  lines:
  - 61
  - 63
  for:
  - action
  - what
- id: ctx
  source: '0x203d619354d9050c8a9890010981eed460f860ea'
  file: contracts/common/meta-transactions/ContentMixin.sol
  says: a call from the contract itself takes the appended address as sender
  has: msg.sender == address(this)
  line: 11
  for:
  - what
- id: noerc
  bytecode: '0x203d619354d9050c8a9890010981eed460f860ea'
  has: 1626ba7e
  absent: true
  says: the runtime code has no 1626ba7e byte sequence
  for:
  - justification
  - what
- id: apph
  source: '0x203d619354d9050c8a9890010981eed460f860ea'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  says: the direct approve function
  has: function approve(address to, uint256 tokenId)
  line: 112
  for:
  - action
  - what
- id: appg
  source: '0x203d619354d9050c8a9890010981eed460f860ea'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  says: approve requires the sender to be the token owner or an approved operator
  has: _msgSender() == owner
  line: 117
  for:
  - notes
- id: appa
  source: '0x203d619354d9050c8a9890010981eed460f860ea'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  says: approve sets the approval
  has: _approve(to, tokenId);
  line: 121
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x203d619354d9050c8a9890010981eed460f860ea'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: nm
  source: '0x203d619354d9050c8a9890010981eed460f860ea'
  file: contracts/Gente.sol
  says: the contract's declared name
  has: contract Gente is ERC721Tradable
  line: 39
  for:
  - name
- id: tfh
  source: '0x203d619354d9050c8a9890010981eed460f860ea'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 150
  has: function transferFrom(
  says: the direct transferFrom function
  for:
  - action
  - what
- id: tfg
  source: '0x203d619354d9050c8a9890010981eed460f860ea'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 156
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom requires the sender to be the owner or approved
  for:
  - what
- id: ctx2
  source: '0x203d619354d9050c8a9890010981eed460f860ea'
  file: contracts/ERC721Tradable.sol
  lines:
  - 90
  - 97
  has: ContextMixin.msgSender()
  says: the contract's _msgSender override reads the appended sender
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
- who: r-0x203d6193, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Signed calls recover with ecrecover only; the holder''s direct call needs
    no signature.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: exec (lines 33-67), rec (ecrecover), cmp (signer ==), noerc (1626ba7e absent), self/ctx/ctx2, apph/appa/tfh and supply=0 back every sentence."
  claims: "b387f2456bacdfa03b15865db6b71cfbb59421b2866a97493ea63f0dd03143eb"
related: []
---

## What happens

executeMetaTransaction recovers the signer with ecrecover and requires it to equal the user address; the code has no ERC-1271 call. The signed call runs any function of this contract as the signer; the holder's own direct approve and transferFrom calls do the same acts. Total supply reads 0.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x203d619354d9050c8a9890010981eed460f860ea#code) recovers with ecrecover and compares the result with the user address.

## Reviewer notes

### Mechanism

exec requires verify to pass (req); rec and cmp show the recovery and the comparison; self, ctx and ctx2 show the call runs with the user as sender; apph, appg, appa, tfh, tfg show the direct calls.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: noerc: the runtime code has no 1626ba7e sequence.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
