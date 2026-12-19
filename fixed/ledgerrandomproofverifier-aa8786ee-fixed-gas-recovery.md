---
id: ledgerrandomproofverifier-aa8786ee-fixed-gas-recovery
format: 2
title: Ledger random-proof verifier rejects every proof once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: Its signature check gets a fixed 3,000 gas, below the new price, and the code cannot be changed.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaa8786eecd289fa7dd48a35ea31493bb67626623'
  name: LedgerRandomProofVerifier
  code: verified
  code_url: https://etherscan.io/address/0xaa8786eecd289fa7dd48a35ea31493bb67626623#code
  copies: 2
  family: c3529bc6fd8e884e3922bbf8683a1d23
  upgradeable: 'no'
  admin: '0xd19e13d40188a0123da1561c8f063ce5cadecd56'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Move the contracts that call this verifier to a new verifier before EIP-8151 activates; this code cannot
  change.
evidence_level: source
checks:
- id: fixed-gas
  source: '0xaa8786eecd289fa7dd48a35ea31493bb67626623'
  file: LedgerRandomProofVerifier.sol
  line: 969
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile call gets a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: fixed-gas-bc
  bytecode: '0xaa8786eecd289fa7dd48a35ea31493bb67626623'
  has: 6001610bb8f1
  says: the deployed code calls address 1 with 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: verify-sig
  source: '0xaa8786eecd289fa7dd48a35ea31493bb67626623'
  file: LedgerRandomProofVerifier.sol
  lines:
  - 809
  - 813
  has: (sigok, signer) = safer_ecrecover(tosignh, 27, sigr, sigs);
  says: verifySig accepts a signature only if the recovered address matches the expected key
  for:
  - what
- id: whitelist
  source: '0xaa8786eecd289fa7dd48a35ea31493bb67626623'
  file: LedgerRandomProofVerifier.sol
  lines:
  - 1098
  - 1099
  has: function external_oraclize_randomDS_proofVerify(bytes proof, bytes32 queryId, bytes result, string context_name)
    onlyWhitelisted returns (bool){
  says: proofs are verified for whitelisted calling contracts
  for:
  - action
  - what
- id: no-proxy
  storage: '0xaa8786eecd289fa7dd48a35ea31493bb67626623'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0xaa8786eecd289fa7dd48a35ea31493bb67626623'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: oraclize-1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: oracle sender count in March 2021
  for:
  - what
- id: oraclize-1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: oraclize-2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: oracle sender count in January 2022
  for:
  - what
- id: oraclize-2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-aa8786ee, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts: the card must say Oraclize has looked silent since early 2022 and state the dormancy (0
    transactions in 90 days) rather than ''not established''; whose: the card never says whose funds depend on the
    verifier (the card was edited after this answer)'
- who: reader-20, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Ledger random-proof verifier (verified): each recovery gets a fixed 3,000 gas, and the owner
    only manages which contracts may call it; no proxy, no upgrade: CRITICAL PQ-14, re-rated from MEDIUM. The refuter''s
    objections: the oracle''s silence since January 2022 is now on the card with four nonce checks; activity stays
    as the tool reads it (not established for this address), and whose stays empty (no dependent shown).'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safer_ecrecover calls precompile 1 with a constant 3000 gas (line 969, also in bytecode); verifySig needs a match; no proxy or upgrade, owner only toggles the whitelist"
  claims: "31b3826370793d44eccb59abc2fa6c8683879d002334cea6500791b30308e89f"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: candidate: every stated claim holds; value.whose could not be established from the code and the chain, so it is empty and the open question records what is missing."
  claims: "a4d070f4027a0776d156025251fdef014b83681f05e2dfb63fa970541f058a60"
related: []
---

## What happens

This contract checks Oraclize random-number proofs for contracts its owner whitelists, by recovering ECDSA signatures. Each recovery gets a fixed 3,000 gas, so under the new price every recovery fails and every proof is rejected. The oracle's known senders have sent nothing since January 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xaa8786eecd289fa7dd48a35ea31493bb67626623#code) calls the signature precompile with a constant 3,000 gas.

## Reviewer notes

### Mechanism

external_oraclize_randomDS_proofVerify (onlyWhitelisted, line 1098) runs oraclize_randomDS_proofVerify__main, which checks the session signature and, the first time a session key is seen, the app-key and Ledger signatures, all through verifySig. verifySig calls safer_ecrecover with v=27 then v=28 and compares the result with the address of the expected public key (lines 809-813). safer_ecrecover calls precompile 1 with a constant 3,000 gas (line 969). Under EIP-8151 a recovery costs more than 3,000, the call fails, addr is read from memory still holding the hash, the comparison fails and the proof is rejected. Not a proxy, no upgrade function; the owner can only toggle the whitelist (setWhiteListed), which cannot change the gas.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a proxy or upgrade path: EIP-1967 slot empty and no upgradeTo selector.
- Ruled out: an ERC-1271 or second path: verifySig only uses safer_ecrecover; the keys are Ledger and session public keys, not accounts.
- Ruled out: use: no transactions called it in the 90 days to the block; the card states the code fault, which whitelisted callers would hit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

### Questions

- Whose money is at stake? The verifier holds nothing and only whitelisted callers use it; no check shows whose funds those callers move.
