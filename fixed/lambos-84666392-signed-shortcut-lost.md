---
id: lambos-84666392-signed-shortcut-lost
format: 2
title: Lambos holders whose accounts take real code lose permit but keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x846663929c73b75e37c4407af5c1ecde9189277a'
  name: Lambos
  code: verified
  code_url: https://etherscan.io/address/0x9b1e301b882705c515caf7d1a6084ac156a2a782#code
  proxy_of: '0x9b1e301b882705c515caf7d1a6084ac156a2a782'
  copies: 2
  family: 1e9a6f9b601c185ecd078c0a0962fb1b
  upgradeable: 'yes'
  admin: '0x13d6d4baaabedd9a2f873057ae1501a19b617bf2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve themselves; permit checks the signature when
  it is submitted.
evidence_level: source
checks:
- id: impl
  storage: '0x846663929c73b75e37c4407af5c1ecde9189277a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009b1e301b882705c515caf7d1a6084ac156a2a782'
  says: the proxy's ERC-1967 implementation slot points to the Lambos code
  for:
  - evidence-1
  - what
- id: name
  source: '0x9b1e301b882705c515caf7d1a6084ac156a2a782'
  file: contracts/Lambos.sol
  line: 97
  has: string public constant name = "Lambos";
  says: the token's name in code
  for:
  - what
- id: permitsig
  source: '0x9b1e301b882705c515caf7d1a6084ac156a2a782'
  file: contracts/Lambos.sol
  line: 226
  has: function permit(address owner, address spender, uint value, uint deadline, uint8 v, bytes32 r, bytes32 s)
    external {
  says: permit is external with no pause or other modifier
  for:
  - what
- id: deadline
  source: '0x9b1e301b882705c515caf7d1a6084ac156a2a782'
  file: contracts/Lambos.sol
  line: 227
  has: require(deadline >= block.timestamp, "PERMIT_DEADLINE_EXPIRED");
  says: the only guard before recovery is the signer's deadline, checked when permit is called
  for:
  - action
  - what
- id: ecrec
  source: '0x9b1e301b882705c515caf7d1a6084ac156a2a782'
  file: contracts/Lambos.sol
  line: 232
  has: address signatory = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9b1e301b882705c515caf7d1a6084ac156a2a782'
  file: contracts/Lambos.sol
  line: 234
  has: require(signatory == owner, "Permit Unauthorized");
  says: the recovered address must equal the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permitset
  source: '0x9b1e301b882705c515caf7d1a6084ac156a2a782'
  file: contracts/Lambos.sol
  line: 236
  has: allowance[owner][spender] = value;
  says: a valid permit sets the holder's allowance
  for:
  - evidence-2
  - what
- id: approve
  source: '0x9b1e301b882705c515caf7d1a6084ac156a2a782'
  file: contracts/Lambos.sol
  line: 221
  has: allowance[msg.sender][spender] = _amount;
  says: approve sets the same allowance for the caller, with no signature and no pause check
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x9b1e301b882705c515caf7d1a6084ac156a2a782'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 selector
  for:
  - what
- id: no1271shift
  bytecode: '0x9b1e301b882705c515caf7d1a6084ac156a2a782'
  has: 2c4d74fc
  absent: true
  says: nor the ERC-1271 selector shifted left one bit
  for:
  - what
- id: paused
  call: '0x846663929c73b75e37c4407af5c1ecde9189277a'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the token is not paused at the block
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
- who: r-84666392, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): the Lambos token proxy''s permit checks
    ECDSA only against the named holder; approve does the same directly. Live: permit has no pause modifier and
    the token is not paused. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (Lambos.sol:226-239) requires ecrecover == owner with no ERC-1271 or pause guard, paused() is false, and approve (220-224) sets the same allowance directly"
  claims: "ee26f1f8db4a9933417cf72f54e42a5e1dafa8f00a856bf0d5393090db623fba"
related: []
---

## What happens

Lambos is a dividend token whose permit sets an allowance when an ECDSA signature recovers to the holder, with no ERC-1271 path. Permit has no pause check, and the token is not paused. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x9b1e301b882705c515caf7d1a6084ac156a2a782#code) recovers the signer with ecrecover and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0x9b1e301b882705c515caf7d1a6084ac156a2a782#code) sets the same allowance for the holder that calls it, with no signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy; its implementation slot points to the Lambos code. permit (Lambos.sol, lines 226-239) checks the deadline, builds an EIP-712 digest with the holder's nonce, recovers the signer with ecrecover and requires it to be non-zero and equal to the owner argument, then writes allowance[owner][spender]. approve (lines 220-224) writes the same mapping for msg.sender. permit carries no whenNotPaused modifier; transferFrom, which spends the allowance, does (lines 305-306), and the owner can pause or unpause (lines 25-31) and upgrade through UUPS (lines 33-37).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: Lambos.sol has no isValidSignature, and the implementation's runtime code holds neither 0x1626ba7e nor its one-bit shifted form 0x2c4d74fc.
- Ruled out: PQ-17: the recovered address is compared with the holder named in the call, not a stored key, and approve is the direct twin.
- Ruled out: PQ-15: the signature is checked in the same call that sets the allowance; nobody acts on it before.
- Ruled out: PQ-14: ecrecover is the Solidity builtin, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
