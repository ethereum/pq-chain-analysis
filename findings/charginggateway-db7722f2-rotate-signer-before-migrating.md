---
id: charginggateway-db7722f2-rotate-signer-before-migrating
format: 2
title: Charging gateway stops if its server signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the server signer key moves to real code; the admin can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdb7722f2dc692857b92fe015d17aaa1dea94210c'
  name: ChargingGateway
  code: verified
  code_url: https://etherscan.io/address/0x810b37598f73b44a93ac25802072dc49244d098f#code
  proxy_of: '0x810b37598f73b44a93ac25802072dc49244d098f'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb10a89619b728a4fc907b5ed02d04584ed8df675'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Set a new server signer with setSigner before moving the current signer key's account to real code.
evidence_level: source
checks:
- id: verify
  source: '0x810b37598f73b44a93ac25802072dc49244d098f'
  file: project/contracts/ChargingGateway.sol
  lines:
  - 435
  - 436
  has: if (recoveredSigner != _getStorage().signer) revert InvalidSignature();
  says: the ECDSA-recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: deposit-sig
  source: '0x810b37598f73b44a93ac25802072dc49244d098f'
  file: project/contracts/ChargingGateway.sol
  line: 208
  has: _verifySignature(structHash, signature);
  says: deposit checks the server signature
  for:
  - what
- id: register-sig
  source: '0x810b37598f73b44a93ac25802072dc49244d098f'
  file: project/contracts/ChargingGateway.sol
  line: 266
  has: _verifySignature(structHash, signature);
  says: register checks the server signature
  for:
  - what
- id: withdraw-sig
  source: '0x810b37598f73b44a93ac25802072dc49244d098f'
  file: project/contracts/ChargingGateway.sol
  lines:
  - 306
  - 315
  has: IERC20(mainToken).safeTransfer(msg.sender, params.amount);
  says: a merchant withdraws its balance only after the server signature is checked
  for:
  - what
  - whose
- id: deposit-credit
  source: '0x810b37598f73b44a93ac25802072dc49244d098f'
  file: project/contracts/ChargingGateway.sol
  line: 228
  has: $.balances[params.merchantId] += netAmount;
  says: deposits are credited to merchant balances
  for:
  - whose
- id: setsigner
  source: '0x810b37598f73b44a93ac25802072dc49244d098f'
  file: project/contracts/ChargingGateway.sol
  lines:
  - 322
  - 327
  has: function setSigner(address signer_) external onlyAdmin {
  says: the admin can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xdb7722f2dc692857b92fe015d17aaa1dea94210c'
  fn: signer()(address)
  is: '0xcedb448c9e342bbbc242ac666f3a7d3d728701c8'
  says: the stored server signer at the block
  for:
  - what
- id: signer-code
  code: '0xcedb448c9e342bbbc242ac666f3a7d3d728701c8'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: admin
  call: '0xdb7722f2dc692857b92fe015d17aaa1dea94210c'
  fn: admin()(address)
  is: '0xb10a89619b728a4fc907b5ed02d04584ed8df675'
  says: the admin that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-code
  code: '0xb10a89619b728a4fc907b5ed02d04584ed8df675'
  is: empty
  says: the admin is an account with no code
  for:
  - evidence-2
- id: token
  call: '0xdb7722f2dc692857b92fe015d17aaa1dea94210c'
  fn: mainToken()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the gateway's token is USDC
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdb7722f2dc692857b92fe015d17aaa1dea94210c'
  is: 0
  says: the gateway holds no USDC
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdb7722f2dc692857b92fe015d17aaa1dea94210c'
  is: 0
  says: the gateway holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-db7722f2, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: the ChargingGateway proxy checks deposits, merchant sign-ups and withdrawals
    against one server signer with plain ECDSA (no ERC-1271); the admin can replace it with setSigner.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySignature (ChargingGateway.sol:430-437) gates deposit, register and withdraw on the stored signer; setSigner (322, onlyAdmin) lets the codeless admin rotate it"
  claims: "831df6104150a9858ccdef87954431d00751c3d98fb7ddbc4e2baa65615f1e59"
related: []
---

## What happens

This USDC gateway accepts deposits, merchant sign-ups and merchant withdrawals only with an ECDSA signature from its stored server signer. If that key's account takes real code, all three revert until the admin sets a new signer; an EIP-7702 delegation still works. It holds no USDC or ETH now.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x810b37598f73b44a93ac25802072dc49244d098f#code) recovers the signer with ECDSA and reverts unless it equals the stored signer.
- [setSigner](https://etherscan.io/address/0x810b37598f73b44a93ac25802072dc49244d098f#code) lets the admin, an account with no code, replace the signer.

## Reviewer notes

### Mechanism

The proxy runs ChargingGateway. deposit (lines 183-240), register (244-275) and withdraw (277-318) each build an EIP-712 struct hash and call _verifySignature (lines 430-437), which recovers the address with ECDSA.recoverCalldata and reverts with InvalidSignature unless it equals the stored signer (0xcedb448c9e342bbbc242ac666f3a7d3d728701c8 at the block, an account with no code). There is no ERC-1271 path. setSigner (lines 322-330, onlyAdmin) replaces the signer; the admin at the block is 0xb10a89619b728a4fc907b5ed02d04584ed8df675, also the owner that can upgrade. Merchant balances leave only through withdraw, which needs the server signature; withdrawPlatformBalance moves only the platform balance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature only compares the ECDSA-recovered address (lines 430-437).
- Ruled out: a signer already with code: the stored signer has no code at the block.
- Ruled out: a direct path without the server signature for deposit, register or merchant withdraw: none in the source; charge is called by the signer itself and moves no tokens.
- Ruled out: a gas amount fixed in code: the recovery goes through OpenZeppelin ECDSA, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
