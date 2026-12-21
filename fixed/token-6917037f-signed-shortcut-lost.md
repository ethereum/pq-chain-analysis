---
id: token-6917037f-signed-shortcut-lost
format: 2
title: Wrapped MON holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6917037f8944201b2648198a89906edf863b9517'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x127b77df02744930b4bfdc342c6cac289478a75b#code
  proxy_of: '0x127b77df02744930b4bfdc342c6cac289478a75b'
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x127b77df02744930b4bfdc342c6cac289478a75b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit
  source: '0x127b77df02744930b4bfdc342c6cac289478a75b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol
  line: 56
  has: function permit(
  says: the token has permit
  for:
  - what
- id: approve
  source: '0x127b77df02744930b4bfdc342c6cac289478a75b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 141
  has: function approve(address spender, uint256 amount)
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x127b77df02744930b4bfdc342c6cac289478a75b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x127b77df02744930b4bfdc342c6cac289478a75b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: name
  call: '0x6917037f8944201b2648198a89906edf863b9517'
  fn: name()(string)
  is: Wrapped MON
  says: the token is Wrapped MON
  for:
  - what
- id: supply
  call: '0x6917037f8944201b2648198a89906edf863b9517'
  fn: totalSupply()(uint256)
  is: '358976850879250000000000'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-6917037f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; the live proxy of a removed bare implementation.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSAUpgradeable.recover (draft-ERC20PermitUpgradeable.sol:71), requires signer==owner (72); no 1271 path or pause; approve:141 direct; supply nonzero so live"
  claims: "caea7d84387c51941d3aa6dbe74e18eeb1be23b8ebb92a132f0511a7eb88d0a6"
related: []
---

## What happens

The Wrapped MON token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x127b77df02744930b4bfdc342c6cac289478a75b#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x127b77df02744930b4bfdc342c6cac289478a75b#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy delegates to Token, built on OpenZeppelin upgradeable ERC20PermitUpgradeable. permit (line 56) recovers the signer with ECDSAUpgradeable.recover (line 71) and requires it to equal owner (line 72) before _approve. No ERC-1271 call: neither isValidSignature selector is in the implementation. approve (ERC20Upgradeable line 141) sets the caller's allowance. Under EIP-8151 the recovery returns nothing for an account with real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither selector is in the code and permit has no such branch.
- Ruled out: an unused token: totalSupply() is nonzero at the block.
- Ruled out: another signed function: the only recover call in the token source is permit's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
