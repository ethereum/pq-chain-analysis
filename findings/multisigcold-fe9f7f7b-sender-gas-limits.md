---
id: multisigcold-fe9f7f7b-sender-gas-limits
format: 2
title: Merchant multisig changes sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: Real signed changes left under 1,000 gas spare; EIP-8151 adds 3,100 per untouched signer. The sender
  sets the limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe9f7f7b916085f8221190201246b6a0bb2b80c3'
  name: MultiSigCold
  code: verified
  code_url: https://etherscan.io/address/0x660b75616e5af74eddb579f3a146b37139289756#code
  proxy_of: '0x660b75616e5af74eddb579f3a146b37139289756'
  copies: 3
  family: 83c5abf14b2ba3cff804754c8b5e81dd
  upgradeable: 'no'
  admin: '0xa4cc882f50d98a1a8866170b0195c97b22f1d2e8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 26
impact: liveness
action: Re-estimate the gas limit of every signed change sent to this multisig once EIP-8151 activates; do not reuse
  older limits.
evidence_level: source
checks:
- id: name
  source: '0x660b75616e5af74eddb579f3a146b37139289756'
  file: MultiSigCold.sol
  line: 20
  has: contract MultiSigCold is IMultiSigCold, MultiSig {
  says: the code this clone runs is the verified contract MultiSigCold
  for:
  - name
- id: consume
  source: '0x660b75616e5af74eddb579f3a146b37139289756'
  file: MultiSig.sol
  lines:
  - 70
  - 73
  has: verifyMultiSigSignature(info, _getTransactionHash(transactions), signatures);
  says: every multisig setter checks the managers' signatures over the call and the nonce
  for:
  - what
- id: ecrec
  source: '0x660b75616e5af74eddb579f3a146b37139289756'
  file: MultiSig.sol
  lines:
  - 259
  - 268
  has: currentOwner = ecrecover(getHashWithTimestamp(dataHash, t), v, r, s); if (currentOwner <= lastOwner) revert
    InvalidSignatureIndex(); if (currentOwner != managers[j]) revert InvalidSignature();
  says: for each required signature the code recovers the signer with ecrecover and requires it to be the named
    manager
  for:
  - evidence-2
  - what
- id: gasall
  bytecode: '0x660b75616e5af74eddb579f3a146b37139289756'
  has: 6020604051602081039080840390855afa
  says: the ecrecover STATICCALL is given the GAS opcode's value, all remaining gas
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mgrnow
  call: '0xfe9f7f7b916085f8221190201246b6a0bb2b80c3'
  fn: getManagerInfo()(uint256,uint256,address[])
  is:
  - 3
  - 259200
  - - '0x015868c47b62cac91ef4a87f832451b374513fdc'
    - '0x3c31c66739cd1de61a59d0a55e0387868b750c8a'
    - '0x76bad9d2744216451ee585fab18caf1f3af4fa99'
    - '0x9f5d8ec644f341a6148b4e4a975b0e2caccc08dc'
  says: at the block three signatures of four managers are required
  for:
  - what
- id: mgrat
  call: '0xfe9f7f7b916085f8221190201246b6a0bb2b80c3'
  fn: getManagerInfo()(uint256,uint256,address[])
  at: 26376574
  is:
  - 2
  - 259200
  - - '0x015868c47b62cac91ef4a87f832451b374513fdc'
    - '0x76bad9d2744216451ee585fab18caf1f3af4fa99'
    - '0x9f5d8ec644f341a6148b4e4a975b0e2caccc08dc'
  says: just before the cited change two signatures of three managers were required
  for:
  - evidence-1
  - what
- id: nonce
  call: '0xfe9f7f7b916085f8221190201246b6a0bb2b80c3'
  fn: nonce()(uint256)
  is: 15
  says: 15 signed changes have been made through this multisig by the block
  for:
  - what
- id: after
  call: '0xfe9f7f7b916085f8221190201246b6a0bb2b80c3'
  fn: stdBalancedTime()(uint256)
  at: 26376575
  is: 60
  says: after the cited transaction the setting it signed for is 60, so the signed change took effect
  for:
  - evidence-1
- id: tx1
  tx: '0xb4dc0ad32babf4773b7b90927f103dd419d2f66f1a010fc3ef58647aa831b910'
  to: '0xfe9f7f7b916085f8221190201246b6a0bb2b80c3'
  ok: true
  says: a real setStdBalancedTime call from manager 0x76bad9d2744216451ee585fab18caf1f3af4fa99 with limit 64,161;
    it used 63,327 and succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tx2
  tx: '0x6506fd9523c268e91c2d3290ebc8a2ae15b33886990966f8d9af0f6545b53ec7'
  to: '0xfe9f7f7b916085f8221190201246b6a0bb2b80c3'
  ok: true
  says: a real setHotCoinMaxNum call with two signatures and limit 82,004; it used 81,099 and succeeded
  for:
  - justification
- id: code76
  code: '0x76bad9d2744216451ee585fab18caf1f3af4fa99'
  is: empty
  at: 26376574
  says: the sending manager had no code, so EIP-8151 recovers it and charges the code check
  for:
  - what
- id: code9f
  code: '0x9f5d8ec644f341a6148b4e4a975b0e2caccc08dc'
  is: empty
  at: 26376574
  says: the second signing manager had no code, so EIP-8151 recovers it and charges the cold code check
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for real code; a successful recovery costs 3,100 more cold, 200 warm
  for:
  - action
  - justification
  - what
- id: init
  storage: '0xfe9f7f7b916085f8221190201246b6a0bb2b80c3'
  slot: 4
  is: 10
  says: status is 10, so the owner's initManagers refuses to run again
  for:
  - notes
- id: single-mgr-setter
  source: '0x660b75616e5af74eddb579f3a146b37139289756'
  file: MultiSig.sol
  lines:
  - 90
  - 95
  has: _requireManagerAt(_index);
  says: setOperator changes the operator setting on one manager's call, with no signatures
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fe9f7f7b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''changes settings only when enough managers sign'' is false; setOperator, setAssetPausedOperator
    and aggregatedHelperSetTokens change on one manager''s call. Say ''its signed settings changes need enough managers
    to sign, three of four now''. (the card was edited after this answer)'
- who: reader-71, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Merchant cold-pool multisig: a real signed change had 834 gas spare, under the ~3,300 EIP-8151
    adds; no gas fixed in code. PQ-18 LOW candidate (no replay). Correction by the reader after the refuter''s objection:
    What happens now speaks only of the signed settings changes, since setOperator and two others need one manager''s
    call.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source: signed changes recover each manager with ecrecover and all gas; tx and gas checks show 834 spare vs 3,300 more. Candidate (no replay); PQ-18 LOW fits; live."
  claims: "857997658a3ffdca4c326a967793e636d59fc2c47b3510db0b24fa0f693ae0ce"
related: []
---

## What happens

This merchant cold-pool multisig, in use at the block, makes its signed settings changes only when enough managers sign, three of four now; it recovers each with all remaining gas. A real change left 834 gas spare; EIP-8151 adds 3,100 per signer not yet touched, so limits this tight run out of gas.

## Evidence

- A [real settings change](https://etherscan.io/tx/0xb4dc0ad32babf4773b7b90927f103dd419d2f66f1a010fc3ef58647aa831b910) with two signatures used 63,327 of its 64,161 gas limit.
- [MultiSigCold](https://etherscan.io/address/0x660b75616e5af74eddb579f3a146b37139289756#code) recovers each manager signature with ecrecover and all remaining gas; it fixes no gas amount.

## Reviewer notes

### Mechanism

Every settings setter (setStdBalancedTime, setHotCoinMaxNum, addManager, rmManager and the others) calls _consumeMultisig, which runs verifyMultiSigSignature: for each of managerNumber signatures it recovers the signer with ecrecover (MultiSig.sol line 264), requires ascending order and a match with managers[j]. The recovery is a STATICCALL with all remaining gas, so the contract fixes no gas amount; the sender's limit decides. Tx 0xb4dc0ad3...b910 (block 26,376,575) is a direct setStdBalancedTime call to this address from manager 0x76bad9d2744216451ee585fab18caf1f3af4fa99 with two signatures (managers 0x76bad9... and 0x9f5d8ec6..., both without code), limit 64,161, used 63,327: 834 spare. Under EIP-8151 recovering the sender (warm) adds 200 and the other manager (cold, empty access list) adds 3,100, 3,300 in all, so this transaction as sent runs out of gas. Tx 0x6506fd95...6ec7 (setHotCoinMaxNum, block 26,376,200) left 905 spare the same way. Since then a fourth manager was added and three signatures are needed, so each change recovers one more signer. The signed path is live: nonce() is 15 at the block and changes were made in November 2026. Reader's correction: setOperator and two other settings change on one manager's call, unsigned.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a gas amount fixed in code: the ecrecover STATICCALL takes the GAS opcode's value (bytecode ...855afa), so this is not a fixed-gas card.
- Ruled out: a bundled signed step: both transactions call this address directly with one setter; the two signers had no code before the first one.
- Ruled out: a route around the managers: the owner 0xa4cc882f50d98a1a8866170b0195c97b22f1d2e8 can only call initManagers, which refuses once status is 10 (slot 4 holds 10 at the block); managers alone add or remove managers, by the same multisig.
- Ruled out: every change being tight: addManager tx 0x0b64894d40dfd8b99dbeccc216154ee15687d0a33a4b325cce06a89bee3cf802 left 6,792 spare, enough for 3,300 more; the card says only that tight limits fail.
- Ruled out: the managers' own migration notice (stored manager keys replaced through addManager and rmManager) is a separate issue on this address and is not folded in here.

### Questions

- No replay of 0xb4dc0ad32babf4773b7b90927f103dd419d2f66f1a010fc3ef58647aa831b910 (block 26,376,575) is in this dossier: scan.families.83c5abf14b2ba3cff804754c8b5e81dd.replays is empty and the study's replay record has no line for it, though the old card calls it executed. If the study holds its today, eip8151 and eip8151_more_gas runs, please add them; until then, that it fails rests on 834 spare against 3,300 more, and that more gas fixes it rests on the code forwarding all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
