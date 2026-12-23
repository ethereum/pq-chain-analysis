---
id: multisigpoolv5-698192c9-fixed-signer
format: 2
title: ApeX MultiSigPoolV5's three signers must not move two keys to real code
status: confirmed
severity: INFORMATIONAL
justification: No setter exists; two of three fixed signers moving to real code locks withdrawals.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x698192c9f0996eea12b492d6806a98d2fa928658'
  name: MultiSigPoolV5
  code: verified
  code_url: https://etherscan.io/address/0x698192c9f0996eea12b492d6806a98d2fa928658#code
  copies: 3
  family: c5910a4d243fca514d3e57f110e932ac
  upgradeable: 'no'
value:
  usd: 894
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Withdraw the pool's ETH with two signers before two of the three signer accounts take real code.
evidence_level: source
checks:
- id: ctor
  source: '0x698192c9f0996eea12b492d6806a98d2fa928658'
  file: contracts/core/MultiSigPoolV5.sol
  line: 72
  has: require(allowedSigners.length == 3
  says: the constructor takes exactly three signers
  for:
  - justification
  - what
- id: assign
  source: '0x698192c9f0996eea12b492d6806a98d2fa928658'
  file: contracts/core/MultiSigPoolV5.sol
  line: 79
  has: signers = allowedSigners;
  says: the signer list is written once, in the constructor
  for:
  - justification
  - what
- id: recover
  source: '0x698192c9f0996eea12b492d6806a98d2fa928658'
  file: contracts/core/MultiSigPoolV5.sol
  lines:
  - 185
  - 196
  has: address signer = ECDSA.recover(operationHash, signatures[index]);
  says: withdrawETH needs at least two signatures, each recovered with ECDSA and checked against the allowed signers
  for:
  - action
  - evidence-1
  - what
- id: weth
  source: '0x698192c9f0996eea12b492d6806a98d2fa928658'
  file: contracts/core/MultiSigPoolV5.sol
  line: 204
  has: 'to.call{value: amount}("")'
  says: withdrawETH sends ETH with all gas after the signatures pass
  for:
  - action
  - what
- id: s0
  call: '0x698192c9f0996eea12b492d6806a98d2fa928658'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x015155d9f7bb601fbf25084c106531c759c05379'
  says: first stored signer
  for:
  - justification
- id: s1
  call: '0x698192c9f0996eea12b492d6806a98d2fa928658'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x560d8322fcc0318f5353e5b2ef4e8ff6ce349511'
  says: second stored signer
  for:
  - justification
- id: s2
  call: '0x698192c9f0996eea12b492d6806a98d2fa928658'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x22c89137525b593dd2a18434348b550ffa5984fe'
  says: third stored signer
  for:
  - justification
- id: s3
  call: '0x698192c9f0996eea12b492d6806a98d2fa928658'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - justification
  - what
- id: c0
  code: '0x015155d9f7bb601fbf25084c106531c759c05379'
  is: empty
  says: first signer has no code
  for:
  - notes
- id: c1
  code: '0x560d8322fcc0318f5353e5b2ef4e8ff6ce349511'
  is: empty
  says: second signer has no code
  for:
  - notes
- id: c2
  code: '0x22c89137525b593dd2a18434348b550ffa5984fe'
  is: empty
  says: third signer has no code
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x698192c9f0996eea12b492d6806a98d2fa928658'
  is: '495363585932654384'
  says: the pool holds 0.495 ETH
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x698192c9f0996eea12b492d6806a98d2fa928658'
  is: '0'
  says: the pool holds no USDC
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: RefuterB37b, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MultiSigPoolV5: every exit needs 2 of 3 ECDSA signers fixed in the constructor, no setter, no
    direct bypass; the 0.495 ETH locks once two signers take real code: funds-locked. Re-rated MEDIUM to INFORMATIONAL,
    PQ-17. Refuter agreed.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the three fixed signers lose; withdrawETH/withdrawErc20 are public (MultiSigPoolV5.sol:177-184, 221-229), so a signer sends the transaction itself and calls two signer wallets first so each vouches for its signature (recovered at :194, checked against the constructor's list at :196, :79); ETH leaves by a call with all gas (:204), nothing else locks."
related: []
---

## What happens

The pool pays out only when two of three signers fixed at deployment sign with ECDSA; no setter exists. Once two signers' accounts take real code, its 0.495 ETH is locked; an EIP-7702 delegation keeps working.

## Evidence

- [withdrawETH](https://etherscan.io/address/0x698192c9f0996eea12b492d6806a98d2fa928658#code) recovers each signature and requires an allowed signer.

## Reviewer notes

### Mechanism

withdrawETH, withdrawErc20 and factTransferErc20 (MultiSigPoolV5.sol lines 177-304) each hash the order, recover every signature with OpenZeppelin ECDSA.recover, require it to equal the named signer and isAllowedSigner, and require at least two distinct signers. The signers array is written only in the constructor (line 79), which requires exactly three (line 72). There is no caller check that skips the recovery, so every exit needs two recovered ECDSA signatures. At the block the three stored signers are 0x015155d9..., 0x560d8322... and 0x22c89137..., all without code; the pool holds 0.495 ETH and no USDC. deposit forwards USDC to StarkEx on mainnet (lines 152-161).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: ECDSA.recover only, no isValidSignature call (lines 193-197).
- Ruled out: a fourth signer: signers(3) reverts at the block.
- Ruled out: a setter: signers is assigned only at line 79 in the constructor.
- Ruled out: USDC held: balanceOf is 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
