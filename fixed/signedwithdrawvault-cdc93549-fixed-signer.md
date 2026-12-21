---
id: signedwithdrawvault-cdc93549-fixed-signer
format: 2
title: Withdraw orders stop if the backend signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A signer that moves its account to real code stops signing withdraw orders.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcdc93549fdb089295babdc984b6ac863606f3a2f'
  name: SignedWithdrawVault
  code: verified
  code_url: https://etherscan.io/address/0xcdc93549fdb089295babdc984b6ac863606f3a2f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbbf213a88aa689bcdccf8a4eae16a09114618962'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xcdc93549fdb089295babdc984b6ac863606f3a2f'
  file: offchaintrust.sol
  line: 9
  has: contract SignedWithdrawVault {
  says: the contract declaration
  for:
  - name
- id: fn
  source: '0xcdc93549fdb089295babdc984b6ac863606f3a2f'
  file: offchaintrust.sol
  lines:
  - 48
  - 51
  has: function withdrawWithSignature(
  says: the signed withdraw function
  for:
  - what
- id: compare
  source: '0xcdc93549fdb089295babdc984b6ac863606f3a2f'
  file: offchaintrust.sol
  line: 61
  has: require(_recover(digest, sig) == backendSigner, "BAD_SIG");
  says: the recovered address must equal backendSigner
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xcdc93549fdb089295babdc984b6ac863606f3a2f'
  file: offchaintrust.sol
  line: 113
  has: address signer = ecrecover(ethHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: ctor
  source: '0xcdc93549fdb089295babdc984b6ac863606f3a2f'
  file: offchaintrust.sol
  line: 33
  has: backendSigner = _backendSigner;
  says: the constructor assigns backendSigner
  for:
  - notes
- id: signer
  call: '0xcdc93549fdb089295babdc984b6ac863606f3a2f'
  fn: backendSigner()(address)
  is: '0xbbf213a88aa689bcdccf8a4eae16a09114618962'
  says: the stored backend signer at the block
  for:
  - justification
  - what
- id: signer-code
  code: '0xbbf213a88aa689bcdccf8a4eae16a09114618962'
  is: empty
  says: the backend signer has no code at the block
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0xbbf213a88aa689bcdccf8a4eae16a09114618962'
  is: 17
  says: the backend signer has sent 17 transactions
  for:
  - what
- id: worker-guard
  source: '0xcdc93549fdb089295babdc984b6ac863606f3a2f'
  file: offchaintrust.sol
  line: 52
  has: require(msg.sender == worker, "NOT_WORKER");
  says: the caller must be worker
  for:
  - what
- id: worker
  call: '0xcdc93549fdb089295babdc984b6ac863606f3a2f'
  fn: worker()(address)
  is: '0xbbf213a88aa689bcdccf8a4eae16a09114618962'
  says: the stored worker at the block
  for:
  - what
- id: deadline
  source: '0xcdc93549fdb089295babdc984b6ac863606f3a2f'
  file: offchaintrust.sol
  line: 53
  has: require(block.timestamp <= order.deadline, "EXPIRED");
  says: the order must not be past its deadline
  for:
  - what
- id: used
  source: '0xcdc93549fdb089295babdc984b6ac863606f3a2f'
  file: offchaintrust.sol
  line: 60
  has: require(!used[digest], "USED");
  says: the digest must not be used
  for:
  - what
- id: token
  call: '0xcdc93549fdb089295babdc984b6ac863606f3a2f'
  fn: token()(address)
  is: '0x111111111117dc0aa78b770fa6a738034120c302'
  says: the deposit token address
  for:
  - notes
- id: tok-bal
  call: '0x111111111117dc0aa78b770fa6a738034120c302'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcdc93549fdb089295babdc984b6ac863606f3a2f'
  is: 0
  says: the contract's balance of its token reads 0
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
- who: r-0xcdc93549, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A signer that moves its account to real code stops signing withdraw orders.;
    the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: compare (line 61), ecrecover (113), worker/deadline/used guards, signer no code, nonce 17 and token balance 0 were all read."
  claims: "492363ec51e00019b7b326008cb16f28a3fb078052ff214081958b558de090d9"
related: []
---

## What happens

A withdraw order is paid when its signature recovers to the stored backend signer. The caller must be the stored worker. An order needs an unexpired deadline and an unused digest. The backend signer has no code and has sent 17 transactions. The contract's balance of its token reads 0.

## Evidence

- [The vault](https://etherscan.io/address/0xcdc93549fdb089295babdc984b6ac863606f3a2f#code) compares the recovered address with backendSigner before it pays.

## Reviewer notes

### Mechanism

compare: the signed function requires the recovered address to equal backendSigner; ecrecover: the recovery; ctor: the constructor assigns backendSigner; signer, signer-code, signer-nonce: its current value, code and nonce. worker-guard, worker: who may call the signed function. deadline, used: the other guards of the signed function. token, tok-bal: the deposit token address and the contract's balance of it at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: name: the contract line of the verified source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
