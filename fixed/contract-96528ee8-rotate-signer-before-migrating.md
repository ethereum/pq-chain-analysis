---
id: contract-96528ee8-rotate-signer-before-migrating
format: 2
title: Gas paymaster stops sponsoring if its signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Sponsorship stops if the signer's account takes real code; the owner can replace the key before then.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x96528ee8bd7367285ab469d9a5969147992478fb'
  code: bytecode
  code_url: https://etherscan.io/address/0x96528ee8bd7367285ab469d9a5969147992478fb#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa5a16f85d69dbd49bd5616ac8849093f58379e08'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Have the owner set a new signer with setPendingVerifyingSigner, then rotateVerifyingSigner, before the signer's
  account takes real code.
evidence_level: bytecode
checks:
- id: ep
  call: '0x96528ee8bd7367285ab469d9a5969147992478fb'
  fn: entryPoint()(address)
  is: '0x4337084D9E255Ff0702461CF8895CE9E3b5Ff108'
  says: the paymaster serves EntryPoint 0.8
  for:
  - what
- id: validate-fn
  selector: '0x96528ee8bd7367285ab469d9a5969147992478fb'
  fn: validatePaymasterUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the code has the paymaster validation function
  for:
  - what
- id: ecrecover
  bytecode: '0x96528ee8bd7367285ab469d9a5969147992478fb'
  has: 60015afa
  says: the code calls the ecrecover precompile with all gas
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x96528ee8bd7367285ab469d9a5969147992478fb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x96528ee8bd7367285ab469d9a5969147992478fb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: signer
  call: '0x96528ee8bd7367285ab469d9a5969147992478fb'
  fn: verifyingSigner()(address)
  is: '0x4ab677ab042520eb8bF3d4823Ab6Cb5D5cd81aC7'
  says: the stored signer is this address
  for:
  - what
- id: signer-eoa
  code: '0x4ab677ab042520eb8bf3d4823ab6cb5d5cd81ac7'
  is: empty
  says: the signer's account holds no code at the block
  for:
  - what
- id: set-fn
  selector: '0x96528ee8bd7367285ab469d9a5969147992478fb'
  fn: setPendingVerifyingSigner(address)
  says: the code has the function that stages a new signer
  for:
  - action
  - justification
  - what
- id: rotate-fn
  selector: '0x96528ee8bd7367285ab469d9a5969147992478fb'
  fn: rotateVerifyingSigner()
  says: the code has the function that installs the staged signer
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x96528ee8bd7367285ab469d9a5969147992478fb'
  fn: owner()(address)
  is: '0xA5A16f85D69dbd49bd5616Ac8849093F58379E08'
  says: the owner is this address
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0xa5a16f85d69dbd49bd5616ac8849093f58379e08'
  is: empty
  says: the owner's account holds no code, so it can send transactions
  for:
  - what
- id: owner-only
  bytecode: '0x96528ee8bd7367285ab469d9a5969147992478fb'
  has: 5f546001600160a01b03163303
  says: the code has an owner-versus-caller guard (slot 0 against the caller)
  for:
  - action
  - what
- id: deposit
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  fn: balanceOf(address)(uint256)
  args:
  - '0x96528ee8bd7367285ab469d9a5969147992478fb'
  is: '48511172377042020'
  says: the paymaster's deposit at the EntryPoint is about 0.0485 ETH
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x96528ee8bd7367285ab469d9a5969147992478fb'
  is: '0'
  says: the paymaster holds no ETH itself
  for:
  - notes
- id: validate-sel
  bytecode: '0x96528ee8bd7367285ab469d9a5969147992478fb'
  has: '52b7512c'
  says: the runtime code has the validatePaymasterUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: signer-setter-owner
  call: '0x96528ee8bd7367285ab469d9a5969147992478fb'
  fn: setPendingVerifyingSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xa5a16f85d69dbd49bd5616ac8849093f58379e08'
  is: []
  says: the owner can stage a new signer with a direct call
  for:
  - notes
