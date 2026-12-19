---
id: smartwallet-9c91c5f2-wallets-fixed-signers
format: 2
title: BitGo-style wallet locks only if all three signers take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if signers move to real code; the three signers are fixed, and funds lock once all three
  have.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9c91c5f24fd494487d09c42f7a81818f8f558761'
  name: SmartWallet
  code: verified
  code_url: https://etherscan.io/address/0x9c91c5f24fd494487d09c42f7a81818f8f558761#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 45
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move the funds to a new wallet before the last signer key moves its account to real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: init
  source: '0x9c91c5f24fd494487d09c42f7a81818f8f558761'
  file: contracts/SmartWallet.sol
  lines:
  - 78
  - 90
  has: require(allowedSigners.length == 3, 'Invalid number of signers');
  says: init writes exactly three signers, once
  for:
  - evidence-1
  - justification
  - what
- id: fixed
  source: '0x9c91c5f24fd494487d09c42f7a81818f8f558761'
  file: contracts/SmartWallet.sol
  line: 86
  has: signers[allowedSigners[i]] = true;
  says: the only write to the signers mapping, inside init
  for:
  - action
  - justification
  - what
- id: caller
  source: '0x9c91c5f24fd494487d09c42f7a81818f8f558761'
  file: contracts/SmartWallet.sol
  lines:
  - 140
  - 143
  has: require(isSigner(msg.sender), 'Non-signer in onlySigner method');
  says: the caller must be a signer
  for:
  - evidence-1
  - justification
  - what
- id: rec
  source: '0x9c91c5f24fd494487d09c42f7a81818f8f558761'
  file: contracts/SmartWallet.sol
  line: 577
  has: return ecrecover(operationHash, v, r, s);
  says: the co-signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: other
  source: '0x9c91c5f24fd494487d09c42f7a81818f8f558761'
  file: contracts/SmartWallet.sol
  lines:
  - 470
  - 472
  has: require(otherSigner != msg.sender, 'Signers cannot be equal');
  says: the recovered co-signer must be a signer other than the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: inittx
  tx: '0x452e1fbbbe19f7d16e794647898922c68f79fe0b88f969ba30a79aa42a3cee59'
  to: '0x9c91c5f24fd494487d09c42f7a81818f8f558761'
  ok: true
  says: the init call that stored the three signers
  for:
  - evidence-2
  - justification
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9c91c5f24fd494487d09c42f7a81818f8f558761'
  is: '12358705222956259'
  says: the wallet holds 0.012 ETH
  for:
  - action
  - what
  - whose
- id: s0
  call: '0x9c91c5f24fd494487d09c42f7a81818f8f558761'
  fn: isSigner(address)(bool)
  args:
  - '0xd189eae04247049bddea951d47fa5b58f73e111f'
  is: 'true'
  says: 0xd189eae04247049bddea951d47fa5b58f73e111f is a signer
  for:
  - what
  - whose
- id: s1
  call: '0x9c91c5f24fd494487d09c42f7a81818f8f558761'
  fn: isSigner(address)(bool)
  args:
  - '0xacb129218c87c29f0da897e65cc2b4bdf5fd5ec7'
  is: 'true'
  says: 0xacb129218c87c29f0da897e65cc2b4bdf5fd5ec7 is a signer
  for:
  - what
  - whose
- id: s2
  call: '0x9c91c5f24fd494487d09c42f7a81818f8f558761'
  fn: isSigner(address)(bool)
  args:
  - '0xf2dd86bc72d8bc7db1600da2a61739127efd51a4'
  is: 'true'
  says: 0xf2dd86bc72d8bc7db1600da2a61739127efd51a4 is a signer
  for:
  - what
  - whose
- id: c0
  code: '0xd189eae04247049bddea951d47fa5b58f73e111f'
  is: empty
  says: signer 0 has no code
  for:
  - what
- id: c1
  code: '0xacb129218c87c29f0da897e65cc2b4bdf5fd5ec7'
  is: empty
  says: signer 1 has no code
  for:
  - what
- id: c2
  code: '0xf2dd86bc72d8bc7db1600da2a61739127efd51a4'
  is: empty
  says: signer 2 has no code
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
- who: r-9c91c5f2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BitGo-style SmartWallet (0.012 ETH and tokens): a signer calls and a co-signer''s ECDSA signature
    is recovered against three signers fixed by init (the third, never seen signing, from the init transaction).
    Re-rated HIGH to INFORMATIONAL, PQ-17: locks only once all three have real code. Refuter agreed with no objection.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the submitting signer still passes the caller check (a plain storage lookup; an account with real code sends its own frame transaction) and calls the co-signer''s wallet first in the same transaction, whose code vouches for the second signature; the payout call forwards all remaining gas, so nothing else locks'
related: []
---

## What happens

Each send needs one signer to call and a different signer's ECDSA signature; the three signers, keys with no code today, are fixed. A signer with real code can still call but not sign, so the 0.012 ETH it holds locks once all three signers have real code.

## Evidence

- [sendMultiSig](https://etherscan.io/address/0x9c91c5f24fd494487d09c42f7a81818f8f558761#code) needs a signer caller and an ECDSA co-signer; signers are set once by init.
- [init](https://etherscan.io/tx/0x452e1fbbbe19f7d16e794647898922c68f79fe0b88f969ba30a79aa42a3cee59) set the three signers.

## Reviewer notes

### Mechanism

sendMultiSig, sendMultiSigBatch and sendMultiSigToken are onlySigner (lines 140-143) and call verifyMultiSig (lines 446-475), which recovers the co-signer with ecrecover (line 577), requires it to be a signer (line 470) and different from the caller (line 472). init (lines 78-90) writes exactly three signers once (onlyUninitialized); nothing else writes the signers mapping (line 86). The init transaction stored 0xd189eae04247049bddea951d47fa5b58f73e111f, 0xacb129218c87c29f0da897e65cc2b4bdf5fd5ec7 and 0xf2dd86bc72d8bc7db1600da2a61739127efd51a4; all three are signers at the block with no code. Since the caller role needs no signature, a signer with real code can still call; the wallet locks only when no signer without real code is left to co-sign.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the co-signer: verifyMultiSig has none.
- Ruled out: another outflow: the flush functions only move forwarder balances; every send from the wallet goes through verifyMultiSig.
- Ruled out: a fixed gas amount: ecrecover is called with all gas (line 577).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
