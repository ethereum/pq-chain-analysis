---
id: tinfunreserve-e87753eb-rotate-signer-before-migrating
format: 2
title: TinfunReserve refunds stop if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner Safe can replace the key with setSigner
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe87753eb91d6a61ea342bb9044a97764366cc7b2'
  name: TinfunReserve
  code: verified
  code_url: https://etherscan.io/address/0x289656792b971ee0e81d467316f0849d8f74ba44#code
  proxy_of: '0x289656792b971ee0e81d467316f0849d8f74ba44'
  copies: 2
  family: 4cb5058003dc9de76480e59b6a0c4ea1
  upgradeable: 'yes'
  admin: '0xf62fba16e30f51d3a1adda73dc81f4a75ac2e991'
value:
  usd: 162771
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner Safe replace the signer with setSigner, and the guardian with setGuardian, before either
  key's account takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0xe87753eb91d6a61ea342bb9044a97764366cc7b2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000289656792b971ee0e81d467316f0849d8f74ba44'
  says: the proxy runs the TinfunReserve implementation
  for:
  - notes
- id: refund
  source: '0x289656792b971ee0e81d467316f0849d8f74ba44'
  file: src/TinfunReserve.sol
  lines:
  - 156
  - 169
  has: _verifyProof(signer, _guest, _refundAmount, _nonce, _signature);
  says: refund checks a signature of the stored signer over the guest and amount
  for:
  - evidence-1
  - what
  - whose
- id: pay
  source: '0x289656792b971ee0e81d467316f0849d8f74ba44'
  file: src/TinfunReserve.sol
  lines:
  - 267
  - 276
  has: _transfer(_guest, _amount);
  says: a refund sends the ETH to the guest
  for:
  - evidence-1
  - what
  - whose
