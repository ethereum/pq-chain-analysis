---
id: aavelinearpool-ae37d54a-signed-shortcut-lost
format: 2
title: Pool token permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its own account to real code; approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae37d54ae477268b9997d4161b96b8200755935c'
  name: AaveLinearPool
  code: verified
  code_url: https://etherscan.io/address/0xae37d54ae477268b9997d4161b96b8200755935c#code
  copies: 4
  family: 0a51ea830b3ae2b27ad4360497724b06
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell pool token holders that permit stops once their account takes real code, and that approve still works.
evidence_level: source
checks:
- id: recover
  source: '0xae37d54ae477268b9997d4161b96b8200755935c'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol'
  line: 88
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: recover-eq
  source: '0xae37d54ae477268b9997d4161b96b8200755935c'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol'
  line: 91
  has: return (recoveredAddress != address(0) && recoveredAddress == account);
  says: the signature counts only if the recovered address is the account named in the call; no ERC-1271 fallback
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0xae37d54ae477268b9997d4161b96b8200755935c'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol'
  line: 61
  has: _require(deadline >= block.timestamp, Errors.EXPIRED_SIGNATURE);
  says: after the signature, the only other condition is the signer's own deadline
  for:
  - what
- id: permit-call
  source: '0xae37d54ae477268b9997d4161b96b8200755935c'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  line: 51
  has: _ensureValidSignature(owner, structHash, _toArraySignature(v, r, s), deadline, Errors.INVALID_SIGNATURE);
  says: permit checks the owner's ECDSA signature
  for:
  - evidence-1
  - what
- id: permit-approve
  source: '0xae37d54ae477268b9997d4161b96b8200755935c'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  line: 53
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - what
- id: permit-head
  source: '0xae37d54ae477268b9997d4161b96b8200755935c'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  lines:
  - 38
  - 46
  has: public virtual override {
  says: 'permit''s header carries no modifier: no pause or other switch gates it'
  for:
  - what
- id: approve-direct
  source: '0xae37d54ae477268b9997d4161b96b8200755935c'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20.sol'
  line: 149
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: code
  code: '0xae37d54ae477268b9997d4161b96b8200755935c'
  is: contract
  says: the pool's code is deployed at the address at the block
  for:
  - what
- id: no-1271
  bytecode: '0xae37d54ae477268b9997d4161b96b8200755935c'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shift
  bytecode: '0xae37d54ae477268b9997d4161b96b8200755935c'
  has: 0b135d3f
  absent: true
  says: nor the selector's shifted form some compilers emit
  for:
  - evidence-1
  - what
- id: virtual
  call: '0xae37d54ae477268b9997d4161b96b8200755935c'
  fn: getVirtualSupply()(uint256)
  is: '911217223851469800240'
  says: 'about 911 pool tokens are held outside the Vault at the block: holders exist who could use permit'
  for:
  - what
- id: nonce-used
  call: '0xae37d54ae477268b9997d4161b96b8200755935c'
  fn: nonces(address)(uint256)
  args:
  - '0x5ebeaf3f9dee033c12d527d7aa18478073833080'
  is: '1'
  says: 'a permit of this holder was accepted at this address: the nonce rises only on a valid signature'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ae37d54a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Pool token permit stops for holders whose
    accounts take real code. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol:38-54) accepts only ecrecover == owner (EOASignaturesValidator.sol:69-92), no modifier or ERC-1271; approve (ERC20.sol:148-151) sets the same allowance directly"
  claims: "8d4c7c1d34c10397d65252867b03e5679a92092fc05f961e2f9bede998ac5ef2"
related: []
---

## What happens

This linear pool's token lets a holder set an allowance with an ECDSA-signed permit or with a direct approve call. Permit has no pause or other switch and runs at the block. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xae37d54ae477268b9997d4161b96b8200755935c#code) recovers the signer with ecrecover, accepts it if it equals the owner, and has no ERC-1271 path.
- [approve](https://etherscan.io/address/0xae37d54ae477268b9997d4161b96b8200755935c#code) sets the caller's own allowance by a direct call, with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 38-54) builds the EIP-712 Permit hash with the owner's next nonce and calls _ensureValidSignature (EOASignaturesValidator.sol, lines 46-67), which requires _isValidSignature, then deadline >= block.timestamp, then increments the owner's nonce. _isValidSignature (lines 69-92) runs ecrecover and accepts only a non-zero result equal to the owner named in the call. permit then calls _approve(owner, spender, value). approve (ERC20.sol, lines 148-151) sets the same allowance for msg.sender with no signature. No other function in the pool calls _ensureValidSignature.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: _isValidSignature has none (lines 69-92), and neither 0x1626ba7e nor 0x0b135d3f is in the runtime code.
- Ruled out: a pause or other guard on permit: permit has no modifier (lines 38-46); its only conditions are the owner's signature, the deadline argument and the owner's nonce.
- Ruled out: an override of permit, approve or _isValidSignature in BalancerPoolToken, BasePool, LinearPool or AaveLinearPool: none in the verified source.
- Ruled out: a proxy or an implementation used by others: the address is a pool with its own state and holders (about 911 pool tokens outside the Vault).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
