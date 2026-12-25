---
id: bridgepool-8e01cc26-signer-key
format: 2
title: "Bridge pool pays withdrawals on one signer's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key pays out the pool; the owner can replace the signers by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x8e01cc26d6dd73581347c4370573ce9e59e74802"
  name: "BridgePool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8e01cc26d6dd73581347c4370573ce9e59e74802#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x7fad56d0051483e56e13ecb08c299e6927b0d0ac"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a pool that checks a post-quantum signature and move the liquidity to it."
evidence_level: source
checks:
- id: "withdraw"
  source: "0x8e01cc26d6dd73581347c4370573ce9e59e74802"
  file: "contracts/bridge/BridgePool.sol"
  line: 103
  has: "function withdrawSigned("
  says: "withdrawSigned pays a signed withdrawal"
  for: [evidence-1, what, notes]
- id: "unique"
  source: "0x8e01cc26d6dd73581347c4370573ce9e59e74802"
  file: "contracts/bridge/BridgePool.sol"
  line: 111
  has: "address _signer = signerUnique(message, signature);"
  says: "withdrawSigned recovers the signer"
  for: [evidence-1, notes]
- id: "check"
  source: "0x8e01cc26d6dd73581347c4370573ce9e59e74802"
  file: "contracts/bridge/BridgePool.sol"
  line: 112
  has: "require(signers[_signer], \"BridgePool: Invalid signer\");"
  says: "the recovered signer must be in the signers set"
  for: [evidence-1, what, justification, action, notes]
- id: "recover"
  source: "0x8e01cc26d6dd73581347c4370573ce9e59e74802"
  file: "contracts/common/signature/SigCheckable.sol"
  line: 38
  has: "_signer = ECDSA.recover(digest, signature);"
  says: "the signer is recovered with ECDSA"
  for: [what, justification, action, notes]
- id: "add"
  source: "0x8e01cc26d6dd73581347c4370573ce9e59e74802"
  file: "contracts/bridge/BridgePool.sol"
  line: 44
  has: "function addSigner(address _signer) external onlyOwner() {"
  says: "the owner can add a signer"
  for: [evidence-2, what, notes]
- id: "add-write"
  source: "0x8e01cc26d6dd73581347c4370573ce9e59e74802"
  file: "contracts/bridge/BridgePool.sol"
  line: 46
  has: "signers[_signer] = true;"
  says: "addSigner writes the signers set"
  for: [evidence-2, what, notes]
- id: "remove"
  source: "0x8e01cc26d6dd73581347c4370573ce9e59e74802"
  file: "contracts/bridge/BridgePool.sol"
  line: 49
  has: "function removeSigner(address _signer) external onlyOwner() {"
  says: "the owner can remove a signer"
  for: [evidence-2, what, notes]
- id: "add-signer"
  call: "0x8e01cc26d6dd73581347c4370573ce9e59e74802"
  data: "0xeb12d61e0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x7fad56d0051483e56e13ecb08c299e6927b0d0ac"
  is: "0x"
  says: "the owner can add a signer"
  for: [evidence-2, justification, action, notes]
- id: "add-signer-other"
  call: "0x8e01cc26d6dd73581347c4370573ce9e59e74802"
  data: "0xeb12d61e0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-2, justification, action, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: bridge pool pays withdrawals on one signer's forgeable signature."
  claims: "60299e800a59724dcf6c583f0bef0008476aeeba21eda45f0adc5d0b7d988b6a"
related:
- bridgepool-8e01cc26-rotate-signer-before-migrating
---

## What happens

This pool holds deposited tokens and pays a withdrawal that one of its listed signers signed with ECDSA. A quantum attacker who derives a signer key can sign withdrawals of everything to any address.

## Evidence

- [withdrawSigned](https://etherscan.io/address/0x8e01cc26d6dd73581347c4370573ce9e59e74802#code) recovers the signer with signerUnique and requires signers[_signer].
- [addSigner](https://etherscan.io/address/0x8e01cc26d6dd73581347c4370573ce9e59e74802#code) and removeSigner are onlyOwner and write the signers set.

## Reviewer notes

### Mechanism

withdrawSigned (BridgePool.sol 103) builds the withdrawal message, recovers its signer with signerUnique (ECDSA.recover, SigCheckable.sol 38), which also marks the digest, requires signers[signer] (112) and pays the payee (122). addSigner and removeSigner are the owner's. Not a proxy. The last signed withdrawal was in block 24,003,315. The signed path is live: withdrawSigned is open to any account and requires the stored signers map; the owner can add or remove signers. Rated MEDIUM (exposure rubric, step 3): a new contract; the owner can replace the signers meanwhile.

### Checks

- eth_getCode at block 26,700,000: 8,217 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x7fad56d0051483e56e13ecb08c299e6927b0d0ac
- Sourcify for 0x8e01cc26d6dd73581347c4370573ce9e59e74802: verified, name BridgePool
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a second signer being needed: one signature passes.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
