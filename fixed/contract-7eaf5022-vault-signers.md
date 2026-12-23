---
id: contract-7eaf5022-vault-signers
format: 2
title: Vault's stored signers need ERC-1271 once their accounts have code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a stored signer moves its account to real code and its code does not answer ERC-1271.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x7eaf502291b8bd3e85f1c5412306bb9d80eb9c0d"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7eaf502291b8bd3e85f1c5412306bb9d80eb9c0d#code
  proxy_of: "0x722475130509a730206658210e2d5b43ed97a676"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action:
evidence_level: bytecode
checks:
- id: order
  bytecode: '0x722475130509a730206658210e2d5b43ed97a676'
  has: 5b5f6001600160a01b03851661222757505f610dc1565b846001600160a01b031661223c858585613906565b6001600160a01b03160361225257506001610dc1565b610dbe8585858561398156
  says: the signature routine recovers with ECDSA first and only on a mismatch goes on to the second check
  for:
  - what
  - evidence-1
  - justification
- id: codecheck
  bytecode: '0x722475130509a730206658210e2d5b43ed97a676'
  has: 853b613a1157
  says: the second check asks whether the signer has code and then calls it
  for:
  - what
  - evidence-1
- id: erc1271
  bytecode: '0x722475130509a730206658210e2d5b43ed97a676'
  has: 631626ba7e
  says: the vault calls isValidSignature on a signer with code
  for:
  - what
  - evidence-1
- id: signer-a
  call: '0x7eaf502291b8bd3e85f1c5412306bb9d80eb9c0d'
  fn: signerA()(address)
  is: '0x840777f48fdd75c552793fd7d1429a93e0f978e4'
  says: the vault names 0x840777f4 as signer A
  for:
  - notes
- id: signer-a-key
  nonce: '0x840777f48fdd75c552793fd7d1429a93e0f978e4'
  is: 26
  says: signer A is an account that has sent transactions
  for:
  - notes
- id: signer-a-nocode
  code: '0x840777f48fdd75c552793fd7d1429a93e0f978e4'
  is: empty
  says: signer A has no code
  for:
  - notes
- id: signer-b
  call: '0x7eaf502291b8bd3e85f1c5412306bb9d80eb9c0d'
  fn: signerBAddress()(address)
  is: '0x5c04911ba3a457de6fa0357b339220e4e034e8f7'
  says: the vault names 0x5c04911b as signer B
  for:
  - notes
- id: signer-b-key
  nonce: '0x5c04911ba3a457de6fa0357b339220e4e034e8f7'
  is: 608
  says: signer B is an account that has sent transactions
  for:
  - notes
- id: signer-b-nocode
  code: '0x5c04911ba3a457de6fa0357b339220e4e034e8f7'
  is: empty
  says: signer B has no code
  for:
  - notes
- id: signer-c
  call: '0x7eaf502291b8bd3e85f1c5412306bb9d80eb9c0d'
  fn: signerC()(address)
  is: '0x77e32eec0ab7151fbce6c76752f8cb176e19ed7e'
  says: the vault names 0x77e32eec as signer C
  for:
  - notes
- id: signer-c-code
  code: '0x77e32eec0ab7151fbce6c76752f8cb176e19ed7e'
  is: contract
  says: signer C is a contract
  for:
  - notes
sources:
- who: "parithosh:01a257b2-5531 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25f62-29b9-7341-9ed1-802fd8536ac0, Z.ai GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: Node-confirmed bytecode checks order/codecheck/erc1271 settle the ECDSA-first routine with ERC-1271 fallback; on-chain signer reads back the stored-signer claim; PQ-17 fits."
  claims: "8e6f684b4b772eeb0bae67ee999689ad6c9c192c41939d558a8c574574e22e95"
related:
- hull-10617787-passkey-signer
- hull-2e083597-passkey-signer
- hull-f54e1006-passkey-signer
---

## What happens

This vault accepts signed calls only from signers stored in its records, checked with ECDSA before any code check. If a signer's account takes real code, its signature counts only if that code answers ERC-1271; an EIP-7702 delegation keeps working.

## Evidence

- The [vault logic](https://etherscan.io/address/0x722475130509a730206658210e2d5b43ed97a676#code) recovers with ECDSA first and asks a signer with code through ERC-1271 only after a mismatch.

## Reviewer notes

### Mechanism

The proxy runs unverified logic 0x72247513 (heimdall 0.9.2 disassembly). Every signed path (calls at pc 0xb4a, 0xb96, 0x1472, 0x22db, 0x3492) goes through one routine (pc 0x2211): it recovers with ECDSA (pc 0x3968) and, if the result is not the signer, checks the signer's code and calls isValidSignature (pc 0x3981 to 0x3a12), Solady isValidSignatureNowCalldata order. The signers come from fields 0, 3 and 6 of a stored record, the three signer roles. Today a signer whose account has code still passes by ECDSA; under EIP-8151 it must answer ERC-1271.

### Checks

- eth_getCode at block 26,590,000: 127 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x722475130509a730206658210e2d5b43ed97a676
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify/Blockscout for 0x7eaf502291b8bd3e85f1c5412306bb9d80eb9c0d: not verified
- Sourcify/Blockscout for 0x722475130509a730206658210e2d5b43ed97a676: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Signer getters at block 26,590,000: signerA() 0x840777f4 (no code, nonce 26), signerBAddress() 0x5c04911b (no code, nonce 608), signerC() 0x77e32eec (a contract)
- Ruled out: not affected. LESSONS.md (2026-12-09, reader-27): an ECDSA-first checker changes behavior for accounts with code under EIP-8151.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode (task #1042), replacing a not-affected line that missed the ECDSA-first order.
- 2026-12-10: second reading (task #1121): signer getters read; kept a candidate, as who can replace the signers and what the signed calls move are not decoded.

### Questions

- Are the signer getters the signers the routine compares with, and who can replace them? Signer A and B are keys that have sent transactions; signer C is a contract. The functions are unverified and not decoded.
- What do the signed calls move? The vault holds nothing at the block.
