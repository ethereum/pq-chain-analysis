---
id: contract-147597b1-rotate-signer-before-migrating
format: 2
title: Purchases stop once this presale's one fixed signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Buyers can't make the signer vouch; the key is fixed in the code, so only an upgrade by the owner replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x147597b1662fbea8f5a4ccea8c538410c26b91cb'
  code: bytecode
  code_url: https://etherscan.io/address/0x147597b1662fbea8f5a4ccea8c538410c26b91cb#code
  proxy_of: '0xc27d4d350be3dfb83b13dee076ba158442aaeb71'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe4fc651f392deccf158a168525c6a92486c3e847'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Upgrade to code whose signer the owner can set before the signer's account takes real code.
evidence_level: bytecode
checks:
- id: ecr
  bytecode: "0xc27d4d350be3dfb83b13dee076ba158442aaeb71"
  has: "51602081039080840390855afa"
  says: "the code recovers a signature with the ecrecover precompile and all remaining gas"
  for: [what, evidence-1, justification]
- id: constant
  bytecode: "0xc27d4d350be3dfb83b13dee076ba158442aaeb71"
  has: "737db29fc4c61436eece59b3540e2ee4f0e5376024"
  says: "the one signer, 0x7db29fc4c61436eece59b3540e2ee4f0e5376024, is a constant in the code"
  for: [what, evidence-1, justification, action]
- id: other-key
  call: "0x147597b1662fbea8f5a4ccea8c538410c26b91cb"
  data: "0x4559b89200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041e874288e8d4982bcdb238da218762a95626269e84c1d32d7e81535c7ee601ca002bd1b617ff4f09265b8f9f77f585377f3482b2b2f17b357618136ffce22fbb01c00000000000000000000000000000000000000000000000000000000000000"
  from: "0xbe0eb53f46cd790cd13851d5eff43d12404d33e8"
  value: 1000000000000000000
  reverts_with: INVALID_SIGNATURE
  says: "a purchase signed by a test key is refused"
  for: [what, evidence-1, notes]
- id: key-in-code
  call: "0x147597b1662fbea8f5a4ccea8c538410c26b91cb"
  data: "0x4559b89200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041e874288e8d4982bcdb238da218762a95626269e84c1d32d7e81535c7ee601ca002bd1b617ff4f09265b8f9f77f585377f3482b2b2f17b357618136ffce22fbb01c00000000000000000000000000000000000000000000000000000000000000"
  from: "0xbe0eb53f46cd790cd13851d5eff43d12404d33e8"
  value: 1000000000000000000
  override: {"0x147597b1662fbea8f5a4ccea8c538410c26b91cb": {"code": "0x69610dd780600a5f395ff35f52610dd75f602073c27d4d350be3dfb83b13dee076ba158442aaeb713c6107f0516bffffffffffffffffffffffff16734a62316623ad457f02cdc5d997ded67a383ec56960601b176107f052610de160165ff0365f5f375f5f365f845af43d5f5f3e6074573d5ffd5b3d5ff3"}}
  is: "0x"
  says: "with the constant in the code replaced by that test key, the same purchase passes"
  for: [what, evidence-1, justification, action, notes]
- id: key-in-code-control
  call: "0x147597b1662fbea8f5a4ccea8c538410c26b91cb"
  data: "0x4559b89200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041e874288e8d4982bcdb238da218762a95626269e84c1d32d7e81535c7ee601ca002bd1b617ff4f09265b8f9f77f585377f3482b2b2f17b357618136ffce22fbb01c00000000000000000000000000000000000000000000000000000000000000"
  from: "0xbe0eb53f46cd790cd13851d5eff43d12404d33e8"
  value: 1000000000000000000
  override: {"0x147597b1662fbea8f5a4ccea8c538410c26b91cb": {"code": "0x69610dd780600a5f395ff35f52610dd75f602073c27d4d350be3dfb83b13dee076ba158442aaeb713c6107f0516bffffffffffffffffffffffff16737db29fc4c61436eece59b3540e2ee4f0e537602460601b176107f052610de160165ff0365f5f375f5f365f845af43d5f5f3e6074573d5ffd5b3d5ff3"}}
  reverts_with: INVALID_SIGNATURE
  says: "the same run with the constant left as it is refuses that purchase"
  for: [what, evidence-1, justification, action, notes]
