---
id: contract-c0304cfb-7702-own-key-only
format: 2
title: Balance-sweeper account stops working if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xc0304cfb46b94c98906bd7a22a008ed924ae7d19"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc0304cfb46b94c98906bd7a22a008ed924ae7d19#code
  proxy_of:
  copies: 160
  family: '0xbf48cc867146acf4d521d3b8d5bdf59649d700861a1cd8fb43a6b4dd4e666fd1'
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
evidence_level: bytecode
checks:
- id: deleg
  code: '0xc0304cfb46b94c98906bd7a22a008ed924ae7d19'
  is: delegation
  target: '0x000d4c8bd3fcf1d03535d14aa41e7ef560709627'
  says: 'the account''s code is an EIP-7702 delegation to this logic'
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xc0304cfb46b94c98906bd7a22a008ed924ae7d19'
  is: 7
  says: 'the account''s transaction nonce is 7: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc0304cfb46b94c98906bd7a22a008ed924ae7d19'
  is: '323005002938274'
  says: 'the account holds 0.000323 ETH'
  for:
  - evidence-3
- id: entry
  bytecode: '0x000d4c8bd3fcf1d03535d14aa41e7ef560709627'
  has: '636ba06be3'
  says: 'the code dispatches selector 0x6ba06be3, a view that returns the signed digest'
  for:
  - what
- id: own
  bytecode: '0x000d4c8bd3fcf1d03535d14aa41e7ef560709627'
  has: '6103e391906103de86610b10565b610dea565b1630810361062957'
  says: 'the digest routine 0x0b10, then the recovery 0x0dea, whose masked result is subtracted from ADDRESS; a difference jumps
    to 0x0629'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sweep-sel
  bytecode: '0x000d4c8bd3fcf1d03535d14aa41e7ef560709627'
  has: '806381d51aa91461029357'
  says: 'the dispatcher sends selector 0x81d51aa9, the signed sweep, to 0x0293'
  for:
  - evidence-1
  - what
- id: rec-len
  bytecode: '0x000d4c8bd3fcf1d03535d14aa41e7ef560709627'
  has: '5b9160418103610eb057'
  says: 'the routine at 0x0dea takes the 65-byte (0x41) signature path'
  for:
  - evidence-1
- id: rec-call
  bytecode: '0x000d4c8bd3fcf1d03535d14aa41e7ef560709627'
  has: '82805260015afa15610e72575f519056'
  says: 'it calls the ecrecover precompile (address 1) with all gas at 0x0e68 and returns the word it wrote at memory 0'
  for:
  - evidence-1
- id: own-revert
  bytecode: '0x000d4c8bd3fcf1d03535d14aa41e7ef560709627'
  has: '5b636d502bbf60e01b5f526004523060245260445ffd'
  says: 'the code at 0x0629 reverts with error 0x6d502bbf(ADDRESS)'
  for:
  - evidence-1
- id: no-1271
  selector: '0x000d4c8bd3fcf1d03535d14aa41e7ef560709627'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic offers no ERC-1271 path
  for:
  - notes
- id: pool
  bytecode: '0x000d4c8bd3fcf1d03535d14aa41e7ef560709627'
  has: 'd94e5264cb3af8b9255fff5af6cb89ade2f29e04'
  says: 'the code carries the pool address 0xd94e5264'
  for:
  - evidence-2
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md'
  says: 'ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers'
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: 'https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md'
  says: 'an account with real code cannot send transactions'
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks own, rec-len, rec-call, own-revert: sweep 0x81d51aa9 reverts unless recovery == ADDRESS; pool shows the fixed recipient; no-1271 shows no ERC-1271 path."
  claims: "afc9a0aeec2ea2090f6037b7c471b3832be79398633b4cd04439a589c7e6b31c"
related: []
---

## What happens

This account runs unverified sweeper logic through an EIP-7702 delegation, which keeps working. A sweep of its ERC-20 tokens to a fixed pool runs only with a signature recovering the account itself. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [logic's code](https://etherscan.io/address/0x000d4c8bd3fcf1d03535d14aa41e7ef560709627#code) compares the recovered signer of a sweep with the account's own address and reverts otherwise.
- Its [sweep](https://etherscan.io/address/0x000d4c8bd3fcf1d03535d14aa41e7ef560709627#code) sends ERC-20 tokens only to a fixed pool address written into the code.
- The [account](https://etherscan.io/address/0xc0304cfb46b94c98906bd7a22a008ed924ae7d19) delegates to this logic, has nonce 7 and holds 0.000323 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to logic 0x000d4c8bd3fcf1d03535d14aa41e7ef560709627 (unverified). The only state-changing entry is the EIP-712 signed sweep 0x81d51aa9 (pc 0x293): the recipient must equal the constant pool 0xd94e5264cb3af8b9255fff5af6cb89ade2f29e04 (pc 0x35c-0x38f), then a deadline and a stored nonce are checked, the signer is recovered (ecrecover at pc 0xe68) and ADDRESS minus it must be zero, else revert 0x6d502bbf(address(this)) (pc 0x3e4-0x3e8); the nonce is bumped and an ERC-20 transfer (0xa9059cbb, CALL at pc 0x47f) runs. 0x6ba06be3 is a view that returns the signed digest. There is no ERC-1271 selector. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act through this logic. 162 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x000d4c8bd3fcf1d03535d14aa41e7ef560709627)
- the delegate 0x000d4c8bd3fcf1d03535d14aa41e7ef560709627 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xc0304cfb46b94c98906bd7a22a008ed924ae7d19: not verified
- Sourcify/Blockscout/Routescan for 0x000d4c8bd3fcf1d03535d14aa41e7ef560709627: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Bytecode read: the sweep from 0x293; the recovery 0x0dea (ecrecover at 0xe68) returns to 0x3e3, where its masked result is subtracted from ADDRESS (0x3e4-0x3eb).
- Ruled out: another key: the code reads no stored signer.
- Copies: 162 accounts delegate to 0x000d4c8bd3fcf1d03535d14aa41e7ef560709627 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; corrections: only 0x81d51aa9 sweeps, and only ERC-20 tokens, 0x6ba06be3 is a view; checks for the sweep selector, the recovery routine and the revert; the unchecked "anyone", "no CALLER" and "ETH never leaves" claims dropped; `copies` (162) is the finder's scan count and stays unconfirmed until its list is published.
- 2026-12-24: copies 162 -> 160, every account on the delegate at block 26,650,000 (#3670); 2 left out, in another delegate's list.
