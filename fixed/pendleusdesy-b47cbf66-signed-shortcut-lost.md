---
id: pendleusdesy-b47cbf66-signed-shortcut-lost
format: 2
title: SY-USDe permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb47cbf6697a6518222c7af4098a43aefe2739c8c'
  name: PendleUSDESY
  code: verified
  code_url: https://etherscan.io/address/0xb47cbf6697a6518222c7af4098a43aefe2739c8c#code
  copies: 7
  family: ef8804dd7a84d8b3d61629ef2a0cf397
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 6630
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; an EIP-7702 delegation keeps permit
  working.
evidence_level: source
checks:
- id: permit-recover
  source: '0xb47cbf6697a6518222c7af4098a43aefe2739c8c'
  file: contracts/sy/contracts/core/erc20/PendleERC20Permit.sol
  line: 49
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-require
  source: '0xb47cbf6697a6518222c7af4098a43aefe2739c8c'
  file: contracts/sy/contracts/core/erc20/PendleERC20Permit.sol
  line: 50
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must equal the owner named in the call
  for:
  - evidence-1
- id: approve-direct
  source: '0xb47cbf6697a6518222c7af4098a43aefe2739c8c'
  file: contracts/sy/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 132
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xb47cbf6697a6518222c7af4098a43aefe2739c8c'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb47cbf6697a6518222c7af4098a43aefe2739c8c'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: symbol
  call: '0xb47cbf6697a6518222c7af4098a43aefe2739c8c'
  fn: symbol()(string)
  is: SY-USDe
  says: the token's symbol at the block
  for:
  - what
- id: supply
  call: '0xb47cbf6697a6518222c7af4098a43aefe2739c8c'
  fn: totalSupply()(uint256)
  is: '6632820868335608434882'
  says: shares are outstanding at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "reader-53"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires signer == owner (PendleERC20Permit.sol:49-50), no ERC-1271 selector in bytecode, approve (PendleERC20.sol:129) stays direct: PQ-19."
  claims: "47d1b156659bdec4783ea284789a546e82bd3f792684c99e2caed2fa323e5ab3"
related: []
---

## What happens

This SY-USDe token lets a holder approve a spender by a signed permit, accepted only when ECDSA recovers the holder. A holder whose account takes real code loses permit and must call approve itself. Shares are outstanding at the block.

## Evidence

- [permit](https://etherscan.io/address/0xb47cbf6697a6518222c7af4098a43aefe2739c8c#code) recovers the signer with ECDSA and requires it to equal the holder, with no ERC-1271 path.
- [approve](https://etherscan.io/address/0xb47cbf6697a6518222c7af4098a43aefe2739c8c#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 43-52) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with OpenZeppelin ECDSA.recover and requires it to equal the owner named in the call; there is no isValidSignature fallback. approve (PendleERC20.sol, lines 129-133) sets the caller's allowance with no signature. Under EIP-8151 an account with real code no longer recovers, so only that holder loses permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither the final nor the legacy selector is in the deployed code.
- Ruled out: a rated issue: ECDSA.recover passes no fixed gas amount, and nothing breaks unless a holder moves its own account to real code.
- Ruled out: a paused token: paused() is false at the block.
- Ruled out: other copies of this code (the parent card is a different deployment with no shares): their state is not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
