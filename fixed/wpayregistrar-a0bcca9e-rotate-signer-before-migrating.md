---
id: wpayregistrar-a0bcca9e-rotate-signer-before-migrating
format: 2
title: 'WPayRegistrar: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Promote is shut at the block (no ENS approval). The name owner can approve it; then a signer with code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa0bcca9e16ad2c8b4743e021d1d035db3cef5ed8'
  name: WPayRegistrar
  code: verified
  code_url: https://etherscan.io/address/0xa0bcca9e16ad2c8b4743e021d1d035db3cef5ed8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0104c88ea4f55c26df89f5cd3ec62f3c8288d69b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setTrustedSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa0bcca9e16ad2c8b4743e021d1d035db3cef5ed8'
  file: src/WPayRegistrar.sol
  line: 119
  has: address recovered = ECDSA.recover(_hashVoucher(v), signature);
  says: promote recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa0bcca9e16ad2c8b4743e021d1d035db3cef5ed8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa0bcca9e16ad2c8b4743e021d1d035db3cef5ed8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xa0bcca9e16ad2c8b4743e021d1d035db3cef5ed8'
  file: src/WPayRegistrar.sol
  line: 120
  has: if (recovered != trustedSigner) revert UntrustedSigner(recovered);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xa0bcca9e16ad2c8b4743e021d1d035db3cef5ed8'
  file: src/WPayRegistrar.sol
  line: 224
  has: function setTrustedSigner
  says: setTrustedSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa0bcca9e16ad2c8b4743e021d1d035db3cef5ed8'
  fn: trustedSigner()(address)
  is: '0x6096a61cc368a34f2b68b2cbe48fb12c6f7b38e0'
  says: The signer it keeps in storage is 0x6096a61cc368a34f2b68b2cbe48fb12c6f7b38e0 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x6096a61cc368a34f2b68b2cbe48fb12c6f7b38e0'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: approval-condition
  source: '0xa0bcca9e16ad2c8b4743e021d1d035db3cef5ed8'
  file: src/WPayRegistrar.sol
  line: 133
  has: if (!ens.isApprovedForAll(ens.owner(parentNode), address(this))) revert RegistrarNotApproved();
  says: promote reverts unless the owner of the parent name has approved the registrar in the ENS registry
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: ens
  call: '0xa0bcca9e16ad2c8b4743e021d1d035db3cef5ed8'
  fn: ens()(address)
  is: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  says: the registrar's ENS registry
  for:
  - what
  - notes
- id: parent-node
  call: '0xa0bcca9e16ad2c8b4743e021d1d035db3cef5ed8'
  fn: parentNode()(bytes32)
  is: '0xd61457453f73762aa01dc8c3684a566d0ff34e1c06d3fca643059ca6b09a369c'
  says: the parent name the registrar creates subnames under
  for:
  - what
  - notes
- id: parent-owner
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: owner(bytes32)(address)
  args: ['0xd61457453f73762aa01dc8c3684a566d0ff34e1c06d3fca643059ca6b09a369c']
  is: '0xd7dcaa2ff6feb11b1dfc1f47be9bbab220eb31d9'
  says: the parent name is owned by 0xd7dc…31d9 at the block
  for:
  - what
  - evidence-3
  - notes
- id: approval-now
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: isApprovedForAll(address,address)(bool)
  args: ['0xd7dcaa2ff6feb11b1dfc1f47be9bbab220eb31d9', '0xa0bcca9e16ad2c8b4743e021d1d035db3cef5ed8']
  is: false
  says: the parent name's owner has not approved the registrar at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: approval-setter
  source: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  file: ENSRegistryWithFallback.sol
  lines:
  - 143
  - 144
  has: function setApprovalForAll(address operator, bool approved) external { operators[msg.sender][operator] = approved;
  says: the parent name's owner can approve the registrar in the ENS registry
  for:
  - what
  - evidence-2
  - notes
- id: safe-owners
  call: '0xd7dcaa2ff6feb11b1dfc1f47be9bbab220eb31d9'
  fn: getOwners()(address[])
  is: ['0x645cf432e829f9def6eb8e3974d3aee4580cbcdd', '0x0104c88ea4f55c26df89f5cd3ec62f3c8288d69b', '0x2d037f66b9e0ede90c2080558a7d3ff7be36e9a1']
  says: the parent name's owner is a Safe with three owners, one of them the registrar's owner
  for:
  - what
  - evidence-3
  - notes
- id: safe-threshold
  call: '0xd7dcaa2ff6feb11b1dfc1f47be9bbab220eb31d9'
  fn: getThreshold()(uint256)
  is: 2
  says: two of the three owners sign for the Safe
  for:
  - evidence-3
  - notes
- id: safe-live
  call: '0xd7dcaa2ff6feb11b1dfc1f47be9bbab220eb31d9'
  fn: nonce()(uint256)
  is: 2
  says: the Safe has executed transactions, so it can approve the registrar
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: promote recovers with ECDSA against trustedSigner (WPayRegistrar.sol:119-120), no 1271 path, setTrustedSigner (224) rotates; ENS approval false but grantable by the 2-of-3 Safe"
  claims: "55b23a0537b00d8678727839b61f57780ebe7065488c8180b4e97b0ef971c832"
related: []
---

## What happens

WPayRegistrar accepts promote only with an ECDSA signature of its stored signer, but promote is shut at the block: the parent name's owner has not approved the registrar in ENS. That owner can approve it; then a signer that takes real code breaks promote. EIP-7702 delegations still work.

## Evidence

- [promote](https://etherscan.io/address/0xa0bcca9e16ad2c8b4743e021d1d035db3cef5ed8#code) recovers the signature with ECDSA against the stored signer, and requires the parent name's owner to have approved the registrar in ENS.
- [setApprovalForAll](https://etherscan.io/address/0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e#code) lets the parent name's owner approve the registrar; the registrar's owner can replace the signer with setTrustedSigner.
- At the block the parent name's owner, the Safe [0xd7dc…31d9](https://etherscan.io/address/0xd7dcaa2ff6feb11b1dfc1f47be9bbab220eb31d9), has not approved the registrar.

## Reviewer notes

### Mechanism

promote (src/WPayRegistrar.sol, line 112) recovers a signer on line 119 and tests it on line 120 against the signer it keeps in storage (trustedSigner() returns 0x6096a61cc368a34f2b68b2cbe48fb12c6f7b38e0). Neither isValidSignature selector is in the code, so that account is never asked. setTrustedSigner (src/WPayRegistrar.sol, line 224) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: promote requires ens.isApprovedForAll(ens.owner(parentNode), registrar) (line 133); the parent name's owner is the Safe 0xd7dc…31d9 (2 of 3 owners, one of them the registrar's owner; nonce 2), and the approval is false at the block, so every promote reverts after the signature check. paused() is false. The Safe can approve the registrar with the ENS registry's setApprovalForAll (ENSRegistryWithFallback.sol, line 143); the path is not closed for good. No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#519) states the missing ENS approval of the registrar and the parent name owner's way to grant it; migration notice and rating stand.
