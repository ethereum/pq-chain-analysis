---
id: cashmerecctp-d156ffb5-rotate-signer-before-migrating
format: 2
title: Cashmere CCTP bridge stops transfers if its signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and an admin can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd156ffb54871f4562744d6be5d6321b5bffca3b6'
  name: CashmereCCTP
  project: cashmere
  label: 'Cashmere: CCTP Bridge'
  code: verified
  code_url: https://etherscan.io/address/0xd156ffb54871f4562744d6be5d6321b5bffca3b6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 7
  whose: operator
  basis: held
activity:
  txs_90d: 246
impact: liveness
action: Replace the signer key with setSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: compare
  source: '0xd156ffb54871f4562744d6be5d6321b5bffca3b6'
  file: src/CashmereCCTP.sol
  lines:
  - 154
  - 156
  has: if (ecrecover(_hash, v, r, s) != state.signer) { revert InvalidSignature(); }
  says: the recovered address must equal the stored signer, or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: v2-guarded
  source: '0xd156ffb54871f4562744d6be5d6321b5bffca3b6'
  file: src/CashmereCCTP.sol
  lines:
  - 375
  - 392
  has: _verifySignature(
  says: the internal transferV2 function carries the signature check
  for:
  - what
- id: deposit
  source: '0xd156ffb54871f4562744d6be5d6321b5bffca3b6'
  file: src/CashmereCCTP.sol
  line: 402
  has: tokenMessengerV2.depositForBurnWithHook(
  says: the guarded transfer is what sends the USDC to Circle
  for:
  - what
- id: pull
  source: '0xd156ffb54871f4562744d6be5d6321b5bffca3b6'
  file: src/CashmereCCTP.sol
  line: 308
  has: _transferFrom(sender, address(this), usdcTransferAmount);
  says: the user's USDC is pulled in the same call that forwards it
  for:
  - notes
- id: setter
  source: '0xd156ffb54871f4562744d6be5d6321b5bffca3b6'
  file: src/CashmereCCTP.sol
  line: 210
  has: function setSigner(address _signer) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: setSigner replaces the stored signer and only an admin role holder can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd156ffb54871f4562744d6be5d6321b5bffca3b6'
  fn: state()(address,uint32,uint32,uint16,bool,bool,uint128,uint128)
  is:
  - '0x37b92888c1fc6f10d35a5f687e508a5c1107becf'
  - 5667
  - 30000000
  - 0
  - false
  - false
  - 8000000000000000
  - 1792425095
  says: the stored signer is 0x37b92888c1fc6f10d35a5f687e508a5c1107becf and the contract is not paused
  for:
  - what
- id: signer-code
  code: '0x37b92888c1fc6f10d35a5f687e508a5c1107becf'
  is: empty
  says: the signer account holds no code, so its signature still recovers
  for:
  - what
- id: signer-nonce
  nonce: '0x37b92888c1fc6f10d35a5f687e508a5c1107becf'
  is: 0
  says: 'the signer has never sent a transaction: it is a signing-only key'
  for:
  - notes
- id: admin
  call: '0xd156ffb54871f4562744d6be5d6321b5bffca3b6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x3a2de028a50779236eb9c4315522e66b7c9cbc8d'
  is: true
  says: 0x3a2de028a50779236eb9c4315522e66b7c9cbc8d holds the admin role at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-code
  code: '0x3a2de028a50779236eb9c4315522e66b7c9cbc8d'
  is: empty
  says: the admin is an account with no code, so it can call setSigner itself
  for:
  - evidence-2
- id: admin-nonce
  nonce: '0x3a2de028a50779236eb9c4315522e66b7c9cbc8d'
  is: 160
  says: the admin has sent 160 transactions, so it is a live key
  for:
  - notes
- id: live
  logs: '0xd156ffb54871f4562744d6be5d6321b5bffca3b6'
  topic: '0x99820c9006ede8f2cc4d50fd1d69dc1dbb1e3bdd7abc6c6a7d61f77d0af9083e'
  from: 26428000
  to: 26429999
  count: 1
  says: a real transfer passed the check at block 26,356,580, and the last CashmereTransfer is at block 26,428,810
  for:
  - evidence-3
  - what
- id: tx
  tx: '0x6bc056844a93949e421bfbf30ae4f2df2d3197844c29c3b864be6d6e886c06fe'
  to: '0xd156ffb54871f4562744d6be5d6321b5bffca3b6'
  ok: true
  says: a real transferV2 call with a signature succeeded
  for:
  - evidence-3
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd156ffb54871f4562744d6be5d6321b5bffca3b6'
  is: 3227094030845632
  says: the contract holds about 0.0032 ETH
  for:
  - whose
- id: usdc-balance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd156ffb54871f4562744d6be5d6321b5bffca3b6'
  is: 1580000
  says: the contract holds 1.58 USDC
  for:
  - whose
- id: withdraw
  source: '0xd156ffb54871f4562744d6be5d6321b5bffca3b6'
  file: src/CashmereCCTP.sol
  lines:
  - 231
  - 235
  has: ) external onlyRole(DEFAULT_ADMIN_ROLE) nonReentrant {
  says: withdrawFee is callable only by an admin role holder
  for:
  - what
  - whose
- id: withdraw-pay
  source: '0xd156ffb54871f4562744d6be5d6321b5bffca3b6'
  file: src/CashmereCCTP.sol
  lines:
  - 245
  - 246
  has: IERC20(usdc).transfer(_destination, _usdcAmount);
  says: withdrawFee sends the contract's USDC to the destination the admin names
  for:
  - what
  - whose
- id: team
  ref: https://github.com/cashmere-prod/contracts-prod/blob/43700e6cb462f858f259663ac1993777326472eb/evm/src/CashmereCCTP.sol
  says: Cashmere's own repository holds this contract's source, byte for byte, at a full commit
  for:
  - project
- id: signer-not-admin
  call: '0xd156ffb54871f4562744d6be5d6321b5bffca3b6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x37b92888c1fc6f10d35a5f687e508a5c1107becf'
  is: false
  says: the signer key does not hold the admin role, so an admin has to rotate it
  for:
  - notes
- id: withdraw-eth
  source: '0xd156ffb54871f4562744d6be5d6321b5bffca3b6'
  file: src/CashmereCCTP.sol
  line: 246
  has: '(bool success, ) = payable(_destination).call{value: _nativeAmount}("");'
  says: withdrawFee sends the contract's ETH to the same destination
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d156ffb5, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3: no transfer ran in the 2,000 blocks before the block (blocks 26,437,000-26,438,999
    hold no CashmereTransfer); the last transfer is at block 26,428,810, 10,189 blocks (34 hours) before block 26,438,999.
    The bullet should say ''a transfer ran about 10,000 blocks (34 hours) before the block'', and the live check''s
    says should describe its real 26,428,000-26,429,999 window. (the card was edited after this answer)'
- who: reader-63, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17, INFORMATIONAL: Cashmere''s CCTP bridge requires ecrecover to equal the single stored signer
    0x37b92888...7becf, and setSigner is the only writer, callable only by the live admin 0x3a2de028a50779236eb9c4315522e66b7c9cbc8d
    (an EOA with 160 transactions); the signer is a live EOA with no code that signed the last transfers. The signed
    path is live: a real transferV2 passed the check at block 26,356,580 and the last transfer ran at block 26,428,810.
    The  the bridge holds (0.0032 ETH and 1.58 USDC) is the operator''s: a withdrawFee simulation by the admin moves
    it all out without a signature and a non-admin call reverts, so nothing of a user''s stays behind and only the
    bridge''s transfers stop. The refuter agreed on every substantive part but objected that evidence-3 said a transfer
    ran in the 2,000 blocks before the block; the last is at block 26,428,810, about 10,000 blocks (34 hours) earlier,
    so I corrected that sentence and the live check''s says, re-submitted, and settled.'
- who: "reader-63"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Transfers compare the recovered address with the stored signer, setSigner is the only replacement and only the live admin can call it, and a real transfer passed the check at block 26,356,580."
  claims: "f44e1e07549499434840df4b56caa662a63726cdd0a2305bc20618b29cd9f1fe"
related: []
---

## What happens

Transfers need a signature that recovers to one stored key. If that key's account takes real code, recovery returns nothing and transfers revert until an admin replaces it. The signer's account has no code, transfers ran two days before the block, and the admin can withdraw what the contract holds.

## Evidence

- The [verified source](https://etherscan.io/address/0xd156ffb54871f4562744d6be5d6321b5bffca3b6#code) compares the recovered address with the stored signer and reverts when they differ.
- [setSigner](https://etherscan.io/address/0xd156ffb54871f4562744d6be5d6321b5bffca3b6#code) replaces the key; the admin role is held by 0x3a2de028a50779236eb9c4315522e66b7c9cbc8d, an account with no code.
- [A transferV2 call](https://etherscan.io/tx/0x6bc056844a93949e421bfbf30ae4f2df2d3197844c29c3b864be6d6e886c06fe) passed the signature check at block 26,356,580, and the last transfer ran at block 26,428,810, about 10,000 blocks (34 hours) before the block.

## Reviewer notes

### Mechanism

`_verifySignature` (src/CashmereCCTP.sol lines 128-159) splits the 65-byte signature and reverts with `InvalidSignature` unless `ecrecover(_hash, v, r, s)` equals `state.signer`. The modifier is applied to `_transfer` (line 331) and `_transferV2` (line 379), the only two paths to `tokenMessenger.depositForBurn` (line 354) and `tokenMessengerV2.depositForBurnWithHook` (line 402). `setSigner` (lines 210-213) writes `state.signer` and is `onlyRole(DEFAULT_ADMIN_ROLE)`. At block 26,438,999 `state()` returns signer 0x37b92888c1fc6f10d35a5f687e508a5c1107becf with paused false; the admin role is held by 0x3a2de028a50779236eb9c4315522e66b7c9cbc8d, an EOA with 160 transactions. The signer account has no code, nonce 0, and does not hold the admin role. A transferV2 call at block 26,356,580 and one in the 2,000 blocks before the block succeeded, so the signed path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no isValidSignature call in the source; the recovered address is compared only with state.signer, so a signer with real code has no other path.
- Ruled out: A later re-check: the signature is checked in the same call that uses it, the user's own transfer, so nothing another party relied on is re-checked later.
- Ruled out: Path closed: state() at the block has paused false and a signer set, and a transfer ran in the 2,000 blocks before the block.
- Ruled out: Fixed gas: ecrecover is called from Solidity, which forwards all gas, and the dossier lists no replay of this contract, so nothing fails at activation with nobody migrating.
- Ruled out: Direct path: transfer, transferV2, transferWithPermit and transferV2WithPermit all go through _transfer or _transferV2 and the modifier; no unsigned call makes the bridge send USDC.
- Ruled out: Value: the 0.003227 ETH and 1.58 USDC held can be taken out by the admin through withdrawFee, which needs no signature, so no user's funds are locked when the signer stops.
- Ruled out: One address in use: the study lists one address running this code, and this one had 246 transactions in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
