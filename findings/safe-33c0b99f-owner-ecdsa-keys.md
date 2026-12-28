---
id: safe-33c0b99f-owner-ecdsa-keys
format: 2
title: "Four of five forged owner keys control a rollup, its bridge and its verifier"
status: confirmed
severity: MEDIUM
justification: "Four forged owner keys act as the rollup's admin; the owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-28
block: 26726000
contract:
  address: "0x33c0b99f3210a9578d81d5b13dec03160f58ff11"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner for a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: "singleton"
  storage: "0x33c0b99f3210a9578d81d5b13dec03160f58ff11"
  slot: 0
  is: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  says: "the proxy runs the Safe 1.4.1 singleton"
  for: [what, evidence-1]
- id: "threshold"
  call: "0x33c0b99f3210a9578d81d5b13dec03160f58ff11"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner signatures are needed"
  for: [what, evidence-1, justification]
- id: "owners"
  call: "0x33c0b99f3210a9578d81d5b13dec03160f58ff11"
  fn: "getOwners()(address[])"
  is: ["0x1c07545a5ef140e2076d02a4a11cf0d7bb172523", "0x9ec3f0d76a6d3847d86374c791c6e170cad9518d", "0x6845b3a6b1b8071944d20a797d57f4c0b8e3f99b", "0x624cd730ee0f49c51a150b6e29ae833dfe2b0c9b", "0x9cdfcab50663169dcd99597815472e2494f09fa0"]
  says: "the five owners"
  for: [what, evidence-1]
- id: "code-1c07"
  code: "0x1c07545a5ef140e2076d02a4a11cf0d7bb172523"
  is: empty
  says: "owner 0x1c07545a has no code"
  for: [what, evidence-1]
- id: "nonce-1c07"
  nonce: "0x1c07545a5ef140e2076d02a4a11cf0d7bb172523"
  min: 27
  says: "it has sent transactions, so its public key is known"
  for: [what, notes]
- id: "code-9ec3"
  code: "0x9ec3f0d76a6d3847d86374c791c6e170cad9518d"
  is: empty
  says: "owner 0x9ec3f0d7 has no code"
  for: [what, evidence-1]
- id: "nonce-9ec3"
  nonce: "0x9ec3f0d76a6d3847d86374c791c6e170cad9518d"
  min: 143
  says: "it has sent transactions, so its public key is known"
  for: [what, notes]
- id: "code-6845"
  code: "0x6845b3a6b1b8071944d20a797d57f4c0b8e3f99b"
  is: empty
  says: "owner 0x6845b3a6 has no code"
  for: [what, evidence-1]
- id: "nonce-6845"
  nonce: "0x6845b3a6b1b8071944d20a797d57f4c0b8e3f99b"
  min: 381
  says: "it has sent transactions, so its public key is known"
  for: [what, notes]
- id: "code-624c"
  code: "0x624cd730ee0f49c51a150b6e29ae833dfe2b0c9b"
  is: empty
  says: "owner 0x624cd730 has no code"
  for: [what, evidence-1]
- id: "nonce-624c"
  nonce: "0x624cd730ee0f49c51a150b6e29ae833dfe2b0c9b"
  min: 31
  says: "it has sent transactions, so its public key is known"
  for: [what, notes]
- id: "code-9cdf"
  code: "0x9cdfcab50663169dcd99597815472e2494f09fa0"
  is: empty
  says: "owner 0x9cdfcab5 has no code"
  for: [what, evidence-1]
- id: "nonce-9cdf"
  nonce: "0x9cdfcab50663169dcd99597815472e2494f09fa0"
  is: 0
  says: "it has sent no transaction, but it has signed for the multisig"
  for: [notes]
- id: "guard"
  storage: "0x33c0b99f3210a9578d81d5b13dec03160f58ff11"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x0"
  says: "no transaction guard is set"
  for: [notes]