- id: recover
  source: '0x289656792b971ee0e81d467316f0849d8f74ba44'
  file: src/TinfunReserve.sol
  line: 293
  has: address recoveredSigner = ethSignedMessageHash.recover(_signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x289656792b971ee0e81d467316f0849d8f74ba44'
  file: src/TinfunReserve.sol
  lines:
  - 294
  - 296
  has: if (recoveredSigner != _signer) {
  says: the recovered address must equal the stored key
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x289656792b971ee0e81d467316f0849d8f74ba44'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 selector, so a signer with code is never asked
  for:
  - what
- id: setsigner
  source: '0x289656792b971ee0e81d467316f0849d8f74ba44'
  file: src/TinfunReserve.sol
  lines:
  - 174
  - 177
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner replaces the signer with setSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setguardian
  source: '0x289656792b971ee0e81d467316f0849d8f74ba44'
  file: src/TinfunReserve.sol
  lines:
  - 218
  - 221
  has: function setGuardian(address _guardian) external onlyOwner {
  says: the owner replaces the guardian with setGuardian
  for:
  - action
- id: owner
  call: '0xe87753eb91d6a61ea342bb9044a97764366cc7b2'
  fn: owner()(address)
  is: '0x6650dc11f439f14d4dfbea75233bd9b0099a0647'
  says: the owner is the Safe 0x6650...0647
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsigner-ok
  call: '0xe87753eb91d6a61ea342bb9044a97764366cc7b2'
  fn: setSigner(address)()
  args:
  - '0x678cc9bcaeac6cf4173f4dcc15642436117c3ebb'
  from: '0x6650dc11f439f14d4dfbea75233bd9b0099a0647'
  is: ''
  says: a setSigner call from the owner Safe goes through at the block
  for:
  - action
  - justification
  - what
- id: setguardian-ok
  call: '0xe87753eb91d6a61ea342bb9044a97764366cc7b2'
  fn: setGuardian(address)()
  args:
  - '0x605b4eedf6d496f500fd5cb937029f3be3d3fc4a'
  from: '0x6650dc11f439f14d4dfbea75233bd9b0099a0647'
  is: ''
  says: a setGuardian call from the owner Safe goes through at the block
  for:
  - action
- id: setsigner-no
  call: '0xe87753eb91d6a61ea342bb9044a97764366cc7b2'
  fn: setSigner(address)()
  args:
  - '0x678cc9bcaeac6cf4173f4dcc15642436117c3ebb'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: another caller cannot replace the signer
  for:
  - evidence-1
- id: safe-threshold
  call: '0x6650dc11f439f14d4dfbea75233bd9b0099a0647'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner Safe needs two owner approvals
  for:
  - action
  - evidence-2
  - justification
- id: safe-owners
  call: '0x6650dc11f439f14d4dfbea75233bd9b0099a0647'
  fn: getOwners()(address[])
  is:
  - '0x1bbce21df61ac793f86bac99551a1c723bf80793'
  - '0x8cff30287f76509d2eca72b5a52b44c0405a0dda'
  - '0x895a3c046f3912df03b7ae651c19b83a00c34f94'
  says: the owner Safe has three owners
  for:
  - evidence-2
- id: safe-nonce
  call: '0x6650dc11f439f14d4dfbea75233bd9b0099a0647'
  fn: nonce()(uint256)
  is: '19'
  says: the owner Safe has run 19 Safe transactions, so it is live
  for:
  - action
- id: signer
  call: '0xe87753eb91d6a61ea342bb9044a97764366cc7b2'
  fn: signer()(address)
  is: '0x678cc9bcaeac6cf4173f4dcc15642436117c3ebb'
  says: the stored signer at the block
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x678cc9bcaeac6cf4173f4dcc15642436117c3ebb'
  is: empty
  says: the signer has no code
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0x678cc9bcaeac6cf4173f4dcc15642436117c3ebb'
  is: 0
  says: the signer has nonce 0
  for:
  - evidence-2
- id: guardian
  call: '0xe87753eb91d6a61ea342bb9044a97764366cc7b2'
  fn: guardian()(address)
  is: '0x605b4eedf6d496f500fd5cb937029f3be3d3fc4a'
  says: the stored guardian at the block
  for:
  - notes
- id: guardian-code
  code: '0x605b4eedf6d496f500fd5cb937029f3be3d3fc4a'
  is: empty
  says: the guardian has no code
  for:
  - notes
- id: stage
  call: '0xe87753eb91d6a61ea342bb9044a97764366cc7b2'
  fn: reserveStage()(uint8)
  is: '2'
  says: the stage is Refund
  for:
  - what
- id: withdrawn
  call: '0xe87753eb91d6a61ea342bb9044a97764366cc7b2'
  fn: withdrawStatus()(bool)
  is: 'true'
  says: the owner's withdraw to the vault already ran
  for:
  - whose
- id: withdraw-once
  source: '0x289656792b971ee0e81d467316f0849d8f74ba44'
  file: src/TinfunReserve.sol
  lines:
  - 235
  - 244
  has: if (withdrawStatus) revert AlreadyWithdrawn();
  says: withdraw runs only once
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe87753eb91d6a61ea342bb9044a97764366cc7b2'
  is: '90200000000000000000'
  says: the proxy holds 90.2 ETH
  for:
  - what
  - whose
- id: last-refund-tx
  tx: '0x653b908d0396cbf31a164e04305f950ff3198a7b1992decd75ca32101094918e'
  to: '0xe87753eb91d6a61ea342bb9044a97764366cc7b2'
  ok: true
  says: a refund transaction to this proxy succeeded
  for:
  - evidence-3
- id: last-refund-log
  logs: '0xe87753eb91d6a61ea342bb9044a97764366cc7b2'
  topic: '0xd7dee2702d63ad89917b6a4da9981c90c4d24f8c2bdfd64c604ecae57d8d0651'
  from: 24315504
  to: 24315504
  count: 1
  has: 02c68af0bb140000
  says: a Refunded event of 0.2 ETH in block 24,315,504
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e87753eb, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TinfunReserve proxy (impl 0x2896...ba44) in its Refund stage: a refund pays a guest (EOA caller,
    full-gas call) only on an ECDSA signature from the stored signer 0x678c...3ebb (no code, nonce 0); no ERC-1271.
    The owner 2-of-3 Safe 0x6650...0647 (nonce 19) can setSigner (simulated) and owns the ProxyAdmin. The owner''s
    one-time withdraw already ran; the 90.2 ETH left is guests''. Not PQ-15 (no one acts on a voucher irreversibly).
    Last refund at 24,315,504; none since per a refuter''s scan. Re-rated LOW -> INFORMATIONAL PQ-17, liveness.
    Refuter agreed with no objection.'
related: []
---

## What happens

This proxy holds 90.2 ETH from a public sale, now in its refund stage. A refund to a guest needs a signature that recovers by ECDSA to the stored signer. If the signer's account takes real code, refunds stop until the owner Safe replaces the key; an EIP-7702 delegation keeps working.

## Evidence

- [refund](https://etherscan.io/address/0x289656792b971ee0e81d467316f0849d8f74ba44#code) pays a guest only on a signature that recovers by ECDSA to the stored signer; setSigner is owner-only.
- The signer [0x678cc9bcaeac6cf4173f4dcc15642436117c3ebb](https://etherscan.io/address/0x678cc9bcaeac6cf4173f4dcc15642436117c3ebb) has no code and has nonce 0; the owner is a Safe with 2 of 3 owners.
- [A refund](https://etherscan.io/tx/0x653b908d0396cbf31a164e04305f950ff3198a7b1992decd75ca32101094918e) of 0.2 ETH to a guest went through in block 24,315,504.

## Reviewer notes

### Mechanism

The proxy (EIP-1967, admin 0xf62fba16e30f51d3a1adda73dc81f4a75ac2e991, a ProxyAdmin whose owner is the same Safe) runs TinfunReserve 0x289656792b971ee0e81d467316f0849d8f74ba44. refund (lines 156-169) is open to any caller that is tx.origin, requires reserveStage Refund (2 at the block), that the guest was not refunded and that the amount is at most depositBalances[guest]; _verifyProof (278-297) marks the nonce used, recovers the eth_sign hash of (guest, amount, nonce) with ECDSAUpgradeable.recover and requires it to equal the stored signer; _refund then sends the ETH to the guest with a full-gas call (267-276). publicReserve (131-145) checks the guardian key the same way and whitelistReserve (108-121) the signer key, both only in the Reserve stage. setSigner (174-177) and setGuardian (218-221) are onlyOwner; the owner is the Safe 0x6650dc11f439f14d4dfbea75233bd9b0099a0647 (VERSION 1.3.0, threshold 2 of 3, Safe nonce 19). withdraw (235-244) already ran (withdrawStatus true) and cannot run again, so the 90.2 ETH leaves only through signed refunds or an upgrade by the ProxyAdmin's owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _verifyProof calls only ECDSAUpgradeable.recover, and the implementation's code holds no 0x1626ba7e selector.
- Ruled out: a direct path for the same act: the signer cannot refund a guest without its signature, and the owner's withdraw already ran (withdrawStatus true), so the signature gates the guests' refunds, not the signer's own act.
- Ruled out: keys already affected: the signer 0x678cc9bc...3ebb and the guardian 0x605b4eed...fc4a have no code and nonce 0 at the block.
- Ruled out: a path closed for good: the stage is Refund and the owner Safe (Safe nonce 19) can still change the stage and both keys.
- Ruled out: a failure with nobody migrating: the recovery gets all remaining gas and refunds send ETH with a full-gas call, so nothing fails under the change by itself; the dossier lists no replays.
- Ruled out: copies: the family's other address is the implementation 0x289656792b971ee0e81d467316f0849d8f74ba44, used through this proxy; the dossier lists no other copies.
- Ruled out: the earlier card tinfunreserve-e87753eb-rotate-signer-before-migrating rated this LOW; by the rules a key holder that must move its own account to code first makes it a migration notice, INFORMATIONAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
