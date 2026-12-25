---
id: deviumbridgegovernance-e6a8f8e2-signer-quorum
format: 2
title: "Bridge governance runs any call on two of three forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Two forged keys control the bridge; the code is fixed, but the signers still sign and can hand over."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2"
  name: "DeviumBridgeGovernance"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2#code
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
impact: funds-loss
action: "Hand the bridge's governance to a contract that checks post-quantum signatures."
evidence_level: bytecode
checks:
- id: "execsel"
  selector: "0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2"
  fn: "execute(address,uint256,bytes,uint256,bytes[])"
  says: "the code has the signed execute entry point"
  for: [what, justification, notes]
- id: "ecrecover"
  bytecode: "0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2"
  has: "60019060a0016020604051602081039080840390855afa"
  says: "a staticcall to precompile 0x01 (ecrecover) with all remaining gas"
  for: [evidence-1, what, justification, action, notes]
- id: "member"
  bytecode: "0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2"
  has: "5f9081526006602052604090205490915060ff166108bd57"
  says: "the recovered address is looked up in the signer mapping (slot 6) and the call reverts if it is not a signer"
  for: [evidence-1, what, justification, action, notes]
- id: "threshold"
  call: "0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2"
  fn: "SIGNATURE_THRESHOLD()(uint256)"
  is: 2
  says: "two signatures are needed"
  for: [what, justification, notes]
- id: "signers"
  call: "0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2"
  fn: "signers()(address[3])"
  is: ["0x52a47a79a50497de18354a40ece89c90a865a5d3", "0xa99048eebc5a6a84abf97d7aabb27c5f4936098e", "0x16f983db9f39466f710b9f1ddcb3cde8dccf019b"]
  says: "the three stored signers"
  for: [what, notes]
- id: "setsel"
  selector: "0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2"
  fn: "setSigners(address[3])"
  says: "the code has a function that replaces the three signers"
  for: [justification, notes]
- id: "selfonly"
  bytecode: "0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2"
  has: "33301461035857"
  says: "setSigners continues only when the caller is the multisig itself (CALLER ADDRESS EQ), that is through a signed execute"
  for: [justification, notes]
- id: "no1271legacy"
  bytecode: "0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2"
  has: "20c13b0b"
  absent: true
  says: "no legacy isValidSignature selector in the code"
  for: [evidence-1, what, notes]
- id: "gov"
  call: "0xc6dbe9224e3baaaf9e47c50440d48e8fa957f3e5"
  fn: "governance()(address)"
  is: "0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2"
  says: "the bridge contract names this multisig as its governance"
  for: [evidence-2, what, notes]
- id: "recent"
  tx: "0x36cac9c15cf38db3d8620d6c9ef6ffd1561d61404e9004b73d463c96cb547398"
  to: "0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2"
  ok: true
  says: "a signed call succeeded in block 25,997,708"
  for: [justification, action, notes]
- id: "domain"
  call: "0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2"
  fn: "eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])"
  is: ["0x0f", "DeviumBridgeGovernance", "1", 1, "0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2", "0x0000000000000000000000000000000000000000000000000000000000000000", []]
  says: "the contract's EIP-712 domain names it DeviumBridgeGovernance"
  for: [name, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: bridge governance runs any call on two of three forgeable signatures."
  claims: "fd876b109a75da4f207e3cd3a0beb8c269043f48e8c92cb0cbce5b27f165dd3d"
related:
- deviumbridgegovernance-e6a8f8e2-rotate-signer-before-migrating
---

## What happens

This multisig governs the Devium bridge and runs any call that two of its three signers sign with ECDSA. A quantum attacker who derives two of those keys can act as the bridge's governance.

## Evidence

- The [contract's code](https://etherscan.io/address/0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2#code) recovers each signature with ecrecover and requires a stored signer.
- [A signed call](https://etherscan.io/tx/0x36cac9c15cf38db3d8620d6c9ef6ffd1561d61404e9004b73d463c96cb547398) from this multisig set a token on the bridge it governs.

## Reviewer notes

### Mechanism

Unverified code. execute(address,uint256,bytes,uint256,bytes[]) needs SIGNATURE_THRESHOLD (2) signatures, recovers each over an EIP-712 digest with ecrecover, requires isSigner and rising addresses, raises the nonce and calls the target. setSigners runs only as such a call. No proxy and no owner. The signed path is live: the signer set is set, threshold is 2, and execute is open to any account. Rated MEDIUM (exposure rubric, step 3): the signers move the governance to a new contract.

### Checks

- eth_getCode at block 26,700,000: 4,443 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: one signature being enough: the threshold is a constant 2.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
