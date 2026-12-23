---
id: sspellv1-4ca9c6f8-signed-shortcut-lost
format: 2
title: Staked UwU holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for holders whose accounts take real code; direct approve, transfer
  and burn stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4ca9c6f89758877b78a44e57fd8feb89b4c42b8c'
  name: sSpellV1
  code: verified
  code_url: https://etherscan.io/address/0x4ca9c6f89758877b78a44e57fd8feb89b4c42b8c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Tell holders that permit stops for accounts that take real code, and that approve, transfer and burn by
  direct call still work.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x4ca9c6f89758877b78a44e57fd8feb89b4c42b8c'
  file: contracts/staking/sSPELL.sol
  lines:
  - 567
  - 579
  has: ) == owner_,
  says: permit recovers the signature with ecrecover and requires it to equal the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x4ca9c6f89758877b78a44e57fd8feb89b4c42b8c'
  file: contracts/staking/sSPELL.sol
  line: 537
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: burn
  source: '0x4ca9c6f89758877b78a44e57fd8feb89b4c42b8c'
  file: contracts/staking/sSPELL.sol
  lines:
  - 616
  - 617
  has: _burn(msg.sender, to, shares);
  says: burn redeems the caller's own shares on a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: burn-pay
  source: '0x4ca9c6f89758877b78a44e57fd8feb89b4c42b8c'
  file: contracts/staking/sSPELL.sol
  line: 611
  has: token.safeTransfer(to, amount);
  says: burning pays out the staked token
  for:
  - evidence-2
- id: own-transfer
  source: '0x4ca9c6f89758877b78a44e57fd8feb89b4c42b8c'
  file: contracts/staking/sSPELL.sol
  lines:
  - 500
  - 503
  has: if (msg.sender == from) {
  says: a holder moving its own shares needs no allowance or signature
  for:
  - justification
- id: mint-pull
  source: '0x4ca9c6f89758877b78a44e57fd8feb89b4c42b8c'
  file: contracts/staking/sSPELL.sol
  line: 597
  has: token.safeTransferFrom(msg.sender, address(this), amount);
  says: staking pulls the token from the staker, so the holdings back the holders' shares
  for:
  - what
  - whose
- id: token-name
  call: '0x55c08ca52497e2f1534b59e2917bf524d4765257'
  fn: name()(string)
  is: UwU Lend
  says: the staked token is named UwU Lend on chain
  for:
  - what
- id: token-addr
  call: '0x4ca9c6f89758877b78a44e57fd8feb89b4c42b8c'
  fn: token()(address)
  is: '0x55c08ca52497e2f1534b59e2917bf524d4765257'
  says: the contract stakes the UwU Lend token
  for:
  - what
- id: held
  call: '0x55c08ca52497e2f1534b59e2917bf524d4765257'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4ca9c6f89758877b78a44e57fd8feb89b4c42b8c'
  is: '1040913110934662262785953'
  says: the contract holds about 1,040,913 UwU Lend tokens
  for:
  - what
  - whose
- id: supply
  call: '0x4ca9c6f89758877b78a44e57fd8feb89b4c42b8c'
  fn: totalSupply()(uint256)
  is: '394947326957049597371131'
  says: holders have about 394,947 staked shares outstanding
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4ca9c6f8, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Staked UwU (xUwU, sSPELLv1 code): permit accepts only an ECDSA signature equal to the owner, no ERC-1271;
    approve, transfer and burn work directly. A holder whose account takes real code loses only permit: PQ-19, INFORMATIONAL
    (the old row said LOW). No owner, admin or upgrade. It holds about 1,040,913 unpriced UwU Lend tokens backing
    about 394,947 shares, so whose is users. Project left empty: nothing shows the UwU team deployed it. Refuter
    agreed on every part. No corrections.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner (sSPELL.sol:567-579); approve, transfer and burn are direct; holds 1,040,913 UwU Lend (18 decimals) against 394,947 shares (18 decimals)"
  claims: "249fbb6baa13a478672cdd3a12303b9e9474fe06eb1e729248e98b142f7d146d"
related: []
---

## What happens

Staked UwU holds UwU Lend tokens staked by its holders and lets a holder grant an allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and direct calls stay open.

## Evidence

- [permit](https://etherscan.io/address/0x4ca9c6f89758877b78a44e57fd8feb89b4c42b8c#code) requires the ECDSA-recovered address to equal the named owner; approve sets the same allowance for the caller.
- [burn](https://etherscan.io/address/0x4ca9c6f89758877b78a44e57fd8feb89b4c42b8c#code) returns a holder's staked UwU on the holder's own call, with no signature.

## Reviewer notes

### Mechanism

permit (sSPELL.sol, lines 556-582) builds the EIP-712 digest, recovers it with ecrecover and requires the result to equal owner_ (line 577), then sets allowance[owner_][spender]. approve (lines 536-540) sets allowance[msg.sender][spender] with no signature, so the same act stays open by direct call. transfer, transferFrom by the holder itself (_useAllowance returns early when msg.sender == from, line 501) and burn (lines 616-619, paying out at line 611) need no signature. mint (line 597) pulls UwU Lend from the staker, so what the contract holds backs the holders' shares. The contract has no owner, admin or upgrade function; nothing is locked by the change, only the gasless approval path is lost for a holder whose account takes real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 556-582).
- Ruled out: a fixed gas amount for the recovery: the Solidity ecrecover builtin forwards the available gas, and the scan records no gas constant.
- Ruled out: a rated issue from a real transaction: the dossier lists no replays and no traced recoveries for this address.
- Ruled out: the address not being in use: it has a non-zero supply of shares and holds UwU Lend tokens at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
