---
id: anyswapv4erc20-95bf7e30-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose signed permits
status: confirmed
severity: INFORMATIONAL
justification: Holders who take real code lose the signed shortcut but keep approve and transfer, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x95bf7e307bc1ab0ba38ae10fc27084bc36fcd605'
  name: AnyswapV4ERC20
  code: verified
  code_url: https://etherscan.io/address/0x95bf7e307bc1ab0ba38ae10fc27084bc36fcd605#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2fc90948fffcf6474bd11ba7e8467f01408d0747'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that once their accounts take real code they must call approve or transfer directly.
evidence_level: source
checks:
- id: permit-fn
  source: '0x95bf7e307bc1ab0ba38ae10fc27084bc36fcd605'
  file: anyColx.sol
  lines:
  - 449
  - 466
  has: allowance[target][spender] = value;
  says: permit sets target's allowance for spender once the signature checks pass
  for:
  - what
- id: permit-deadline
  source: '0x95bf7e307bc1ab0ba38ae10fc27084bc36fcd605'
  file: anyColx.sol
  line: 450
  has: 'require(block.timestamp <= deadline, "AnyswapV3ERC20: Expired permit");'
  says: permit's first guard is the signature's deadline
  for:
  - what
- id: permit-require
  source: '0x95bf7e307bc1ab0ba38ae10fc27084bc36fcd605'
  file: anyColx.sol
  line: 461
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires an EIP-712 or personal-sign signature by target
  for:
  - evidence-1
  - what
- id: transfer-permit-fn
  source: '0x95bf7e307bc1ab0ba38ae10fc27084bc36fcd605'
  file: anyColx.sol
  lines:
  - 468
  - 492
  has: balanceOf[target] = balance - value;
  says: transferWithPermit moves target's tokens once the signature checks pass
  for:
  - what
- id: transfer-permit-deadline
  source: '0x95bf7e307bc1ab0ba38ae10fc27084bc36fcd605'
  file: anyColx.sol
  line: 469
  has: 'require(block.timestamp <= deadline, "AnyswapV3ERC20: Expired permit");'
  says: transferWithPermit's first guard is the signature's deadline
  for:
  - what
- id: transfer-permit-require
  source: '0x95bf7e307bc1ab0ba38ae10fc27084bc36fcd605'
  file: anyColx.sol
  line: 480
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires a signature by target
  for:
  - what
- id: permit-recover
  source: '0x95bf7e307bc1ab0ba38ae10fc27084bc36fcd605'
  file: anyColx.sol
  lines:
  - 500
  - 501
  has: return (signer != address(0) && signer == target);
  says: verifyEIP712 accepts only an ecrecover result equal to target
  for:
  - evidence-1
  - justification
  - what
- id: personal-recover
  source: '0x95bf7e307bc1ab0ba38ae10fc27084bc36fcd605'
  file: anyColx.sol
  lines:
  - 506
  - 507
  has: address signer = ecrecover(hash, v, r, s);
  says: verifyPersonalSign also recovers with ecrecover and compares with target
  for:
  - evidence-1
- id: approve
  source: '0x95bf7e307bc1ab0ba38ae10fc27084bc36fcd605'
  file: anyColx.sol
  lines:
  - 419
  - 425
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x95bf7e307bc1ab0ba38ae10fc27084bc36fcd605'
  file: anyColx.sol
  lines:
  - 521
  - 531
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-needs-underlying
  source: '0x95bf7e307bc1ab0ba38ae10fc27084bc36fcd605'
  file: anyColx.sol
  line: 353
  has: require(underlying != address(0x0) && underlying != address(this));
  says: deposits, the permit-based ones included, need a non-zero underlying
  for:
  - notes
- id: no-1271
  bytecode: '0x95bf7e307bc1ab0ba38ae10fc27084bc36fcd605'
  has: 1626ba7e
  absent: true
  says: the runtime code does not hold the ERC-1271 selector
  for:
  - evidence-1
- id: supply
  call: '0x95bf7e307bc1ab0ba38ae10fc27084bc36fcd605'
  fn: totalSupply()(uint256)
  args: []
  is: '16000000000000'
  says: 16,000,000,000,000 base units of the token exist at the block
  for:
  - what
- id: underlying
  call: '0x95bf7e307bc1ab0ba38ae10fc27084bc36fcd605'
  fn: underlying()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: the token has no underlying, so the deposit paths stop at line 353
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-95bf7e30, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this AnyswapV4ERC20 token''s permit and
    transferWithPermit check ECDSA only against the holder; approve and transfer do the same directly. Live: only
    the deadline gates it, with tokens in supply. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit/transferWithPermit accept only ecrecover == target (anyColx.sol:461,480,500-507), no 1271; approve (419-425) and transfer (521-531) remain; supply 16e12; no other card."
  claims: "af99ee9ce8106438dd092486c737b097b99b77182a194c8b8d6ce198d6952966"
related: []
---

## What happens

This token lets a holder approve or transfer by an ECDSA signature that must recover to the holder. A holder whose account takes real code loses that path but keeps direct approve and transfer; an EIP-7702 delegation keeps signing. Tokens exist, and only a deadline gates the signed functions.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0x95bf7e307bc1ab0ba38ae10fc27084bc36fcd605#code) accept a signature only if ecrecover returns the holder; no ERC-1271 call.
- [approve and transfer](https://etherscan.io/address/0x95bf7e307bc1ab0ba38ae10fc27084bc36fcd605#code) do the same acts for the caller with no signature (lines 419-425, 521-531).

## Reviewer notes

### Mechanism

permit (lines 449-466) checks the deadline, hashes the EIP-2612 struct with nonces[target]++, and requires verifyEIP712 or verifyPersonalSign; both (lines 494-508) call ecrecover and require the result to be non-zero and equal to target, then set allowance[target][spender]. transferWithPermit (lines 468-492) does the same with TRANSFER_TYPEHASH and moves target's balance to `to`. Neither asks the target through ERC-1271. The direct twins are approve (lines 419-425), which sets allowance[msg.sender][spender], and transfer (lines 521-531), which moves the caller's balance. The signed functions have no pause, flag or phase: their guards are the deadline argument, the per-target nonce (incremented, uncapped) and, for transferWithPermit, the target's balance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: verifyEIP712 and verifyPersonalSign only call ecrecover (lines 494-508), and the runtime code lacks the selector 0x1626ba7e.
- Ruled out: depositWithPermit and depositWithTransferPermit (lines 321-330) call the underlying's permit, not this contract's recovery; underlying() is the zero address and _deposit requires a non-zero underlying (line 353).
- Ruled out: not an implementation behind a proxy: the constructor sets the name, vault and domain separator at this address (lines 286-314), and tokens exist here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