- id: "modules"
  call: "0x33c0b99f3210a9578d81d5b13dec03160f58ff11"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 10]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: "ecdsa"
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/Safe.sol"
  line: 329
  has: "currentOwner = ecrecover(dataHash, v, r, s);"
  says: "an owner's signature is recovered with ecrecover"
  for: [what, evidence-1, justification]
- id: "member"
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/Safe.sol"
  line: 331
  has: "owners[currentOwner] != address(0)"
  says: "the recovered address must be an owner"
  for: [what, evidence-1]
- id: "contract-owner"
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/Safe.sol"
  line: 315
  has: "ISignatureValidator(currentOwner).isValidSignature(data, contractSignature)"
  says: "a contract owner is asked through its own isValidSignature(bytes,bytes)"
  for: [justification, action, notes]
- id: "swap"
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/base/OwnerManager.sol"
  line: 99
  has: "function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized {"
  says: "the Safe itself can swap an owner"
  for: [justification, action, notes]
- id: "admin-verifier"
  call: "0xfdb04b67ecd8352ba3885f66fffddf1f5f25292f"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x33c0b99f3210a9578d81d5b13dec03160f58ff11"]
  is: true
  says: "it is the default admin of the rollup's NitroVerifier"
  for: [what, evidence-2, notes]
- id: "admin-rollup"
  call: "0x1cf53fd9cd0b713be29f2b41ca17a943f138727f"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x33c0b99f3210a9578d81d5b13dec03160f58ff11"]
  is: true
  says: "it is the rollup's default admin"
  for: [what, notes]
- id: "admin-bridge"
  call: "0x9cacf613fc29015893728563f423fd26dcdb8ddc"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x33c0b99f3210a9578d81d5b13dec03160f58ff11"]
  is: true
  says: "it is the default admin of the rollup's bridge"
  for: [what, notes]
- id: "forged"
  call: "0x33c0b99f3210a9578d81d5b13dec03160f58ff11"
  data: "0x6a761202000000000000000000000000fdb04b67ecd8352ba3885f66fffddf1f5f25292f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000442f2ff15d8ef080a880cc993d59a173671ed4d7390170750145f20a40ac3d6873cd70a643000000000000000000000000cccccccccccccccccccccccccccccccccccccccc000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104bd27f5674ae64490edbc44a2c401c680e3fdf6c574e8733b99f3e629da564e593b12a574843c0d5a5d7735e2282f6c47d51de9380acd2edb9298ae3d14f4ad991b791fd37fbd73f6b92ff8fcc5d2a17fd3793045627c71c4a8c02aa52c601fa4ba7743aec70a34d1eb95cf83b7e7f79a12bf5ebb31625aebaac47c6b4c013606dc1b15931faf0cad45abf17690f40a3f94db6292cba7cccb60b2a3723f5a43ce365577dcaede8a30dea5b6857b41529effd882b460680192439c700bd26a31ca11db1cd8aecc278754b315fc744933bff5cd6a5e643d56f93b70bf93afbd4a12a1eb38426b7665e81599f4257806c5bfca59ea108b88f54940bbedc0b8f56352dd3a3a1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x33c0b99f3210a9578d81d5b13dec03160f58ff11":
      stateDiff:
        "0xbe3d862406fec9b1374a91afe1402244c6a41dfbc8a67c6bbec5c015e4247d8f": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x83d0e68d0f278ae0fbc6024030c0a6317e4a110d29e2651b631c64e8f3e94c3c": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xb0337109f4e362652e051f6b8b730370c160f21d52fec6ad63052fa209679a08": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xe7051f022e64dbe0ec6e3995f9de2091091167f8b72bd42b4d7e8cdb9dfb8302": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys as owners, a transaction they signed gives a stranger the NitroVerifier's attester role"
  for: [what, evidence-2, justification]