- id: key-in-slots
  call: "0x147597b1662fbea8f5a4ccea8c538410c26b91cb"
  data: "0x4559b89200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041e874288e8d4982bcdb238da218762a95626269e84c1d32d7e81535c7ee601ca002bd1b617ff4f09265b8f9f77f585377f3482b2b2f17b357618136ffce22fbb01c00000000000000000000000000000000000000000000000000000000000000"
  from: "0xbe0eb53f46cd790cd13851d5eff43d12404d33e8"
  value: 1000000000000000000
  override: {"0x147597b1662fbea8f5a4ccea8c538410c26b91cb": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000033": "0x0000000000000000000000004a62316623ad457f02cdc5d997ded67a383ec569", "0x0000000000000000000000000000000000000000000000000000000000000034": "0x0000000000000000000000004a62316623ad457f02cdc5d997ded67a383ec569", "0x0000000000000000000000000000000000000000000000000000000000000065": "0x0000000000000000000000004a62316623ad457f02cdc5d997ded67a383ec569", "0x0000000000000000000000000000000000000000000000000000000000000066": "0x0000000000000000000000004a62316623ad457f02cdc5d997ded67a383ec569", "0x0000000000000000000000000000000000000000000000000000000000000067": "0x0000000000000000000000004a62316623ad457f02cdc5d997ded67a383ec569", "0x0000000000000000000000000000000000000000000000000000000000000068": "0x0000000000000000000000004a62316623ad457f02cdc5d997ded67a383ec569", "0x0000000000000000000000000000000000000000000000000000000000000069": "0x0000000000000000000000004a62316623ad457f02cdc5d997ded67a383ec569", "0x000000000000000000000000000000000000000000000000000000000000006a": "0x0000000000000000000000004a62316623ad457f02cdc5d997ded67a383ec569", "0x000000000000000000000000000000000000000000000000000000000000006b": "0x0000000000000000000000004a62316623ad457f02cdc5d997ded67a383ec569"}}}
  reverts_with: INVALID_SIGNATURE
  says: "with the test key in every settings slot and in the owner's, it is still refused: the settings don't hold the signer"
  for: [what, evidence-1, justification, action, notes]
- id: signer-code
  code: "0x7db29fc4c61436eece59b3540e2ee4f0e5376024"
  is: empty
  says: "the signer's account has no code at the block"
  for: [notes]
- id: no-1271
  bytecode: "0xc27d4d350be3dfb83b13dee076ba158442aaeb71"
  has: "1626ba7e"
  absent: true
  says: "the code never asks a signer's account for an ERC-1271 answer"
  for: [what, notes]
- id: upgrade
  call: "0xe4fc651f392deccf158a168525c6a92486c3e847"
  data: "0x99a88ec4000000000000000000000000147597b1662fbea8f5a4ccea8c538410c26b91cb000000000000000000000000c27d4d350be3dfb83b13dee076ba158442aaeb71"
  from: "0xd4b2b24185d6342f1b53687a684121218e800000"
  is: "0x"
  says: "the owner of the proxy admin can put new code behind the presale"
  for: [evidence-2, justification, action, notes]
- id: upgrade-other
  call: "0xe4fc651f392deccf158a168525c6a92486c3e847"
  data: "0x99a88ec4000000000000000000000000147597b1662fbea8f5a4ccea8c538410c26b91cb000000000000000000000000c27d4d350be3dfb83b13dee076ba158442aaeb71"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: caller is not the owner
  says: "nobody else can"
  for: [evidence-2, justification, notes]
- id: owner-key
  code: "0xd4b2b24185d6342f1b53687a684121218e800000"
  is: empty
  says: "that owner is a plain key"
  for: [action, notes]
- id: window
  storage: "0x147597b1662fbea8f5a4ccea8c538410c26b91cb"
  slot: "0x69"
  is: "0x0000000000000000000000000000000000000000000000000000000071548fa0"
  says: "the sale is open until 2030"
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews: []
related: []
---

## What happens

This presale takes ETH only with an ECDSA signature by one key fixed in its code. If that key's account takes real code, every purchase is refused. Buyers send the purchase themselves and can't make the key vouch, and only an upgrade by the owner replaces it. The sale is open until 2030.

## Evidence

- [The code](https://etherscan.io/address/0xc27d4d350be3dfb83b13dee076ba158442aaeb71#code) names the one signer as a constant. In a run, a purchase signed by another key passes only once that constant is changed.
- [The proxy admin](https://etherscan.io/address/0xe4fc651f392deccf158a168525c6a92486c3e847) lets one owner, a plain key, put new code behind the presale; nobody else can.

## Reviewer notes

### Mechanism

A proxy (EIP-1967) of 0xc27d4d350be3dfb83b13dee076ba158442aaeb71, unverified, read from the bytecode and run. buy(bytes) (0x4559b892) hashes the presale's address and the caller, adds the Ethereum message prefix, recovers the signer and compares it with the constant 0x7db29fc4c61436eece59b3540e2ee4f0e5376024; another signer reverts INVALID_SIGNATURE. Then it checks the amounts and the sale window. The settings function 0xc5cf8c11 (owner only) writes slots 0x65 to 0x6b. Slot 0x6b, 0x1e559f18eed33c240c5a8f90d0d03faf5b2a92bb, is where buy sends the ETH, not the signer.

Under the amended EIP-8151 the buyer sends the transaction and loses by the refusal, and the signer's account can't have vouched in it: unfixed third-party (patterns.md PQ-17). INFORMATIONAL: only new purchases stop, and nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Runs: `other-key`, `key-in-code`, `key-in-code-control` and `key-in-slots` send the same purchase of 1 ETH; only the code or the settings differ. The two code runs put a short program at the presale's address: it copies the implementation, writes a key over the constant, deploys the copy and delegates the call to it. The slots run sets 0x33, 0x34 and 0x65 to 0x6b at once.
- Ruled out: a constant gas amount for the recovery: the STATICCALL forwards all gas.
- Not established: whether the sale is still used. No call in the 90 days to the block, and the ETH balance is 0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: corrected: the signer is fixed in the code, not kept in the settings (skylenet's reader on #6387). The question on it is answered by three runs. Back in `triage/` with unfixed: third-party, without its old reviews.
