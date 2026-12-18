---
id: matchpool-04b9ce11-rotate-signer-before-migrating
format: 2
title: MatchPool owner must hand over ownership before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signing for the pool fails once the owner's account takes real code; the owner can first move ownership.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04b9ce11da7323aef03f6e6c16c0b93cfb44c55c'
  name: MatchPool
  code: verified
  code_url: https://etherscan.io/address/0x64d67c3b91bce1f1d2d869bdd4ff54c5929c8801#code
  proxy_of: '0x64d67c3b91bce1f1d2d869bdd4ff54c5929c8801'
  copies: 2
  family: 20f2a2fde85316687930ea26953062d4
  upgradeable: 'yes'
  admin: '0x46f461fa37a921440fabec111860088549b7a479'
value:
  usd: 49
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new key with transferOwnership before moving the owner's account to real code.
evidence_level: source
checks:
- id: sig
  source: '0x64d67c3b91bce1f1d2d869bdd4ff54c5929c8801'
  file: contracts/MatchPool.sol
  line: 853
  has: require(ECDSA.recover(_hash, _signature) == owner(), "invalid signer");
  says: isValidSignature accepts only an ECDSA signature recovering to the owner
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0x64d67c3b91bce1f1d2d869bdd4ff54c5929c8801'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover precompile
  for:
  - what
- id: rotate
  source: '0x64d67c3b91bce1f1d2d869bdd4ff54c5929c8801'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  lines:
  - 74
  - 77
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: the owner can name a new owner
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x04b9ce11da7323aef03f6e6c16c0b93cfb44c55c'
  fn: owner()(address)
  is: '0x97b9d90dd1db31ef26ea45843ee3b1ca57d4567d'
  says: the pool's owner at the block
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0x97b9d90dd1db31ef26ea45843ee3b1ca57d4567d'
  is: empty
  says: the owner is an account with no code
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-04b9ce11-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The proxy runs MatchPool. isValidSignature (MatchPool.sol line 853) calls OpenZeppelin ECDSA.recover,
    which calls ecrecover with all gas (ECDSA.sol line 139), and requires the result to equal owner(); otherwise
    it reverts. owner() at the block is 0x97b9d90dd1db31ef26ea45843ee3b1ca57d4567d, an account with no code. transferOwnership
    (OwnableUpgradeable.sol lines 74-77) lets the owner name a new owner. INFORMATIONAL PQ-17 (was LOW); a candidate
    on bytecode evidence, as the author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source line 853 requires the ECDSA-recovered signer to equal owner(), owner has no code, and transferOwnership lets it rotate; PQ-17 INFORMATIONAL migration notice fits the rules and every sentence is backed by a passing check."
  claims: "7d31426c03b1c1b326e133f3b4b86d52502bc7866cbaef7aaf8b7e22e2f1a3d5"
related: []
---

## What happens

MatchPool answers signature checks made in its name (ERC-1271) only when an ECDSA signature recovers to its owner, today a plain key account. If that account takes real code, the pool can no longer sign; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x64d67c3b91bce1f1d2d869bdd4ff54c5929c8801#code) requires the recovered signer to equal owner().
- [transferOwnership](https://etherscan.io/address/0x64d67c3b91bce1f1d2d869bdd4ff54c5929c8801#code) lets the current owner name a new owner.

## Reviewer notes

### Mechanism

The proxy runs MatchPool. isValidSignature (MatchPool.sol line 853) calls OpenZeppelin ECDSA.recover, which calls ecrecover with all gas (ECDSA.sol line 139), and requires the result to equal owner(); otherwise it reverts. owner() at the block is 0x97b9d90dd1db31ef26ea45843ee3b1ca57d4567d, an account with no code. transferOwnership (OwnableUpgradeable.sol lines 74-77) lets the owner name a new owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 fallback for an owner with code: isValidSignature has none, it only compares the recovered address (line 853).
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover without a gas argument (line 139).

### Questions

- Which contracts ask this pool for signatures through isValidSignature, and for what? The source does not say.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
