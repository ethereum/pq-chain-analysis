---
id: hermesdelegatev1-3afebc8a-7702-own-key-only
format: 2
title: Account's funds lock if it takes its HermesDelegateV1 logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3afebc8a2cf00ef3ff053f59b11ee7ae7d6a7f41'
  name: HermesDelegateV1
  code: verified
  code_url: https://etherscan.io/address/0x24b576bc271823bf9c24be627b4363b9b00191e9#code
  copies: 1238
  family: '0x549cdd043f01244d50a0e1aca022f7903632fcf01977bb5effd8cfbbdfd50e2b'
value:
  usd: 124577
  whose: users
  basis: held
activity:
  txs_90d: 4
impact: funds-locked
action: Tell HermesDelegateV1 account holders to keep the EIP-7702 delegation, or move to logic with another key,
  before taking real code.
evidence_level: source
checks:
- id: deleg
  code: '0x3afebc8a2cf00ef3ff053f59b11ee7ae7d6a7f41'
  is: delegation
  target: '0x24b576bc271823bf9c24be627b4363b9b00191e9'
  says: the account's code is an EIP-7702 delegation to the verified HermesDelegateV1 logic
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0x3afebc8a2cf00ef3ff053f59b11ee7ae7d6a7f41'
  is: 2
  says: 'the account has nonce 2: it is an EOA'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3afebc8a2cf00ef3ff053f59b11ee7ae7d6a7f41'
  is: '69034695707174695918'
  says: the account holds 69.03 ETH
  for:
  - evidence-3
