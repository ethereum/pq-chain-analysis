---
id: ledgerrandomproofverifier-38f8e426-fixed-gas-recovery
format: 2
title: LedgerRandomProofVerifier's fixed 3,000 gas recovery breaks every proof
status: candidate
severity: CRITICAL
justification: Each recovery gets a fixed 3,000 gas, below the 6,100 it will cost, and no function changes it or
  upgrades the code.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38f8e42659ea40a36096cd6db69ae24ab2562f52'
  name: LedgerRandomProofVerifier
  code: verified
  code_url: https://etherscan.io/address/0x38f8e42659ea40a36096cd6db69ae24ab2562f52#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd19e13d40188a0123da1561c8f063ce5cadecd56'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Deploy a verifier that forwards all gas to the recovery and whitelist the contracts that rely on this one
  there.
evidence_level: source
checks:
- id: gas3000
  source: '0x38f8e42659ea40a36096cd6db69ae24ab2562f52'
  file: LedgerRandomProofVerifier.sol
  line: 969
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the recovery precompile gets exactly 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gasbyte
  bytecode: '0x38f8e42659ea40a36096cd6db69ae24ab2562f52'
  has: 6001610bb8f1
  says: the runtime code calls address 1 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x38f8e42659ea40a36096cd6db69ae24ab2562f52'
  file: LedgerRandomProofVerifier.sol
  lines:
  - 809
  - 810
  has: if (address(sha3(pubkey)) == signer) return true;
  says: a proof signature counts only if the recovered address matches the key
  for:
  - what
- id: step5
  source: '0x38f8e42659ea40a36096cd6db69ae24ab2562f52'
  file: LedgerRandomProofVerifier.sol
  line: 910
  has: checkok = verifySig(sha256(tosign1), sig1, sessionPubkey);
  says: every proof goes through the recovery
  for:
  - what
- id: entry
  source: '0x38f8e42659ea40a36096cd6db69ae24ab2562f52'
  file: LedgerRandomProofVerifier.sol
  lines:
  - 1098
  - 1099
  has: return oraclize_randomDS_proofVerify__main(proof, queryId, result, context_name);
  says: the external entry verifies a Ledger random proof
  for:
  - what
- id: onlywl
  source: '0x38f8e42659ea40a36096cd6db69ae24ab2562f52'
  file: LedgerRandomProofVerifier.sol
  line: 1044
  has: require(contractsWhitelist[msg.sender]);
  says: only whitelisted callers may use it
  for:
  - what
- id: whitelist
  source: '0x38f8e42659ea40a36096cd6db69ae24ab2562f52'
  file: LedgerRandomProofVerifier.sol
  line: 1048
  has: function setWhiteListed(address _address, bool _toggle) onlyOwner {
  says: the owner sets the whitelist
  for:
  - action
  - what
- id: noproxy
  selector: '0x38f8e42659ea40a36096cd6db69ae24ab2562f52'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - justification
- id: s1-old
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the first Oraclize sender's count at block 12,000,000
  for:
  - what
- id: s1-now
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: s2-2021
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count in August 2021
  for:
  - what
- id: s2-2022
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: its count in January 2022
  for:
  - what
- id: s2-now
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged since January 2022
  for:
  - what
- id: implslot
  storage: '0x38f8e42659ea40a36096cd6db69ae24ab2562f52'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
  - notes

- id: adminslot
  storage: '0x38f8e42659ea40a36096cd6db69ae24ab2562f52'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-38f8e426, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: an Oraclize-dependent card must say the oracle has looked silent since early 2022; the
    card should say so (and that no consumer of the verifier is known) (the card was edited after this answer)'
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: LedgerRandomProofVerifier (verified): safer_ecrecover recovers each Ledger proof signature with
    a literal 3,000 gas (line 969; 6001610bb8f1), for callers the owner whitelists; no setter, no upgrade. Re-rated
    to CRITICAL PQ-14 (fixed gas, no update path; holds 0 ETH). Candidate: which contracts are whitelisted (no event;
    logs or traces only), and the #662 family question. Reader correction from the refuter: the card now says the
    oracle''s known senders have been silent since January 2022 (nonce checks added).'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safer_ecrecover call(3000,1,...) (LedgerRandomProofVerifier.sol:969) feeds verifySig for every proof (line 910); no setter or upgradeTo changes it"
  claims: "3128f372212415274b8d195ebded8633ab01dd2b36aaf7b1de6e25502f87e83a"
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: gas3000 (LedgerRandomProofVerifier.sol:969) and gasbyte re-run: safer_ecrecover's call(3000, 1, ...) is the only recovery, every proof reaches it (step5), and no setter or upgrade changes it"
  claims: "e36b4a3c607d90bdd10473b729a1c32404be97688c70fb03ff116792931ac740"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: candidate: every stated claim holds; value.whose could not be established from the code and the chain, so it is empty and the open question records what is missing."
  claims: "86f4c884bd65b7391b9974c7fef20c00ba55e5d93621c2da3742da903296c99e"
related: []
---

## What happens

This contract checks Oraclize Ledger random-number proofs for the contracts its owner whitelists. Each proof signature is recovered with a fixed 3,000 gas, so after the change every valid proof is rejected. The oracle's known senders have sent nothing since January 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x38f8e42659ea40a36096cd6db69ae24ab2562f52#code) calls the recovery precompile with exactly 3,000 gas.

## Reviewer notes

### Mechanism

external_oraclize_randomDS_proofVerify (line 1098, onlyWhitelisted, line 1044) runs oraclize_randomDS_proofVerify__main. Step 5 (line 910) and the session-key steps (line 1092) call verifySig, which calls safer_ecrecover (line 809). safer_ecrecover does call(3000, 1, ...) (line 969); the runtime code holds PUSH1 1, PUSH2 0x0bb8, CALL. With EIP-8151 a recovery costs up to 6,100 gas, so the call runs out of gas, the returned address is not the key, and verifySig returns false: every proof fails. The keys are a constant Ledger key and session keys from the proof, not accounts. No setter changes the gas and the code has no upgrade function, so only a new deployment fixes it. The owner can still whitelist callers with setWhiteListed (line 1048).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path for the gas: none in the source; the tool found no proxy slots and no upgrade selector.
- Ruled out: a callback from the oracle: this contract makes no oracle queries; __callback is the library's empty default, and the oracle resolver address is not in its runtime code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: confirmed at block 26,438,999 for #884: safer_ecrecover's call(3000, 1, ...) (line 969, bytes 6001610bb8f1 in the runtime code) is the only recovery and every proof reaches it; the EIP-1967 implementation and admin slots are zero, no upgradeTo, and setWhiteListed only gates callers, so the gas cannot change. Which contracts are whitelisted stays unreadable from bytecode, and nothing on the card rests on it.

### Questions

- Whose money is at stake? The verifier holds nothing and only whitelisted callers use it; no check shows whose funds those callers move.
