---
id: contract-d88c26b4-7702-own-key-only
format: 2
title: ZeroDustSweep account's own-key logic stops working if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xd88c26b4404112543cbec493cd9c317403f2fda0"
  name: ZeroDustSweep
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3732398281d0606acb7ec1d490dfb0591be4c4f2#code
  proxy_of:
  copies: 3
  family: '0x68606dd6d1b7f27bee61c89b6db6cb2d9f49b42d8fc1b300d21b8bc5bbe14415'
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0xd88c26b4404112543cbec493cd9c317403f2fda0'
  is: delegation
  target: '0x3732398281d0606acb7ec1d490dfb0591be4c4f2'
  says: the account's code is an EIP-7702 delegation to ZeroDustSweep
  for:
  - evidence-3
  - justification
  - name
  - what
- id: nonce
  nonce: '0xd88c26b4404112543cbec493cd9c317403f2fda0'
  is: 7
  says: 'the account''s transaction nonce is 7: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd88c26b4404112543cbec493cd9c317403f2fda0'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: name
  source: '0x3732398281d0606acb7ec1d490dfb0591be4c4f2'
  file: src/ZeroDustSweepMainnet.sol
  line: 32
  has: contract ZeroDustSweep {
  says: the verified logic is ZeroDustSweep
  for:
  - name
  - what
- id: user
  source: '0x3732398281d0606acb7ec1d490dfb0591be4c4f2'
  file: src/ZeroDustSweepMainnet.sol
  line: 232
  has: if (s.user != address(this)) revert InvalidSignature();
  says: the intent's user must be the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own
  source: '0x3732398281d0606acb7ec1d490dfb0591be4c4f2'
  file: src/ZeroDustSweepMainnet.sol
  line: 386
  has: if (signer != s.user) revert InvalidSignature();
  says: the recovered signer must be that user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sponsor
  source: '0x3732398281d0606acb7ec1d490dfb0591be4c4f2'
  file: src/ZeroDustSweepMainnet.sol
  line: 223
  has: _onlySponsor();
  says: only a fixed sponsor may submit a sweep
  for:
  - evidence-2
  - what
- id: sponsors
  source: '0x3732398281d0606acb7ec1d490dfb0591be4c4f2'
  file: src/ZeroDustSweepMainnet.sol
  line: 411
  has: if (msg.sender != SPONSOR_1 && msg.sender != SPONSOR_2 && msg.sender != SPONSOR_3) {
  says: the sponsors are three immutable addresses
  for:
  - evidence-2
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
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs CALLER == one of the immutable sponsors, together with a signature recovering intent.user, which must equal ADDRESS; checks ok at 26650000"
  claims: "2461ef7b04c1baa8dee5842d499a87469ea597f5e04606b1d7c363f5a5fc87a4"
related: []
---

## What happens

This account delegates to ZeroDustSweep, which lets a fixed sponsor sweep the account's ETH only with a signature recovering the account itself. A delegation keeps working. As real code its key would recover nothing and it could not send transactions; it holds no ETH.

## Evidence

- The [verified logic](https://etherscan.io/address/0x3732398281d0606acb7ec1d490dfb0591be4c4f2#code) runs a sweep only when the signed intent's user is the account and the signature recovers that user.
- Only one of three fixed [sponsors](https://etherscan.io/address/0x3732398281d0606acb7ec1d490dfb0591be4c4f2#code) may submit it; they relay the signature and cannot sign for the account.
- The [account](https://etherscan.io/address/0xd88c26b4404112543cbec493cd9c317403f2fda0) delegates to this logic, has nonce 7 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to ZeroDustSweep 0x3732398281d0606acb7ec1d490dfb0591be4c4f2 (verified). Its only state-changing entry, sweep(intent, userSig, callData) (lines 222-318), requires CALLER to be one of the immutable SPONSOR_1..3 (lines 408-414), a deadline window, intent.user == address(this) (line 232) and intent.nonce == the stored nonce, then verifies an EIP-712 signature whose domain binds address(this) (lines 364-406): ecrecover (line 470) must return intent.user (line 386). It sends the account's ETH to the destination and reimburses the sponsor, leaving zero. No owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending. 3 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x3732398281d0606acb7ec1d490dfb0591be4c4f2)
- the delegate 0x3732398281d0606acb7ec1d490dfb0591be4c4f2 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xd88c26b4404112543cbec493cd9c317403f2fda0: not verified
- Sourcify/Blockscout/Routescan for 0x3732398281d0606acb7ec1d490dfb0591be4c4f2: verified, name ZeroDustSweep
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Read: the verified source of the delegate (one file, 474 lines).
- Ruled out: the sponsors as signers: they are only the allowed CALLERs; the signature must recover the account (lines 232, 386).
- Copies: 3 accounts delegate to 0x3732398281d0606acb7ec1d490dfb0591be4c4f2 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs CALLER == one of the immutable sponsors, together with a signature recovering intent.user, which must equal ADDRESS. As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
- 2026-12-24: copies stay 3, every account on the delegate at block 26,650,000 (#3670).
