---
id: usdtgold-46998e76-rotate-signer-before-migrating
format: 2
title: Mint signer is the owner and must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; the owner can call setOwner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x46998e76db3ad58eceb2384e6fee409f91948a84'
  name: USDTGOLD
  code: verified
  code_url: https://etherscan.io/address/0x46998e76db3ad58eceb2384e6fee409f91948a84#code
  copies: 1
  admin: '0x22b12424ca881f986c5f040223eab18e6117905a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x46998e76db3ad58eceb2384e6fee409f91948a84'
  file: contracts/USDTGOLD.sol
  line: 6
  has: contract USDTGOLD is
  says: the contract is declared USDTGOLD
  for:
  - name
- id: mintfn
  source: '0x46998e76db3ad58eceb2384e6fee409f91948a84'
  file: '@thirdweb-dev/contracts/base/ERC20SignatureMintVote.sol'
  line: 50
  has: function mintWithSignature(
  says: the signed mint function
  for:
  - what
- id: recover
  source: '0x46998e76db3ad58eceb2384e6fee409f91948a84'
  file: '@thirdweb-dev/contracts/extension/SignatureMintERC20.sol'
  line: 52
  has: .recover(_signature)
  says: the request signer is recovered with ECDSA recover
  for:
  - what
- id: verify
  source: '0x46998e76db3ad58eceb2384e6fee409f91948a84'
  file: '@thirdweb-dev/contracts/extension/SignatureMintERC20.sol'
  line: 28
  has: _canSignMintRequest(signer)
  says: verify asks cansign about the recovered signer
  for:
  - evidence-1
  - what
- id: cansign
  source: '0x46998e76db3ad58eceb2384e6fee409f91948a84'
  file: '@thirdweb-dev/contracts/base/ERC20SignatureMintVote.sol'
  line: 83
  has: return _signer == owner();
  says: the signer must equal owner()
  for:
  - evidence-1
  - justification
  - what
- id: setowner
  source: '0x46998e76db3ad58eceb2384e6fee409f91948a84'
  file: '@thirdweb-dev/contracts/extension/Ownable.sol'
  line: 41
  has: function setOwner(address _newOwner)
  says: setOwner replaces the owner
  for:
  - justification
  - what
- id: guard
  source: '0x46998e76db3ad58eceb2384e6fee409f91948a84'
  file: '@thirdweb-dev/contracts/base/ERC20Vote.sol'
  lines:
  - 103
  - 105
  has: return msg.sender == owner();
  says: setOwner is allowed when the caller is the owner
  for:
  - justification
  - what
- id: owner
  call: '0x46998e76db3ad58eceb2384e6fee409f91948a84'
  fn: owner()(address)
  is: '0x22b12424ca881f986c5f040223eab18e6117905a'
  says: the owner at the block
  for:
  - what
- id: owner-code
  code: '0x22b12424ca881f986c5f040223eab18e6117905a'
  is: empty
  says: the owner account holds no code
  for:
  - what
- id: owner-nonce
  nonce: '0x22b12424ca881f986c5f040223eab18e6117905a'
  min: 1
  says: the owner account has sent transactions
  for:
  - what
- id: so-other
  call: '0x46998e76db3ad58eceb2384e6fee409f91948a84'
  fn: setOwner(address)()
  args:
  - '0x22b12424ca881f986c5f040223eab18e6117905a'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: setOwner from a non-owner reverts
  for:
  - justification
  - what
- id: so-owner
  call: '0x46998e76db3ad58eceb2384e6fee409f91948a84'
  from: '0x22b12424ca881f986c5f040223eab18e6117905a'
  reverts: false
  says: setOwner from the owner passes
  data: '0x13af403500000000000000000000000022b12424ca881f986c5f040223eab18e6117905a'
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-46998e76, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Breaks only if the owner''s account takes real code; the owner can call
    setOwner first.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cansign (ERC20SignatureMintVote.sol:83) requires signer == owner(); owner has no code, nonce 631; setOwner reverts for a non-owner and passes for the owner; every sentence is backed."
  claims: "f299bf565c2ed31ad762848c9f1684aefdc382d748f495da0629ad92e8ccdbbe"
related: []
---

## What happens

mintWithSignature recovers a mint request's signer with ECDSA and requires it to equal the owner. The owner account holds no code and has sent transactions. If it takes real code its mint signatures fail; the owner can call setOwner first.

## Evidence

- [Signed mint check](https://etherscan.io/address/0x46998e76db3ad58eceb2384e6fee409f91948a84#code) compares the recovered signer with the owner.

## Reviewer notes

### Mechanism

recover and verify show the signer is recovered by ECDSA and checked by cansign against the owner; owner, owner-code and owner-nonce read that owner; setOwner, guard, so-other and so-owner show who can replace it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no ERC-1271 branch is claimed: only the recover and verify lines were read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
