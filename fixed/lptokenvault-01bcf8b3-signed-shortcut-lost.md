---
id: lptokenvault-01bcf8b3-signed-shortcut-lost
format: 2
title: lpSYRUP vault share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01bcf8b3c8b7889c5a753c3d7a43e394399290c4'
  name: LpTokenVault
  code: verified
  code_url: https://etherscan.io/address/0x01bcf8b3c8b7889c5a753c3d7a43e394399290c4#code
  copies: 16
  family: 8d47ddd0d854d62072630ec49e4c288f
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell share holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: clone
  bytecode: '0x01bcf8b3c8b7889c5a753c3d7a43e394399290c4'
  has: 732c692db9203ef651745af2c07ebd587222d55a065af4
  says: the address is a clone that delegates every call to the implementation fixed in its code
  for:
  - name
  - upgradeable
  - what
- id: name-src
  source: '0x2c692db9203ef651745af2c07ebd587222d55a06'
  file: src/LpTokenVault.sol
  line: 41
  has: contract LpTokenVault is ERC20PermitBase
  says: the implementation is LpTokenVault, an ERC-20 with permit
  for:
  - name
- id: recover
  source: '0x2c692db9203ef651745af2c07ebd587222d55a06'
  file: src/ERC20PermitBase.sol
  lines:
  - 136
  - 139
  has: if (signer != owner) revert ERC2612InvalidSigner(signer, owner);
  says: permit recovers the signer with ECDSA and requires it to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0x2c692db9203ef651745af2c07ebd587222d55a06'
  file: src/ERC20PermitBase.sol
  lines:
  - 122
  - 142
  has: if (block.timestamp > deadline) revert ERC2612ExpiredSignature(deadline);
  says: permit's only guards are its deadline, the nonce and the signer check
  for:
  - what
- id: approve-body
  source: '0x2c692db9203ef651745af2c07ebd587222d55a06'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 124
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-fn
  selector: '0x2c692db9203ef651745af2c07ebd587222d55a06'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x2c692db9203ef651745af2c07ebd587222d55a06'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x2c692db9203ef651745af2c07ebd587222d55a06'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: mint-open
  source: '0x2c692db9203ef651745af2c07ebd587222d55a06'
  file: src/LpTokenVault.sol
  lines:
  - 372
  - 378
  has: address receiver,
  says: mintPair is external and mints shares to any receiver who deposits
  for:
  - whose
- id: supply
  call: '0x01bcf8b3c8b7889c5a753c3d7a43e394399290c4'
  fn: totalSupply()(uint256)
  is: '232764247109461119'
  says: 'the vault has shares in supply at this address: it is in use here'
  for:
  - what
  - whose
- id: symbol
  call: '0x01bcf8b3c8b7889c5a753c3d7a43e394399290c4'
  fn: symbol()(string)
  is: lpSYRUP
  says: the vault's share symbol is lpSYRUP
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-01bcf8b3, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-41, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed: INFORMATIONAL PQ-19. Card check found one unbacked clause in the notes (the copies
    count); dropped it.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer == owner (ERC20PermitBase.sol:136-139), only a deadline guard (131), so live; OZ approve (ERC20.sol:120-124) stays; no 1271"
  claims: "6f9f8a1c12a8890ad3dd2894e01971e449da9861b0ff669719f1323cf3e92297"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's owner-bound recovery and its only guards are read in the verified LpTokenVault source, with both absent ERC-1271 selectors and the direct approve"
  claims: "dcf3fed4a1e5c24182b59d941bfac90d86ad6253dbc083b269b78d35c94aaa6a"
related: []
---

## What happens

This lpSYRUP vault share token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. Permit has no pause or owner switch, only a deadline: it is live. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x2c692db9203ef651745af2c07ebd587222d55a06#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x2c692db9203ef651745af2c07ebd587222d55a06#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is a clone whose code delegates every call to the LpTokenVault implementation fixed in its bytecode, with the pool's settings as immutable arguments; nothing can change the implementation. permit (ERC20PermitBase.sol, lines 122-142) checks only the deadline (line 131), builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA (line 136) and requires it to equal the holder (line 139) before setting the allowance. approve (OpenZeppelin ERC20.sol, lines 120-124) sets the caller's own allowance. Under EIP-8151 the recovery returns no address for an account with real code, so that holder's permits are refused; a delegated account still recovers. Shares are minted by mintPair to any receiver (LpTokenVault.sol, line 372).

### Checks

- Header facts: this address alone, at block 26,438,999; 16 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation's code, and permit has no code-size branch.
- Ruled out: another signed function: no other function in the source recovers a signature.
- Ruled out: an unused clone: totalSupply() at this address is 232,764,247,109,461,119 base units.
- Ruled out: Permit2's standing infinite allowance is Permit2's own authorisation, checked by Permit2, not by this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
