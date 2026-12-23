---
id: noerrakmsrecoveryverifier-23a8425c-fixed-signer
format: 2
title: Agent-account recovery evidence fails here once the KMS root key takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the KMS root's account takes real code; the root is immutable and the registrants cannot make it vouch.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x23a8425c4b8a7a573ae2f4ec90223b967ef664a2"
  name: "NoerraKmsRecoveryVerifier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x23a8425c4b8a7a573ae2f4ec90223b967ef664a2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Deploy a new verifier with a new KMS root, and move the accounts to it, before the root's account takes real code.
evidence_level: source
checks:
- id: kms-compare
  source: "0x23a8425c4b8a7a573ae2f4ec90223b967ef664a2"
  file: src/agents/NoerraKmsRecoveryVerifier.sol
  lines: [49, 50]
  has: == kmsRoot
  says: the KMS certificate's recovered signer must equal kmsRoot
  for:
  - what
  - evidence-1
  - justification
  - action
- id: immutable
  source: "0x23a8425c4b8a7a573ae2f4ec90223b967ef664a2"
  file: src/agents/NoerraKmsRecoveryVerifier.sol
  line: 16
  has: address public immutable kmsRoot;
  says: kmsRoot is an immutable, set only in the constructor
  for:
  - what
  - evidence-1
  - justification
- id: signer
  call: "0x23a8425c4b8a7a573ae2f4ec90223b967ef664a2"
  fn: kmsRoot()(address)
  is: "0xc5Aa209912C571474D5C3CAB9DD8EE8cC6E00FF5"
  says: the KMS root at the block
  for:
  - what
  - evidence-2
- id: signer-code
  code: "0xc5aa209912c571474d5c3cab9dd8ee8cc6e00ff5"
  is: empty
  says: the KMS root account has no code
  for:
  - evidence-2
- id: signer-nonce
  nonce: "0xc5aa209912c571474d5c3cab9dd8ee8cc6e00ff5"
  is: 0
  says: the KMS root has never sent a transaction, so it is presumed live
  for:
  - evidence-2
- id: registration
  tx: "0xe3a0711ecd3a3f7d4bd2b51acfaaa50d4b91262f74a3b10a21f4e3dd6b3d87c5"
  to: "0x23a8425c4b8a7a573ae2f4ec90223b967ef664a2"
  ok: true
  says: a registrant, not the KMS root, sent a registration that passed the KMS certificate check
  for:
  - evidence-3
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: real code recovers nothing unless its own code vouched; EIP-7702 delegations recover
  for:
  - action
  - justification
  - what
sources:
- who: "skylenet:T-01a2a0b8-243a-77bf-84f6-05f764c8126d"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This verifier accepts an agent account's recovery evidence only with a certificate signed by one KMS root key, fixed when it was deployed. If that key's account takes real code, every registration fails. Registrants send the call and cannot make the key vouch, and nothing replaces it.

## Evidence

- [The KMS certificate check](https://repo.sourcify.dev/1/0x23a8425c4b8a7a573ae2f4ec90223b967ef664a2) requires the recovered signer to equal `kmsRoot`, an immutable set in the constructor.
- The [KMS root](https://etherscan.io/address/0xc5Aa209912C571474D5C3CAB9DD8EE8cC6E00FF5) has no code and has never sent a transaction.
- A [registration](https://etherscan.io/tx/0xe3a0711ecd3a3f7d4bd2b51acfaaa50d4b91262f74a3b10a21f4e3dd6b3d87c5) was sent by a registrant, not by the KMS root.

## Reviewer notes

### Mechanism

Every register function runs _registerMeasured, which calls _authenticate. That decodes a certificate and requires three recoveries: the derived key to the app key, the app key's certificate to kmsRoot ("KMS certificate"), and the action to the derived key. kmsRoot is immutable and nothing else sets it. Registrants (starters, operators and recoverers of agent accounts) send these calls; they lose the recovery path when the root does not vouch, and cannot make it vouch: third-party. The contract holds nothing; accounts that name it as their verifier lose the attested recovery it gives them. This is a second deployment of the verified code of noerrakmsrecoveryverifier-bc228567-fixed-signer, with the same KMS root and other immutables (its application factory and factory code hash).

### Checks

- eth_getCode at block 26,660,000: 23,932 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify for 0x23a8425c4b8a7a573ae2f4ec90223b967ef664a2: verified, name NoerraKmsRecoveryVerifier
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- The verified source shows the kmsRoot compare and the immutable (the source checks); kmsRoot() returns the same address as the first deployment's.
- The runtime code is that of 0xbc228567 except for 10 immutable words (addresses and hashes).
- Use: 20 successful transactions from two registrants between blocks 26,257,371 and 26,259,785; agent-account contracts deployed after it embed its address.

### Questions

- Which agent accounts name this contract as their recovery verifier, and whether an account can switch verifier.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: judged for task #4708 as a copy of the Noerra KMS recovery verifier, from the verified source and the state at the block.
