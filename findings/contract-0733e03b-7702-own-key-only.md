---
id: contract-0733e03b-7702-own-key-only
format: 2
title: Account's funds lock if it takes its Simple7702Account logic as real code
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
  address: '0x0733e03ba746831b34ec1a66459794ae7828e228'
  code: verified
  code_url: https://etherscan.io/address/0xa46cc63ebf4bd77888aa327837d20b23a63a56b5#code
  copies: 99
  family: '0x8030962c58e9577d2918c7260bf05a72cbd056fc0ced46bbf5164a930e2be041'
value:
  usd: 368
  whose: users
  basis: held
activity:
  txs_90d: 43
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: executed
checks:
- id: deleg
  code: '0x0733e03ba746831b34ec1a66459794ae7828e228'
  is: delegation
  target: '0xa46cc63ebf4bd77888aa327837d20b23a63a56b5'
  says: the account's code is an EIP-7702 delegation to the verified Simple7702Account logic
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x0733e03ba746831b34ec1a66459794ae7828e228'
  is: 1
  says: 'the account has a nonce of 1: it is an EOA that signed a transaction'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0733e03ba746831b34ec1a66459794ae7828e228'
  is: '204104938618274981'
  says: the account holds 0.204 ETH
  for:
  - evidence-3
  - what