- id: name
  source: '0x24b576bc271823bf9c24be627b4363b9b00191e9'
  file: contracts/v1/HermesDelegateV1.sol
  line: 71
  has: contract HermesDelegateV1 is HermesBase, IAccount, IERC1271, IERC7821, IERC5267 {
  says: the verified logic is HermesDelegateV1
  for:
  - action
  - name
  - what
- id: own
  source: '0x24b576bc271823bf9c24be627b4363b9b00191e9'
  file: contracts/v1/HermesDelegateV1.sol
  line: 590
  has: isValid = (err == ECDSA.RecoverError.NoError && recovered == address(this));
  says: a signature is valid only when ECDSA recovers the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: uop
  source: '0x24b576bc271823bf9c24be627b4363b9b00191e9'
  file: contracts/v1/HermesDelegateV1.sol
  line: 268
  has: bool isValid = _validateSignature(userOpHash, userOp.signature);
  says: user operations are validated by the own-key check
  for:
  - evidence-1
  - what
- id: signed
  source: '0x24b576bc271823bf9c24be627b4363b9b00191e9'
  file: contracts/v1/HermesDelegateV1.sol
  line: 350
  has: if (!_validateSignature(MessageHashUtils.toTypedDataHash(_domainSeparator(), structHash), signature)) {
  says: a relayed batch with opData runs only after the own-key check
  for:
  - evidence-1
  - evidence-2
  - what
- id: erc1271
  source: '0x24b576bc271823bf9c24be627b4363b9b00191e9'
  file: contracts/v1/HermesDelegateV1.sol
  line: 544
  has: if (_validateSignature(hash, signature)) {
  says: the plain ERC-1271 reply comes from the own-key check
  for:
  - evidence-1
  - what
- id: erc7739
  source: '0x24b576bc271823bf9c24be627b4363b9b00191e9'
  file: contracts/v1/HermesDelegateV1.sol
  line: 574
  has: return _validateSignature(
  says: the ERC-7739 personal-sign reply also comes from the own-key check
  for:
  - notes
- id: self
  source: '0x24b576bc271823bf9c24be627b4363b9b00191e9'
  file: contracts/v1/HermesDelegateV1.sol
  line: 312
  has: if (msg.sender != address(this) && !_isEntryPoint(msg.sender)) {
  says: a batch without opData runs only for the account itself or an EntryPoint
  for:
  - evidence-2
  - what
- id: nostore
  source: '0x24b576bc271823bf9c24be627b4363b9b00191e9'
  file: contracts/v1/HermesDelegateV1.sol
  line: 67
  has: No mutable storage.
  says: the logic keeps no stored key
  for:
  - evidence-1
- id: ep8
  call: '0x3afebc8a2cf00ef3ff053f59b11ee7ae7d6a7f41'
  fn: isSupportedEntryPoint(address)(bool)
  args:
  - '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  is: true
  says: EntryPoint v0.8 is one of the two trusted EntryPoints
  for:
  - evidence-2
- id: ep9
  call: '0x3afebc8a2cf00ef3ff053f59b11ee7ae7d6a7f41'
  fn: isSupportedEntryPoint(address)(bool)
  args:
  - '0x433709009b8330fda32311df1c2afa402ed8d009'
  is: true
  says: EntryPoint v0.9 is the other trusted EntryPoint
  for:
  - evidence-2
- id: reltx
  tx: '0xd91f6851b1e0d546a50e6a6b2dc4b5b9a26d031bf05c2bbed5759903c1347cd3'
  to: '0x3afebc8a2cf00ef3ff053f59b11ee7ae7d6a7f41'
  ok: true
  says: a relayed transaction to the account's execute succeeded
  for:
  - evidence-3
- id: rp1
  replay: '0x3b4bdc661eed12d39b6ca41f622e7dd47310dbfa6467d4bce4a07de5d2ba23b3'
  run: eip8151
  ok: true
  says: another account's transaction succeeds under EIP-8151 alone
  for:
  - notes
- id: rp2
  replay: '0x9748780a8600c7b0f3ba85cea68d4049d6e973dc2bd0053cacf69e9dae59277e'
  run: eip8151
  ok: true
  says: another account's transaction succeeds under EIP-8151 alone
  for:
  - notes
- id: rp3
  replay: '0xbd99b2ae80ddf78e622f56e30de5c13307f9d62ef795cf250d320097dc10dd3c'
  run: eip8151
  ok: true
  says: another account's transaction succeeds under EIP-8151 alone
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-3afebc8a, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: ''a relayed batch only after that check'' reads as the account-or-EntryPoint caller
    check, but the relayed (opData) batch is open to any sender (lines 317-321) and runs only after the own-key
    signature check of line 350; the cited tx was sent by a relayer. Say: ''and a relayed batch from any sender
    only after the account''s own signature is checked''. (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account (nonce 2; 69.03 ETH, its holder''s) delegated to the verified HermesDelegateV1
    0x24b5...91e9. User ops (EntryPoint v0.8/v0.9), relayed batches and all ERC-1271/ERC-7739 replies accept only
    a signature recovering to the account itself (line 590); no stored key (only two immutables). Re-rated LOW ->
    INFORMATIONAL PQ-20 notice, impact funds-locked: as real code no signature passes and EIP-3607 stops it sending.
    Refuter objected only to evidence-2''s wording; the reader corrected it to ''a relayed batch from any sender
    only after the account''s own signature is checked'' and resubmitted ACCEPTED.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1,238, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "391e199af283646ae0acab70db4312b79c4f04335624a283210b76b8df7a63ed"
related: []
---

## What happens

This account runs HermesDelegateV1 logic through an EIP-7702 delegation, which keeps working. User operations, relayed batches and ERC-1271 replies count only if the signature recovers to the account itself. As real code, this logic could not sign, and EIP-3607 blocks it from sending: funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0x24b576bc271823bf9c24be627b4363b9b00191e9#code) accepts a signature only when ECDSA recovers the account's own address; it keeps no stored key.
- Its [execute function](https://etherscan.io/address/0x24b576bc271823bf9c24be627b4363b9b00191e9#code) runs a plain batch only for the account itself or an EntryPoint, and a relayed batch from any sender only after the account's own signature is checked.
- The [account](https://etherscan.io/address/0x3afebc8a2cf00ef3ff053f59b11ee7ae7d6a7f41) delegates to this logic, holds 69.03 ETH and [ran a relayed signed batch](https://etherscan.io/tx/0xd91f6851b1e0d546a50e6a6b2dc4b5b9a26d031bf05c2bbed5759903c1347cd3).

## Reviewer notes

### Mechanism

The address is an EOA (nonce 2) whose code is the EIP-7702 indicator to HermesDelegateV1 0x24b576bc271823bf9c24be627b4363b9b00191e9 (verified; only immutables, no mutable storage, no admin). _validateSignature (lines 587-591) is true only when ECDSA.tryRecover of the hash equals address(this). It decides user operations (line 268; validateUserOp runs only for the EntryPoint v0.8 and v0.9 constants, lines 141-142, 196-201), relayed batches with opData (line 350, after the Hermes nonce is used) and every ERC-1271 form (ERC-7739 typed and personal at lines 559 and 574, the plain fallback at line 544). execute without opData accepts only the account itself or an EntryPoint (line 312). receive and fallback only accept incoming value. As a delegation the account keeps signing under EIP-8151: transaction 0xd91f6851...7cd3, sent by 0xb3220eddbdcec9d3f817be8d9da9e6a1f48fa87e with the account's own delegation authorization, ran a relayed batch whose signature recovered to the account. If the account took this logic as real code, ecrecover would return nothing for it, so no user operation, relayed batch or ERC-1271 reply could pass; a self-call needs a transaction from the account, which EIP-3607 forbids for an account with real code. Its 69.03 ETH would stay locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,238 accounts delegate to this code.
- Ruled out: a stored key or a second signer: _validateSignature (line 590) compares only with address(this), and the logic declares no mutable storage (line 67); the constructor sets only the immutables manager and delegateAddress (lines 185-192). No stored owner exists, so nothing here is a rotate-signer case and no event log is needed.
- Ruled out: a direct path for another party: execute without opData reverts for any caller other than the account itself or an EntryPoint (line 312); with opData it needs the account's own signature (line 350).
- Ruled out: breaks-by-itself, gas: the recovery is OpenZeppelin ECDSA.tryRecover, a precompile call that forwards all gas. The family's three replays (0x3b4bdc66...23b3, 0x9748780a...277e, 0xbd99b2ae...dc3c) belong to other accounts and succeed under EIP-8151 alone; not cited.
- Ruled out: unused-implementation: this address is a live account (nonce 2, 69.03 ETH, a relayed batch in block 26,419,402), not the logic; the other accounts delegating to this logic are their own rows.
- Ruled out: the older card findings/hermesdelegatev1-3afebc8a-7702-own-key-only.md rated this LOW; under the rulings in force an account that breaks only if its holder takes real code is an INFORMATIONAL migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 1,239 -> 1,238, every account on the delegate at block 26,438,999 (#3670).
