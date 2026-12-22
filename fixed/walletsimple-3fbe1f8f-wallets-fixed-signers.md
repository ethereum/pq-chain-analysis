---
id: walletsimple-3fbe1f8f-wallets-fixed-signers
format: 2
title: Old 2-of-3 wallet locks its ETH if all three owners move to real code
status: confirmed
severity: INFORMATIONAL
justification: A migrated owner still approves by calling directly; funds lock only once all three have real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce'
  name: WalletSimple
  label: 'Bithumb: Contract 1'
  code: verified
  code_url: https://etherscan.io/address/0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce#code
  copies: 72
  family: 4a5db10cd5be684d7a01ddd9f7759610
  upgradeable: 'no'
value:
  usd: 29943
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have any owner move the funds to a wallet with changeable owners before all three owner accounts take real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce'
  file: WalletSimple.sol
  line: 265
  has: return ecrecover(operationHash, v, r, s);
  says: the second approver is recovered with plain ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: fixedsigners
  source: '0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce'
  file: WalletSimple.sol
  lines:
  - 59
  - 64
  has: signers = allowedSigners;
  says: the constructor writes exactly three signers; nothing else writes them
  for:
  - action
  - what
- id: callergate
  source: '0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce'
  file: WalletSimple.sol
  line: 86
  has: if (!isSigner(msg.sender)) {
  says: the caller must be a signer, checked by address only
  for:
  - evidence-1
  - justification
  - what
- id: sendeth
  source: '0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce'
  file: WalletSimple.sol
  line: 128
  has: ) public onlySigner {
  says: sendMultiSig needs a signer as caller
  for:
  - justification
  - what
- id: sendtoken
  source: '0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce'
  file: WalletSimple.sol
  line: 160
  has: ) public onlySigner {
  says: sendMultiSigToken needs a signer as caller
  for:
  - what
- id: notself
  source: '0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce'
  file: WalletSimple.sol
  line: 224
  has: if (otherSigner == msg.sender) {
  says: the recovered approver must differ from the caller
  for:
  - evidence-1
  - justification
  - what
- id: no1271a
  selector: '0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 path
  for:
  - what
- id: no1271b
  selector: '0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 path
  for:
  - what
- id: sig0
  call: '0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x7c79db6fb5529c2c05919da2cac1735956f8cfb2'
  says: first signer
  for:
  - action
- id: sig1
  call: '0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x8fa8af91c675452200e49b4683a33ca2e1a34e42'
  says: second signer
  for:
  - action
- id: sig2
  call: '0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0xa44b6fb86564d8c630092cff78b0b15b6c730fbc'
  says: third signer
  for:
  - action
- id: o0
  code: '0x7c79db6fb5529c2c05919da2cac1735956f8cfb2'
  is: empty
  says: first signer has no code
  for:
  - action
  - evidence-2
- id: o1
  code: '0x8fa8af91c675452200e49b4683a33ca2e1a34e42'
  is: empty
  says: second signer has no code
  for:
  - action
  - evidence-2
- id: o2
  code: '0xa44b6fb86564d8c630092cff78b0b15b6c730fbc'
  is: empty
  says: third signer has no code
  for:
  - action
  - evidence-2
- id: callernonce
  nonce: '0x8fa8af91c675452200e49b4683a33ca2e1a34e42'
  is: 43381
  says: the second signer has sent 43,381 transactions
  for:
  - evidence-2
- id: safemode
  call: '0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce'
  fn: safeMode()(bool)
  is: false
  says: safe mode is off
  for:
  - notes
- id: seqid
  call: '0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce'
  fn: getNextSequenceId()(uint256)
  is: 43387
  says: the next sequence id
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce'
  is: '16593203715999906176'
  says: the wallet holds 16.59 ETH
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-3fbe1f8f, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BitGo-style wallet: a signer approves by calling, a second signer by ECDSA signature; signers
    fixed. Sweep: filed first as PQ-19, now PQ-17, INFORMATIONAL: every payout still needs a recovered signature
    and the wallet locks once all signers have real code, which PQ-19 (''nothing is locked'') excludes (the PR #36
    verifier''s reading, applied by the reader to the whole family). Mechanism and lock point unchanged; the refuter
    had agreed with them.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose; a signer sends the transaction itself (it is checked as msg.sender, not recovered) and first calls the co-signing signer's wallet, which vouches for its signature."
related: []
---

## What happens

This wallet pays out when one owner calls it directly and a second owner's ECDSA signature approves. The three owners are fixed at deployment. An owner whose account takes real code can still call, but its signature is no longer recovered; an EIP-7702 delegation keeps working.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x3fbe1f8fc5ddb27d428aa60f661eaaab0d2000ce#code) lets a listed owner call directly and checks a second owner's signature with ECDSA.
- [The three owners](https://etherscan.io/address/0x8fa8af91c675452200e49b4683a33ca2e1a34e42) hold no code; one has sent 43,381 transactions; the wallet holds 16.59 ETH.

## Reviewer notes

### Mechanism

sendMultiSig and sendMultiSigToken (onlySigner, lines 128 and 160) require msg.sender to be one of the stored signers (onlySigner, line 86): a plain address comparison, so an owner whose account has real code still qualifies as the caller. verifyMultiSig recovers the second approver with ecrecover (recoverAddressFromSignature, line 265), requires it to be a signer (line 220) and to differ from the caller (line 224). The signer array is written only in the constructor (line 64, exactly three, line 60); no function changes it and the contract has no upgrade path. Under EIP-8151 a signer whose account has real code is no longer recovered (an EIP-7702 delegation still is), so it can only act as the caller. A payout needs one caller and one different, recoverable signer: it stays possible while at least one owner has no real code and another owner (with or without code) calls. Funds lock only when all three have real code. At the block: signers are 0x7c79db6f, 0x8fa8af91 (nonce 43,381, the usual caller) and 0xa44b6fb8, all without code; safeMode is off; the wallet holds 16.59 ETH; the sequence counter is at 43,387.

### Checks

- Header facts: this address alone, at block 26,438,999; 72 addresses run this code.
- Ruled out: PQ-19 (the same act open by a direct call): an owner with real code can still be the caller (line 86), but every payout also needs a second owner's recovered ECDSA signature, so the wallet locks once all three owners have real code, which PQ-19 ('nothing is locked') excludes; PQ-17 by the patterns' step 3.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the runtime code; isSigner and ecrecover are the only comparisons.
- Ruled out: a way to replace or add a signer, or an upgrade: signers is written only in the constructor (line 64); the contract is not a proxy and has no admin.
- Ruled out: breaks by itself: ecrecover is called with all remaining gas; no fixed gas amount.
- Ruled out: owners already with code: all three signer accounts are empty at the block.
- Ruled out: path closed: safeMode is off and the owners are live accounts without code; the wallet is dormant (no call in 90 days) but any two owners can still move the funds.
- Ruled out: other copies (71 more addresses run this code): this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
