---
id: basedtoken-4c378c3d-signed-shortcut-lost
format: 2
title: Based Bid permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit accepts only ECDSA; a holder that moves to real code keeps approve, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c378c3dde457de77c81d492482117f2132efb1d'
  name: BasedToken
  code: verified
  code_url: https://etherscan.io/address/0x4c378c3dde457de77c81d492482117f2132efb1d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x21200beafb9d4cf50267bf11d725cad269d65872'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that move their accounts to real code to approve spenders with a direct approve call, not a
  permit signature.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x4c378c3dde457de77c81d492482117f2132efb1d'
  file: src/utils/BasedERC20.sol
  lines:
  - 94
  - 95
  has: address signer = ECDSA.recover(digest, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x4c378c3dde457de77c81d492482117f2132efb1d'
  file: src/utils/BasedERC20.sol
  line: 97
  has: _approve(owner, spender, value);
  says: a valid permit sets an allowance on the holder's own tokens
  for:
  - what
  - whose
- id: approve
  source: '0x4c378c3dde457de77c81d492482117f2132efb1d'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 132
  - 135
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0x4c378c3dde457de77c81d492482117f2132efb1d'
  fn: name()(string)
  is: Based Bid
  says: the token's name at the block is Based Bid
  for:
  - what
- id: init
  call: '0x4c378c3dde457de77c81d492482117f2132efb1d'
  fn: initialized()(bool)
  is: true
  says: the token at this address was initialized itself
  for:
  - notes
- id: supply
  call: '0x4c378c3dde457de77c81d492482117f2132efb1d'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: a supply of 1e9 tokens was minted at this address
  for:
  - notes
- id: ecrecover-allgas
  source: '0x4c378c3dde457de77c81d492482117f2132efb1d'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover builtin, which forwards all gas
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-4c378c3d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Based Bid token (BasedToken code, initialized, supply 1e9): permit checks only an ECDSA signature
    against the owner, no ERC-1271; the inherited approve still works. PQ-19 migration notice, INFORMATIONAL. Refuter
    agreed; no corrections. Copies 0x5c9c8149 and 0xa67ac44e are listed on the task, no rows.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; ECDSA-only permit with a direct approve, a PQ-19 migration notice at INFORMATIONAL."
  claims: "a0145cd55c572861f06273632132c823620e047673aa8628aec263ae82be6f5f"
related: []
---

## What happens

This token, Based Bid, lets a holder approve a spender with a signed permit, checked with ECDSA only. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The same holder can still call approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x4c378c3dde457de77c81d492482117f2132efb1d#code) recovers the signer with ECDSA and reverts unless it equals the owner.
- [approve](https://etherscan.io/address/0x4c378c3dde457de77c81d492482117f2132efb1d#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (BasedERC20.sol, lines 78-98) builds the EIP-712 permit digest, recovers the signer with ECDSA.recover and reverts with ERC2612InvalidSigner unless it equals owner, then calls _approve(owner, spender, value). There is no ERC-1271 branch, so under EIP-8151 a holder whose account has real code gets no recovery and its permits revert; an EIP-7702 delegation still recovers. approve (OpenZeppelin ERC20.sol, lines 132-135) gives the same allowance from the holder's own call. ECDSA.recover calls ecrecover as a Solidity builtin with all remaining gas (ECDSA.sol line 142), so the higher precompile price breaks nothing by itself. The token is initialized (initialized() is true) with a supply of 1e9 tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (BasedERC20.sol lines 93-95), and no other code in the source recovers a signature.
- Ruled out: breaks by itself: no fixed gas to the precompile; ECDSA.recover uses the ecrecover builtin with all gas (ECDSA.sol line 142).
- Ruled out: unused implementation: the address is not a proxy target and was initialized itself: initialized() is true and totalSupply() is 1e27 at the block.
- Ruled out: other copies named by the earlier note (0x5c9c8149, 0xa67ac44e) are separate addresses with their own state and are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