- id: name
  source: '0xa46cc63ebf4bd77888aa327837d20b23a63a56b5'
  file: contracts/accounts/Simple7702Account.sol
  line: 16
  has: contract Simple7702Account is BaseAccount, IERC165, IERC1271, ERC1155Holder, ERC721Holder {
  says: the verified logic is Simple7702Account
  for:
  - what
- id: own
  source: '0xa46cc63ebf4bd77888aa327837d20b23a63a56b5'
  file: contracts/accounts/Simple7702Account.sol
  line: 45
  has: return ECDSA.recover(hash, signature) == address(this);
  says: a signature is valid only when ECDSA recovers the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: uop
  source: '0xa46cc63ebf4bd77888aa327837d20b23a63a56b5'
  file: contracts/accounts/Simple7702Account.sol
  line: 37
  has: 'return _checkSignature(userOpHash, userOp.signature) ? SIG_VALIDATION_SUCCESS : SIG_VALIDATION_FAILED;'
  says: user operations are validated by the own-key check
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0xa46cc63ebf4bd77888aa327837d20b23a63a56b5'
  file: contracts/accounts/Simple7702Account.sol
  line: 41
  has: 'return _checkSignature(hash, signature) ? this.isValidSignature.selector : bytes4(0xffffffff);'
  says: ERC-1271 replies come from the own-key check
  for:
  - evidence-1
  - what
- id: self
  source: '0xa46cc63ebf4bd77888aa327837d20b23a63a56b5'
  file: contracts/accounts/Simple7702Account.sol
  lines:
  - 49
  - 52
  has: msg.sender == address(this) ||
  says: execute and executeBatch accept only calls from the account itself or the EntryPoint
  for:
  - evidence-2
  - what
- id: ep
  call: '0x0733e03ba746831b34ec1a66459794ae7828e228'
  fn: entryPoint()(address)
  is: '0x433709009B8330FDa32311DF1C2AFA402eD8D009'
  says: the EntryPoint the account trusts is EntryPoint v0.9
  for:
  - evidence-2
- id: uoptx
  tx: '0xb7c44c7d7b78aa0d5b837d633f00b65955468e2d1c1506bfa611c0de09e15627'
  to: '0x433709009b8330fda32311df1c2afa402ed8d009'
  ok: true
  says: a handleOps transaction to EntryPoint v0.9 succeeded
  for:
  - evidence-3
- id: uoplog
  logs: '0x433709009b8330fda32311df1c2afa402ed8d009'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  from: 26408115
  to: 26408115
  topics:
  - null
  - '0x0000000000000000000000000733e03ba746831b34ec1a66459794ae7828e228'
  count: 1
  says: in that block EntryPoint v0.9 logged one user operation whose sender is this account
  for:
  - evidence-3
- id: replaytoday
  replay: '0xb7c44c7d7b78aa0d5b837d633f00b65955468e2d1c1506bfa611c0de09e15627'
  run: today
  ok: true
  says: the replay reproduces the real user operation of this account
  for:
  - notes
- id: replay8151
  replay: '0xb7c44c7d7b78aa0d5b837d633f00b65955468e2d1c1506bfa611c0de09e15627'
  run: eip8151
  ok: true
  says: under EIP-8151 the delegated account's user operation still succeeds
  for:
  - justification
- id: replayreal
  replay: '0xb7c44c7d7b78aa0d5b837d633f00b65955468e2d1c1506bfa611c0de09e15627'
  run: eip8151_self_real_code
  ok: false
  says: with this logic placed at the account as real code, the same user operation reverts
  for:
  - action
  - justification
  - what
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
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0733e03b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Live EIP-7702 account (nonce 1, 0.20 ETH) delegating to verified Simple7702Account: _checkSignature
    compares only with address(this), execute and executeBatch accept only the account or the EntryPoint; as real
    code it could not sign or send (EIP-3607), so the ETH would lock. INFORMATIONAL PQ-20 as filed; refuter agreed.
    The author''s nonce check wording (''signed a transaction'') is not used in the card.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: source lines 37/41/45/49-52 and delegation, nonce, balance checks ok; replay checks skipped by design (fork engine) but claims are settled by source"
  claims: "f38c8ca520f17b36d67b3d9b4028bca7f51621d1452ac0297e36299ee30f0e04"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 99, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "cb3505e1b69d6e1bbbc40053f034040121760bd6867f8b0614ae970c0fa1c4af"
related: []
---

## What happens

This account runs Simple7702Account logic through an EIP-7702 delegation, which keeps working. User operations and ERC-1271 replies count only if the signature recovers to the account itself. As real code it could not sign, and EIP-3607 blocks it from sending: its 0.20 ETH would lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0xa46cc63ebf4bd77888aa327837d20b23a63a56b5#code) accepts a signature only when ECDSA recovers the account's own address.
- Its [execute functions](https://etherscan.io/address/0xa46cc63ebf4bd77888aa327837d20b23a63a56b5#code) run calls only for the account itself or the EntryPoint.
- The [account](https://etherscan.io/address/0x0733e03ba746831b34ec1a66459794ae7828e228) delegates to this logic, holds 0.20 ETH and [ran a user operation](https://etherscan.io/tx/0xb7c44c7d7b78aa0d5b837d633f00b65955468e2d1c1506bfa611c0de09e15627).

## Reviewer notes

### Mechanism

The address is an EOA (nonce 1) whose code is the EIP-7702 indicator to eth-infinitism's Simple7702Account 0xa46c...63b5 (verified, immutable EntryPoint, no storage, no admin). _checkSignature (line 45) is true only when ECDSA.recover of the hash equals address(this). _validateSignature uses it for user operations (line 37; validateUserOp runs only for the EntryPoint) and isValidSignature answers from it (line 41). execute and executeBatch (BaseAccount 48-78) pass _requireForExecute (lines 48-58): a call from the account itself or from the EntryPoint. fallback and receive only accept value. As a delegation the account keeps signing under EIP-8151: the replay of its real user operation (0xb7c4...5627, one operation, this account's) succeeds today and under EIP-8151, and reverts only when this logic is placed at the account as real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 99 accounts delegate to this code.
- Ruled out: a stored key or an ERC-1271 fallback in the logic: _checkSignature (line 45) compares only with address(this); the logic keeps no owner or signer.
- Ruled out: a direct path for another party: execute and executeBatch accept only the account itself or the EntryPoint (lines 49-52); a plain caller reverts.
- Ruled out: breaks-by-itself: the recovery is OpenZeppelin ECDSA.recover, a precompile call that forwards all gas, and the replay under EIP-8151 alone succeeds (228,467 gas against 225,167 today).
- Ruled out: unused-implementation: this is a live account (nonce 1, 0.20 ETH, 43 transactions calling it in the last 90 days), not the logic; the other 104 addresses that run this logic are their own rows.
- Ruled out: the account's USDC balance is 0; only ETH is counted.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 105 -> 99, every account on the delegate at block 26,438,999 (#3670).
