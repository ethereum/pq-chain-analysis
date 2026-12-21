---
id: zapv3-d39c3aa4-rotate-signer-before-migrating
format: 2
title: Fee vouchers stop verifying once the fee signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the fee signer's account takes real code; the key can be replaced first and
  zaps work without it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd39c3aa40eecdf9fd83f0bf66687f32072a590af'
  name: ZapV3
  code: verified
  code_url: https://etherscan.io/address/0xd39c3aa40eecdf9fd83f0bf66687f32072a590af#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5de96cb482decc496d110655cf97666da7937e60'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Before the fee signer's account takes real code, replace the key with setFeeSigner through the owner timelock;
  zaps without a voucher work.
evidence_level: source
checks:
- id: mint
  source: '0xd39c3aa40eecdf9fd83f0bf66687f32072a590af'
  file: src/ZapV3.sol
  lines:
  - 941
  - 955
  has: IPM(p.positionManager).mint(
  says: positions with tick bounds are minted through the position manager
  for:
  - what
- id: fee-charged
  source: '0xd39c3aa40eecdf9fd83f0bf66687f32072a590af'
  file: src/ZapBase.sol
  lines:
  - 673
  - 678
  has: reserved = Math.mulDiv(pulled, bips, 10_000);
  says: the fee is set aside at the rate the voucher resolves to
  for:
  - what
- id: signer
  source: '0xd39c3aa40eecdf9fd83f0bf66687f32072a590af'
  file: src/ZapBase.sol
  line: 102
  has: address public feeSigner;
  says: the fee signer is one key kept in storage
  for:
  - what
- id: backend
  source: '0xd39c3aa40eecdf9fd83f0bf66687f32072a590af'
  file: src/ZapBase.sol
  line: 100
  has: Address of the key used by the backend to sign vouchers.
  says: the source names the backend as the holder of the voucher key
  for:
  - what
- id: empty-default
  source: '0xd39c3aa40eecdf9fd83f0bf66687f32072a590af'
  file: src/ZapBase.sol
  line: 519
  has: if (auth.signature.length == 0) return defaultFeeBips;
  says: a zap with an empty voucher signature pays the default rate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-voucher-entry
  source: '0xd39c3aa40eecdf9fd83f0bf66687f32072a590af'
  file: src/ZapV3.sol
  line: 158
  has: return _zapInInternal(_toEx(p, 0), false, false, _noFeeAuth());
  says: the plain zap entry point supplies an empty voucher
  for:
  - evidence-2
  - justification
  - what
- id: recover
  source: '0xd39c3aa40eecdf9fd83f0bf66687f32072a590af'
  file: src/ZapBase.sol
  lines:
  - 558
  - 559
  has: if (err != ECDSA.RecoverError.NoError || recovered != signer_) revert BadVoucherSignature();
  says: a voucher is rejected unless ECDSA recovers the stored fee signer
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xd39c3aa40eecdf9fd83f0bf66687f32072a590af'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 192
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, and an empty answer is an invalid signature
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0xd39c3aa40eecdf9fd83f0bf66687f32072a590af'
  has: '0x1626ba7e'
  absent: true
  says: the runtime code holds no ERC-1271 signature check
  for:
  - evidence-1
  - what
- id: fee-on
  call: '0xd39c3aa40eecdf9fd83f0bf66687f32072a590af'
  fn: feeRecipient()(address)
  is: '0x8e1c306328d191965db9e9f615e8ebeafd528683'
  says: 'the fee is on at the block: feeRecipient is set'
  for:
  - what
- id: signer-set
  call: '0xd39c3aa40eecdf9fd83f0bf66687f32072a590af'
  fn: feeSigner()(address)
  is: '0x8e1c306328d191965db9e9f615e8ebeafd528683'
  says: the key vouchers are checked against, set at the block
  for:
  - evidence-3
- id: signer-eoa
  code: '0x8e1c306328d191965db9e9f615e8ebeafd528683'
  is: empty
  says: the fee signer is an account with no code at the block
  for:
  - evidence-3
  - what
- id: default-rate
  call: '0xd39c3aa40eecdf9fd83f0bf66687f32072a590af'
  fn: defaultFeeBips()(uint16)
  is: 10
  says: the default fee rate set at the block
  for:
  - evidence-2
  - what
- id: setter
  source: '0xd39c3aa40eecdf9fd83f0bf66687f32072a590af'
  file: src/ZapBase.sol
  lines:
  - 472
  - 474
  has: function setFeeSigner(address signer) external onlyOwner
  says: the owner replaces the fee signer in one call
  for:
  - action
  - evidence-3
  - justification
- id: owner
  call: '0xd39c3aa40eecdf9fd83f0bf66687f32072a590af'
  fn: owner()(address)
  is: '0x5de96cb482decc496d110655cf97666da7937e60'
  says: the only address that can replace the key
  for:
  - action
  - evidence-3
  - justification
- id: delay
  call: '0x5de96cb482decc496d110655cf97666da7937e60'
  fn: getMinDelay()(uint256)
  is: 86400
  says: the owner enforces a one-day minimum delay on its operations
  for:
  - action
- id: owner-ran
  nonce: '0x5de96cb482decc496d110655cf97666da7937e60'
  is: 1
  says: the owner has executed one operation, so it is not an unused address
  for:
  - notes
- id: not-paused
  call: '0xd39c3aa40eecdf9fd83f0bf66687f32072a590af'
  fn: paused()(bool)
  is: false
  says: zaps are not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d39c3aa4, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ZapV3 mints liquidity positions and charges a fee per zap. A voucher signed by the stored feeSigner
    sets the zap''s fee rate: an empty signature resolves to defaultFeeBips before the signer is read (ZapBase.sol
    line 519), and a non-empty one is checked against the cap, deadline, notional and nonce and must recover to
    feeSigner through ECDSA.tryRecover (lines 558-559), with no ERC-1271 branch. The signer at the block is 0x8e1c3063,
    an account with no code; setFeeSigner is onlyOwner and the owner is the 1-day timelock 0x5de96cb4. A voucher
    from a signer whose account takes real code reverts BadVoucherSignature, while a zap without one still pays
    the default rate, so nothing is locked: PQ-17 migration notice, INFORMATIONAL.'
- who: "reader-90"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999. ZapBase.sol stores feeSigner (line 102), resolves an empty voucher signature to defaultFeeBips before reading the signer (line 519), and for a non-empty one checks the cap, deadline, notional and nonce and requires ECDSA.tryRecover of the EIP-712 digest to equal the stored signer (lines 558-559), with no ERC-1271 branch. The signer at the block is 0x8e1c3063, an account with no code, the fee is on and the contract is not paused; setFeeSigner is onlyOwner and the owner is the timelock 0x5de96cb4. A voucher from a signer whose account takes real code therefore reverts, while a zap without one still pays the default rate, so nothing is locked and INFORMATIONAL is right."
  claims: "9c8835beb29cd8484956b48bcc238da79639f98b84c95181488f8729e955c21f"
related: []
---

## What happens

The contract mints liquidity positions and charges a fee per zap. A voucher signed by one stored key sets the zap's fee rate and is checked with ECDSA only. With the fee on, as now, zaps carrying a voucher from a signer whose account takes real code revert; zaps without one pay the default rate.

## Evidence

- The [verified source](https://etherscan.io/address/0xd39c3aa40eecdf9fd83f0bf66687f32072a590af#code) recovers each voucher with ECDSA and rejects it unless the result is the stored fee signer.
- An [empty voucher signature](https://etherscan.io/address/0xd39c3aa40eecdf9fd83f0bf66687f32072a590af#code) resolves to the default rate, so a zap works without the signer.
- The fee signer [0x8e1C3063](https://etherscan.io/address/0x8e1c306328d191965db9e9f615e8ebeafd528683#code) is an account with no code; setFeeSigner replaces it, through the owner.

## Reviewer notes

### Mechanism

ZapV3's entry points pass either the caller's voucher or an empty one from _noFeeAuth (ZapV3.sol:158) to _zapInInternal, which calls _reserveFee (ZapBase.sol:666). That returns 0 when feeRecipient is zero (line 670) and otherwise resolves the rate in _effectiveFeeBips: an empty signature returns defaultFeeBips (line 519); a non-empty one reads the stored feeSigner (line 521) and, when it is set, checks the cap, deadline, notional and nonce, builds an EIP-712 digest bound to msg.sender and the quote token, and calls ECDSA.tryRecover (line 558). The recovered address must equal feeSigner or the zap reverts BadVoucherSignature (line 559). There is no ERC-1271 branch anywhere on this path. OZ's tryRecover calls the ecrecover precompile (ECDSA.sol:190) and turns an empty answer into InvalidSignature (lines 191-192), which is what EIP-8151 makes of a recovered account with real code, so a voucher from such a key reverts. setFeeSigner (ZapBase.sol:472-474) is onlyOwner; the owner at the block is the timelock 0x5De96cb482decC496D110655cf97666da7937E60 (getMinDelay 86400, nonce 1). The source names the backend as the holder of this key (ZapBase.sol:100), and the fee it sets is sent to feeRecipient (line 803). At the block feeRecipient and feeSigner are both 0x8e1C306328d191965dB9e9f615E8ebEAfD528683, an account with no code, defaultFeeBips is 10 and paused is false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 fallback for a signer with code: the voucher is only ever recovered with ECDSA, and the runtime code holds no 0x1626ba7e selector in either form the tool scans.
- Ruled out: a fixed gas amount for the recovery: the call is a plain ecrecover that forwards all gas, and the study's record holds no replay of this address, so nothing here fails at activation with nobody migrating.
- Ruled out: the key being unset, already a contract, or another variable: feeSigner() is 0x8e1c306328d191965db9e9f615e8ebeafd528683 at the block and that account has no code; the code compares the recovery with that same variable.
- Ruled out: the signed path being closed: feeRecipient is set, so the fee is on and every zap presenting a voucher reaches the check, and the contract is not paused.
- Ruled out: a direct call for the signer's own act: the fee signer has no direct call here; only the owner timelock can change the rate for everyone, which is a different act.
- Ruled out: another party holding the voucher and relying on it: a voucher is checked in the same call that uses it, and the caller can always zap without one, so this is not a later re-check.
- Ruled out: the address being unused implementation code: it is the verified contract itself, not a proxy, with its owner set to a timelock that has executed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
