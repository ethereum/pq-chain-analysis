---
id: snpbridgereleasevault-02e60f97-fixed-signer
format: 2
title: SNP depositors' claims lock if two fixed validators take real code
status: confirmed
severity: CRITICAL
justification: Depositors send fixed validators' seals; only the validators' own accounts can vouch, and the vault has
  no upgrade.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  name: SNPBridgeReleaseVault
  code: verified
  code_url: https://etherscan.io/address/0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 100
impact: funds-locked
unfixed: third-party
action: Keep at least three validators' Ethereum accounts free of real code while this vault pays; depositors cannot
  make them vouch.
evidence_level: source
checks:
- id: seal
  source: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  file: contracts/eth/BridgeProofVerifier.sol
  line: 221
  has: address signer = ecrecover(digest, v, r, s);
  says: each header seal is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: bit
  source: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  file: contracts/eth/BridgeProofVerifier.sol
  lines:
  - 231
  - 236
  has: if (signer == V0) return 1;
  says: a recovered signer must be one of V0 to V3, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: imm
  source: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  file: contracts/eth/BridgeProofVerifier.sol
  lines:
  - 56
  - 59
  has: address public immutable V0;
  says: the four validators are immutables fixed at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: quorumsrc
  source: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  file: contracts/eth/BridgeProofVerifier.sol
  line: 210
  has: if (seals.length < QUORUM) revert InsufficientSeals(seals.length);
  says: a header needs at least QUORUM distinct validator seals
  for:
  - what
- id: quorum
  call: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  fn: QUORUM()(uint256)
  is: '3'
  says: three of the four validators must seal
  for:
  - action
  - what
- id: verify
  source: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  file: contracts/eth/BridgeProofVerifier.sol
  line: 136
  has: _checkSeals(keccak256(signingHeader), seals);
  says: every header proof goes through the seal check
  for:
  - what
- id: noupgrade
  source: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  file: contracts/eth/SNPBridgeReleaseVault.sol
  line: 27
  has: no upgrade
  says: the vault has no pause, no drain and no upgrade
  for:
  - justification
- id: fresh
  source: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  file: contracts/eth/SNPBridgeReleaseVault.sol
  line: 449
  has: _provenRoot(p);
  says: claim needs a sealed header
  for:
  - what
- id: cached
  source: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  file: contracts/eth/SNPBridgeReleaseVault.sol
  line: 458
  has: _requireValidRoot(root);
  says: claimCached needs a root cached earlier from a sealed header
  for:
  - what
- id: classic
  source: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  file: contracts/eth/SNPBridgeReleaseVault.sol
  line: 467
  has: _verifyHeader(p.signingHeader, p.seals);
  says: claimClassic needs a sealed header
  for:
  - what
- id: batch
  source: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  file: contracts/eth/SNPBridgeReleaseVault.sol
  line: 23
  has: root (fresh with exactly 3 seals, cached as a side effect; or cached)
  says: claimBatch needs a sealed header or a cached root
  for:
  - what
- id: reserve
  source: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  file: contracts/eth/SNPBridgeReleaseVault.sol
  line: 555
  has: _provenTotalDeposited(p);
  says: withdrawReserve needs a sealed header too
  for:
  - what
- id: surplus
  source: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  file: contracts/eth/SNPBridgeReleaseVault.sol
  line: 559
  has: 'uint256 reserve = balance > owed ? balance - owed : 0;'
  says: the company may only take SNPAD above what is owed to depositors
  for:
  - what
  - whose
- id: rescue
  source: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  file: contracts/eth/SNPBridgeReleaseVault.sol
  line: 626
  has: if (token == address(SNPAD)) revert CannotRescueSnpad();
  says: rescue cannot move SNPAD
  for:
  - what
- id: todep
  source: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  file: contracts/eth/SNPBridgeReleaseVault.sol
  line: 445
  has: 100% to `d.depositor`
  says: claims pay the depositor
  for:
  - whose
  - justification
  - what
- id: open
  source: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  file: contracts/eth/SNPBridgeReleaseVault.sol
  lines: [445, 447]
  has: 32-level branch (0x00 for an empty subtree). Any caller.
  says: claim takes any caller, so a depositor sends the validators' seals in its own transaction
  for:
  - justification
  - what
  - action
