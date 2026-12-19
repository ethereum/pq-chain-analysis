---
id: multisighot-bd00db15-rotate-signer-before-migrating
format: 2
title: Hot wallet payouts stop if a hot manager's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until a hot manager moves to real code; the cold multisig can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbd00db15ec30d4caa7ef36f38cff6407009ec80d'
  name: MultiSigHot
  code: verified
  code_url: https://etherscan.io/address/0x5693158bfb3ed1eb7179fc8409d8b186dc6c3c1e#code
  proxy_of: '0x5693158bfb3ed1eb7179fc8409d8b186dc6c3c1e'
  copies: 3
  family: 5e45baa24652a77ca857870852a14343
  upgradeable: 'no'
  admin: '0xa4cc882f50d98a1a8866170b0195c97b22f1d2e8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Add a new hot manager key, then remove the old one, with cold multisig signatures before that manager's
  account takes real code.
evidence_level: source
checks:
- id: merchant
  source: '0x5693158bfb3ed1eb7179fc8409d8b186dc6c3c1e'
  file: MultiSigHot.sol
  line: 11
  has: Merchant hot-wallet MultiSig
  says: the verified source describes the contract as a merchant hot-wallet multisig
  for:
  - what
- id: wverify
  source: '0x5693158bfb3ed1eb7179fc8409d8b186dc6c3c1e'
  file: MultiSigHot.sol
  lines:
  - 152
  - 157
  has: verifyMultiSigSignature(_managerInfo, dataHash, signatures);
  says: withdrawAsset checks the hot managers' signatures before any transfer
  for:
  - what
- id: wsend
  source: '0x5693158bfb3ed1eb7179fc8409d8b186dc6c3c1e'
  file: MultiSigHot.sol
  line: 169
  has: IAsset(from).sendEths(ethTransactions);
  says: withdrawAsset then makes the asset contract send the payout
  for:
  - what
- id: ecdsa
  source: '0x5693158bfb3ed1eb7179fc8409d8b186dc6c3c1e'
  file: MultiSig.sol
  line: 264
  has: currentOwner = ecrecover(getHashWithTimestamp(dataHash, t), v, r, s);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x5693158bfb3ed1eb7179fc8409d8b186dc6c3c1e'
  file: MultiSig.sol
  line: 266
  has: if (currentOwner != managers[j]) revert InvalidSignature();
  says: the recovered address must equal a stored manager
  for:
  - evidence-1
  - justification
  - what
