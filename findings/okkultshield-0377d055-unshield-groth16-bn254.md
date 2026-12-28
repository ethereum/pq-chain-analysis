---
id: okkultshield-0377d055-unshield-groth16-bn254
format: 2
title: Okkult shielded pool releases tokens on proofs a quantum attacker could forge
status: candidate
severity: CRITICAL
justification: A forged BN254 Groth16 proof would release the pool's tokens, and its verifiers are fixed with no admin.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x0377d05573acf3d7e0c2d1e13dcc47537143fc8a"
  name: "OkkultShield"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0377d05573acf3d7e0c2d1e13dcc47537143fc8a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 10
  whose: users
  basis: held
activity:
  txs_90d:
  last: 2026-04-28
impact: funds-loss
action: Move users to a pool with a hash-based (STARK or WHIR) verifier; this one cannot be changed.
evidence_level: source
checks:
- id: unshield-proof
  source: "0x0377d05573acf3d7e0c2d1e13dcc47537143fc8a"
  file: src/OkkultShield.sol
  lines: [315, 325]
  has: 'require(valid, "OkkultShield: invalid unshield proof");'
  says: unshield pays out only if the unshield verifier accepts the proof
  for: [what, evidence-1, justification]
- id: unshield-pays
  source: "0x0377d05573acf3d7e0c2d1e13dcc47537143fc8a"
  file: src/OkkultShield.sol
  line: 336
  has: 'require(IERC20(token).transfer(recipient, netAmt), "OkkultShield: recipient transfer failed");'
  says: unshield sends the proven amount of any token the pool holds to the recipient the proof names
  for: [what, evidence-1, justification]
- id: verifiers-immutable
  source: "0x0377d05573acf3d7e0c2d1e13dcc47537143fc8a"
  file: src/OkkultShield.sol
  line: 55
  has: IUnshieldVerifier public immutable unshieldVerifier;
  says: the unshield verifier is fixed at deployment
  for: [evidence-2, justification, action]
- id: unshield-verifier
  call: "0x0377d05573acf3d7e0c2d1e13dcc47537143fc8a"
  fn: unshieldVerifier()(address)
  is: "0x0bf8136db4c13925724f4f7f436911e2b285d7c9"
  says: the pool uses the Groth16Verifier at 0x0bf8…d7c9
  for: [what, evidence-2]
- id: bn254-pairing
  source: "0x0bf8136db4c13925724f4f7f436911e2b285d7c9"
  file: src/UnshieldVerifier.sol
  line: 168
  has: let success := staticcall(sub(gas(), 2000), 8, _pPairing, 768, _pPairing, 0x20)
  says: the verifier decides with the BN254 pairing precompile
  for: [what, evidence-2]
- id: fixed-key
  source: "0x0bf8136db4c13925724f4f7f436911e2b285d7c9"
  file: src/UnshieldVerifier.sol
  line: 40
  has: uint256 constant deltax1
  says: the verifying key is a constant in the verifier's code
  for: [evidence-2, justification]
- id: no-proxy
  storage: "0x0377d05573acf3d7e0c2d1e13dcc47537143fc8a"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the pool is not an EIP-1967 proxy
  for: [justification, action]
- id: no-upgrade
  selector: "0x0377d05573acf3d7e0c2d1e13dcc47537143fc8a"
  fn: upgradeTo(address)
  absent: true
  says: the pool's code has no upgrade function
  for: [justification, action]
- id: usdc-held
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0x0377d05573acf3d7e0c2d1e13dcc47537143fc8a"]
  is: 9980000
  says: the pool holds 9.98 USDC
  for: [notes]
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25bae-faff, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Confirmed as the checker of another model family (Zhipu GLM vs Claude finder). Every check re-ran ok on the archive node at block 26588000: the unshield path pays on the BN254 Groth16 verifier, the key is fixed in immutable code, and there is no proxy, admin or upgrade path. Severity CRITICAL matches the confirmed peers of this shape (fixed-key verifier, pooled funds, only a new deployment fixes it)."
  claims: "09c47b97468e5021698f85f924fae56adb5873b4c60468f5fc2a591e6d15388e"
- who: "siriusthemaster:reader-5441, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL holds: all 9 checks pass; unshield pays only if the immutable Groth16 verifier accepts a BN254 pairing proof."
  claims: "09c47b97468e5021698f85f924fae56adb5873b4c60468f5fc2a591e6d15388e"
related: []
---

## What happens

OkkultShield, a shielded pool for ERC-20 tokens, pays a withdrawal when a Groth16 proof over the BN254 curve passes. A quantum attacker who recovers the setup trapdoor from the verifying key can prove withdrawals of notes that were never deposited and empty the pool. Nobody can change its verifiers.

## Evidence

- [unshield](https://etherscan.io/address/0x0377d05573acf3d7e0c2d1e13dcc47537143fc8a#code) sends tokens to the recipient once the unshield verifier accepts the proof.
- The [verifier](https://etherscan.io/address/0x0bf8136db4c13925724f4f7f436911e2b285d7c9#code) has a fixed BN254 key, and the pool stores it as an immutable with no admin.

## Reviewer notes

### Mechanism

`unshield` (OkkultShield.sol lines 300-339) checks the nullifier, the recipient and that the root is known, then calls `unshieldVerifier.verifyProof` with five public signals (amount, token, root, nullifier, recipient) and requires it to pass (line 325). It marks the nullifier spent and transfers the amount, less a 0.2 % fee, of the named token (line 336); it does not check `tokenBalances`. The verifier 0x0bf8…d7c9 is a snarkjs Groth16 verifier with constant key points (line 40) and the pairing precompile 8 (line 168). With the trapdoor a prover satisfies the pairing for any signals, so any amount of any token the pool holds can leave under a fresh nullifier. The three verifiers are immutables (lines 54-56); the contract has no owner, pause or upgrade path. The treasury account can only add Poseidon roots (line 130).

### Checks

- Block 26,588,000: no proxy, no upgrade function; holds 9.98 USDC.
- Activity: Blockscout lists the last direct transactions (shieldFor, privateTransfer, addRelayRoot) on 2026-04-27 and 2026-04-28; the 90-day count was not measured.
- Not checked: the shield and transfer verifiers' circuits; they only add or move notes.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000; filed as a candidate, CRITICAL (exposure rubric: immutable verification, users' pooled funds).
