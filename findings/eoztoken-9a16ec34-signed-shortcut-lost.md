---
id: eoztoken-9a16ec34-signed-shortcut-lost
format: 2
title: EOSIN holders whose accounts take real code lose gasless permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only permit breaks, and only for a holder that moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a16ec3455119b48ad3012ebb51a6f28a6163d96'
  name: EOZToken
  code: verified
  code_url: https://etherscan.io/address/0x9a16ec3455119b48ad3012ebb51a6f28a6163d96#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe44a97c557deac37c5f449fa499041094440777f'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve, not permit, before moving their accounts to real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x9a16ec3455119b48ad3012ebb51a6f28a6163d96'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 59
  - 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, requires it to equal owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x9a16ec3455119b48ad3012ebb51a6f28a6163d96'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 123
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: name
  call: '0x9a16ec3455119b48ad3012ebb51a6f28a6163d96'
  fn: symbol()(string)
  is: EOSIN
  says: the token's symbol is EOSIN
  for:
  - what
- id: supply
  call: '0x9a16ec3455119b48ad3012ebb51a6f28a6163d96'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000'
  says: 10,000 EOSIN are held by holders at the block
  for:
  - whose
- id: minting
  call: '0x9a16ec3455119b48ad3012ebb51a6f28a6163d96'
  fn: mintingFinalized()(bool)
  is: 'false'
  says: minting is still open at the block
  for:
  - notes
- id: admin
  call: '0x9a16ec3455119b48ad3012ebb51a6f28a6163d96'
  fn: defaultAdmin()(address)
  is: '0xe44a97c557deac37c5f449fa499041094440777f'
  says: the default admin at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-9a16ec34, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EOSIN (EOZToken): permit is ECDSA-only, approve stays open. PQ-19, INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OpenZeppelin permit is ECDSA-only; approve sets the same allowance by a direct call: PQ-19, INFORMATIONAL."
  claims: "a441ac866e3e36aeb85ce55c2e845c8719251072df5fce093d60b1eff58c9688"
related: []
---

## What happens

The EOSIN token lets a holder approve a spender by an ECDSA permit signature or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x9a16ec3455119b48ad3012ebb51a6f28a6163d96#code) recovers the signer with ECDSA and requires it to equal the owner; approve sets the same allowance directly.

## Reviewer notes

### Mechanism

EOZToken inherits OpenZeppelin 5 ERC20Permit. permit (ERC20Permit.sol, lines 42-65) builds the EIP-712 hash, recovers the signer with ECDSA.recover and reverts unless it equals owner, then calls _approve(owner, spender, value). ERC20.approve (ERC20.sol, lines 120-124) sets the same allowance for msg.sender. Under EIP-8151 the recovery of an owner whose account has real code returns nothing, so permit reverts for it; approve does not recover anything. At the block the supply is 10,000 EOSIN of a 4,000,000 cap, minting is not finalized, and the default admin is 0xe44a97c557deac37c5f449fa499041094440777f.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none; ERC20Permit.sol lines 59-62 compare the ECDSA result with owner only.
- Ruled out: a gas amount fixed in the code: ECDSA.recover uses Solidity's ecrecover, which forwards the gas it needs; nothing fails with nobody migrating.
- Ruled out: a proxy or upgrade path: the tool read no proxy slots and no DELEGATECALL; the code cannot change.
- Ruled out: a signature that another party holds and acts on later: permit uses the signature in the same call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