- id: loop
  source: '0x5693158bfb3ed1eb7179fc8409d8b186dc6c3c1e'
  file: MultiSig.sol
  lines:
  - 260
  - 265
  has: for (uint i; i < managerNumber; ++i) {
  says: managerNumber signatures are checked, in ascending signer order
  for:
  - evidence-1
  - what
- id: allinit
  source: '0x5693158bfb3ed1eb7179fc8409d8b186dc6c3c1e'
  file: MultiSigHot.sol
  line: 61
  has: managerInfo = ManagerInfo(length, expirationTime, _managers);
  says: at init the threshold is the number of hot managers
  for:
  - evidence-1
  - what
- id: alladd
  source: '0x5693158bfb3ed1eb7179fc8409d8b186dc6c3c1e'
  file: MultiSigHot.sol
  line: 114
  has: managerInfo.managerNumber = managers.length;
  says: after adding a manager the threshold is again the number of hot managers
  for:
  - evidence-1
  - what
- id: noratio
  source: '0x5693158bfb3ed1eb7179fc8409d8b186dc6c3c1e'
  file: MultiSigHot.sol
  lines:
  - 142
  - 143
  has: revert();
  says: setManagerRatio always reverts in the hot wallet, so the threshold cannot be lowered
  for:
  - evidence-1
  - what
- id: add
  source: '0x5693158bfb3ed1eb7179fc8409d8b186dc6c3c1e'
  file: MultiSigHot.sol
  lines:
  - 90
  - 112
  has: managers[_index] = _target;
  says: addManager inserts a hot manager after the cold managers' signatures are checked
  for:
  - action
  - evidence-3
  - justification
  - what
- id: rm
  source: '0x5693158bfb3ed1eb7179fc8409d8b186dc6c3c1e'
  file: MultiSigHot.sol
  lines:
  - 121
  - 126
  has: verifyMultiSigSignature(coldInfo, dataHash, signatures);
  says: rmManager is authorised by the cold multisig's managers
  for:
  - action
  - evidence-3
  - justification
  - what
- id: rmmin
  source: '0x5693158bfb3ed1eb7179fc8409d8b186dc6c3c1e'
  file: MultiSigHot.sol
  line: 131
  has: if (length <= 2) revert InvalidHotManagerLength();
  says: rmManager refuses to shrink a list of two, so a new key is added before the old one is removed
  for:
  - action
- id: coldinfo
  source: '0x5693158bfb3ed1eb7179fc8409d8b186dc6c3c1e'
  file: MultiSigHot.sol
  line: 92
  has: MultiSig(multiSigCold).getManagerInfo();
  says: the signers for adding a hot manager are the managers of the stored cold multisig
  for:
  - action
  - evidence-3
- id: mgrs
  call: '0xbd00db15ec30d4caa7ef36f38cff6407009ec80d'
  fn: getManagerInfo()(uint256,uint256,address[])
  is:
  - 2
  - 86400
  - - '0x6c940d2b7d0770814d9adc522f25694ab1887471'
    - '0x7046ec1e62f0a2a2851372072199239a93695e48'
  says: the hot wallet has two managers and both must sign
  for:
  - evidence-2
  - what
- id: cold
  call: '0xbd00db15ec30d4caa7ef36f38cff6407009ec80d'
  fn: multiSigCold()(address)
  is: '0xda9049fcb059df072f2edc51f654294247f79615'
  says: the cold multisig whose managers can replace a hot manager
  for:
  - action
  - evidence-3
- id: coldmgrs
  call: '0xda9049fcb059df072f2edc51f654294247f79615'
  fn: getManagerInfo()(uint256,uint256,address[])
  is:
  - 2
  - 86400
  - - '0x49d2fe9ca88eee0a9b703afdbce2c73bd9c5be47'
    - '0x68dfb0779b658c92d2d733145d9da63b5bd0ae11'
    - '0xe4a5a034041c09d1cb4ae14886c66d52e63f2c1f'
  says: the cold multisig has three managers and two must sign
  for:
  - action
  - evidence-3
  - justification
- id: coldc1
  code: '0x49d2fe9ca88eee0a9b703afdbce2c73bd9c5be47'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the first cold manager holds an EIP-7702 delegation, which still recovers
  for:
  - action
  - evidence-3
- id: coldc2
  code: '0x68dfb0779b658c92d2d733145d9da63b5bd0ae11'
  is: empty
  says: the second cold manager has no code and can sign
  for:
  - action
  - evidence-3
- id: coldc3
  code: '0xe4a5a034041c09d1cb4ae14886c66d52e63f2c1f'
  is: empty
  says: the third cold manager has no code and can sign
  for:
  - action
  - evidence-3
- id: paused
  call: '0xbd00db15ec30d4caa7ef36f38cff6407009ec80d'
  fn: assetPaused()(bool)
  is: false
  says: payouts are not paused
  for:
  - evidence-2
- id: lazy
  call: '0xbd00db15ec30d4caa7ef36f38cff6407009ec80d'
  fn: getLazyTime()(uint256)
  is: 0
  says: no minimum age is required of a signature's timestamp
  for:
  - notes
- id: used
  tx: '0x64b86b9f14c41c885010cef8b65c6141f8a1fd590d81bac08aa018172b69ad11'
  to: '0xbd00db15ec30d4caa7ef36f38cff6407009ec80d'
  ok: true
  says: a payout signed by the hot managers succeeded
  for:
  - evidence-2
- id: code1
  code: '0x6c940d2b7d0770814d9adc522f25694ab1887471'
  is: empty
  says: the first hot manager has no code and can sign
  for:
  - evidence-2
- id: code2
  code: '0x7046ec1e62f0a2a2851372072199239a93695e48'
  is: empty
  says: the second hot manager has no code and can sign
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bd00db15, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: 'agree: minor, not blocking: the card does not name the asset contract the payouts come from, so a reader
    cannot tell how much money is behind the stopped payouts'
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A MultiSigHot clone: payouts need ECDSA signatures from both stored hot managers, which only
    the linked cold multisig (2 of 3 managers, keys usable today) can replace. Re-rated from LOW to INFORMATIONAL
    (PQ-17), a migration notice; payouts are live at the block. The refuter agreed after one read; no correction
    by the reader.'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every hot manager must sign with ECDSA (wverify, ecdsa, match, loop, allinit); cold multisig swaps managers (add, rm); managers read (mgrs), not paused"
  claims: "b85896cc01a809ff67615595b273245b11ecb0da66f591b4010211915c667812"
related: []
---

## What happens

This merchant hot wallet pays out only when every one of its stored hot managers signs with ECDSA. A manager whose account takes real code stops counting, so payouts stop until the cold multisig replaces that key; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x5693158bfb3ed1eb7179fc8409d8b186dc6c3c1e#code) recovers one ECDSA signature per hot manager, and every stored manager must sign.
- Its two hot managers signed a [payout](https://etherscan.io/tx/0x64b86b9f14c41c885010cef8b65c6141f8a1fd590d81bac08aa018172b69ad11); both accounts have no code, and payouts are not paused.
- [addManager and rmManager](https://etherscan.io/address/0x5693158bfb3ed1eb7179fc8409d8b186dc6c3c1e#code) let two of the linked cold multisig's three managers swap a hot manager; none has real code.

## Reviewer notes

### Mechanism

This address is a minimal clone of MultiSigHot. withdrawAsset and batchWithdrawAsset (MultiSigHot.sol 152-185, 193-234) hash the call with this contract's nonce and run verifyMultiSigSignature (MultiSig.sol 248-269) against the stored managerInfo, then call sendEths or sendErc20 on the asset contract passed as `from`. verifyMultiSigSignature loops managerNumber times, recovers each signature with ecrecover over the hash and a timestamp, requires ascending recovered addresses and that each equals managers[j]. In the hot wallet managerNumber is the list length (set at init, line 61, and by addManager, line 114; setManagerRatio reverts, line 142-143), so every hot manager must sign. At the block: assetPaused false, lazyTime 0, window 86,400 s. A manager whose account takes real code recovers to nothing under EIP-8151, and no payout can pass. addManager and rmManager (lines 90-140) take signatures checked against the cold multisig's getManagerInfo (multiSigCold, set once by the owner in initMultiSigCold), not the hot managers, so the cold side can swap a hot key; rmManager refuses a list of two or fewer, so with two managers the new key is added first and the old one removed after. The cold multisig needs 2 of its 3 managers (one EIP-7702 delegation, two without code), so rotation is open; their ECDSA signatures face the same notice.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a manager with code: verifyMultiSigSignature (MultiSig.sol 248-269) calls only ecrecover.
- Ruled out: a direct-call payout: the only functions a manager calls by itself (setOperator, setAssetPausedOperator) set roles and move no funds.
- Ruled out: a fixed gas amount for the recovery: the code uses Solidity's ecrecover, which forwards the gas left; the scan found no constant.
- Ruled out: lowering the threshold to bypass a migrated manager: setManagerRatio reverts in this code (MultiSigHot.sol 142-143).
- Ruled out: the owner replacing hot managers: initMultiSigCold is owner-only and runs once (status 10, lines 52-54); later changes need cold signatures.
- Ruled out: the family's replay 0x74b4f8eb1ef0b72c27bec9dfcc9c5cb51c9c35be8effb65664ea1ca869748333 (setManagerExpTime) fails under EIP-8151 as sent; that is a sender gas-limit matter for its own row and is not cited here.

### Questions

- Whose money do this wallet's payouts move (the merchant's or its customers'), and which asset contracts name this address their owner? The source does not say and no read here shows it.
- What this address itself holds beyond priced tokens (sweepToken can move it) is not read; the card makes no claim about it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
