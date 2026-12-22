---
id: hooktoken-469492f2-signed-shortcut-lost
format: 2
title: INFINITY holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x469492f2bcc1374075d4362dc06a2936299c39b0'
  name: HookToken
  code: verified
  code_url: https://etherscan.io/address/0x469492f2bcc1374075d4362dc06a2936299c39b0#code
  copies: 2
  family: f15fa8365cd843fa5a836e87019933e4
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x469492f2bcc1374075d4362dc06a2936299c39b0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x469492f2bcc1374075d4362dc06a2936299c39b0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x469492f2bcc1374075d4362dc06a2936299c39b0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x469492f2bcc1374075d4362dc06a2936299c39b0'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x469492f2bcc1374075d4362dc06a2936299c39b0'
  file: ../node_modules/solady/src/tokens/ERC20.sol
  line: 389
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x469492f2bcc1374075d4362dc06a2936299c39b0'
  file: ../node_modules/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all the gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x469492f2bcc1374075d4362dc06a2936299c39b0'
  file: ../node_modules/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: the recovered address must be the holder, else permit reverts
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x469492f2bcc1374075d4362dc06a2936299c39b0'
  file: ../node_modules/solady/src/tokens/ERC20.sol
  line: 415
  has: if gt(timestamp(), deadline) {
  says: the only time limit is the deadline the signer chose
  for:
  - what
- id: permit2
  source: '0x469492f2bcc1374075d4362dc06a2936299c39b0'
  file: ../node_modules/solady/src/tokens/ERC20.sol
  line: 398
  has: if (_givePermit2InfiniteAllowance()) {
  says: the only other guard before the signature is the Permit2 spender rule
  for:
  - what
- id: approve-body
  source: '0x469492f2bcc1374075d4362dc06a2936299c39b0'
  file: ../node_modules/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount)
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x469492f2bcc1374075d4362dc06a2936299c39b0'
  fn: totalSupply()(uint256)
  is: 10000000000000000000000
  says: the token has a supply
  for:
  - what
- id: symbol
  call: '0x469492f2bcc1374075d4362dc06a2936299c39b0'
  fn: symbol()(string)
  is: INFINITY
  says: the token's symbol is INFINITY
  for:
  - what
- id: live
  call: '0x469492f2bcc1374075d4362dc06a2936299c39b0'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bfef4b11c6f3ffb0a2431840cd00d6df00a1ae2a186a81361a35d07d8406ddbb008e832a44c8737eff7fc217ae0e87b3ee17bbf89df1e585101a51bf7a926dde8'
  is: 0x
  says: 'permit runs for a valid ECDSA signature of a key that holds no tokens: the signed path is live'
  for:
  - what
- id: wrong-owner
  call: '0x469492f2bcc1374075d4362dc06a2936299c39b0'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000000bb00000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bfef4b11c6f3ffb0a2431840cd00d6df00a1ae2a186a81361a35d07d8406ddbb008e832a44c8737eff7fc217ae0e87b3ee17bbf89df1e585101a51bf7a926dde8'
  reverts_with: '0xddafbaef'
  says: the same signature for another owner reverts with InvalidPermit
  for:
  - what
- id: stub-1271
  call: '0x469492f2bcc1374075d4362dc06a2936299c39b0'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000000bb00000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bfef4b11c6f3ffb0a2431840cd00d6df00a1ae2a186a81361a35d07d8406ddbb008e832a44c8737eff7fc217ae0e87b3ee17bbf89df1e585101a51bf7a926dde8'
  reverts_with: '0xddafbaef'
  override:
    '0x00000000000000000000000000000000000000bb':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: 'an owner with code that answers the ERC-1271 magic value is still refused: permit never asks the owner'
  for:
  - evidence-1
  - what
- id: direct
  call: '0x469492f2bcc1374075d4362dc06a2936299c39b0'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1000
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: a holder approves a spender by a direct call
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-469492f2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): permit only recovers by ecrecover and requires the
    owner (no 1271 path); live as read; a direct approve works.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (solady ERC20.sol:389-454) only ecrecovers and requires owner==signer; no 1271 selector, HookToken overrides neither permit nor approve; live and direct checks pass."
  claims: "b8c2c9b6e3aa87a825ce12cf412aa3d904531e9cfecfbd4c2d2b4bec7f86b8b2"
related: []
---

## What happens

The INFINITY token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. Permit is live: it runs for a valid signature until the signer's deadline. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x469492f2bcc1374075d4362dc06a2936299c39b0#code) calls the ecrecover precompile in assembly and reverts unless the result is the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x469492f2bcc1374075d4362dc06a2936299c39b0#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (line 389) recovers the signer with the ecrecover precompile (recover) and requires it to equal the holder (match). No ERC-1271 selector is in the code (no-1271, no-1271-legacy) and stub-1271 shows an owner with code is not asked. approve (approve-body) acts for the caller (direct).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: stub-1271, no-1271 and no-1271-legacy show none.
- Ruled out: a closed path: live shows permit runs for a valid signature, supply shows tokens exist.
- Ruled out: a guard other than deadline and the Permit2 spender rule: deadline and permit2 are the only lines before the signature check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
