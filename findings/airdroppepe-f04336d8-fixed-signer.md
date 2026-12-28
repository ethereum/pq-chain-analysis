---
id: airdroppepe-f04336d8-fixed-signer
format: 2
title: Airdrop Pepe claims stop if its fixed airdrop signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the airdrop and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf04336d85ac722fe5c8e619651ba014fc67f0602'
  name: AirdropPepe
  code: verified
  code_url: https://etherscan.io/address/0xf04336d85ac722fe5c8e619651ba014fc67f0602#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the airdrop signer's account free of real code while claims may still be paid; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: empty
  call: '0xf04336d85ac722fe5c8e619651ba014fc67f0602'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf04336d85ac722fe5c8e619651ba014fc67f0602'
  is: '0'
  says: the contract holds none of its own tokens, the airdrop pool
  for:
  - what
- id: cap
  source: '0xf04336d85ac722fe5c8e619651ba014fc67f0602'
  file: contracts/AirdropPepe.sol
  line: 108
  has: _transfer(token, sender, Math.min(amount, balanceOf(token)));
  says: a claim pays at most the contract's own balance
  for:
  - evidence-1
  - what
- id: recover
  source: '0xf04336d85ac722fe5c8e619651ba014fc67f0602'
  file: contracts/AirdropPepe.sol
  line: 99
  has: .recover(signature) == SIGNER
  says: a claim needs a signature recovered to the constant SIGNER
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: owner
  call: '0xf04336d85ac722fe5c8e619651ba014fc67f0602'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: ownership is renounced
  for:
  - justification
  - what
- id: launched
  source: '0xf04336d85ac722fe5c8e619651ba014fc67f0602'
  file: contracts/AirdropPepe.sol
  line: 42
  has: require(to == _pair || owner() == address(0)
  says: with no owner, anyone can transfer tokens, including to the contract
  for:
  - what
- id: signer-code
  code: '0xe1cf960437d2fa4f4d857493249de23635a1a51e'
  is: empty
  says: the airdrop signer has no code today
  for:
  - action
  - what
- id: "who-sends"
  source: "0xf04336d85ac722fe5c8e619651ba014fc67f0602"
  file: "contracts/AirdropPepe.sol"
  line: 98
  has: "address sender = _msgSender();"
  says: "claimAirdrop acts for its sender: claimants send it with the signature"
  for:
  - what
  - justification
  - notes
- id: signer-bytes
  bytecode: "0xf04336d85ac722fe5c8e619651ba014fc67f0602"
  has: "e1cf960437d2fa4f4d857493249de23635a1a51e"
  says: "the signer 0xe1cf...a51e is a constant in the code"
  for:
  - what
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-f04336d8, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AirdropPepe (the token itself) pays claimAirdrop from its own balance, min(amount, balance),
    only on a signature recovering to the constant SIGNER; ownership renounced, no setter, no ERC-1271. The pool
    is empty at the block, but transfers are open (launched), so any holder can refill it: dormant, not closed for
    good. The first author proposed a removal and its refuter agreed; the reader did not accept it (a public refill
    reopens the path) and sent the row back with feedback.md; the second author wrote a dormant card. Re-rated MEDIUM
    -> INFORMATIONAL PQ-17 (migration notice: the signer must move its account to code; nothing held). The second
    refuter agreed.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimAirdrop requires recover == constant SIGNER (AirdropPepe.sol:99), no setter or ERC-1271, owner renounced; pool empty but refillable (line 42); signer has no code"
  claims: "8d96b1b380bc1e2bc35c7b82b323d246fbfc1acf5eedcecd1f7ea400cdf46783"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimAirdrop requires recover == constant SIGNER (AirdropPepe.sol:99), no setter or ERC-1271, owner renounced; pool empty but refillable (line 42); signer has no code; claimants lose, unfixed third-party"
  claims: "b6e56c1a3afb8b451d15ffc8dfb2c6c2b3653f1f38d90424628f0e7deeb30fba"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimAirdrop requires recover == constant SIGNER (AirdropPepe.sol:99), no setter or ERC-1271, owner renounced; pool empty but refillable (line 42); signer constant and no code; claimants lose, unfixed third-party"
  claims: "c3c2fc472789384194992ab925a8a7a1b6753bb29ab2ee498572b369f3abd072"
related: []
---

## What happens

Airdrop Pepe pays an airdrop claim only on a signature from one signer address fixed in the code. The pool is empty at the block, but any holder can send tokens back to it. If the signer's account takes real code, no claim succeeds. Claimants cannot make it vouch; a 7702 delegation still works.

## Evidence

- [claimAirdrop](https://etherscan.io/address/0xf04336d85ac722fe5c8e619651ba014fc67f0602#code) recovers the signature and requires the constant SIGNER; it pays at most the contract's own balance.

## Reviewer notes

### Mechanism

claimAirdrop (lines 96-109) recovers an ECDSA signature over chain id, token, sender and points and requires it to equal SIGNER, a constant (line 19) with no setter and no ERC-1271 path. It pays min(amount, balanceOf(token)) from the contract's own balance (line 108). The balance is zero at the block, so claims pay nothing today. Ownership is renounced (owner() is zero), which per _transfer (line 42) lets anyone transfer, including to the contract, so the pool can be refilled and claims could pay again. The signer has no code and nonce 0 at the block. Amended text: claimants need the key's signature and lose the airdrop when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: not-affected because the pool is empty: the reader noted any holder can refill it, since with no owner _transfer allows any recipient (line 42); the claim path is dormant, not closed for good.
- Ruled out: locked tokens, as the old note said: the contract's own balance is zero at the block, so nothing is locked today.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: a check ties the signer to the contract.
