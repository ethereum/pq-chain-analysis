---
id: contract-db7722f2-signer-key
format: 2
title: "USDC gateway pays merchants on one server key's forgeable signature"
status: candidate
severity: MEDIUM
justification: "One forged key pays out merchants' USDC; the owner can upgrade the gateway."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xdb7722f2dc692857b92fe015d17aaa1dea94210c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xdb7722f2dc692857b92fe015d17aaa1dea94210c#code
  proxy_of: "0x810b37598f73b44a93ac25802072dc49244d098f"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xb10a89619b728a4fc907b5ed02d04584ed8df675"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the gateway to check a post-quantum server signature."
evidence_level: source
checks:
- id: "verify"
  source: "0x810b37598f73b44a93ac25802072dc49244d098f"
  file: "project/contracts/ChargingGateway.sol"
  lines: [435, 436]
  has: "if (recoveredSigner != _getStorage().signer) revert InvalidSignature();"
  says: "the ECDSA-recovered address must equal the stored signer"
  for: [evidence-1, what, justification, action]
- id: "deposit-sig"
  source: "0x810b37598f73b44a93ac25802072dc49244d098f"
  file: "project/contracts/ChargingGateway.sol"
  line: 208
  has: "_verifySignature(structHash, signature);"
  says: "deposit checks the server signature"
  for: [what, justification, action]
- id: "register-sig"
  source: "0x810b37598f73b44a93ac25802072dc49244d098f"
  file: "project/contracts/ChargingGateway.sol"
  line: 266
  has: "_verifySignature(structHash, signature);"
  says: "register checks the server signature"
  for: [what]
- id: "withdraw-sig"
  source: "0x810b37598f73b44a93ac25802072dc49244d098f"
  file: "project/contracts/ChargingGateway.sol"
  lines: [306, 315]
  has: "IERC20(mainToken).safeTransfer(msg.sender, params.amount);"
  says: "a merchant withdraws its balance only after the server signature is checked"
  for: [what, whose]
- id: "setsigner"
  source: "0x810b37598f73b44a93ac25802072dc49244d098f"
  file: "project/contracts/ChargingGateway.sol"
  lines: [322, 327]
  has: "function setSigner(address signer_) external onlyAdmin {"
  says: "the admin can replace the stored signer"
  for: [evidence-2, what]
- id: "signer"
  call: "0xdb7722f2dc692857b92fe015d17aaa1dea94210c"
  fn: "signer()(address)"
  is: "0xcedb448c9e342bbbc242ac666f3a7d3d728701c8"
  says: "the stored server signer at the block"
  for: [what]
- id: "admin"
  call: "0xdb7722f2dc692857b92fe015d17aaa1dea94210c"
  fn: "admin()(address)"
  is: "0xb10a89619b728a4fc907b5ed02d04584ed8df675"
  says: "the admin that can call setSigner"
  for: [evidence-2, what]
- id: "token"
  call: "0xdb7722f2dc692857b92fe015d17aaa1dea94210c"
  fn: "mainToken()(address)"
  is: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  says: "the gateway's token is USDC"
  for: [what]
- id: "do-upgrade"
  call: "0xdb7722f2dc692857b92fe015d17aaa1dea94210c"
  data: "0x4f1ef286000000000000000000000000810b37598f73b44a93ac25802072dc49244d098f00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0xb10a89619b728a4fc907b5ed02d04584ed8df675"
  is: "0x"
  says: "an upgrade passes when 0xb10a…f675 calls it"
  for: [justification, action, notes]
- id: "do-upgrade-other"
  call: "0xdb7722f2dc692857b92fe015d17aaa1dea94210c"
  data: "0x4f1ef286000000000000000000000000810b37598f73b44a93ac25802072dc49244d098f00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes]
- id: "deposit-credit"
  source: "0x810b37598f73b44a93ac25802072dc49244d098f"
  file: "project/contracts/ChargingGateway.sol"
  line: 228
  has: "$.balances[params.merchantId] += netAmount;"
  says: "deposits are credited to merchant balances"
  for: [whose]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- charginggateway-db7722f2-rotate-signer-before-migrating
---

## What happens

This gateway holds merchants' USDC and pays a withdrawal when its stored server key signs it with ECDSA. A quantum attacker who derives that key can sign withdrawals of every balance deposited.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x810b37598f73b44a93ac25802072dc49244d098f#code) recovers the signer with ECDSA and reverts unless it equals the stored signer.
- [setSigner](https://etherscan.io/address/0x810b37598f73b44a93ac25802072dc49244d098f#code) lets the admin, an account with no code, replace the signer.

## Reviewer notes

### Mechanism

deposit (183-240), register (244-275) and withdraw (277-318) each hash their terms with EIP-712 and call _verifySignature (430-437): ECDSA.recoverCalldata must return signer. setSigner is the admin's. The gateway was deployed in 2026 and has taken no deposit yet. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 212 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x810b37598f73b44a93ac25802072dc49244d098f
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0xb10a89619b728a4fc907b5ed02d04584ed8df675
- the verified source of 0x810b37598f73b44a93ac25802072dc49244d098f can upgrade: _authorizeUpgrade in ChargingGateway does not always revert
- Etherscan for 0xdb7722f2dc692857b92fe015d17aaa1dea94210c: verified, name TransparentProxy
- Sourcify and Etherscan (a Similar Match only) for 0x810b37598f73b44a93ac25802072dc49244d098f: not verified; Etherscan shows only a Similar Match of m_8df0b37d5ae27dd285613478696afffabf2805b9, a lead
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: another path to the balances: they leave only through withdraw.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
