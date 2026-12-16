---
id: zkpassportcredentials-000c558e-passport-issuer-keys
format: 2
title: Credentials are issued on passport proofs that forged issuer keys would pass
status: candidate
severity: LOW
justification: Forged issuer signatures pass its checks; one operator sets which issuer keys are trusted.
category: classical-exposure
pattern: PQ-10
study:
as_of: 2026-12-15
block: 26639000
contract:
  address: "0x000c558ea450790ad88f4f15a302b8f2c9b60d6c"
  name: "ZKPassportCredentials"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x000c558ea450790ad88f4f15a302b8f2c9b60d6c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x2000ab040a899f914d6dfd2457c3dfbb22d4c762"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action: Plan to trust only post-quantum issuer certificates in the registry root once passport issuers adopt them.
evidence_level: source
checks:
- id: evaluate
  source: "0x000c558ea450790ad88f4f15a302b8f2c9b60d6c"
  file: "src/ZKPassportCredentials.sol"
  line: 217
  has: "PolicyEvaluationResult memory result = IPolicyEvaluator(policy.evaluator)"
  says: "issuing asks the policy's evaluator to check the proof"
  for: [what, evidence-1]
- id: evaluator
  call: "0x000c558ea450790ad88f4f15a302b8f2c9b60d6c"
  fn: "policyEvaluator()(address)"
  is: "0x1d00000322b46a2c4ddfb8b0a93bc633b40281a3"
  says: "the evaluator new policies use"
  for: [what, evidence-1]
- id: evaluator-verifier
  call: "0x1d00000322b46a2c4ddfb8b0a93bc633b40281a3"
  fn: "rootVerifier()(address)"
  is: "0x1d000001000efd9a6371f4d90bb8920d5431c0d8"
  says: "that evaluator checks proofs with the ZKPassport root verifier"
  for: [what, evidence-1]
- id: oracle
  call: "0xbaf7fb72b8d1024f67f3e636db84c9639059e05d"
  fn: "oracle()(address)"
  is: "0x4eaea347a937d087f4143651b1ec210d46f4b468"
  says: "the certificate registry's oracle, the one account that posts new issuer roots"
  for: [justification, action, notes]
sources:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews: []
related: []
---

## What happens

This contract issues soulbound credentials to whoever presents a valid ZKPassport proof for a policy. The policy's evaluator checks the proof with the ZKPassport root verifier, so a forged issuer signature would earn a credential.

## Evidence

- [issue](https://etherscan.io/address/0x000c558ea450790ad88f4f15a302b8f2c9b60d6c#code) asks the policy's evaluator to verify the proof before issuing.

## Reviewer notes

### Mechanism

issue(policyId, proofData) calls IPolicyEvaluator(policy.evaluator).evaluate, which calls rootVerifier.verify; on success the credential is issued to the wallet the proof binds. Policy owners can also issue without a proof where the policy allows it. Rated LOW: one operator, the certificate registry's oracle, changes the trusted keys. The oracle is the account that posts certificate roots; a quantum attacker who factors or forges an issuer key needs no oracle action.

### Checks

- eth_getCode at block 26,639,000: 12,245 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,639,000: 0x2000ab040a899f914d6dfd2457c3dfbb22d4c762
- Sourcify/Blockscout/Routescan for 0x000c558ea450790ad88f4f15a302b8f2c9b60d6c: verified, name ZKPassportCredentials
- value at block 26,639,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26639000.

### Questions

- impact: what a forged document lets an app built on this do; left for the confirmer.
- Which evaluator each existing policy pinned (getPolicy per policy).
