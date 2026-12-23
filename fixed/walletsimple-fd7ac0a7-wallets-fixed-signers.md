---
id: walletsimple-fd7ac0a7-wallets-fixed-signers
format: 2
title: Multisig wallet locks its funds if all three signers move to real code
status: confirmed
severity: INFORMATIONAL
justification: A migrated signer still calls directly; funds lock only once all three signers have real code.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xfd7ac0a7ef98c262036df51dd25e680b2c534d1d"
  name: "WalletSimple"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfd7ac0a7ef98c262036df51dd25e680b2c534d1d#code
  proxy_of: "0xe8e847cf573fc8ed75621660a36affd18c543d7e"
  copies: 1367
  family: "0x952b6abfe6ebfa2994af79f33cacaf11063f30a83f3a17e5e2c6f1be080f8105"
  upgradeable: "no"
  admin:
value:
  usd: 19998
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Have a signer move the wallet's funds to a wallet with changeable signers before all three signer accounts take real code.
evidence_level: source
checks:
- id: fixed-signers
  source: "0xe8e847cf573fc8ed75621660a36affd18c543d7e"
  file: FlattenedWalletSimple.sol
  line: 256
  has: "signers[allowedSigners[i]] = true;"
  says: init stores the three signers
  for: [what, justification]
- id: init-once
  source: "0xe8e847cf573fc8ed75621660a36affd18c543d7e"
  file: FlattenedWalletSimple.sol
  line: 318
  has: "require(!initialized, 'Contract already initialized');"
  says: init runs once; no other function writes the signers
  for: [what, justification, action]
- id: initialized
  call: "0xfd7ac0a7ef98c262036df51dd25e680b2c534d1d"
  fn: initialized()(bool)
  is: "true"
  says: init has run here
  for: [justification]
- id: onlysigner
  source: "0xe8e847cf573fc8ed75621660a36affd18c543d7e"
  file: FlattenedWalletSimple.sol
  line: 310
  has: "require(isSigner(msg.sender), 'Non-signer in onlySigner method');"
  says: sendMultiSig requires the caller to be a signer
  for: [what, evidence-1, justification]
- id: ecdsa
  source: "0xe8e847cf573fc8ed75621660a36affd18c543d7e"
  file: FlattenedWalletSimple.sol
  line: 599
  has: "return ecrecover(operationHash, v, r, s);"
  says: the second signer is recovered with ecrecover
  for: [what, evidence-1]
- id: other-signer
  source: "0xe8e847cf573fc8ed75621660a36affd18c543d7e"
  file: FlattenedWalletSimple.sol
  line: 545
  has: "require(isSigner(otherSigner), 'Invalid signer');"
  says: the recovered address must be a signer
  for: [what, evidence-1]
- id: notself
  source: "0xe8e847cf573fc8ed75621660a36affd18c543d7e"
  file: FlattenedWalletSimple.sol
  line: 547
  has: "require(otherSigner != msg.sender, 'Signers cannot be equal');"
  says: the recovered signer must differ from the caller
  for: [what, evidence-1, justification]
- id: no-1271
  bytecode: "0xe8e847cf573fc8ed75621660a36affd18c543d7e"
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for: [what, evidence-1]
- id: signer-1
  call: "0xfd7ac0a7ef98c262036df51dd25e680b2c534d1d"
  fn: isSigner(address)(bool)
  args: ["0x3fc6e926266681c0fdb784b3836c2db2b2daf2b9"]
  is: "true"
  says: signer 1 of three, set by init
  for: [notes]
- id: signer-1-code
  code: "0x3fc6e926266681c0fdb784b3836c2db2b2daf2b9"
  is: empty
  says: signer 1 has no code
  for: [notes]
- id: signer-2
  call: "0xfd7ac0a7ef98c262036df51dd25e680b2c534d1d"
  fn: isSigner(address)(bool)
  args: ["0x381017074b2deb02a4c7de7c46cfdea0338ffade"]
  is: "true"
  says: signer 2 of three, set by init
  for: [notes]
- id: signer-2-code
  code: "0x381017074b2deb02a4c7de7c46cfdea0338ffade"
  is: empty
  says: signer 2 has no code
  for: [notes]
- id: signer-3
  call: "0xfd7ac0a7ef98c262036df51dd25e680b2c534d1d"
  fn: isSigner(address)(bool)
  args: ["0x8c4b7870fc7dff2cb1e854858533ceddaf3eebf4"]
  is: "true"
  says: signer 3 of three, set by init
  for: [notes]
- id: signer-3-code
  code: "0x8c4b7870fc7dff2cb1e854858533ceddaf3eebf4"
  is: empty
  says: signer 3 has no code
  for: [notes]
- id: usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0xfd7ac0a7ef98c262036df51dd25e680b2c534d1d"]
  is: "19999994213"
  says: the wallet holds 19,999.99 USDC
  for: [what]
- id: seq
  call: "0xfd7ac0a7ef98c262036df51dd25e680b2c534d1d"
  fn: getNextSequenceId()(uint256)
  is: "1"
  says: no signed payout has run
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: payouts need a second signer's ecrecover against the init-fixed signer set; all three signers have no code and no setter exists."
  claims: "b7ecc56598916e69c3a9515a083e299294c46ee0fb398823d6d375b7be6947de"
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: payouts need a second signer's ecrecover against the init-fixed signer set; all three signers have no code and no setter exists."
  claims: "e0df9c86fd59df972ab14d40b9f1268acd9a5623fe377e0108616fa4ad0858c0"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose; a signer sends the transaction itself (it is checked as msg.sender, not recovered) and first calls the co-signing signer's wallet, which vouches for its signature."
related: []
---

## What happens

This wallet holds 19,999.99 USDC and pays out when one of three fixed signers calls it and a second signer's ECDSA
signature approves. A signer whose account takes real code can still call, but not sign; an EIP-7702 delegation still
works. Funds lock once all three signers take real code.

## Evidence

- [sendMultiSig](https://etherscan.io/address/0xe8e847cf573fc8ed75621660a36affd18c543d7e#code) requires the caller to be a signer and recovers a second,
  different signer with ecrecover.

## Reviewer notes

### Mechanism

The wallet is an EIP-1167 clone of WalletSimple `0xe8e847cf`. sendMultiSig, sendMultiSigToken and sendMultiSigBatch
carry onlySigner (line 310): the caller must be one of the three signers that init stored once (lines
251-256, guarded at line 318). verifyMultiSig recovers a second address with ecrecover (line
599) and requires it to be a signer (line 545) and not the caller (line 547). Under EIP-8151 a signer
whose account has real code cannot be recovered, but it can still call while an unmigrated signer signs. Once all
three signers have real code no signature can be recovered, so no payout path remains.

### Checks

- Header facts at block 26,590,000; 1,367 addresses created in blocks 26,438,000 to 26,588,999 run this code (the post-snapshot rows of #465);
  this one holds the most.
- The three signers, from the init call at creation, are signers here and have no code; two have nonce 0 and the third over 690,000 (a service key).
- Ruled out: the same act by a direct call alone: every payout needs a recovered signature from another signer.
- Ruled out: an ERC-1271 path: the runtime has no isValidSignature selector.
- Ruled out: a replaceable signer set: only init writes the signers, and it has run.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source, as the reviewed card walletsimple-6e0fb142 (task #529).
