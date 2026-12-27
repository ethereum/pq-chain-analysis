---
id: oxideportal-6d5cddb8-enclave-key
format: 2
title: Oxide DAI portal checks one enclave's ECDSA key beside a rollup proof
status: confirmed
severity: MEDIUM
justification: A forged enclave key and a forged BN254 rollup proof pay out the escrow; nothing can change either check.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x6d5cddb84644079f168e258d658eb5ddaf96bc7b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x6d5cddb84644079f168e258d658eb5ddaf96bc7b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Tell users not to deposit here, and deploy a portal that checks post-quantum enclave signatures.
evidence_level: bytecode
checks:
- id: ecdsa-w
  source: "0x7efe539d2b317f1bc206dc0913253f6cb9a8ecc6"
  file: src/core/OxidePortal.sol
  lines:
  - 787
  - 788
  has: address signer = ECDSA.recover(finalDigest, _teeSignature); _assertTeeActive(signer);
  says: the withdrawal finalization signature is recovered with ECDSA and must be a registered enclave key
  for:
  - what
  - evidence-1
  - justification
- id: active
  source: "0x7efe539d2b317f1bc206dc0913253f6cb9a8ecc6"
  file: src/core/OxidePortal.sol
  line: 750
  has: require($teeBindings[_tee].pcr0Hash != bytes32(0), Errors.OxidePortal__UnregisteredTEE());
  says: a recovered address counts only if it has a stored enclave binding
  for:
  - what
  - evidence-1
- id: pay-w
  source: "0x7efe539d2b317f1bc206dc0913253f6cb9a8ecc6"
  file: src/core/OxidePortal.sol
  lines:
  - 324
  - 334
  has: UNDERLYING.safeTransfer(_args.content.recipient, recipientAmount);
  says: withdraw checks the enclave signature, then pays the recipient
  for:
  - what
  - evidence-2
  - justification
- id: refund-dep
  source: "0x7efe539d2b317f1bc206dc0913253f6cb9a8ecc6"
  file: src/core/OxidePortal.sol
  line: 492
  has: address signer = ECDSA.recover(finalDigest, _args.teeSignature);
  says: the frozen-deposit refund recovers an enclave signature with ECDSA
  for:
  - notes
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  is: 0
  says: the portal holds no DAI
  for:
  - what
  - evidence-2
- id: cached
  storage: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  slot: 1
  is: '50000000000000000000000'
  says: the cached allowance still equals the global limit set at deployment
  for:
  - notes
- id: deposit-from
  source: "0x7efe539d2b317f1bc206dc0913253f6cb9a8ecc6"
  file: src/core/OxidePortal.sol
  line: 278
  has: UNDERLYING.safeTransferFrom(msg.sender, address(this), _amount);
  says: the escrow is the depositors' own DAI
  for:
  - whose
  - evidence-2
  - action
- id: owner
  call: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: ownership is renounced
  for:
  - evidence-3
  - justification
  - action