- id: signer-setter-stranger
  call: '0x96528ee8bd7367285ab469d9a5969147992478fb'
  fn: setPendingVerifyingSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa70000000000000000000000001111111111111111111111111111111111111111'
  says: anyone else is refused with OwnableUnauthorizedAccount
  for:
  - notes
- id: signer-rotate-owner
  call: '0x96528ee8bd7367285ab469d9a5969147992478fb'
  fn: rotateVerifyingSigner()()
  from: '0xa5a16f85d69dbd49bd5616ac8849093f58379e08'
  is: []
  override:
    '0x96528ee8bd7367285ab469d9a5969147992478fb':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x000000000000000000000000000000000000000000000000000000000000dead'
  says: with a signer staged, the owner installs it by a direct call, with no signature
  for:
  - notes
- id: owner-live
  nonce: '0xa5a16f85d69dbd49bd5616ac8849093f58379e08'
  min: 1
  says: the owner key has sent a transaction, so it is live
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-96528ee8, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Gas paymaster stops sponsoring if its signer''s account takes real code. This ERC-4337 paymaster
    approves sponsored operations with an ECDSA signature from one stored signer key. If the signer''s account takes
    real code, its signature stops counting; an EIP-7702 delegation keeps working. The owner can replace the key
    in two calls. Have the owner set a new signer with setPendingVerifyingSigner, then rotateVerifyingSigner, before
    the signer''s INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree. Reader (overnight rule):
    whose set to null (no check shows whose money it is).'
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner key in the bundler's transaction, before the key's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "cfb9c7757833d996ab3d4f8304aa09f0fc628303da6a8b610d87a0807bf57941"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Owner (live EOA) replaces the signer by two direct owner-gated calls: setPendingVerifyingSigner then rotateVerifyingSigner, stranger refused; unfixed correctly removed; all new checks ok."
  claims: "07e007106a3dfbeea30e7b4d6b518c38ccc767d9207e45bef82c8367a4c3edae"
related: []
---

## What happens

This ERC-4337 paymaster approves sponsored operations with an ECDSA signature from one stored signer key. If the signer's account takes real code, its signature stops counting; the check runs in the bundler's transaction, so no vouch can be set. The owner can replace the key in two calls.

## Evidence

- [Unverified code](https://etherscan.io/address/0x96528ee8bd7367285ab469d9a5969147992478fb#code) has one ecrecover call and no ERC-1271 selector.
- [Its deposit at the EntryPoint](https://etherscan.io/address/0x4337084D9E255Ff0702461CF8895CE9E3b5Ff108) pays the sponsored gas: about 0.0485 ETH.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly. validatePaymasterUserOp (0x52b7512c, EntryPoint 0.8 packed layout) runs an OpenZeppelin-style tryRecover whose only external call is the ecrecover precompile with all gas forwarded (PUSH1 1 GAS STATICCALL, the one such call in the code). The recovered address is compared with the low 160 bits of storage slot 2 (verifyingSigner) and with slot 3 (pendingVerifyingSigner); a match to either passes. setPendingVerifyingSigner (0x6fc45f4a) writes slot 3 and rotateVerifyingSigner (0x1f338ed8) copies slot 3 into slot 2 and clears it, reverting when it is zero; both first compare the caller with slot 0 (owner, Ownable2Step). The other two staticcalls are balanceOf reads (EntryPoint, a token).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the code has neither 0x1626ba7e nor 0x20c13b0b, and its only signature call is the precompile.
- Ruled out: Not in use or key unset: the signer is set, pending is zero, and the EntryPoint holds a 0.0485 ETH deposit and 0.1 ETH stake for this address.
- Ruled out: Gas: the precompile gets all gas (GAS opcode), not a fixed amount, so there is no gas finding.
- Ruled out: Recent use is deposit and addStake only; the dossier's traced transactions show no recovery by this address, so sponsorship use is not shown.

### Questions

- Who holds the signer key (it is an account that never sent a transaction) and is it the same party as the owner? The action assumes the owner decides.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: sorted under the #5704 ruling (AGENTS.md 2026-12-23, ruling 1): a live owner replaces the signer by two direct calls behind a plain owner check, so covered; unfixed removed.