- id: bal
  call: '0x772358ef6ed3e18bde1263f7d229601c5fa81875'
  fn: balanceOf(address)(uint256)
  args:
  - '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  is: '31331263562810323588543'
  says: the vault holds about 31,331 SNPAD (18 decimals)
  for:
  - what
  - whose
- id: v0
  call: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  fn: V0()(address)
  is: '0xae50f12be86692743c6bcca33dc9805e9d50d452'
  says: validator V0
  for:
  - notes
- id: c0
  code: '0xae50f12be86692743c6bcca33dc9805e9d50d452'
  is: empty
  says: V0 has no code at the block
  for:
  - action
- id: v1
  call: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  fn: V1()(address)
  is: '0xd36be45f9b8dad634e5c665539e492e4339c8788'
  says: validator V1
  for:
  - notes
- id: c1
  code: '0xd36be45f9b8dad634e5c665539e492e4339c8788'
  is: empty
  says: V1 has no code at the block
  for:
  - action
- id: v2
  call: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  fn: V2()(address)
  is: '0xe9029b670601435ea0d35367f800aadc8623c800'
  says: validator V2
  for:
  - notes
- id: c2
  code: '0xe9029b670601435ea0d35367f800aadc8623c800'
  is: empty
  says: V2 has no code at the block
  for:
  - action
- id: v3
  call: '0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27'
  fn: V3()(address)
  is: '0xef3a7614f2a57aed7ab71148e53022bd64f96bff'
  says: validator V3
  for:
  - notes
- id: c3
  code: '0xef3a7614f2a57aed7ab71148e53022bd64f96bff'
  is: empty
  says: V3 has no code at the block
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-02e60f97-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SNPBridgeReleaseVault (31,331 SNPAD): new headers need 3 seals of 4 validators fixed in code
    (immutables V0 to V3); deposits under an already cached root still pay through claimCached, so only fresh proofs
    and the reserve lock once two validators take real code; no upgrade, ERC-1271, direct path or setter. Re-rated
    HIGH to INFORMATIONAL, PQ-17. The first refuter''s objection (cached roots still pay) was fixed by the author;
    the second refuter agreed.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: seal, bit, imm, quorum and noupgrade settle it: fresh claims need 3 seals from immutable V0-V3, ZeroSigner/UnknownSigner revert, and depositors send the claims"
  claims: "df7434020502aa70c2fe3c2c68ef6ba60755dc76ff8391a596da49d4c7a3cd65"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 25 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "96964199e39999e8dfb189739c686122e19d1ff8a77b0700f78e0dacac7ad123"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 25 checks and header facts re-ran ok, no other card covers this issue; the validators are immutable, rescue refuses SNPAD, and there is no upgrade: CRITICAL by R3/R4."
  claims: "96964199e39999e8dfb189739c686122e19d1ff8a77b0700f78e0dacac7ad123"
related: []
---

## What happens

The vault pays SNP deposits only on headers sealed by 3 of 4 validators fixed in the code; anyone may send a claim, so depositors do. Once two validators' accounts take real code, new headers fail: a warm signer does not help, and only the validators' own accounts can vouch. Cached roots still pay.

## Evidence

- [_checkSeals and _validatorBit](https://etherscan.io/address/0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27#code) recover each seal and accept only the immutables V0 to V3.

## Reviewer notes

### Mechanism

_verifyHeader (BridgeProofVerifier.sol 130-136) calls _checkSeals, which requires at least QUORUM (3) seals, recovers each with ecrecover (221) and maps the signer to a bit with _validatorBit (231-236): V0..V3 are immutables, anything else reverts. claim, claimClassic, claimBatch (fresh root) and withdrawReserve all prove a header this way; claimCached and claimBatch on a cached root use roots cached earlier from such a header. rescue refuses SNPAD (626). The contract comment (27) states no pause, no drain, no upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a caller-based path past the seal check: _checkSeals and _validatorBit read no msg.sender (209-237); withdrawReserve checks the caller but still proves a sealed header (551-555).
- Ruled out: a way to replace V0..V3: they are immutables (56-59) and the vault has no upgrade (27).
- Ruled out: the fee-consent ecrecover in _consentCap (749): it recovers the depositor's optional fee cap, not a validator; not this finding.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: #3445: kept with unfixed: third-party: depositors send the fixed validators' seals, and only the validators' own accounts could vouch.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
