---
id: pendlerlpsy-a004dd94-signed-shortcut-lost
format: 2
title: SY-RLP permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa004dd9439c2cf00794786c9662267bee6d9f723'
  name: PendleRLPSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x0efdee86929832e419baf1b6c5f6eac09c022add#code
  proxy_of: '0x0efdee86929832e419baf1b6c5f6eac09c022add'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell SY-RLP holders to approve spenders with a direct approve call once their accounts take real code; permit
  then fails.
evidence_level: source
checks:
- id: permit-recover
  source: '0x0efdee86929832e419baf1b6c5f6eac09c022add'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 51
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x0efdee86929832e419baf1b6c5f6eac09c022add'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x0efdee86929832e419baf1b6c5f6eac09c022add'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 54
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve
  source: '0x0efdee86929832e419baf1b6c5f6eac09c022add'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 148
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit
  source: '0x0efdee86929832e419baf1b6c5f6eac09c022add'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  lines:
  - 46
  - 62
  has: _mint(receiver, amountSharesOut);
  says: deposit takes the depositor's tokens and mints shares to the receiver
  for:
  - what
  - whose
- id: impl
  storage: '0xa004dd9439c2cf00794786c9662267bee6d9f723'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000efdee86929832e419baf1b6c5f6eac09c022add'
  says: the proxy runs the PendleRLPSY implementation
  for:
  - notes
- id: supply
  call: '0xa004dd9439c2cf00794786c9662267bee6d9f723'
  fn: totalSupply()(uint256)
  is: '508680355285997842741144'
  says: about 508,680 SY-RLP shares are outstanding
  for:
  - what
  - whose
- id: rlp-held
  call: '0x4956b52ae2ff65d74ca2d61207523288e4528f96'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa004dd9439c2cf00794786c9662267bee6d9f723'
  is: '508680355285997842741144'
  says: the proxy holds about 508,680 RLP, as much as the shares outstanding
  for:
  - what
  - whose
- id: paused
  call: '0xa004dd9439c2cf00794786c9662267bee6d9f723'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - notes
- id: no1271
  selector: '0x0efdee86929832e419baf1b6c5f6eac09c022add'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: no1271-oz
  bytecode: '0x0efdee86929832e419baf1b6c5f6eac09c022add'
  has: 0b135d3f
  absent: true
  says: the shifted ERC-1271 selector is not in the implementation either
  for:
  - what
- id: team
  source: '0x0efdee86929832e419baf1b6c5f6eac09c022add'
  file: contracts/sy/contracts/core/StandardizedYield/implementations/Resolv/PendleRLPSY.sol
  line: 7
  has: contract PendleRLPSY is PendleERC20SYUpg {
  says: the verified implementation is Pendle's SY wrapper for RLP
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a004dd94, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle SY-RLP proxy (PendleRLPSY): permit accepts only the holder''s ECDSA signature, with no
    ERC-1271 path; approve by direct call stays open and is not paused. INFORMATIONAL PQ-19 migration notice. It
    holds about 508,680 RLP, equal to its share supply (users'' funds; RLP unpriced, so value.usd is 0). Author,
    refuter and card check agree; no corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (PendleERC20PermitUpg.sol:51-54) needs ECDSA.recover == owner with no ERC-1271 branch; approve (PendleERC20Upg.sol:144-148) stays open as a direct call: PQ-19"
  claims: "fab1f7da857ef193e7d336bbdb474958f7515d89127525aac8b7763e9039489f"
related: []
---

## What happens

Pendle's SY-RLP token wraps RLP that users deposit; it holds about 508,680 RLP against as many shares. Its permit sets an allowance when an ECDSA signature recovers the owner. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x0efdee86929832e419baf1b6c5f6eac09c022add#code) recovers the signer with ECDSA and requires it to equal the owner before it approves the spender.
- [approve](https://etherscan.io/address/0x0efdee86929832e419baf1b6c5f6eac09c022add#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The proxy delegates to PendleRLPSY (EIP-1967 slot read at the block). permit (PendleERC20PermitUpg.sol, lines 36-55) checks the deadline, hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover) and requires signer == owner, then calls _approve(owner, spender, value). There is no ERC-1271 branch. approve (PendleERC20Upg.sol, lines 144-148) sets the allowance of msg.sender with no signature. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for that owner; approve, transfer and redeem stay open. deposit (SYBaseUpg.sol, lines 46-62) takes RLP from the caller and mints shares; the proxy's RLP balance equals totalSupply at the block, so the RLP backs holders' shares.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the implementation's code holds neither the selector 0x1626ba7e nor its shifted form 0b135d3f.
- Ruled out: an unused implementation: this address is the proxy in use, with 508,680 shares outstanding and as much RLP held; the implementation 0x0efdee86929832e419baf1b6c5f6eac09c022add was settled separately as not used on its own.
- Ruled out: a paused token: paused() is false at the block (a pause would block transfers, not approve or permit).
- Ruled out: a rated issue: no fixed gas amount; ECDSA.recover calls ecrecover with all gas, and no party holds a signature that is checked later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
