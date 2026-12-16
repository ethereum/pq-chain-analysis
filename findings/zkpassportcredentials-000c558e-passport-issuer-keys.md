---
id: zkpassportcredentials-000c558e-passport-issuer-keys
format: 2
title: Credentials are issued on passport proofs that forged issuer keys would pass
status: confirmed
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
impact: liveness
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
- id: policies
  logs: "0x000c558ea450790ad88f4f15a302b8f2c9b60d6c"
  topic: "0x692975d6d42aec50e0f6ff672acde3bf011e71355ed86dd49de0a1f533950cba"
  from: 26097533
  count: 2
  says: "two policies exist, created from the contract's deployment block"
  for: [what, notes]
- id: issued
  logs: "0x000c558ea450790ad88f4f15a302b8f2c9b60d6c"
  topic: "0x4cccce49d69bbc8d74f217e0035c939ecc60e0930cede0aa2eff8cac3afc4408"
  from: 26097533
  count: 3
  says: "three credentials were issued by the block"
  for: [what, notes]
- id: policy-1-evaluator
  call: "0x000c558ea450790ad88f4f15a302b8f2c9b60d6c"
  fn: "getPolicy(uint256)((address,uint64,bool,bool,bool,bool,address,bytes,string,uint64))"
  args: ["0x30f7cf0302dbd1a1f9a8ba88eeee8478a2106890e3181dfa1ba22876362ba12f"]
  is: ["0x400aba21c830211cd3f7e1f536f32ea0c258ae8a", 2592000, false, false, false, false, "0x1d00000322b46a2c4ddfb8b0a93bc633b40281a3", "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "", 0]
  says: "policy 1 pins the ZKPassport PolicyEvaluatorV1, is not retired and allows no owner-issued credentials"
  for: [what, notes]
- id: policy-2-evaluator
  call: "0x000c558ea450790ad88f4f15a302b8f2c9b60d6c"
  fn: "getPolicy(uint256)((address,uint64,bool,bool,bool,bool,address,bytes,string,uint64))"
  args: ["0xe1949751a4407ef2461ab2ab88ac15ce80fed572db2790d53234161a6389f463"]
  is: ["0x400aba21c830211cd3f7e1f536f32ea0c258ae8a", 2592000, false, false, false, false, "0x1d00000322b46a2c4ddfb8b0a93bc633b40281a3", "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000034355420000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000349524e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000350524b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000035359520000000000000000000000000000000000000000000000000000000000", "", 0]
  says: "policy 2 pins the same evaluator, is not retired and allows no owner-issued credentials"
  for: [what, notes]
- id: evaluator-verifies
  source: "0x1d00000322b46a2c4ddfb8b0a93bc633b40281a3"
  file: "src/PolicyEvaluatorV1.sol"
  line: 102
  has: "(valid, result.nullifier, helper) = rootVerifier.verify(params);"
  says: "the pinned evaluator checks the proof with the root verifier before answering"
  for: [what, evidence-1]
sources:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both policies pin PolicyEvaluatorV1, which passes the proof to the ZKPassport root verifier; three credentials were issued and the contract holds nothing"
  claims: "77f93c13774cde97ca919fc08656c30d2845334d98f11667476ca2aed349e32d"
related: []
---

## What happens

This contract issues soulbound credentials to whoever presents a valid ZKPassport proof for a policy. The policy's evaluator checks the proof with the ZKPassport root verifier, so a forged issuer signature would earn a credential. Three credentials were issued by the block; nothing is held here.

## Evidence

- [issue](https://etherscan.io/address/0x000c558ea450790ad88f4f15a302b8f2c9b60d6c#code) asks the policy's evaluator to verify the proof before issuing.

## Reviewer notes

### Mechanism

issue(policyId, proofData) calls IPolicyEvaluator(policy.evaluator).evaluate, which calls rootVerifier.verify; on success the credential is issued to the wallet the proof binds. Policy owners can also issue without a proof where the policy allows it. Two policies exist (both created at deployment, owner 0x400aba21c830211cd3f7e1f536f32ea0c258ae8a); both pin PolicyEvaluatorV1 at 0x1d00000322b46a2c4ddfb8b0a93bc633b40281a3, allow no owner-only issuance and are not retired, so every credential needs a proof through the verifier; three credentials were issued by the block. Rated LOW: one operator, the certificate registry's oracle, changes the trusted keys. The oracle is the account that posts certificate roots; a quantum attacker who factors or forges an issuer key needs no oracle action. Impact liveness: the contract holds nothing and only gate-style issuance runs through the verifier; a forged verdict earns a credential for whoever presents it, and nothing is locked or lost beyond the credential itself.

### Checks

- eth_getCode at block 26,639,000: 12,245 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,639,000: 0x2000ab040a899f914d6dfd2457c3dfbb22d4c762
- Sourcify/Blockscout/Routescan for 0x000c558ea450790ad88f4f15a302b8f2c9b60d6c: verified, name ZKPassportCredentials
- value at block 26,639,000: 0.00 ETH + 0 priced tokens = $0
- eth_getLogs PolicyCreated from creation block 26,097,533 to 26,639,000: 2 events (policy ids 0x30f7cf03…, 0xe1949751…)
- eth_getLogs CredentialIssued from creation block 26,097,533 to 26,639,000: 3 events
- getPolicy on both policies at block 26,639,000: owner 0x400aba21c830211cd3f7e1f536f32ea0c258ae8a, duration 2,592,000, all four flags false, evaluator 0x1d00000322b46a2c4ddfb8b0a93bc633b40281a3, metadataURL empty, retiredAt 0
- PolicyEvaluatorV1 (0x1d00000322…) verified source line 102: calls rootVerifier.verify(params)
- impact liveness: $0 held, three gate-style issuances through the verifier, nothing locked

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26639000.
- 2026-12-16: confirmer (parithosh:01a25f3a-cd7a, Zhipu (GLM)) read both policies at the card block: both pin PolicyEvaluatorV1, which calls the ZKPassport root verifier; three credentials issued. Impact set to liveness; the contract holds no funds and issuance is the only path through the verifier.
