---
id: ledgerrandomproofverifier-c6a978f0-fixed-gas-recovery
format: 2
title: Shared random-proof verifier gives signature recovery too little gas
status: candidate
severity: CRITICAL
justification: Every proof check fails once recovery costs more than 3,000 gas, and the verifier's code cannot change.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc6a978f018b8b98ca8585798124832d554c01983'
  name: LedgerRandomProofVerifier
  code: verified
  code_url: https://etherscan.io/address/0xc6a978f018b8b98ca8585798124832d554c01983#code
  copies: 4
  family: adf52f5a089fe1fc3938c52c1bfafaeb
  upgradeable: 'no'
  admin: '0xd19e13d40188a0123da1561c8f063ce5cadecd56'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: gas
  source: '0xc6a978f018b8b98ca8585798124832d554c01983'
  file: LedgerRandomProofVerifier.sol
  line: 976
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the recovery precompile gets a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0xc6a978f018b8b98ca8585798124832d554c01983'
  file: LedgerRandomProofVerifier.sol
  lines:
  - 813
  - 817
  has: safer_ecrecover(tosignh, 27, sigr, sigs)
  says: verifySig accepts a signature only if the recovered address matches the public key
  for:
  - justification
  - what
- id: entry
  source: '0xc6a978f018b8b98ca8585798124832d554c01983'
  file: LedgerRandomProofVerifier.sol
  lines:
  - 1104
  - 1106
  has: function external_oraclize_randomDS_proofVerify(bytes proof, bytes32 queryId, bytes result, string context_name)
    onlyWhitelisted
  says: callers verify proofs through this whitelisted function
  for:
  - what
- id: whitelist
  source: '0xc6a978f018b8b98ca8585798124832d554c01983'
  file: LedgerRandomProofVerifier.sol
  lines:
  - 1053
  - 1060
  has: function setWhiteListed(address _address, bool _toggle) onlyOwner
  says: the owner only chooses which contracts may call
  for:
  - what
- id: owned
  source: '0xc6a978f018b8b98ca8585798124832d554c01983'
  file: LedgerRandomProofVerifier.sol
  lines:
  - 1027
  - 1038
  has: contract Owned
  says: the owner role gates nothing beyond the whitelist
  for:
  - justification
  - what
- id: caller-verifier
  storage: '0xfc9b30f664284ff622cb68f31d78522f526a243d'
  slot: '0x17'
  is: '0x000000000000000000000000c6a978f018b8b98ca8585798124832d554c01983'
  says: the game stores this verifier in slot 23
  for:
  - what
- id: caller-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfc9b30f664284ff622cb68f31d78522f526a243d'
  is: '2844000000000000'
  says: the game holds 0.002844 ETH
  for:
  - what
- id: caller-bankroll
  call: '0xfc9b30f664284ff622cb68f31d78522f526a243d'
  fn: getBankroll()(uint256)
  is: '0'
  says: the game's bankroll is 0
  for:
  - notes
- id: caller-not-stopped
  call: '0xfc9b30f664284ff622cb68f31d78522f526a243d'
  fn: isStopped()(bool)
  is: 'false'
  says: the game is not stopped
  for:
  - notes
- id: caller-calls-verify
  bytecode: '0xfc9b30f664284ff622cb68f31d78522f526a243d'
  has: c629061d
  says: the game calls external_oraclize_randomDS_proofVerify, which its callbacks need before they settle
  for:
  - what
- id: oar1-old
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the oracle's first sender stood at this count at block 12,000,000
  for:
  - what
- id: oar1
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: and has sent nothing since
  for:
  - what
- id: oar2-old
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: the oracle's second sender stood at this count in January 2022
  for:
  - what
- id: oar2
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: and has sent nothing since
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
- who: r-c6a978f0, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what happens: an Oraclize-dependent card must say the oracle has looked silent since early 2022,
    and should state the dormancy (the only whitelisted game, 0xfc9b30f6, has a bankroll of 0 and refunds a stake
    when a proof fails) (the card was edited after this answer)'
- who: reader-24, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: LedgerRandomProofVerifier (verified): safer_ecrecover gives the recovery precompile a constant
    3,000 gas (line 976) and the verifier''s only setter is its caller whitelist (owner 0xd19e13d4, live), so nothing
    raises the gas: re-rated from MEDIUM to CRITICAL PQ-14. Reader addition from Blockscout: the one whitelisted
    caller is the game 0xfc9b30f6, which keeps this verifier in slot 23 with no setter (decompiled), bankroll 0,
    0.002844 ETH. The refuter''s objection is corrected: the card now states the oracle''s silence since January
    2022 and that game. Stays a candidate (its use question).'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safer_ecrecover calls precompile 1 with constant 3000 gas (LedgerRandomProofVerifier.sol:976); setWhiteListed is the only setter, no proxy or selfdestruct"
  claims: "cfda1114d4cf4f998b32a4647f4366bdea7fbd6f24ddff1e13bae2bb06d347bc"
related: []
---

## What happens

It checks Oraclize random-number proofs for whitelisted games; the one game found keeps its address fixed and holds 0.0028 ETH. Each proof signature is recovered with a fixed 3,000 gas, so under EIP-8151 every check fails; nothing can raise it. The oracle has been silent since January 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xc6a978f018b8b98ca8585798124832d554c01983#code) calls the recovery precompile with a constant 3,000 gas.

## Reviewer notes

### Mechanism

external_oraclize_randomDS_proofVerify (onlyWhitelisted) runs oraclize_randomDS_proofVerify__main, which calls verifySig for the session-key signature and, through __sessionKeyValidity, for the app-key and Ledger-key signatures. verifySig recovers with safer_ecrecover, whose assembly calls precompile 1 with 3000 gas (line 976). Under EIP-8151 that call runs out of gas, the returned address does not match the public key, and the proof is rejected. The owner can only toggle the caller whitelist (setWhiteListed); the expected code hash is set in the constructor, and the contract has no proxy, setter or self-destruct. Second reading: the owner whitelisted one caller, the game 0xfc9b30f664284ff622cb68f31d78522f526a243d (setWhiteListed at block 5,081,320, Blockscout); the game stores this verifier in slot 23, calls its proof verification before settling, and (decompiled) has no function that changes slot 23; its bankroll is 0, it is not stopped and holds 0.002844 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an owner setting that changes the gas or the verifier: Owned only gates setWhiteListed; no other owner function (source lines 1027-1060).
- Ruled out: a proxy or upgrade path: the tool found none, upgradeable no.
- Ruled out: the verifier creating other contracts: its nonce is 1.

### Questions

- Is this verifier still in use? No call to it was seen in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
