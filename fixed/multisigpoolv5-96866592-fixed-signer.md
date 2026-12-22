---
id: multisigpoolv5-96866592-fixed-signer
format: 2
title: 'ApeX MultiSigPoolV5: funds lock once two fixed signers take real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if signers move their own accounts to real code; nothing changes with nobody acting.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x96866592ccc2c5950cee1ca83685879db0726150'
  name: MultiSigPoolV5
  code: verified
  code_url: https://etherscan.io/address/0x96866592ccc2c5950cee1ca83685879db0726150#code
  copies: 2
  family: a0905f6c15512b2007e90872aafde9b3
  upgradeable: 'no'
value:
  usd: 32
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Withdraw the pool's ETH with two signer signatures before a second signer's account takes real code.
evidence_level: source
checks:
- id: s0
  call: '0x96866592ccc2c5950cee1ca83685879db0726150'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x04b4b6f7a61b121cb4913871e3ab52ce77589128'
  says: signer 0
  for:
  - action
- id: s1
  call: '0x96866592ccc2c5950cee1ca83685879db0726150'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0xc467b0ead34c1115111b13401ec03984160e0e7b'
  says: signer 1
  for:
  - action
- id: s2
  call: '0x96866592ccc2c5950cee1ca83685879db0726150'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x22c89137525b593dd2a18434348b550ffa5984fe'
  says: signer 2
  for:
  - action
- id: c0
  code: '0x04b4b6f7a61b121cb4913871e3ab52ce77589128'
  is: empty
  says: signer has no code
  for:
  - notes
- id: c1
  code: '0xc467b0ead34c1115111b13401ec03984160e0e7b'
  is: empty
  says: signer has no code
  for:
  - notes
- id: c2
  code: '0x22c89137525b593dd2a18434348b550ffa5984fe'
  is: empty
  says: signer has no code
  for:
  - notes
- id: s3
  call: '0x96866592ccc2c5950cee1ca83685879db0726150'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: only three signers
  for:
  - what
- id: three
  source: '0x96866592ccc2c5950cee1ca83685879db0726150'
  file: contracts/core/MultiSigPoolV5.sol
  line: 72
  has: require(allowedSigners.length == 3
  says: three signers set in constructor
  for:
  - what
- id: fixed
  source: '0x96866592ccc2c5950cee1ca83685879db0726150'
  file: contracts/core/MultiSigPoolV5.sol
  line: 63
  has: Signers CANNOT be changed once they are set
  says: no setter
  for:
  - justification
  - what
- id: rec
  source: '0x96866592ccc2c5950cee1ca83685879db0726150'
  file: contracts/core/MultiSigPoolV5.sol
  line: 194
  has: address signer = ECDSA.recover(operationHash, signatures[index]);
  says: ECDSA recovery
  for:
  - evidence-1
  - justification
  - what
- id: two
  source: '0x96866592ccc2c5950cee1ca83685879db0726150'
  file: contracts/core/MultiSigPoolV5.sol
  line: 185
  has: require(allSigners.length >= 2
  says: two signatures
  for:
  - justification
  - what
- id: allowed
  source: '0x96866592ccc2c5950cee1ca83685879db0726150'
  file: contracts/core/MultiSigPoolV5.sol
  line: 196
  has: require(isAllowedSigner(signer)
  says: each must be a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: stark
  source: '0x96866592ccc2c5950cee1ca83685879db0726150'
  file: contracts/core/MultiSigPoolV5.sol
  lines:
  - 153
  - 160
  has: starkEx.depositERC20(starkKey, ASSET_TYPE, positionId, returnAmount);
  says: mainnet deposits go to StarkEx
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x96866592ccc2c5950cee1ca83685879db0726150'
  is: '17528465970658449'
  says: ETH held
  for:
  - action
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x96866592ccc2c5950cee1ca83685879db0726150'
  is: '0'
  says: no USDT
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: r-96866592, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MultiSigPoolV5: withdrawals need 2 of 3 signers fixed at deployment (read from storage), no setter
    or admin bypass; deposits go straight to StarkEx; the pool''s own 0.0175 ETH locks once two signers take real
    code: funds-locked. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever holds two signers'' signatures submits the withdrawal after calling both signers'' accounts first, whose code vouches for their signatures; the pool holds the operator''s own remainder and the payouts make general calls, so nothing else locks'
related: []
---

## What happens

The pool pays out ETH and tokens only with ECDSA signatures of two of three signers set at deployment, which no function can change. Once two signers' accounts take real code, nothing gets the funds out; an EIP-7702 delegation keeps working. It holds 0.0175 ETH.

## Evidence

- [withdrawETH](https://etherscan.io/address/0x96866592ccc2c5950cee1ca83685879db0726150#code) recovers each signature with ECDSA and requires stored signers.

## Reviewer notes

### Mechanism

withdrawETH, withdrawErc20 and factTransferErc20 each require at least two signatures (line 185), recover each with ECDSA.recover (line 194) and require the signer in the stored list (line 196); the first two must differ. signers is set once in the constructor (three, line 72) and has no setter. On mainnet deposit() forwards USDT to StarkEx (lines 153-160), so the pool keeps no user deposits. Three signers at the block are EOAs.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path: ECDSA.recover only.
- Ruled out: User deposits in the pool: mainnet deposits go to StarkEx and it holds 0 USDT.
- Ruled out: Another copy of this code exists; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
