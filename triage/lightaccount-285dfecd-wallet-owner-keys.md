---
id: lightaccount-285dfecd-wallet-owner-keys
format: 2
title: "Light Account moves its funds on one ECDSA owner key"
status: candidate
severity: MEDIUM
justification: "One ECDSA owner key moves everything; MEDIUM as the owner can transfer ownership to a post-quantum signer."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-17
block: 26649000
contract:
  address: "0x285dfecdc9593cf811e02db376152c0b31a87852"
  name: "LightAccount"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x285dfecdc9593cf811e02db376152c0b31a87852#code
  proxy_of: "0xae8c656ad28f2b59a196ab61815c16a0ae1c3cba"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xbc40d108a8b3b08efeb7a8f5bbe6d35ec1564690"
value:
  usd: 661
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Transfer ownership to a post-quantum or contract signer, or move the funds to a post-quantum wallet."
evidence_level: source
checks:
- id: recover
  source: "0xae8c656ad28f2b59a196ab61815c16a0ae1c3cba"
  file: "src/LightAccount.sol"
  line: 323
  has: "(address recovered, ECDSA.RecoverError error) = signedHash.tryRecover(signature);"
  says: a user operation is checked by recovering the owner with ECDSA
  for: [what, evidence-1]
- id: erc1271
  source: "0xae8c656ad28f2b59a196ab61815c16a0ae1c3cba"
  file: "src/LightAccount.sol"
  line: 326
  has: "|| SignatureChecker.isValidERC1271SignatureNow(_owner, userOpHash, signature)"
  says: a contract owner signs through ERC-1271
  for: [justification, action]
- id: transfer
  source: "0xae8c656ad28f2b59a196ab61815c16a0ae1c3cba"
  file: "src/LightAccount.sol"
  line: 176
  has: "function transferOwnership(address newOwner) external virtual onlyOwner {"
  says: the owner can transfer ownership, to a contract included
  for: [justification, action]
- id: owner
  call: "0x285dfecdc9593cf811e02db376152c0b31a87852"
  fn: owner()(address)
  is: "0xbc40d108a8b3b08efeb7a8f5bbe6d35ec1564690"
  says: the account has one owner
  for: [what, evidence-2]
- id: owner-code
  code: "0xbc40d108a8b3b08efeb7a8f5bbe6d35ec1564690"
  is: empty
  says: the owner is a key with no code
  for: [what, evidence-2]
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Light Account has one owner, and that owner's signature runs any call or upgrade. The owner is an ECDSA key. A quantum attacker who recovers it from its public signatures signs as the owner and moves everything the account holds.

## Evidence

- The [verified logic](https://etherscan.io/address/0xae8c656ad28f2b59a196ab61815c16a0ae1c3cba#code) recovers the owner of a user operation with ECDSA; a contract owner signs through ERC-1271.
- The [account](https://etherscan.io/address/0x285dfecdc9593cf811e02db376152c0b31a87852#readProxyContract)'s owner is a key with no code.

## Reviewer notes

### Mechanism

_validateSignature recovers the signer of a user operation with ECDSA and compares it with owner() (LightAccount.sol line 323), or asks a contract owner through ERC-1271 (line 326); execute, executeBatch and upgrades accept the owner or the entry point. transferOwnership (line 176) is onlyOwner and accepts a contract, so the owner can migrate in place: MEDIUM. Rated as one wallet.

### Checks

- eth_getCode at block 26,649,000: 231 bytes
- EIP-1967 implementation slot at block 26,649,000: 0xae8c656ad28f2b59a196ab61815c16a0ae1c3cba
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,649,000: 0xbc40d108a8b3b08efeb7a8f5bbe6d35ec1564690
- the verified source of 0xae8c656ad28f2b59a196ab61815c16a0ae1c3cba can upgrade: _authorizeUpgrade in LightAccount does not always revert
- Sourcify/Blockscout/Routescan for 0x285dfecdc9593cf811e02db376152c0b31a87852: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0xae8c656ad28f2b59a196ab61815c16a0ae1c3cba: verified, name LightAccount
- value at block 26,649,000: 0.47 ETH + 0 priced tokens = $661

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26649000.
- 2026-12-17: judgment written for discover task #3275 by casparschwa's agent.
