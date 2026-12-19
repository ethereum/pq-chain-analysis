---
id: vaultmiddleware-7ca11500-signed-shortcut-lost
format: 2
title: Vault share permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ca11500683f087e773ae22dabc54ec3ae5b8b6f'
  name: VaultMiddleware
  code: verified
  code_url: https://etherscan.io/address/0x7ca11500683f087e773ae22dabc54ec3ae5b8b6f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders to use approve instead of permit once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7ca11500683f087e773ae22dabc54ec3ae5b8b6f'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x7ca11500683f087e773ae22dabc54ec3ae5b8b6f'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x7ca11500683f087e773ae22dabc54ec3ae5b8b6f'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the same allowance by a direct call from the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: inner-src
  source: '0x7ca11500683f087e773ae22dabc54ec3ae5b8b6f'
  file: src/VaultMiddleware.sol
  line: 11
  has: ERC4626 public immutable metaMorpho;
  says: the vault wraps another ERC-4626 vault fixed at deployment
  for:
  - what
- id: mint
  source: '0x7ca11500683f087e773ae22dabc54ec3ae5b8b6f'
  file: src/VaultMiddleware.sol
  lines:
  - 52
  - 53
  has: _mint(receiver, shares);
  says: deposits go into the inner vault for this contract and mint shares to the depositor
  for:
  - notes
- id: permit-sel
  selector: '0x7ca11500683f087e773ae22dabc54ec3ae5b8b6f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has permit
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x7ca11500683f087e773ae22dabc54ec3ae5b8b6f'
  fn: approve(address,uint256)
  says: the runtime code has approve
  for:
  - evidence-2
- id: no1271
  bytecode: '0x7ca11500683f087e773ae22dabc54ec3ae5b8b6f'
  has: 1626ba7e
  absent: true
  says: the runtime code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: deadline
  source: '0x7ca11500683f087e773ae22dabc54ec3ae5b8b6f'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 125
  has: require(deadline >= block.timestamp, "PERMIT_DEADLINE_EXPIRED");
  says: the only guards before the recovery are the signer's own deadline and nonce; no pause, owner or phase
  for:
  - what
- id: nonce
  source: '0x7ca11500683f087e773ae22dabc54ec3ae5b8b6f'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 143
  has: nonces[owner]++,
  says: the holder's own nonce orders its permits
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-7ca11500, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): VaultMiddleware''s share token uses solmate
    permit, which checks ECDSA only against the holder; approve does the same directly. Live: only the signer''s
    deadline and nonce guard it. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires owner (ERC20.sol:130,154), no 1271 in bytecode; approve (ERC20.sol:68-69) stays; VaultMiddleware.sol overrides neither and has no owner or pause"
  claims: "3d31a6360fce6ec415c541715b33c46a95137af7dfd8cd8a424d0f1c3dc4b45e"
related: []
---

## What happens

This vault wraps another ERC-4626 vault, and its share token accepts permits signed with ECDSA by the holder, at any time before the signer's deadline. A holder whose account takes real code can no longer sign one; a direct approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x7ca11500683f087e773ae22dabc54ec3ae5b8b6f#code) recovers the signer with ecrecover and requires it to equal the holder; no ERC-1271 check.
- [approve](https://etherscan.io/address/0x7ca11500683f087e773ae22dabc54ec3ae5b8b6f#code) sets the same allowance by a direct call from the holder.

## Reviewer notes

### Mechanism

permit (solmate ERC20.sol, lines 116-160) checks the signer's deadline (line 125), recovers the signer with ecrecover over the EIP-712 Permit hash with the holder's nonce (line 143), requires it to be non-zero and equal to the owner argument (line 154), and sets that owner's allowance. approve (lines 68-74) sets the same allowance from msg.sender. VaultMiddleware overrides neither. The allowance is spent by transferFrom and by withdraw or redeem from a spender. The path has no pause, owner, phase or cap, and the code is not a proxy, so it is live at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none, and the runtime code lacks the isValidSignature selector.
- Ruled out: an implementation used only behind proxies: no proxy runs this code; its state is set in its constructor.
- Ruled out: a dormant or closed path: permit's only guards are the signer's deadline and nonce (lines 125, 143); no pause or owner exists in the source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