- id: "forged-short"
  call: "0x33c0b99f3210a9578d81d5b13dec03160f58ff11"
  data: "0x6a761202000000000000000000000000fdb04b67ecd8352ba3885f66fffddf1f5f25292f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000442f2ff15d8ef080a880cc993d59a173671ed4d7390170750145f20a40ac3d6873cd70a643000000000000000000000000cccccccccccccccccccccccccccccccccccccccc0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3bd27f5674ae64490edbc44a2c401c680e3fdf6c574e8733b99f3e629da564e593b12a574843c0d5a5d7735e2282f6c47d51de9380acd2edb9298ae3d14f4ad991b791fd37fbd73f6b92ff8fcc5d2a17fd3793045627c71c4a8c02aa52c601fa4ba7743aec70a34d1eb95cf83b7e7f79a12bf5ebb31625aebaac47c6b4c013606dc1b15931faf0cad45abf17690f40a3f94db6292cba7cccb60b2a3723f5a43ce365577dcaede8a30dea5b6857b41529effd882b460680192439c700bd26a31ca11db1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x33c0b99f3210a9578d81d5b13dec03160f58ff11":
      stateDiff:
        "0xbe3d862406fec9b1374a91afe1402244c6a41dfbc8a67c6bbec5c015e4247d8f": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x83d0e68d0f278ae0fbc6024030c0a6317e4a110d29e2651b631c64e8f3e94c3c": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xb0337109f4e362652e051f6b8b730370c160f21d52fec6ad63052fa209679a08": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xe7051f022e64dbe0ec6e3995f9de2091091167f8b72bd42b4d7e8cdb9dfb8302": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "GS020"
  says: "with one signature fewer it is refused"
  for: [evidence-2, notes]
- id: "forged-real"
  call: "0x33c0b99f3210a9578d81d5b13dec03160f58ff11"
  data: "0x6a761202000000000000000000000000fdb04b67ecd8352ba3885f66fffddf1f5f25292f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000442f2ff15d8ef080a880cc993d59a173671ed4d7390170750145f20a40ac3d6873cd70a643000000000000000000000000cccccccccccccccccccccccccccccccccccccccc000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104bd27f5674ae64490edbc44a2c401c680e3fdf6c574e8733b99f3e629da564e593b12a574843c0d5a5d7735e2282f6c47d51de9380acd2edb9298ae3d14f4ad991b791fd37fbd73f6b92ff8fcc5d2a17fd3793045627c71c4a8c02aa52c601fa4ba7743aec70a34d1eb95cf83b7e7f79a12bf5ebb31625aebaac47c6b4c013606dc1b15931faf0cad45abf17690f40a3f94db6292cba7cccb60b2a3723f5a43ce365577dcaede8a30dea5b6857b41529effd882b460680192439c700bd26a31ca11db1cd8aecc278754b315fc744933bff5cd6a5e643d56f93b70bf93afbd4a12a1eb38426b7665e81599f4257806c5bfca59ea108b88f54940bbedc0b8f56352dd3a3a1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "GS026"
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: "signed-9cdf"
  call: "0x0000000000000000000000000000000000000001"
  data: "0xa1f09ae53cff86df2cdf7389d7db7001c9abedbc9ce2e1485fcc3416ee7379de000000000000000000000000000000000000000000000000000000000000001be62bc8db30afd4a22039b0645ba3a016a1b223ed7e0f1be9866310453943b7016876da387fc915bdca28504e867f5bde28ab714a1d1a85d2fed35a114efacf1f"
  is: "0x0000000000000000000000009cdfcab50663169dcd99597815472e2494f09fa0"
  says: "a signature in an executed transaction of this multisig recovers to 0x9cdfcab5, so its public key is known"
  for: [notes]
- id: "signed-tx-9cdf"
  tx: "0xb9711b22dd1e6fb7fb858b8dab1326fdaded989a5f3356e4b50684e805012c87"
  to: "0x33c0b99f3210a9578d81d5b13dec03160f58ff11"
  ok: true
  says: "the transaction that carries that signature"
  for: [notes]
