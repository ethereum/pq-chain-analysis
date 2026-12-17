---
id: token-v3-6d5c001a-signed-shortcut-lost
format: 2
title: Permit and vote delegation stop working once a holder's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the signed permit and delegation paths; approve and
  delegate still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6d5c001ac8f98480637713d9190127f6d0b6b4a7'
  name: Token_v3
  code: verified
  code_url: https://etherscan.io/address/0x9a4f78ffcc33cae4302a7bb9896dd385f511a5b2#code
  proxy_of: '0x9a4f78ffcc33cae4302a7bb9896dd385f511a5b2'
  copies: 2
  family: f2292fab6fb9c6088755e3be8d6bfa1d
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop working once their account takes real code; approve and
  delegate still work.
evidence_level: source
checks:
- id: permit
  source: '0x9a4f78ffcc33cae4302a7bb9896dd385f511a5b2'
  file: ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit hash with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signercheck
  source: '0x9a4f78ffcc33cae4302a7bb9896dd385f511a5b2'
  file: ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: permit requires the recovered address to equal the holder argument
  for:
  - evidence-1
  - justification
- id: delegatesig
  source: '0x9a4f78ffcc33cae4302a7bb9896dd385f511a5b2'
  file: VotesUpgradeable.sol
  line: 177
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer of the delegation message with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x9a4f78ffcc33cae4302a7bb9896dd385f511a5b2'
  file: ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recover helper calls the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x9a4f78ffcc33cae4302a7bb9896dd385f511a5b2'
  file: ERC20Upgradeable.sol
  lines:
  - 150
  - 153
  has: address owner = _msgSender();
  says: approve sets the allowance for the calling account with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0x9a4f78ffcc33cae4302a7bb9896dd385f511a5b2'
  file: VotesUpgradeable.sol
  lines:
  - 158
  - 161
  has: address account = _msgSender();
  says: delegate sets the caller's delegate with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: noerc1271
  selector: '0x9a4f78ffcc33cae4302a7bb9896dd385f511a5b2'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the implementation code has no ERC-1271 signature check selector
  for:
  - notes
- id: domain
  call: '0x6d5c001ac8f98480637713d9190127f6d0b6b4a7'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x0951ef8838be0bf24db085a4dc8087aac9ee9ad7a999afe3cc85141c7dec390c'
  says: the token's permit domain separator is set
  for:
  - notes
- id: supply
  call: '0x6d5c001ac8f98480637713d9190127f6d0b6b4a7'
  fn: totalSupply()(uint256)
  is: 131591444000000000000
  says: the token's total supply at the block
  for:
  - evidence-3
  - what
- id: paused
  call: '0x6d5c001ac8f98480637713d9190127f6d0b6b4a7'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-3
  - what
- id: impl
  storage: '0x6d5c001ac8f98480637713d9190127f6d0b6b4a7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x9a4f78ffcc33cae4302a7bb9896dd385f511a5b2'
  says: the proxy's EIP-1967 slot points at the implementation whose source is cited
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
- who: r-6d5c001a, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-153, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Token_v3 proxy at 0x6d5c001a (ERC-1967, implementation 0x9a4f78ff, symbol CHEEMSON, supply 131.59,
    unpaused): permit and delegateBySig recover the signer with ECDSA/ecrecover and require it to match, with no
    ERC-1271 selector, beside direct approve and delegate that act for the caller. A holder whose account takes
    real code loses both signed paths only; direct approve and delegate stay and an EIP-7702 delegation keeps them.
    Correction: supply is 131.59 CHEEMSON (131591444000000000000 at 18 decimals), not 131,591,444. Migration notice
    PQ-19 INFORMATIONAL, liveness; refuter agreed.'
- who: "reader-153"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Token_v3 proxy: permit and delegateBySig recover with ECDSA and require the signer to match, no ERC-1271, beside direct approve and delegate; supply 131.59 CHEEMSON."
  claims: "f33b6627937debaf358cbf99e9d0bce980986fe1860dd787fdc50135292b10bd"
related: []
---

## What happens

Holders set allowances by signed permit and delegate votes by signature; both use ECDSA recovery. An account with real code loses both signed calls; approve and delegate by direct call still work (an EIP-7702 delegation still works). The token is not paused, with supply 131.59 CHEEMSON.

## Evidence

- [permit](https://etherscan.io/address/0x9a4f78ffcc33cae4302a7bb9896dd385f511a5b2#code) and delegateBySig recover the signer with ECDSA; permit requires the signer to equal the holder.
- [approve](https://etherscan.io/address/0x9a4f78ffcc33cae4302a7bb9896dd385f511a5b2#code) sets the caller's allowance and delegate sets the caller's delegate, with no signature.
- At the block [totalSupply](https://etherscan.io/address/0x6d5c001ac8f98480637713d9190127f6d0b6b4a7#readContract) is 131.59 CHEEMSON and the token is not paused.

## Reviewer notes

### Mechanism

The proxy at 0x6d5c001ac8f98480637713d9190127f6d0b6b4a7 delegates through its EIP-1967 implementation slot to 0x9a4f78ffcc33cae4302a7bb9896dd385f511a5b2 (Token_v3); the implementation is not used on its own. Token_v3 inherits OpenZeppelin's ERC20PermitUpgradeable and ERC20VotesUpgradeable. permit(owner, spender, value, deadline, v, r, s) checks the deadline, hashes the permit struct with the stored EIP-712 domain, calls ECDSA.recover and reverts unless the recovered address equals owner, then calls _approve. delegateBySig(delegatee, nonce, expiry, v, r, s) checks expiry, recovers the signer with ECDSA.recover, consumes the nonce and calls _delegate(signer, delegatee). ECDSA.recover calls the ecrecover precompile. Neither path checks ERC-1271, and the implementation's code has no isValidSignature selector. approve(spender, value) and delegate(delegatee) take the account from _msgSender() and need no signature. At block 26,438,999 the proxy is not paused, its EIP-712 domain separator is set and totalSupply() is 131.59 CHEEMSON; 2 addresses run this code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path: the implementation's code has no isValidSignature selector, and no verified source file calls SignatureChecker; permit and delegateBySig compare only the ECDSA-recovered address.
- Ruled out: A second signed path: the verified source calls ECDSA.recover only in permit and delegateBySig, and Token_v3.sol adds no signature check.
- Ruled out: The implementation in use alone: it is not used on its own; this row's address is the proxy whose EIP-1967 implementation slot points to it, and its name, symbol and supply answer on the proxy.
- Ruled out: A failure without migration: the token is not paused and the signed paths work for accounts without real code; no replay of a real transaction is listed for this code.
- Ruled out: Copies: 2 addresses run this code; the facts and state reads here are this proxy's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
