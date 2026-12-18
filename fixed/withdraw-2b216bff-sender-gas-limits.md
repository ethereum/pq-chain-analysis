---
id: withdraw-2b216bff-sender-gas-limits
format: 2
title: Reward claims sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: A real claim fails only on its sender's gas limit; whoever sets that limit can raise it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b216bff2d2be0a542af34314161a815a807be49'
  name: Withdraw
  code: verified
  code_url: https://etherscan.io/address/0x2b216bff2d2be0a542af34314161a815a807be49#code
  copies: 2
  family: 6ffe3cc5982f806f759aac69e2c8127e
  upgradeable: 'no'
  admin: '0x5840242988422abd8546c514b8e4d3ff1f7dfb7d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 913
impact: liveness
action: Re-estimate the gas limit of claimreward transactions under EIP-8151, leaving room for the costlier signature
  check.
evidence_level: executed
checks:
- id: src-recover
  source: '0x2b216bff2d2be0a542af34314161a815a807be49'
  file: Withdraw.sol
  line: 147
  has: address singer = ecrecover(keccak256(abi.encodePacked(_wid, _wAmt, _tokenAddr, _deadline, _msgSender())),
    v, r, s);
  says: claimreward recovers the signer of the claim with ecrecover
  for:
  - evidence-1
  - what
- id: src-require
  source: '0x2b216bff2d2be0a542af34314161a815a807be49'
  file: Withdraw.sol
  line: 148
  has: require(singer == signAddr, "Signature Error.");
  says: the recovered signer must equal the stored signAddr
  for:
  - evidence-1
  - what
- id: src-pay
  source: '0x2b216bff2d2be0a542af34314161a815a807be49'
  file: Withdraw.sol
  line: 150
  has: TransferHelper.safeTransfer(_tokenAddr, _msgSender(), _wAmt);
  says: a valid claim transfers the token amount to the caller
  for:
  - evidence-1
  - what
- id: signaddr
  call: '0x2b216bff2d2be0a542af34314161a815a807be49'
  fn: signAddr()(address)
  is: '0x56bF8b22F81ed39a750E8F320fB9Af1A2EA6CF57'
  says: the stored signer key at the block
  for:
  - what
- id: allgas
  bytecode: '0x2b216bff2d2be0a542af34314161a815a807be49'
  has: 855afa1580156104
  says: 'the recovery''s STATICCALL is preceded by GAS: it forwards all remaining gas, no constant'
  for:
  - action
  - justification
- id: tx
  tx: '0x276b554c6666c230f50ee9298f38b312429d8a239c62949832075542afbd844b'
  to: '0x2b216bff2d2be0a542af34314161a815a807be49'
  ok: true
  says: the claim was sent to this address directly and succeeded
  for:
  - evidence-2
  - what
- id: r-today
  replay: '0x276b554c6666c230f50ee9298f38b312429d8a239c62949832075542afbd844b'
  run: today
  ok: true
  says: the replay under today's rules succeeds as the real receipt did
  for:
  - action
  - evidence-2
  - justification
  - what
- id: r-8151
  replay: '0x276b554c6666c230f50ee9298f38b312429d8a239c62949832075542afbd844b'
  run: eip8151
  ok: false
  says: the same transaction with its own gas limit fails under EIP-8151
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x56bf8b22f81ed39a750e8f320fb9af1a2ea6cf57'
  is: empty
  says: the signer key has no code at the block, so the replay's failure is not a signer with code
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-2b216bff, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Unverified claim contract: claimreward recovers one signature with all remaining gas and pays only
    if it matches the stored signAddr, an account with no code. A real claim, tx 0x276b554c, succeeds today and
    runs out of gas under EIP-8151 at its sender''s 97,700 limit. PQ-18, LOW kept: the fix is a higher gas limit
    from the sender; candidate on bytecode, since no eip8151_more_gas replay is on record. Who sets claimreward''s
    gas limit (wallet or team page) is an open question on the card. signAddr is replaceable by the owner''s setSignAddr,
    a separate signer notice. Holds no ETH and about 2,687 unpriced ATOY. Refuter agrees; no corrections.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimreward recovers with all gas against stored signAddr; replay results from the study record show the sender-limit failure; candidate with open questions"
  claims: "68b6f7560f11063b6e33d499973f0320411a024d81a2f22dea5fbae61155803d"
related: []
---

## What happens

This contract pays a token reward to a caller who presents a claim signed by its stored signer key. A real claim that succeeds today runs out of gas under EIP-8151 with the gas limit its sender gave.

## Evidence

- [claimreward](https://etherscan.io/address/0x2b216bff2d2be0a542af34314161a815a807be49#code) recovers the claim's signer and pays only if it equals the stored signAddr.
- [A real claim](https://etherscan.io/tx/0x276b554c6666c230f50ee9298f38b312429d8a239c62949832075542afbd844b) succeeds today and runs out of gas when replayed under EIP-8151 as sent.

## Reviewer notes

### Mechanism

claimreward (lines 142-155) checks the deadline, the s bound and that the claim id is unused, recovers the signer of keccak(wid, amount, token, deadline, caller) with ecrecover (line 147), requires it to equal the stored signAddr (line 148, 0x56bf8b22... at the block) and transfers the token to the caller. The runtime code has a single STATICCALL, preceded by GAS, so the recovery gets all remaining gas and no constant is fixed in the code. The claim 0x276b554c... (block 26,437,362) was sent by the claimant, an account with no code, to this address directly; it passes in the replay of today's rules and fails with OutOfGas under EIP-8151 with the same gas limit. The signer key in that replay has no code, so only the higher recovery price explains the failure.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a gas amount fixed in the code: the only STATICCALL in the runtime code is preceded by GAS, so the recovery receives all remaining gas.
- Ruled out: the signer key: signAddr is 0x56bf8b22f81ed39a750e8f320fb9af1a2ea6cf57 at the block, an account with no code; the owner can replace it with setSignAddr (lines 138-140). That is a separate migration notice for the signer, not this gas finding.
- Ruled out: an ERC-1271 path: claimreward has none (lines 142-155).
- Ruled out: the replay of 0x07af232d... in the family belongs to the copy 0x0e190b3a86e02c404c0f348240ab68340b2256f3, not this address, and is not cited.

### Questions

- Does the claim 0x276b554c6666c230f50ee9298f38b312429d8a239c62949832075542afbd844b pass under EIP-8151 with a higher gas limit? The dossier has no eip8151_more_gas replay of it; that more gas fixes it rests on the code forwarding all gas to the recovery.
- Who sets the gas limit of claimreward transactions (the claimant's wallet estimate, or a claim page run by the team)? Nothing read here shows it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
