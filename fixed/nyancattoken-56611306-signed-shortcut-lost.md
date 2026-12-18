---
id: nyancattoken-56611306-signed-shortcut-lost
format: 2
title: NyanCatToken holders whose accounts take real code lose signed delegation
status: confirmed
severity: INFORMATIONAL
justification: An account with real code loses the gasless delegation; sending the transaction itself still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x566113069683ce664958a784f18336b4020a1350'
  name: NyanCatToken
  code: verified
  code_url: https://etherscan.io/address/0x566113069683ce664958a784f18336b4020a1350#code
  copies: 3
  family: 4ff671900ef5cb307cec307dd66bf414
  upgradeable: 'no'
  admin: '0x11f4941c1e66d4a8b6ddbf5dcb1c356672b23779'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to set their delegate by a direct call before they migrate.
evidence_level: source
checks:
- id: sig-fn
  source: '0x566113069683ce664958a784f18336b4020a1350'
  file: NyanCatToken.sol
  line: 827
  has: function delegateBySig(
  says: the token has a delegateBySig function
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x566113069683ce664958a784f18336b4020a1350'
  file: NyanCatToken.sol
  line: 863
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: zero-signer
  source: '0x566113069683ce664958a784f18336b4020a1350'
  file: NyanCatToken.sol
  lines:
  - 864
  - 867
  has: return _delegate(signatory, delegatee);
  says: the recovered address is only checked against zero and then delegates for itself
  for:
  - evidence-1
  - justification
  - what
- id: nonce-guard
  source: '0x566113069683ce664958a784f18336b4020a1350'
  file: NyanCatToken.sol
  line: 865
  has: 'require(nonce == nonces[signatory]++, "NYAN::delegateBySig: invalid nonce");'
  says: the signature must carry the signer's current nonce
  for:
  - evidence-1
- id: expiry-guard-src
  source: '0x566113069683ce664958a784f18336b4020a1350'
  file: NyanCatToken.sol
  line: 866
  has: 'require(now <= expiry, "NYAN::delegateBySig: signature expired");'
  says: the signature must not have expired
  for:
  - evidence-1
- id: direct-entry
  source: '0x566113069683ce664958a784f18336b4020a1350'
  file: NyanCatToken.sol
  lines:
  - 814
  - 816
  has: return _delegate(msg.sender, delegatee);
  says: delegate(address) sets the caller's delegate without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: nonce-zero
  call: '0x566113069683ce664958a784f18336b4020a1350'
  fn: nonces(address)(uint256)
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  is: '0'
  says: the test signer's nonce is 0 at the block
  for:
  - evidence-2
- id: sig-accepted
  call: '0x566113069683ce664958a784f18336b4020a1350'
  data: '0xc3cda520000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c8a422a87cb20129211b87937f939bcef123667743c60f65a5a5be67e4911534a6fedeb9150424e005e23a6e0bd035c471997c995b361f95c9f33061aaf055c11'
  is: 0x
  says: a delegation signature for nonce 0 and a future expiry is accepted at the block
  for:
  - evidence-2
  - what
- id: nonce-moved
  call: '0x566113069683ce664958a784f18336b4020a1350'
  data: '0xc3cda520000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c0ce8ab07fa2f74c8d5c0ccbd5041938a76c98f9e639e81b90e7760e1ca6262ee1aaa70620fe4da09b7be4444de5cfaadb9b214dcba35c59cde26f802302a7451'
  reverts_with: invalid nonce
  says: the same signer's signature for nonce 1 reverts
  for:
  - evidence-2
- id: expiry-guard
  call: '0x566113069683ce664958a784f18336b4020a1350'
  data: '0xc3cda520000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001bc5403f92cb5df100d30fb6d2bb68f537fa8e48644f957e613058e9532860d160498d6b26464290a53cf909c3ea33c0997123a1bf4ad0fc17da8643b2bee033ff'
  reverts_with: signature expired
  says: a signature whose expiry has passed is refused
  for:
  - notes
- id: direct-from-code
  call: '0x566113069683ce664958a784f18336b4020a1350'
  from: '0x566113069683ce664958a784f18336b4020a1350'
  data: '0x5c19a95c0000000000000000000000001111111111111111111111111111111111111111'
  is: 0x
  says: an account that has code can set its delegate by a direct call
  for:
  - action
  - evidence-3
  - justification
  - what
- id: has-code
  code: '0x566113069683ce664958a784f18336b4020a1350'
  is: contract
  bytes: 6892
  says: the sender of that call is a contract with code
  for:
  - evidence-3
- id: supply
  call: '0x566113069683ce664958a784f18336b4020a1350'
  fn: totalSupply()(uint256)
  is: '1000000000000000000'
  says: the token's supply at the block is 1e18 units
  for:
  - notes
- id: owner-eoa
  code: '0x11f4941c1e66d4a8b6ddbf5dcb1c356672b23779'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0x11f4941c1e66d4a8b6ddbf5dcb1c356672b23779'
  is: 90
  says: the owner has sent 90 transactions by the block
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
- who: r-56611306, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: NyanCatToken delegateBySig ECDSA-only, live at the block; direct delegate open;
    no ERC-1271. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: nyancattoken-56611306-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "7378ed5a037708e0f3ee7817d4b670f0ba29956beaa122da8008a9f0468da6d0"
related: []
---

## What happens

NyanCatToken lets a holder delegate votes by an ECDSA signature. The signed form is live: a signature for the holder's current nonce is accepted. A direct call sets the same delegate. An account with real code loses the signed form; an EIP-7702 delegation still recovers.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x566113069683ce664958a784f18336b4020a1350#code) recovers the signer with ecrecover and checks only that it is not zero, its nonce and the expiry.
- A delegation signature for the current nonce is accepted at the block; one for a later nonce reverts: [the contract](https://etherscan.io/address/0x566113069683ce664958a784f18336b4020a1350).
- [delegate](https://etherscan.io/address/0x566113069683ce664958a784f18336b4020a1350#code) sets the same delegate by a direct call, and succeeds from an account that has code.

## Reviewer notes

### Mechanism

delegateBySig (lines 827-868) builds the EIP-712 domain from DOMAIN_TYPEHASH, the token's name(), the chain id and address(this), hashes the Delegation(delegatee, nonce, expiry) struct, and recovers the signer with ecrecover (line 863). It requires a non-zero signer (864), nonce == nonces[signatory]++ (865) and now <= expiry (866), then calls _delegate(signatory, delegatee). There is no pause, role check or ERC-1271 call on this path. delegate(address) (lines 814-816) calls _delegate(msg.sender, delegatee), the same state change without a signature. Under EIP-8151 ecrecover returns nothing for an account with real code, so delegateBySig reverts with invalid signature for such holders; the direct call still works. The recovery is a plain ecrecover, which forwards all gas, so the higher recovery cost does not break it. The owner (an account with no code and 90 transactions at the block) can mint through mint (line 757); this does not touch the signed path.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or other code-aware path for a signer with code: the verified source has no isValidSignature, and delegateBySig compares the recovered address only with zero (lines 863-867).
- Ruled out: a pause, role check or unset key on the signed path: the only guards are the non-zero signer, the signer's nonce and the expiry (lines 864-866); a signature for the current nonce is accepted at the block.
- Ruled out: a fixed gas amount on the recovery: delegateBySig uses Solidity's ecrecover, which forwards all gas.
- Ruled out: an EIP-2612 permit beside the delegation: the verified source has no permit function.
- Ruled out: another party already holding a signature and acting on it: the signature is checked in the same call that uses it, so this is a notice, not a rated re-check.
- Ruled out: an upgrade: the address is not a proxy; it runs this code itself.
- Ruled out: whose tokens these are: the supply at the block is 1 NYAN (1e18 units) and the owner holds none; who holds it would need logs, and the contract holds no value, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