- id: "grant-verifier"
  call: "0xfdb04b67ecd8352ba3885f66fffddf1f5f25292f"
  data: "0x2f2ff15d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000009999999999999999999999999999999999999999"
  from: "0x33c0b99f3210a9578d81d5b13dec03160f58ff11"
  is: "0x"
  says: "the Safe can give another account the proof verifier's admin role"
  for: [what, justification, notes]
- id: "grant-other-verifier"
  call: "0xfdb04b67ecd8352ba3885f66fffddf1f5f25292f"
  data: "0x2f2ff15d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000009999999999999999999999999999999999999999"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "0xe2517d3f"
  says: "another account cannot"
  for: [notes]
- id: "grant-rollup"
  call: "0x1cf53fd9cd0b713be29f2b41ca17a943f138727f"
  data: "0x2f2ff15d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000009999999999999999999999999999999999999999"
  from: "0x33c0b99f3210a9578d81d5b13dec03160f58ff11"
  is: "0x"
  says: "the Safe can give another account the rollup's admin role"
  for: [what, justification, notes]
- id: "grant-other-rollup"
  call: "0x1cf53fd9cd0b713be29f2b41ca17a943f138727f"
  data: "0x2f2ff15d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000009999999999999999999999999999999999999999"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "0xe2517d3f"
  says: "another account cannot"
  for: [notes]
- id: "grant-bridge"
  call: "0x9cacf613fc29015893728563f423fd26dcdb8ddc"
  data: "0x2f2ff15d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000009999999999999999999999999999999999999999"
  from: "0x33c0b99f3210a9578d81d5b13dec03160f58ff11"
  is: "0x"
  says: "the Safe can give another account the bridge's admin role"
  for: [what, justification, notes]
- id: "grant-other-bridge"
  call: "0x9cacf613fc29015893728563f423fd26dcdb8ddc"
  data: "0x2f2ff15d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000009999999999999999999999999999999999999999"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "0xe2517d3f"
  says: "another account cannot"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The bridge clause, the 23.28 ETH and the timelock sentence are gone; grant checks (Safe passes, a stranger reverts) back 'any account an admin of all three'; 33 checks ok; PQ-12 and MEDIUM hold"
  claims: "9abe45d32d5fccdff60fcd349ad4d219523b3205e23dd91d1abd9e389092c6c2"
related: []
---

## What happens

This 4-of-5 Safe is the admin of the Fluent rollup, its bridge and its proof verifier. All five owners are ECDSA keys. A quantum attacker who derives four of them can make any account an admin of all three.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner with ecrecover; four of five owners must sign, and all are ECDSA keys.
- In a simulation, four test keys as owners give a stranger the attester role of the [NitroVerifier](https://etherscan.io/address/0xfdb04b67ecd8352ba3885f66fffddf1f5f25292f#code); three are refused.

## Reviewer notes

### Mechanism

execTransaction (Safe.sol 1.4.1, line 172) calls checkSignatures, which needs 4 signatures. checkNSignatures takes the scheme from each signature: an owner contract is asked through isValidSignature(bytes,bytes) (315), an owner may approve on chain (321), otherwise ecrecover (325, 329). Four of the five owners have sent transactions, and one more signed for the multisig (signed-9cdf), so all five public keys are known.

The Safe holds nothing itself. What the bridge's admin can take from it isn't claimed here: the bridge's implementation is unverified.

Rated MEDIUM (exposure rubric, step 3) as one wallet: its owners can swap each key for a post-quantum signer contract by a transaction of the Safe (swapOwner), before the keys can be forged.

### Checks

- eth_getCode at block 26,726,000: 171 bytes
- Safe proxy: slot 0 at block 26,726,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,726,000: no answer
- Sourcify for 0x33c0b99f3210a9578d81d5b13dec03160f58ff11: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,726,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-28: scaffolded by tools/new_finding.py at block 26726000.
- 2026-12-28: judgment and checks written; found through cards whose fix rests on this multisig (#5908).
- 2026-12-28: which owners' public keys are known restated from the transactions they sent or signed.
- 2026-12-28: what the admin role reaches in the bridge taken out, a run per contract added (#5998).