- id: approve
  source: "0x7efe539d2b317f1bc206dc0913253f6cb9a8ecc6"
  file: src/core/OxidePortal.sol
  line: 144
  has: function approveTeePcr0(bytes32 _pcr0Hash) external override(IOxidePortal) onlyOwner {
  says: only the owner approves an enclave image
  for:
  - evidence-3
- id: register
  source: "0x7efe539d2b317f1bc206dc0913253f6cb9a8ecc6"
  file: src/core/lib/TEERegistrationLib.sol
  line: 288
  has: require(_approvedPcr0[pcr0Hash], Errors.TEERegistration__UnapprovedTEEPcr0(pcr0Hash));
  says: a new key registers when its attestation shows an approved image
  for:
  - evidence-3
  - notes
- id: tee1
  call: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  fn: isTeeActive(address)(bool)
  args:
  - '0x4c7bf4ce5e1aa5b120ce212ff1727bb367af9979'
  is: true
  says: the first enclave key is active
  for:
  - what
  - evidence-1
- id: tee2
  call: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  fn: isTeeActive(address)(bool)
  args:
  - '0xa0068a6cd96e50c5ade1ee018eddc79a35a6757d'
  is: true
  says: the second enclave key is active
  for:
  - what
  - notes
- id: frozen
  call: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  fn: $frozen()(bool)
  is: false
  says: the portal is not frozen
  for:
  - notes
- id: outbox
  source: "0x7efe539d2b317f1bc206dc0913253f6cb9a8ecc6"
  file: src/core/OxidePortal.sol
  line: 321
  has: OUTBOX.consume(message, Epoch.wrap(_args.epochNumber), _args.numCheckpointsInEpoch, _args.leafIndex, _args.path);
  says: a withdrawal also consumes a rollup message from a proven epoch
  for:
  - what
  - evidence-2
  - justification
- id: refundproof
  source: "0x7efe539d2b317f1bc206dc0913253f6cb9a8ecc6"
  file: src/core/OxidePortal.sol
  line: 496
  has: FROZEN_DEPOSIT_REFUND_VERIFIER.verify(_args.proof, publicInputs),
  says: a refund also needs a proof the verifier accepts
  for:
  - what
  - notes
- id: underlying
  call: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  fn: UNDERLYING()(address)
  is: '0x6b175474e89094c44da98b954eedeac495271d0f'
  says: the token the portal escrows is DAI
  for:
  - what
  - evidence-2
- id: limit
  call: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  fn: GLOBAL_LIMIT()(uint256)
  is: '50000000000000000000000'
  says: the global limit is the value the cached allowance still holds, so no deposit has used any of it
  for:
  - what
  - notes
- id: markusage
  source: "0x7efe539d2b317f1bc206dc0913253f6cb9a8ecc6"
  file: src/core/Caps.sol
  line: 34
  has: $cachedAvailable = available - _amount;
  says: every deposit lowers the cached allowance below the limit
  for:
  - what
  - notes
- id: initialized
  call: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  fn: $initialized()(bool)
  is: true
  says: the portal is initialized, so deposits and withdrawals can run
  for:
  - what
  - notes
- id: rollup
  call: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  fn: ROLLUP()(address)
  is: '0x91ff8bbd8ebb07893010d50a48a1609e5ebd8e34'
  says: the portal reads proven checkpoints from this rollup
  for:
  - what
  - evidence-3
  - justification
- id: epoch-verifier
  call: '0x91ff8bbd8ebb07893010d50a48a1609e5ebd8e34'
  fn: getEpochProofVerifier()(address)
  is: '0x098f47c00f4df22a8030746eb11378236c24b4bc'
  says: the rollup checks its epoch proofs with this verifier
  for:
  - what
  - evidence-3
  - justification
- id: bn254
  bytecode: '0x098f47c00f4df22a8030746eb11378236c24b4bc'
  has: 30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001
  says: the verifier embeds the BN254 scalar field modulus, so the rollup proof is a BN254 SNARK
  for:
  - what
  - evidence-3
  - justification
- id: verifier-fixed
  source: '0x91ff8bbd8ebb07893010d50a48a1609e5ebd8e34'
  file: src/core/RollupCore.sol
  line: 619
  has: rollupStore.config.epochProofVerifier = _epochProofVerifier;
  says: the rollup writes its proof verifier in _initializeStore, which its constructor calls
  for:
  - justification
  - notes
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000006d5cddb84644079f168e258d658eb5ddaf96bc7b000000000000000000000000000000000000000000000000000000000000038500000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000488000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000005cd0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000076c000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000007930000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000088600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000b170000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000111f000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000013f000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001de7000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000022340000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000265300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002d080000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000317c0000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x9501d3c209623ae75d5efdc7f261ca08a7e86a2e226e105ebb654570b488d7ea"
  says: "this contract's code, its 14 immutable words zeroed, hashes to this"
  for: [action, evidence-1, evidence-2, evidence-3, justification, notes, what, whose]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000007efe539d2b317f1bc206dc0913253f6cb9a8ecc6000000000000000000000000000000000000000000000000000000000000038500000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000488000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000005cd0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000076c000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000007930000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000088600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000b170000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000111f000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000013f000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001de7000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000022340000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000265300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002d080000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000317c0000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x9501d3c209623ae75d5efdc7f261ca08a7e86a2e226e105ebb654570b488d7ea"
  says: "so does the code of the contract the source lines are read at: the same code but for that"
  for: [action, evidence-1, evidence-2, evidence-3, justification, notes, what, whose]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2637f-c709-71e5-91c0-11c8f64aabde, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw needs an ECDSA enclave signature (794-795) and OUTBOX.consume of a proven epoch (326); the rollup's verifier holds the BN254 modulus; owner is zero; initialized and not frozen, so live"
  claims: "515e286ac2ae558f5f0bc650bd95507d9f70b168cd8a5703fb83671a7753cd0f"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim and check holds; the local read (Routescan) serves the Similar-Match twin and disagrees on name and code; Etherscan's page shows a Similar Match, which settles code: bytecode."
  claims: "1a06ff4e1583cf0b817353395e6385461f23a87d263f32e9bef95ce48d9004fd"
related: []
---

## What happens

This portal escrows users' DAI and pays a withdrawal when a registered enclave key signs it with ECDSA and the rollup's outbox holds a matching proven message. The rollup's proof is a BN254 proof, so a quantum attacker forges both. The portal holds no DAI and has never taken a deposit.

## Evidence

- [_validateWithdrawalTeeSignature](https://etherscan.io/address/0x7efe539d2b317f1bc206dc0913253f6cb9a8ecc6#code) recovers the signature with ECDSA and accepts any registered enclave key.
- [withdraw](https://etherscan.io/address/0x7efe539d2b317f1bc206dc0913253f6cb9a8ecc6#code) also consumes a message of a proven rollup epoch, then pays DAI; deposits are users' DAI, and it holds none today.
- [Ownership](https://etherscan.io/address/0x6d5cddb84644079f168e258d658eb5ddaf96bc7b#readContract) is renounced and there is no upgrade; the rollup's [proof verifier](https://etherscan.io/address/0x098f47c00f4df22a8030746eb11378236c24b4bc#code) uses BN254.

## Reviewer notes

### Mechanism

withdraw (301) checks a proven checkpoint (321), then _validateWithdrawalTeeSignature recovers the finalization digest with OpenZeppelin ECDSA and requires a stored enclave binding (757), then requires OUTBOX.consume of the L2-to-L1 message for a proven epoch (326) before it pays DAI to the recipient. The refund paths, open once frozen, recover the same way (498, 586) and each also requires a proof verifier to accept (448, 502, 553). So the enclave key is one of two factors, and the other does not hold against the same attacker: a checkpoint is proven by the rollup's epoch proof (ROLLUP 0x91ff8bbd, getEpochProofVerifier 0x098f47c0), and that verifier embeds the BN254 scalar field modulus, so a quantum computer forges the proof too and the enclave key is then the only check left, as on the confirmed card oxideportal-cb99c58f-tee-nitro-attestation. ROLLUP is an immutable of the portal, and the rollup writes its verifier only at construction (RollupCore.sol 619), so neither check can be replaced here. Two keys are registered; registerTee adds keys for an approved image, and approveTeePcr0 is onlyOwner with ownership renounced. The portal is initialized and not frozen, so the signed path is live; it holds no DAI, and its cached allowance equals the global limit, which every deposit lowers, so it has never taken a deposit. Rated MEDIUM (exposure rubric, step 3): nothing can change either check (ownership renounced, no upgrade), so the fix is a new portal that users move to. Not LOW: that row needs that nothing can be taken through the check, and here the second factor falls to the same attacker.

### Checks

- eth_getCode at block 26,600,000: 20,286 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,600,000: no answer
- Etherscan shows source for 0x6d5cddb84644079f168e258d658eb5ddaf96bc7b only as a Similar Match of 0x7efe539d2b317f1bc206dc0913253f6cb9a8ecc6 (OxidePortal), which is verified. The two codes are the same but for immutable words (`same-code`, `same-code-twin`), so the source lines are read there.
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Checks taken over from the migration notice on the same address, re-read at block 26,600,000.
- Project left empty: no check names the team.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: second reader (task #1578): every payout also needs the outbox or a refund proof; text corrected, kept a candidate with the rating question.
- 2026-12-11: third reader (task #1694): the second factor is the rollup's BN254 epoch proof, which the same attacker forges, so the entry stands and MEDIUM is kept; question closed.
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.
