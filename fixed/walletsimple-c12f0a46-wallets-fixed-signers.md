---
id: walletsimple-c12f0a46-wallets-fixed-signers
format: 2
title: BitGo-style wallet locks its USDT only once all three signers take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only once signers move to real code; a signer with code still calls, so funds lock only when
  all three do.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc12f0a46369d29b9514375dbedc96d174030323e'
  name: WalletSimple
  code: verified
  code_url: https://etherscan.io/address/0x944fef03af368414f29dc31a72061b8d64f568d2#code
  proxy_of: '0x944fef03af368414f29dc31a72061b8d64f568d2'
  copies: 6
  family: 8b6d3b8c361d5b9fd1cffe8ecf061e98
  upgradeable: 'no'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have two signers move the USDT to a wallet with replaceable signers before the last of the three signer
  accounts takes real code.
evidence_level: source
checks:
- id: onlysigner
  source: '0x944fef03af368414f29dc31a72061b8d64f568d2'
  file: contracts/WalletSimple.sol
  line: 129
  has: require(signers[msg.sender], 'Non-signer in onlySigner method');
  says: the caller must be a signer
  for:
  - evidence-1
  - justification
  - what
- id: sendms
  source: '0x944fef03af368414f29dc31a72061b8d64f568d2'
  file: contracts/WalletSimple.sol
  lines:
  - 173
  - 180
  has: ) external onlySigner {
  says: sendMultiSig is signer-only
  for:
  - what
- id: sendtok
  source: '0x944fef03af368414f29dc31a72061b8d64f568d2'
  file: contracts/WalletSimple.sol
  lines:
  - 291
  - 317
  has: verifyMultiSig(toAddress, operationHash, signature, expireTime, sequenceId);
  says: sendMultiSigToken checks the second signature the same way
  for:
  - what
- id: ecdsa
  source: '0x944fef03af368414f29dc31a72061b8d64f568d2'
  file: contracts/WalletSimple.sol
  line: 531
  has: return ecrecover(operationHash, v, r, s);
  says: the second signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: issigner
  source: '0x944fef03af368414f29dc31a72061b8d64f568d2'
  file: contracts/WalletSimple.sol
  line: 434
  has: require(signers[otherSigner], 'Invalid signer');
  says: the recovered address must be a signer
  for:
  - evidence-1
  - justification
  - what
- id: notself
  source: '0x944fef03af368414f29dc31a72061b8d64f568d2'
  file: contracts/WalletSimple.sol
  line: 436
  has: require(otherSigner != msg.sender, 'Signers cannot be equal');
  says: the recovered signer must differ from the caller
  for:
  - evidence-1
  - justification
  - what
- id: init3
  source: '0x944fef03af368414f29dc31a72061b8d64f568d2'
  file: contracts/WalletSimple.sol
  lines:
  - 78
  - 84
  has: require(allowedSigners.length == 3, 'Invalid number of signers');
  says: init stores exactly three signers
  for:
  - action
  - justification
  - what
- id: initonce
  call: '0xc12f0a46369d29b9514375dbedc96d174030323e'
  fn: initialized()(bool)
  is: true
  says: init has run and cannot run again
  for:
  - action
  - what
- id: setup
  tx: '0x2147bbe7aa69de822f4c95cc7c02f20445768d692fbe05d60c58e342d1d7c263'
  to: '0x809ee567e413543af1caebcdb247f6a67eafc8dd'
  ok: true
  says: the factory call that created and set up this wallet succeeded
  for:
  - action
  - evidence-2
  - what
- id: sg0
  call: '0xc12f0a46369d29b9514375dbedc96d174030323e'
  fn: signers(address)(bool)
  args:
  - '0x6add7d2c06f0ec96b46c98c639105a3b6dd0b482'
  is: true
  says: first stored signer
  for:
  - action
  - evidence-2
- id: sg1
  call: '0xc12f0a46369d29b9514375dbedc96d174030323e'
  fn: signers(address)(bool)
  args:
  - '0x4205c3490e177bc2c1aaaa77ba285eea878b7d7e'
  is: true
  says: second stored signer
  for:
  - action
  - evidence-2
- id: sg2
  call: '0xc12f0a46369d29b9514375dbedc96d174030323e'
  fn: signers(address)(bool)
  args:
  - '0x1805949fa705053dc2ae09d31c5b32ddd66742d6'
  is: true
  says: third stored signer
  for:
  - action
  - evidence-2
- id: c0
  code: '0x6add7d2c06f0ec96b46c98c639105a3b6dd0b482'
  is: empty
  says: first signer has no code
  for:
  - action
  - evidence-2
- id: c1
  code: '0x4205c3490e177bc2c1aaaa77ba285eea878b7d7e'
  is: empty
  says: second signer has no code
  for:
  - action
  - evidence-2
- id: c2
  code: '0x1805949fa705053dc2ae09d31c5b32ddd66742d6'
  is: empty
  says: third signer has no code
  for:
  - action
  - evidence-2
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc12f0a46369d29b9514375dbedc96d174030323e'
  is: 1000000
  says: the wallet holds 1 USDT
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-c12f0a46, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Verified BitGo-style wallet (USDT): every send runs onlySigner, ecrecover, isSigner and not-self;
    replay passes today, fails with a co-signer with code, passes with a delegation; three signers, no setter; batchTransfer
    is private. Re-rated HIGH to INFORMATIONAL, PQ-17: locks only once all three signers have real code. Refuter
    agreed with no objection.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose; a signer sends the transaction itself (it is checked as msg.sender, not recovered) and first calls the co-signing signer's wallet, which vouches for its signature."
related: []
---

## What happens

This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. Its 1 USDT locks only once all three signers have real code.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x944fef03af368414f29dc31a72061b8d64f568d2#code) requires a signer as caller, recovers a second signer with ecrecover and requires it to differ from the caller.
- [The setup](https://etherscan.io/tx/0x2147bbe7aa69de822f4c95cc7c02f20445768d692fbe05d60c58e342d1d7c263) stored three signers; none holds code at the block.

## Reviewer notes

### Mechanism

A 45-byte EIP-1167 clone of BitGo WalletSimple (0x944fef03). sendMultiSig and sendMultiSigToken are onlySigner (line 129: signers[msg.sender]) and call verifyMultiSig, which recovers the other signature with ecrecover (line 531), then requires signers[otherSigner] (line 434) and otherSigner != msg.sender (line 436). Signers are a mapping written only by init (lines 78-84), which requires exactly three and is guarded by onlyUninitialized (line 137); initialized() is true. The setup transaction 0x2147bbe7 (factory 0x809ee567, createWallet(address[],bytes32)) passed 0x6add7d2c, 0x4205c349 and 0x1805949f; signers(address) is true for each at the block, and all three are empty accounts. So any signer can be the caller even with real code, but the second approval is always a recovered ECDSA signature of another signer: funds lock once all three signers have real code. The wallet holds 1 USDT and no ETH; getNextSequenceId is 1, so no signed spend has succeeded yet.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: PQ-19: every payout needs a second signer's recovered ECDSA signature (lines 434-436), so the wallet locks once all three signers have real code.
- Ruled out: an ERC-1271 path: the source never calls isValidSignature.
- Ruled out: a way to replace signers: only init writes the mapping, once (lines 78-84, 137); the clone is not upgradeable.
- Ruled out: breaks by itself: ecrecover is called through Solidity with all gas; the dossier's replay 0xf8ad2749 calls another clone, not this address.
- Ruled out: the only call in the use data (0xc98f8cb7, block 22481412) failed; the address it recovered is not a signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
