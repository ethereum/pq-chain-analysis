---
id: kmsverifier-39ae5d81-rotate-signer-before-migrating
format: 2
title: Decryption checks fail if the KMS signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the KMS signer's account moves to real code; the ACL owner can install a new signer set
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x39ae5d8187f1ee24b73481b287413787ee754f6f'
  name: KMSVerifier
  code: bytecode
  code_url: https://etherscan.io/address/0x39ae5d8187f1ee24b73481b287413787ee754f6f#code
  proxy_of: '0x928b536386857364191107e870d7964da2d15fef'
  copies: 2
  family: a46831fb8aa105e4b5a755fed591be69
  upgradeable: 'yes'
  admin: '0x7fb8af54123a029f861d174e4c8ae01fc738b5ac'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Install a new KMS signer set with defineNewContext before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x39ae5d8187f1ee24b73481b287413787ee754f6f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000928b536386857364191107e870d7964da2d15fef'
  says: the proxy runs the implementation 0x928b…5fef
  for:
  - notes
- id: version
  call: '0x39ae5d8187f1ee24b73481b287413787ee754f6f'
  fn: getVersion()(string)
  is: KMSVerifier v0.2.0
  says: the code reports itself as KMSVerifier v0.2.0
  for:
  - name
- id: recover
  bytecode: '0x928b536386857364191107e870d7964da2d15fef'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: reject
  call: '0x39ae5d8187f1ee24b73481b287413787ee754f6f'
  data: '0x78542ead000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004201144d2c0dfa2d656b9f6736754f15f806b19484bf79e1137610484e3255f5c727642d4e9ee513301ff0f7ab76dadd6bb85dfdda9972dda8c9c92d6b3c890e7ac61c000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x6475522d000000000000000000000000b14f6aba14f1c30abfeaa185ce03779375520070'
  says: a decryption proof signed by a key outside the set reverts with KMSInvalidSigner naming the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x928b536386857364191107e870d7964da2d15fef'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: signers
  call: '0x39ae5d8187f1ee24b73481b287413787ee754f6f'
  fn: getKmsSigners()(address[])
  is:
  - '0x1bbe249214b414ed37770731397e7b1aeda0d404'
  says: the current signer set has one key
  for:
  - what
- id: threshold
  call: '0x39ae5d8187f1ee24b73481b287413787ee754f6f'
  fn: getThreshold()(uint256)
  is: '1'
  says: one signature is enough
  for:
  - what
- id: signercode
  code: '0x1bbe249214b414ed37770731397e7b1aeda0d404'
  is: empty
  says: the signer's account has no code at the block
  for:
  - justification
- id: aclconst
  bytecode: '0x928b536386857364191107e870d7964da2d15fef'
  has: 7378f36023af71af3c18dfd65b8a2adc0f2110a76f
  says: the code holds the ACL contract's address as a constant, whose owner gates the admin functions
  for:
  - action
  - admin
  - evidence-2
- id: aclowner
  call: '0x78f36023af71af3c18dfd65b8a2adc0f2110a76f'
  fn: owner()(address)
  is: '0x7fb8af54123a029f861d174e4c8ae01fc738b5ac'
  says: the ACL owner at the block
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x7fb8af54123a029f861d174e4c8ae01fc738b5ac'
  is: 67
  says: the ACL owner is a live key that has sent 67 transactions
  for:
  - action
  - evidence-2
- id: rotate
  call: '0x39ae5d8187f1ee24b73481b287413787ee754f6f'
  data: '0xda53c47d000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x7fb8af54123a029f861d174e4c8ae01fc738b5ac'
  is: 0x
  says: the ACL owner can install a new signer set with defineNewContext
  for:
  - action
  - evidence-2
  - justification
  - what
- id: notowner
  call: '0x39ae5d8187f1ee24b73481b287413787ee754f6f'
  data: '0xda53c47d000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x21bfda100000000000000000000000000000000000000000000000000000000000000001'
  says: any other caller is refused with NotHostOwner
  for:
  - evidence-2
- id: upgrade
  selector: '0x928b536386857364191107e870d7964da2d15fef'
  fn: upgradeToAndCall(address,bytes)
  says: the code has the upgrade function
  for:
  - admin
- id: upgradeowner
  call: '0x39ae5d8187f1ee24b73481b287413787ee754f6f'
  data: '0x4f1ef286000000000000000000000000928b536386857364191107e870d7964da2d15fef00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x21bfda100000000000000000000000000000000000000000000000000000000000000001'
  says: an upgrade by anyone but the ACL owner is refused with NotHostOwner
  for:
  - admin
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-39ae5d81, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: KMSVerifier v0.2.0 proxy (unverified): one KMS signer, threshold 1, recovered with all gas and no
    ERC-1271. The ACL owner (no code, 67 transactions) can replace the signer set with defineNewContext without
    an upgrade: rotate-signer-before-migrating, INFORMATIONAL PQ-17, not signer-upgrade-only HIGH. In use: the deployer''s
    Confidential Test Token 0xccce…1899 names it as its KMS verifier and calls verifyDecryptionEIP712KMSSignatures.
    It is a private test deployment, not Zama''s official verifier, and its EIP-712 domain names chain 42161. Refuter
    agrees.'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 15 checks pass: ecrecover rejects a signer outside the set and there is no ERC-1271; one signer, threshold 1; the ACL owner can call defineNewContext and others are refused. The name comes from getVersion and the admin from the ACL owner. No other card covers this address."
  claims: "69ddaed1631a6e045836a8a904fea6cbef36829650e22b2739ed2bed9110551e"
related: []
---

## What happens

This KMS verifier checks decryption results against ECDSA signatures from its signer set: one signer, threshold one. If that signer's account takes real code, its signatures stop counting and checks fail until the ACL owner installs new signers; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x928b536386857364191107e870d7964da2d15fef#code) recovers each signature with ecrecover and rejects a signer outside the set; it has no ERC-1271 path.
- The [ACL owner](https://etherscan.io/address/0x7fb8af54123a029f861d174e4c8ae01fc738b5ac), a key with 67 transactions, can call defineNewContext to install new signers; other callers are refused.

## Reviewer notes

### Mechanism

The proxy delegates to an unverified implementation that reports itself as KMSVerifier v0.2.0. verifyDecryptionEIP712KMSSignatures builds an EIP-712 digest and recovers each signature through the ecrecover precompile with all remaining gas (staticcall to address 1 at offset 0x2425); a recovered address outside the current context's signer set reverts with KMSInvalidSigner(address), as an eth_call with a foreign signature shows. The current context holds one signer, 0x1bbe249214b414ed37770731397e7b1aeda0d404, an account without code, and threshold 1. defineNewContext(address[],uint256), destroyKmsContext and upgradeToAndCall read owner() of the ACL contract 0x78f36023af71af3c18dfd65b8a2adc0f2110a76f, a constant in the code, and revert with NotHostOwner for any other caller. That owner is 0x7fb8af54123a029f861d174e4c8ae01fc738b5ac, an account without code with nonce 67; an eth_call of defineNewContext from it succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: the precompile call forwards GAS (bytes 855afa at offset 0x2423), so nothing fails under the change with nobody migrating.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent from the implementation.
- Ruled out: an unused implementation: this address is the proxy users call, and it is initialized with a signer set and threshold at the block.
- Ruled out: an unset or contract key: the signer has no code at the block.
- Ruled out: a signature checked later on chain after another party acted on it: a decryption proof is checked in the same call that uses its result, so this is a notice, not a rated finding.
- Ruled out: signer-upgrade-only, the row's old issue: defineNewContext replaces the signer set without an upgrade.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
