---
id: registrationcontroller-45f626e2-rotate-signer-before-migrating
format: 2
title: Oxide registration terms signer must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed terms stop if the domain owner's account takes real code; the registry owner can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x45f626e2a4d63232677c96b163ac46e20514a915'
  name: RegistrationController
  code: verified
  code_url: https://etherscan.io/address/0x45f626e2a4d63232677c96b163ac46e20514a915#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 64
impact: liveness
action: Replace the domain owner key with updateDomainOwner before 0x7680...1ee1 takes real code; the registry owner
  can call it.
evidence_level: source
checks:
- id: recover
  source: '0x45f626e2a4d63232677c96b163ac46e20514a915'
  file: src/periphery/RegistrationController.sol
  line: 238
  has: if (ECDSA.recover(_hashTypedDataV4(structHash), terms.signature) != NAME_REGISTRY.domainOwner()) {
  says: terms signatures are recovered with ECDSA and must equal the registry's domain owner
  for:
  - evidence-1
  - justification
  - what
- id: optional
  source: '0x45f626e2a4d63232677c96b163ac46e20514a915'
  file: src/periphery/RegistrationController.sol
  line: 231
  has: if (terms.signature.length == 0) return false;
  says: a registration without a terms signature skips the check
  for:
  - what
- id: domowner
  call: '0xa9863b8f573d62377d987ccb9af6e0000f99d14a'
  fn: domainOwner()(address)
  is: '0x768001056e4d89fd45bf74df3d91809f9beb1ee1'
  says: the registry's domain owner is 0x7680...1ee1
  for:
  - evidence-1
  - what
- id: domcode
  code: '0x768001056e4d89fd45bf74df3d91809f9beb1ee1'
  is: empty
  says: the domain owner is an account with no code, so it signs here today
  for:
  - justification
  - what
- id: owner
  call: '0xa9863b8f573d62377d987ccb9af6e0000f99d14a'
  fn: owner()(address)
  is: '0x8c5EE3f90cA6D24eD2e2c1817f0caEE89e521601'
  says: the registry owner is 0x8c5e...1601
  for:
  - action
  - what
- id: ownercode
  code: '0x8c5ee3f90ca6d24ed2e2c1817f0caee89e521601'
  is: empty
  says: the registry owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0x8c5ee3f90ca6d24ed2e2c1817f0caee89e521601'
  is: 673
  says: the registry owner has sent 673 transactions, so its key is live
  for:
  - action
- id: bootstrap
  source: '0x45f626e2a4d63232677c96b163ac46e20514a915'
  file: src/periphery/OxideAccount.sol
  line: 95
  has: (address recovered,,) = ECDSA.tryRecover(hash, signature);
  says: the new account checks its own bootstrap owner's ECDSA signature when no R1 key is installed
  for:
  - notes
- id: setowner
  call: '0xa9863b8f573d62377d987ccb9af6e0000f99d14a'
  fn: updateDomainOwner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x8c5EE3f90cA6D24eD2e2c1817f0caEE89e521601'
  is: ''
  says: the registry owner can replace the domain owner key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setother
  call: '0xa9863b8f573d62377d987ccb9af6e0000f99d14a'
  fn: updateDomainOwner(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa70000000000000000000000001111111111111111111111111111111111111111'
  says: any other caller is refused as not the owner
  for:
  - action
  - justification
  - what
- id: controller
  call: '0xa9863b8f573d62377d987ccb9af6e0000f99d14a'
  fn: registrationController()(address)
  is: '0xeC4DDC3B27fFfc9593eE63085CbF05BfFAB6be37'
  says: the registry names another registration controller at the block
  for:
  - evidence-2
  - what
- id: retired
  call: '0xa9863b8f573d62377d987ccb9af6e0000f99d14a'
  fn: claimName(bytes32,address,(uint256,uint256,bytes))()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - - 18446744073709551615
    - 18446744073709551615
    - 0x
  from: '0x45f626e2a4d63232677c96b163ac46e20514a915'
  reverts_with: '0x3f20b00200000000000000000000000045f626e2a4d63232677c96b163ac46e20514a915'
  says: a name claim from this controller is refused as not the registry's controller
  for:
  - evidence-2
  - what
- id: reassign
  call: '0xa9863b8f573d62377d987ccb9af6e0000f99d14a'
  fn: updateRegistrationController(address)()
  args:
  - '0x45f626e2a4d63232677c96b163ac46e20514a915'
  from: '0x8c5EE3f90cA6D24eD2e2c1817f0caEE89e521601'
  is: ''
  says: the registry owner can point the registry back to this controller
  for:
  - what
- id: sipa
  call: '0x186c20f0f294378e1deca7419c667e44c73e992c'
  fn: sipaIntentOf(address)(uint8)
  args:
  - '0xebcb60d326b76303117b140d16010549cf6e68ec'
  is: 2
  says: a registration SIPA of the factory exists, so the caller guard is open
  for:
  - notes
- id: table
  call: '0x186c20f0f294378e1deca7419c667e44c73e992c'
  fn: approvedTable(address)(bool)
  args:
  - '0xFf839a8Be7c90c804F42563f352324cEBcDfe41C'
  is: true
  says: the table that SIPA routes through is approved by the factory
  for:
  - notes
- id: claimsig
  call: '0xa9863b8f573d62377d987ccb9af6e0000f99d14a'
  data: '0x294aa9de000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000ffffffffffffffff00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x45f626e2a4d63232677c96b163ac46e20514a915'
  override:
    '0xa9863b8f573d62377d987ccb9af6e0000f99d14a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x00000000000000000000000045f626e2a4d63232677c96b163ac46e20514a915'
  reverts_with: '0xfce698f7'
  says: with the registry pointed here, an empty name-claim signature is refused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-45f626e2, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RegistrationController 0x45f626e2, verified source read at the block: its custom fee terms need
    an ECDSA signature from the name registry''s domain owner, and the registry owner can replace that key, so a
    key whose account takes real code can be rotated first. The registry points at another controller (0xec4ddc3b)
    at the block, so this controller is dormant; the card says so and names updateRegistrationController, callable
    by the registry owner 0x8c5e, as the way back. The dossier''s replay is not cited because the same transaction
    also has the registry check the same owner, and the card does not claim unsigned registration survives (the
    registry''s name claim refuses an empty signature). PQ-17 migration notice, INFORMATIONAL rather than the study''s
    LOW. The refuter read the card cold and agreed with no objection. Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the fee terms need the registry domain owner's ECDSA signature, the registry owner can replace that key, and the controller is dormant with updateRegistrationController named as the way back."
  claims: "3c0302ef7aa98e7ade60642c91449e005d86fb12460a1c637ddbd67b866675f5"
related: []
---

## What happens

Registration accepts custom fee terms signed by the name registry's domain owner, recovered with ECDSA. If that account takes real code, signed terms are refused; the registry owner can replace it first. The registry points at another controller now; this one is dormant until the owner points back.

## Evidence

- [RegistrationController](https://etherscan.io/address/0x45f626e2a4d63232677c96b163ac46e20514a915#code) recovers the terms signature with plain ECDSA and requires the registry's domain owner; the registry owner can replace that key.
- [NameRegistry](https://etherscan.io/address/0xa9863b8f573d62377d987ccb9af6e0000f99d14a#code) names another registration controller now, and a name claim from this one is refused.

## Reviewer notes

### Mechanism

_consumeSignedTermsIfPresent (RegistrationController.sol 227-245) returns false when the terms carry no signature, so the default fee applies; otherwise it checks the deadline and the nonce, then requires ECDSA.recover of the EIP-712 terms hash to equal NAME_REGISTRY.domainOwner() (line 238) and marks the nonce used. No ERC-1271 path exists for that key. The key is the NameRegistry's domainOwner, 0x7680...1ee1 at the block, an account with no code; the registry owner 0x8c5e...1601 can replace it with updateDomainOwner, and other callers revert 0x118cdaa7. register first requires the caller to be a registration SIPA of the factory (lines 217-225); one exists (0xebcb..., intent 2, its table approved), so that guard is open. The registry's registrationController is 0xec4ddc3b at the block and claimName from this controller reverts 0x3f20b002, so the path is dormant; the registry owner can point it back with updateRegistrationController. The EIP-712 domain is "Oxide RegistrationController" (line 61).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for the domain owner: none; line 238 compares ECDSA.recover only, and the contract has no other recovery.
- Ruled out: The R1 key install in the same call (lines 154-163) is a user operation whose signature the new account checks against its own bootstrap owner with ECDSA (OxideAccount line 95), a different key from the domain owner; this card judges the domain owner's key only.
- Ruled out: A direct call that applies the terms without that key: none in this contract; the key is replaced only by the registry owner (updateDomainOwner succeeds from 0x8c5e..., reverts 0x118cdaa7 from another caller).
- Ruled out: The dossier's replay of a real registration (0xb7bc0ee5...) reverts when the signer has code, but the same transaction has the registry check a signature from the same domain owner when the name is claimed, so it does not isolate this contract's check; the card rests on source.
- Ruled out: That a registration without signed terms survives the key migrating: not claimed here. The registry's name claim checks a signature too: with the registry pointed back to this controller and a future deadline, an empty signature reverts 0xfce698f7.
- Ruled out: Fixed gas: no constant is forwarded to the recovery; line 238 calls ECDSA.recover with all gas, so this is not a fixed-gas finding.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
