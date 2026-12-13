---
id: xerc20-b7637d6b-signed-shortcut-lost
format: 2
title: Holders of this XAUt wrapper whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7637d6b27778cc6113595c47b315a00127808dd'
  name: XERC20
  code: verified
  code_url: https://etherscan.io/address/0xb7637d6b27778cc6113595c47b315a00127808dd#code
  copies: 3
  family: 31699225af3dcf9f5e840246065957d4
  upgradeable: 'no'
  admin: '0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0xb7637d6b27778cc6113595c47b315a00127808dd'
  fn: name()(string)
  is: Tether Gold
  says: the token's name on chain is Tether Gold
  for:
  - what
- id: symbol
  call: '0xb7637d6b27778cc6113595c47b315a00127808dd'
  fn: symbol()(string)
  is: XAUt
  says: the token's symbol is XAUt
  for:
  - what
- id: supply
  call: '0xb7637d6b27778cc6113595c47b315a00127808dd'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply at this block
  for:
  - evidence-3
  - what
- id: lockbox
  call: '0xb7637d6b27778cc6113595c47b315a00127808dd'
  fn: lockbox()(address)
  is: '0x2b8e03c7b7fbf7f743cc3d4f4b0bcd693babb842'
  says: the token names its lockbox
  for:
  - what
- id: lockbox-xerc20
  call: '0x2b8e03c7b7fbf7f743cc3d4f4b0bcd693babb842'
  fn: XERC20()(address)
  is: '0xb7637d6b27778cc6113595c47b315a00127808dd'
  says: the lockbox points back at this token
  for:
  - what
- id: lockbox-erc20
  call: '0x2b8e03c7b7fbf7f743cc3d4f4b0bcd693babb842'
  fn: ERC20()(address)
  is: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  says: the lockbox wraps the XAUt token
  for:
  - what
- id: lockbox-bal
  call: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2b8e03c7b7fbf7f743cc3d4f4b0bcd693babb842'
  is: 0
  says: the lockbox holds no XAUt
  for:
  - what
- id: permit-fn
  selector: '0xb7637d6b27778cc6113595c47b315a00127808dd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: ecdsa-lib
  call: '0xb7637d6b27778cc6113595c47b315a00127808dd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111'
  - 1
  - 99999999999
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  reverts_with: 'ECDSA: invalid signature'
  says: permit recovers the signature with the ECDSA library
  for:
  - what
- id: permit-wrong-signer
  call: '0xb7637d6b27778cc6113595c47b315a00127808dd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111'
  - 1
  - 99999999999
  - 27
  - '0x4cb0a4b6652f970fc2521634ef9170c1eca627d63ae0f549d5a03e685381c5f1'
  - '0x075bfb27496443c2a77af4b6330223d5f0548da86ed213203b354ff96d598061'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'a valid ECDSA signature by another key is refused: the recovered address must be the holder'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0xb7637d6b27778cc6113595c47b315a00127808dd'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a holder sets an allowance by calling approve itself, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xb7637d6b27778cc6113595c47b315a00127808dd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xb7637d6b27778cc6113595c47b315a00127808dd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: name-src
  source: '0xb7637d6b27778cc6113595c47b315a00127808dd'
  file: solidity/contracts/XERC20.sol
  line: 9
  has: contract XERC20
  says: the verified source names the contract XERC20
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b7637d6b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-68, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: xERC20 token 0xb7637d6b: permit recovers the signer with ECDSA and requires the holder (ERC20Permit.sol
    lines 64-65), with no ERC-1271 path and no pause; approve still works directly. Candidate INFORMATIONAL PQ-19
    (re-rated by the earlier holder), live. After the verifier''s rejection, the notes now say the source is verified,
    and an unchecked sentence about the owner was removed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA only and must equal the holder (permit-wrong-signer, no 1271 selector); approve-direct succeeds; no pause in XERC20.sol, path live, supply 0 stated"
  claims: "6007c660af16bdab9cd61284cc671cac265f82856f1b29858457fce762014000"
related: []
---

## What happens

This token, named Tether Gold (XAUt), has a lockbox that wraps XAUt; today its supply is zero and the lockbox holds none. A holder approves a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xb7637d6b27778cc6113595c47b315a00127808dd#code) refuses a valid signature of another key as invalid, and the code has no ERC-1271 selector to ask the holder's account.
- [approve](https://etherscan.io/address/0xb7637d6b27778cc6113595c47b315a00127808dd#code) called by the holder itself succeeds without a signature.
- [totalSupply](https://etherscan.io/address/0xb7637d6b27778cc6113595c47b315a00127808dd#readContract) is zero at this block: nobody holds the token yet.

## Reviewer notes

### Mechanism

Verified source; read with selectors and calls at the block. permit (0xd505accf) first checks the deadline (an expired one reverts 'ERC20Permit: expired deadline'), then recovers the signer through the ECDSA library ('ECDSA: invalid signature' for a point off the curve) and requires it to equal the holder ('ERC20Permit: invalid signature' for a valid signature of another key). These revert strings are those of OpenZeppelin 4.x ERC20Permit, which recovers first and never asks the holder's account. approve (0x095ea7b3) sets the caller's allowance directly. The token is an XERC20: its lockbox points back at it and wraps XAUt (0x68749665...). Supply is zero and the lockbox holds no XAUt at the block, so no holder exists today; the signed path itself has no pause selector and is live for any future holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a closed path: permit reaches the recovery and the holder comparison at this block (a valid signature of another key reverts with 'ERC20Permit: invalid signature'); no pause function is among the selectors.
- Ruled out: a rated issue: OpenZeppelin's ECDSA library forwards all gas to the precompile, so no fixed gas amount; the dossier lists no replay that fails under EIP-8151 alone.
- Ruled out: an unused implementation: the address is not a proxy target in the dossier, and it is initialized itself (name, symbol, owner and lockbox are set).
- Ruled out: a team name: the on-chain name Tether Gold does not show who deployed it, so no project is given.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
