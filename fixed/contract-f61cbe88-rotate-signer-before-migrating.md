---
id: contract-f61cbe88-rotate-signer-before-migrating
format: 2
title: Token vote stops counting a holder's signature once its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; it can move its votes first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf61cbe88a2ce59f816f1577903230239efdb274d'
  code: bytecode
  code_url: https://etherscan.io/address/0xf61cbe88a2ce59f816f1577903230239efdb274d#code
  copies: 62
  family: 0576ebc3b877e5be2fead2935bceabb5
  upgradeable: 'no'
value:
  usd: 893
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell KBP holders to move their votes with delegateTo or a transfer before moving their accounts to real
  code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0xf61cbe88a2ce59f816f1577903230239efdb274d'
  has: 5afa1580156121d5573d6000803e3d6000fd5b505060408051601f190151600160a060020a0381166000908152600c
  says: after the ecrecover staticcall with all gas, the recovered address is looked up in mapping slot 0x0c for
    the signed hash
  for:
  - evidence-1
  - justification
  - what
- id: votes
  bytecode: '0xf61cbe88a2ce59f816f1577903230239efdb274d'
  has: 63d9a7d5e2
  says: the vote getter (balance plus delegated votes) the approvals sum
  for:
  - notes
- id: delegate
  selector: '0xf61cbe88a2ce59f816f1577903230239efdb274d'
  fn: delegateTo(address)
  says: a holder can delegate its votes to another address
  for:
  - action
  - justification
- id: transfer
  selector: '0xf61cbe88a2ce59f816f1577903230239efdb274d'
  fn: transfer(address,uint256)
  says: a holder can transfer its tokens, and their votes, to another address
  for:
  - action
  - justification
- id: no1271
  selector: '0xf61cbe88a2ce59f816f1577903230239efdb274d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry point
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f61cbe88-b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified KBP token: it executes its own ETH and token transfers on holders'' ECDSA signatures
    (all gas, no ERC-1271), recording each signer per signed hash; holders can move their tokens or votes first
    with delegateTo or transfer. Re-rated from LOW to INFORMATIONAL PQ-17. Reworked after the card check: how approvals
    are counted rests on the decompiler only and is now a question on the card. The second refuter agreed. Holds
    0.495 ETH (whose open). Stays a candidate.'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The bytecode checks back the ECDSA recovery against the per-hash signer mapping, the absence of ERC-1271 and the delegateTo/transfer exits; INFORMATIONAL PQ-17 migration-notice with impact liveness follows the rules, and the unchecked vote counting is kept as an open question, so the card stays a candidate."
  claims: "44afe450cd4eac3c63d9818b1a51308f4e85ea2b9d861b4a2df140fb82094b19"
related: []
---

## What happens

This KBP token contract executes its own ETH and token transfers on holders' ECDSA signatures, recording each signer for the signed hash. A holder whose account takes real code stops counting as a signer; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0xf61cbe88a2ce59f816f1577903230239efdb274d#code) recovers each signer with ECDSA and checks that signer's record for the signed hash, with no ERC-1271 path.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompiler. Each signature to the execute functions (selectors 0xd67cca66 ETH transfer, 0xdb859237 token transfer, and others) is recovered by a staticcall to the ecrecover precompile with all gas (offset 0x21c5), and the signer is refused if mapping slot 0x0c already marks it for this hash, then marked. delegateTo (0xac637c7a) and transfer move a holder's tokens or votes to another address.

### Checks

- Header facts: this address alone, at block 26,438,999; 62 addresses run this code.
- Ruled out: ERC-1271: selector 0x1626ba7e is absent from the code.
- Ruled out: Fixed gas: the recovery call forwards GAS (offset 0x21c4), so no fixed amount.
- Ruled out: Holders: who holds KBP votes needs Transfer logs; not read. The address made no call in 90 days per the dossier.

### Questions

- How the approvals are counted (the decompiler reads them as votes, 0xd9a7d5e2, balance plus delegated, against half the supply, with a holder holding a majority able to act by sending the call) is read from the decompiler only; no check backs it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: delegateTo and transfer are self-scoped (a holder moves only its own balance or votes); the mechanical pass's probed "replacing call" was plain ERC-20 transfer, not a gated setter, which is why a stranger's call did not revert. Holds.
