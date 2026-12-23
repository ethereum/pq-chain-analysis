---
id: waymontsafetimelockedrecoverymodule-02d05d09-rotate-signer-before-migrating
format: 2
title: Timelocked recovery module trusts recovered owner addresses
status: candidate
severity: INFORMATIONAL
justification: The signature checks compare an ecrecover-recovered address with stored owners.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02d05d09c90f69c7b6bc0bdf4d9d88558fd3875f'
  name: WaymontSafeTimelockedRecoveryModule
  code: verified
  code_url: https://etherscan.io/address/0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c#code
  proxy_of: '0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c'
  copies: 75
  family: 24e7a76f832d95b9cd0100d84123089c
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c'
  file: src/WaymontSafeTimelockedRecoveryModule.sol
  line: 15
  has: contract WaymontSafeTimelockedRecoveryModule is
  says: the contract is named WaymontSafeTimelockedRecoveryModule
  for:
  - name
- id: hdrq
  source: '0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c'
  file: src/WaymontSafeTimelockedRecoveryModule.sol
  line: 120
  has: function queueSignature(
  says: queueSignature is declared here
  for:
  - evidence-1
  - what
- id: recq
  source: '0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c'
  file: src/WaymontSafeTimelockedRecoveryModule.sol
  line: 128
  has: else signer = ecrecover(txHash, v, r, s);
  says: queueSignature recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmpq
  source: '0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c'
  file: src/WaymontSafeTimelockedRecoveryModule.sol
  line: 131
  has: require(isOwner(signer), "Invalid signature.");
  says: queueSignature requires the recovered address to be an owner
  for:
  - evidence-1
  - justification
  - what
- id: hdre
  source: '0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c'
  file: src/WaymontSafeTimelockedRecoveryModule.sol
  line: 82
  has: function execTransaction(
  says: execTransaction is declared here
  for:
  - what
- id: calle
  source: '0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c'
  file: src/WaymontSafeTimelockedRecoveryModule.sol
  line: 91
  has: checkSignatures(txHash, signatures);
  says: execTransaction calls checkSignatures
  for:
  - what
- id: callc
  source: '0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c'
  file: lib/safe-contracts/contracts/CheckSignatures.sol
  line: 37
  has: checkNSignatures(dataHash, signatures, _threshold);
  says: checkSignatures calls checkNSignatures
  for:
  - what
- id: rece
  source: '0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c'
  file: lib/safe-contracts/contracts/CheckSignatures.sol
  line: 67
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: checkNSignatures recovers each signer with ecrecover
  for:
  - justification
  - what
- id: cmpe
  source: '0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c'
  file: lib/safe-contracts/contracts/CheckSignatures.sol
  line: 69
  has: owners[currentOwner] != address(0)
  says: checkNSignatures requires the recovered address to be in the owners mapping
  for:
  - justification
  - what
- id: hdrget
  source: '0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c'
  file: lib/safe-contracts/contracts/base/IsolatedOwnerManager.sol
  line: 148
  has: function getOwners(
  says: getOwners is declared here
  for:
  - what
- id: swap
  source: '0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c'
  file: lib/safe-contracts/contracts/base/IsolatedOwnerManager.sol
  line: 99
  has: function swapOwner(
  says: swapOwner is declared here with the authorized modifier
  for:
  - notes
- id: mod
  source: '0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c'
  file: lib/safe-contracts/contracts/common/SafeAuthorized.sol
  line: 19
  has: requireSafeCall();
  says: the authorized modifier calls requireSafeCall
  for:
  - notes
- id: guard
  source: '0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c'
  file: lib/safe-contracts/contracts/common/SafeAuthorized.sol
  line: 14
  has: require(msg.sender == address(safe), "GS031");
  says: requireSafeCall requires the caller to be the safe
  for:
  - notes
- id: safe
  call: '0x02d05d09c90f69c7b6bc0bdf4d9d88558fd3875f'
  fn: safe()(address)
  is: '0x16971e9E63B8BB374988cB4d50979CB4729Afe1d'
  says: safe() returns this address
  for:
  - notes
- id: owners
  call: '0x02d05d09c90f69c7b6bc0bdf4d9d88558fd3875f'
  fn: getOwners()(address[])
  is:
  - '0xeA439459524aDd3b6f60B9578387Bc2AE67bD20f'
  says: getOwners returns this list
  for:
  - what
- id: nocode
  code: '0xea439459524add3b6f60b9578387bc2ae67bd20f'
  is: empty
  says: the owner account has no code
  for:
  - what
- id: nonce
  nonce: '0xea439459524add3b6f60b9578387bc2ae67bd20f'
  is: 0
  says: the owner account has sent no transaction
  for:
  - what
- id: timelock
  call: '0x02d05d09c90f69c7b6bc0bdf4d9d88558fd3875f'
  fn: signingTimelock()(uint256)
  is: '960'
  says: signingTimelock reads 960
  for:
  - what
- id: clone
  bytecode: '0x02d05d09c90f69c7b6bc0bdf4d9d88558fd3875f'
  has: bb8626f6dca9d537c5413dc9bbd012ab1d9e972c
  says: the runtime code embeds the implementation address
  for:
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
- who: r-0x02d05d09, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signature checks compare an ecrecover-recovered address with stored
    owners. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence (title, What happens, Evidence, justification, notes) is backed by a passing check; the card is a candidate that states what it read (owners, timelock, guards on swapOwner) and leaves guardian, queued-signature and swapOwner-caller questions open."
  claims: "576c66fd0013dc03699b3970af4f9e4bc21808edd955d47f729b35b53f6e95f4"
related: []
---

## What happens

queueSignature and execTransaction compare an ecrecover-recovered address with the stored owners. getOwners returns an address with no code that has sent no transaction. signingTimelock reads 960.

## Evidence

- [queueSignature](https://etherscan.io/address/0xbb8626f6dca9d537c5413dc9bbd012ab1d9e972c#code) requires the recovered address to be an owner.

## Reviewer notes

### Mechanism

hdrq, recq, cmpq: queueSignature recovers with ecrecover and requires isOwner. hdre, calle, callc, rece, cmpe: execTransaction reaches checkNSignatures, which recovers with ecrecover and reads the owners mapping. swap, mod, guard, safe: swapOwner carries authorized, which compares the caller with safe(). clone: the address embeds the implementation.

### Checks

- Header facts: this address alone, at block 26,438,999; 75 addresses run this code.
- Ruled out: The guard on queued signatures, the policy guardian and caller-supplied signatures were not read.

### Questions

- Who can make the safe call swapOwner was not read.
- Whether the policy guardian signer, queued signatures and the caller's inputs let the path run was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
