---
id: walletsimple-215e2c21-wallets-fixed-signers
format: 2
title: Old BitGo-style wallet locks its ETH if all three signers move to real code
status: confirmed
severity: INFORMATIONAL
justification: A migrated signer still calls directly; funds lock only once all three signers have real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x215e2c21f5f4196250066b686f33c8ee40ae95eb'
  name: WalletSimple
  code: verified
  code_url: https://etherscan.io/address/0x215e2c21f5f4196250066b686f33c8ee40ae95eb#code
  copies: 4
  family: 35697a0ad52d2fad494260bc75dac07f
  upgradeable: 'no'
value:
  usd: 25
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have a signer move the wallet's funds to a wallet with changeable signers before all three signer accounts
  take real code.
evidence_level: source
checks:
- id: fixed-signers
  source: '0x215e2c21f5f4196250066b686f33c8ee40ae95eb'
  file: WalletSimple.sol
  line: 136
  has: signers = allowedSigners;
  says: the signers are set once in the constructor
  for:
  - action
  - justification
  - what
- id: onlysigner
  source: '0x215e2c21f5f4196250066b686f33c8ee40ae95eb'
  file: WalletSimple.sol
  lines:
  - 157
  - 160
  has: if (!isSigner(msg.sender)) {
  says: sendMultiSig requires the caller to be a signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x215e2c21f5f4196250066b686f33c8ee40ae95eb'
  file: WalletSimple.sol
  line: 337
  has: return ecrecover(operationHash, v, r, s);
  says: the second signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: notself
  source: '0x215e2c21f5f4196250066b686f33c8ee40ae95eb'
  file: WalletSimple.sol
  lines:
  - 292
  - 299
  has: if (otherSigner == msg.sender) {
  says: the recovered signer must be a signer other than the caller
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x215e2c21f5f4196250066b686f33c8ee40ae95eb'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: s3
  call: '0x215e2c21f5f4196250066b686f33c8ee40ae95eb'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - action
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x215e2c21f5f4196250066b686f33c8ee40ae95eb'
  is: '12000000000000000'
  says: the wallet holds 0.012 ETH
  for:
  - what
- id: seq
  call: '0x215e2c21f5f4196250066b686f33c8ee40ae95eb'
  fn: getNextSequenceId()(uint256)
  is: 1
  says: no signed payout has run
  for:
  - what
- id: sig0
  call: '0x215e2c21f5f4196250066b686f33c8ee40ae95eb'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x2b609a566b0d8d9021a50cd6acdb7678f3a8b14d'
  says: signer 1 of three
  for:
  - action
  - what
- id: c0
  code: '0x2b609a566b0d8d9021a50cd6acdb7678f3a8b14d'
  is: empty
  says: signer 1 has no code
  for:
  - action
  - what
- id: sig1
  call: '0x215e2c21f5f4196250066b686f33c8ee40ae95eb'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x5d9c4c8773342614fea4eb60e46be136466ab3e4'
  says: signer 2 of three
  for:
  - action
  - what
- id: c1
  code: '0x5d9c4c8773342614fea4eb60e46be136466ab3e4'
  is: empty
  says: signer 2 has no code
  for:
  - action
  - what
- id: sig2
  call: '0x215e2c21f5f4196250066b686f33c8ee40ae95eb'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0xa57242f7a719ba5c4faa923eff99aaef49e4e35a'
  says: signer 3 of three
  for:
  - action
  - what
- id: c2
  code: '0xa57242f7a719ba5c4faa923eff99aaef49e4e35a'
  is: empty
  says: signer 3 has no code
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-215e2c21, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Old BitGo-style WalletSimple (three signers fixed at deployment, no setter, no ERC-1271): a send
    needs one signer as caller and another''s ECDSA signature, so its ETH locks only once all three signers'' accounts
    take real code. Re-rated HIGH to INFORMATIONAL, PQ-17 (a migration notice), funds-locked. Refuter agreed with
    no objection.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the submitting signer still passes the caller check (a plain storage lookup; an account with real code sends its own frame transaction) and calls the co-signer''s wallet first in the same transaction, whose code vouches for the second signature; the payout call forwards all remaining gas, so nothing else locks'
related: []
---

## What happens

This unused wallet holds 0.012 ETH and pays out when one of three fixed signers calls it and a second signer's ECDSA signature approves. A signer whose account takes real code can still call, but not sign; an EIP-7702 delegation still works. Funds lock once all three signers take real code.

## Evidence

- [sendMultiSig](https://etherscan.io/address/0x215e2c21f5f4196250066b686f33c8ee40ae95eb#code) requires msg.sender to be a signer and recovers a second, different signer with ecrecover.

## Reviewer notes

### Mechanism

sendMultiSig and sendMultiSigToken (lines 193-241) carry onlySigner (lines 157-162): msg.sender must be one of the three signers stored once in the constructor (line 136). verifyMultiSig recovers a second address with ecrecover (recoverAddressFromSignature, line 337) and requires it to be a signer (line 292) and not msg.sender (line 296). Under EIP-8151 a signer whose account has real code cannot be recovered, but it can still call as msg.sender while an unmigrated signer signs. Once all three signers have real code no signature can be recovered, so no payout path remains. No function writes the signers array after the constructor.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: Same act by a direct call alone: every payout still needs a recovered ECDSA signature from a signer other than the caller (lines 292-299).
- Ruled out: An ERC-1271 path: the runtime has no isValidSignature selector.
- Ruled out: A replaceable signer set: signers are assigned only in the constructor (line 136).
- Ruled out: Signers already with code: all three are empty accounts at the block; a fourth signers() index reverts.
- Ruled out: Other addresses running this code: this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
