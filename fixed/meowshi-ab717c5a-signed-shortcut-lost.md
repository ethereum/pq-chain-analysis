---
id: meowshi-ab717c5a-signed-shortcut-lost
format: 2
title: Meowshi permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder can still approve a spender from its own account.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab717c5add73989d015f79e71922a64ab6214c60'
  name: Meowshi
  code: verified
  code_url: https://etherscan.io/address/0xab717c5add73989d015f79e71922a64ab6214c60#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call instead of a signed permit once the holder's account takes real
  code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0xab717c5add73989d015f79e71922a64ab6214c60'
  file: nyan.sol
  lines:
  - 84
  - 88
  has: ecrecover(_getDigest(
  says: permit sets an allowance only when the ECDSA recovery of the signed digest equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xab717c5add73989d015f79e71922a64ab6214c60'
  file: nyan.sol
  lines:
  - 62
  - 63
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xab717c5add73989d015f79e71922a64ab6214c60'
  file: nyan.sol
  lines:
  - 194
  - 197
  has: nyanMint(to, shares * multiplier);
  says: nyan takes xSUSHI from the caller and mints NYAN
  for:
  - what
- id: no-1271
  bytecode: '0xab717c5add73989d015f79e71922a64ab6214c60'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - evidence-1
  - what
- id: supply
  call: '0xab717c5add73989d015f79e71922a64ab6214c60'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no NYAN exists at the block
  for:
  - evidence-2
  - what
- id: no-1967
  storage: '0xab717c5add73989d015f79e71922a64ab6214c60'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: no-upgrade
  selector: '0xab717c5add73989d015f79e71922a64ab6214c60'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - upgradeable
- id: self-delegate
  source: '0xab717c5add73989d015f79e71922a64ab6214c60'
  file: nyan.sol
  line: 136
  has: address(this).delegatecall(calls[i]);
  says: the only delegate-call targets the contract itself
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-ab717c5a, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "e55406eb7bf4734714f99b9cd352496688353dcf020d5c0c896b7f683d2a512b"
related: []
---

## What happens

Meowshi mints NYAN for deposited xSUSHI and lets a holder approve a spender by a direct call or by an ECDSA-signed permit. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. No NYAN exists at this block.

## Evidence

- [permit](https://etherscan.io/address/0xab717c5add73989d015f79e71922a64ab6214c60#code) accepts only a signature whose ECDSA recovery equals the owner; approve sets the caller's allowance directly.
- [totalSupply](https://etherscan.io/address/0xab717c5add73989d015f79e71922a64ab6214c60#readContract) is zero: no holder has a balance today.

## Reviewer notes

### Mechanism

permit (nyan.sol, lines 73-91) requires a nonzero owner and an unexpired deadline (lines 82-83), then requires that ecrecover of the EIP-712 digest equals owner (lines 84-88) and sets allowance[owner][spender]. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so the permit reverts with Invalid Signature; an EIP-7702 delegation still recovers. approve (lines 62-66) sets allowance[msg.sender][spender] with no signature, so the same act stays open to the holder. batch (line 136) only delegate-calls the contract itself, which adds no other path. The contract has no owner, no pause and no upgrade path. At the block totalSupply is 0, so no holder is affected today; anyone can mint NYAN again through nyan or nyanSushi.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the source has no isValidSignature call and the runtime code has no 0x1626ba7e selector.
- Ruled out: a rated issue: no fixed gas amount is given to the recovery (plain ecrecover in Solidity 0.8.4), and nobody else holds a permit the contract re-checks later.
- Ruled out: a retired copy: no other address runs this code hash; another contract named Meowshi at 0x650f44ed6f1fe0e1417cb4b3115d52494b4d9b6d runs different code (8,356 bytes) and is a separate row if any.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
