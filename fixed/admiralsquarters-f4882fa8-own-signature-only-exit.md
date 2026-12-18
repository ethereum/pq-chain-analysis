---
id: admiralsquarters-f4882fa8-own-signature-only-exit
format: 2
title: AdmiralsQuarters owners whose accounts take real code lose keeper rebalances
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless an owner's account takes real code; then its signed rebalance authorization
  no longer recovers.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4882fa8fbc93005a69ebde1f03e5e5ad707d30b'
  name: AdmiralsQuarters
  code: verified
  code_url: https://etherscan.io/address/0xf4882fa8fbc93005a69ebde1f03e5e5ad707d30b#code
  copies: 2
  family: e3099a86d07dd7581fa63b84648a235e
  admin: '0x0f0fa89471259433b6955827226f19999d93c568'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell owners that a keeper can no longer rebalance for an account with real code; sign from an EOA or an
  EIP-7702 delegation.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xf4882fa8fbc93005a69ebde1f03e5e5ad707d30b'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf4882fa8fbc93005a69ebde1f03e5e5ad707d30b'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - evidence-1
- id: swap-fn
  source: '0xf4882fa8fbc93005a69ebde1f03e5e5ad707d30b'
  file: src/contracts/AdmiralsQuarters.sol
  line: 77
  has: function executeAutomatedSwap(AutomatedSwapParams calldata params)
  says: the keeper swap
  for:
  - what
- id: keeper-only
  source: '0xf4882fa8fbc93005a69ebde1f03e5e5ad707d30b'
  file: src/contracts/AdmiralsQuarters.sol
  line: 79
  has: onlyKeeper
  says: only keepers call it
  for:
  - evidence-1
  - what
- id: verify-call
  source: '0xf4882fa8fbc93005a69ebde1f03e5e5ad707d30b'
  file: src/contracts/AdmiralsQuarters.sol
  line: 83
  has: _verifyAuthorization(params.owner, params.allowedVaultsRoot, params.deadline, params.signature);
  says: the owner's authorization is checked
  for:
  - evidence-1
  - what
- id: recover-call
  source: '0xf4882fa8fbc93005a69ebde1f03e5e5ad707d30b'
  file: src/contracts/AdmiralsQuarters.sol
  line: 128
  has: address signer = ECDSA.recover(hash, signature);
  says: the signer is recovered
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-recover
  source: '0xf4882fa8fbc93005a69ebde1f03e5e5ad707d30b'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA uses the ecrecover precompile
  for:
  - evidence-1
- id: signer-eq
  source: '0xf4882fa8fbc93005a69ebde1f03e5e5ad707d30b'
  file: src/contracts/AdmiralsQuarters.sol
  line: 129
  has: if (signer != owner) revert InvalidSignature();
  says: the signer must be the owner
  for:
  - evidence-1
  - justification
  - what
- id: pull-owner
  source: '0xf4882fa8fbc93005a69ebde1f03e5e5ad707d30b'
  file: src/contracts/AdmiralsQuarters.sol
  line: 100
  has: params.fromVault.safeTransferFrom(params.owner, address(this), params.amount);
  says: the owner's shares are pulled
  for:
  - evidence-2
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change keeps a recovery for an EIP-7702 delegation and drops it for real code
  for:
  - action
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
- who: r-f4882fa8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to own-signature-only-exit (PQ-16): AdmiralsQuarters executeAutomatedSwap (AdmiralsQuarters.sol
    77) is onlyKeeper (79) and verifies the owner''s rebalance authorization (83); ECDSA.recover (128), which uses
    ecrecover (ECDSA.sol 190), must equal the owner (129), and the swap then pulls the owner''s vault shares (100).
    No function lets the owner authorize a keeper by a direct call, and neither ERC-1271 selector is in the runtime
    code, so there is no direct twin of the signed path (not PQ-19). INFORMATIONAL. Draft written by the reader;
    the refuter agreed with no objection, and the card check accepted it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeAutomatedSwap is onlyKeeper (79) and verifies the owner's authorization (83): ECDSA.recover (128) over ecrecover (ECDSA.sol 190) must equal owner (129); no owner direct authorization and no ERC-1271 selector"
  claims: "55bb93fc67453597ca2d57d9c01c0062a6d63ddc0ebdbb95f95e04deb15133d0"
related: []
---

## What happens

AdmiralsQuarters lets a keeper swap an owner's vault shares only with the owner's signed rebalance authorization. An owner whose account takes real code can no longer authorize those swaps; an EIP-7702 delegation still works. No direct call by the owner authorizes a keeper.

## Evidence

- [executeAutomatedSwap](https://etherscan.io/address/0xf4882fa8fbc93005a69ebde1f03e5e5ad707d30b#code) is limited to keepers and checks the owner's authorization, which recovers the signer with ECDSA and requires it to equal the owner; there is no ERC-1271 path.
- After the check, the [swap](https://etherscan.io/address/0xf4882fa8fbc93005a69ebde1f03e5e5ad707d30b#code) pulls the owner's vault shares with transferFrom (line 100) and sends the bought shares back to the owner (line 112).

## Reviewer notes

### Mechanism

executeAutomatedSwap (AdmiralsQuarters.sol 77) is onlyKeeper (79) and calls _verifyAuthorization (83). That function rejects an expired deadline (124), recovers the signer with ECDSA.recover (128), which uses the ecrecover precompile (ECDSA.sol 190), and reverts InvalidSignature unless the signer equals the owner (129). It then pulls the owner's fromVault shares (100). No function lets the owner authorize a keeper by a direct call, and neither ERC-1271 selector is in the runtime code. Under EIP-8151 the recovery fails for an owner whose account has real code, so its signed rebalances stop. The old row named this a signed shortcut (PQ-19), but the owner's funds move only on the owner's signature and no direct twin exists, so the row is PQ-16.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither selector is in the runtime code.
- Ruled out: a direct authorization by the owner: the contract has no such function, and executeAutomatedSwap is onlyKeeper.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
