---
id: usdfr-add3bbd0-signed-shortcut-lost
format: 2
title: USDfr holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, by moving its account to real code; the direct approve call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xadd3bbd0db0a746282584e4d533d78464bf29c45'
  name: USDfr
  project: forest-road
  code: verified
  code_url: https://etherscan.io/address/0xc314eb318fbf82e4df4c53a3204be7e0d19af2a4#code
  proxy_of: '0xc314eb318fbf82e4df4c53a3204be7e0d19af2a4'
  copies: 2
  family: 4e856c0edb833a4157c903a2f1b940fc
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0xadd3bbd0db0a746282584e4d533d78464bf29c45'
  fn: name()(string)
  is: Forest Road Dollar
  says: the proxy is an initialized token named Forest Road Dollar
  for:
  - notes
- id: symbol
  call: '0xadd3bbd0db0a746282584e4d533d78464bf29c45'
  fn: symbol()(string)
  is: USDfr
  says: the token's symbol is USDfr
  for:
  - what
- id: supply
  call: '0xadd3bbd0db0a746282584e4d533d78464bf29c45'
  fn: totalSupply()(uint256)
  is: '10000000000000000000'
  says: 'the token has a non-zero supply at this address: it is in use here'
  for:
  - notes
- id: paused
  call: '0xadd3bbd0db0a746282584e4d533d78464bf29c45'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: no-1271
  bytecode: '0xc314eb318fbf82e4df4c53a3204be7e0d19af2a4'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc314eb318fbf82e4df4c53a3204be7e0d19af2a4'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xc314eb318fbf82e4df4c53a3204be7e0d19af2a4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xc314eb318fbf82e4df4c53a3204be7e0d19af2a4'
  fn: approve(address,uint256)
  says: the implementation has a direct approve function
  for:
  - justification
  - what
- id: permit-body
  source: '0xc314eb318fbf82e4df4c53a3204be7e0d19af2a4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 47
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0xc314eb318fbf82e4df4c53a3204be7e0d19af2a4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xc314eb318fbf82e4df4c53a3204be7e0d19af2a4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 65
  has: if (signer != owner) {
  says: the recovered address must equal the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xc314eb318fbf82e4df4c53a3204be7e0d19af2a4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 146
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance directly
  for:
  - action
  - evidence-2
  - what
- id: ecrecover
  source: '0xc314eb318fbf82e4df4c53a3204be7e0d19af2a4'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the EVM ecrecover precompile, which EIP-8151 changes
  for:
  - what
- id: permit-call
  call: '0xadd3bbd0db0a746282584e4d533d78464bf29c45'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '4102444800'
  - '27'
  - '0x59eb6ee41a82dfabfe526d5e38d23c2809983af183073e0f0ca3d98f38b2fca8'
  - '0x38a9609b650f68b8498ae5e4cc0835421b317e3db16a62e3e68663463e0f5be1'
  reverts_with: '0x4b800e46'
  says: permit runs through the proxy and rejects a signature whose signer is not the owner
  for:
  - notes
- id: approve-call
  call: '0xadd3bbd0db0a746282584e4d533d78464bf29c45'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 'true'
  says: a direct approve call from the holder works
  for:
  - action
  - evidence-2
  - justification
- id: team
  source: '0xc314eb318fbf82e4df4c53a3204be7e0d19af2a4'
  file: src/libraries/Roles.sol
  line: 46
  has: Held by Forest Road servicing keys
  says: the verified source names Forest Road as the protocol's team
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-add3bbd0, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: USDfr (Forest Road Dollar, ERC1967 proxy running implementation 0xc314eb31..., initialized, supply
    10 at the block, not paused): OpenZeppelin ERC20PermitUpgradeable permit recovers the signer with ECDSA and
    reverts unless it equals the holder, while approve sets the caller''s own allowance directly; under EIP-8151
    permit stops for holders whose accounts take real code (an EIP-7702 delegation keeps working). Migration notice,
    PQ-19, INFORMATIONAL: nothing is locked, the proxy holds $0. Neither ERC-1271 selector is in the implementation
    code; permit through the proxy rejects a mismatched signer and a direct approve works. Project forest-road backed
    by the verified source''s Forest Road line. Refuter agreed; no correction made.'
- who: "reader-121"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: USDfr's permit is OpenZeppelin ECDSA-only behind an initialized proxy with supply 10 and not paused, and direct approve sets the caller's allowance; no ERC-1271 selector."
  claims: "c7f8670221e18278359d2a61f7963bcf8dd5931a3031723d556ad0bae99f836c"
related: []
---

## What happens

The USDfr token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc314eb318fbf82e4df4c53a3204be7e0d19af2a4#code) recovers the signer with ECDSA and requires it to equal the holder; neither ERC-1271 selector is in the code.
- [approve](https://etherscan.io/address/0xc314eb318fbf82e4df4c53a3204be7e0d19af2a4#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

USDfr is an ERC1967 proxy (0xadd3bbd0db0a746282584e4d533d78464bf29c45) whose implementation (0xc314eb318fbf82e4df4c53a3204be7e0d19af2a4) inherits OpenZeppelin ERC20PermitUpgradeable. permit (ERC20PermitUpgradeable.sol, lines 47-70) builds the EIP-712 digest, calls ECDSA.recover on line 64 and reverts unless the recovered signer equals the owner argument (line 65), then sets the allowance. ECDSA.recover calls the ecrecover precompile (ECDSA.sol line 148). The implementation holds neither ERC-1271 selector, so an owner with code is never asked. approve (ERC20Upgradeable.sol line 143) lets the caller set its own allowance directly. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so permit stops working for that owner while a direct approve call remains.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the implementation's code, and permit's source has no such branch.
- Ruled out: another signed function left out of this card: the implementation's source recovers a signature only in permit; USDfr adds no other signature function.
- Ruled out: an unused address: name(), symbol() and totalSupply() answer through the proxy at the block.
- Ruled out: dormancy: the token is not paused, and permit has no pause or role modifier; its only gates are the deadline and the owner's nonce, both set by the signer.
- Ruled out: other copies: the header counts 2 addresses running this code; this card is about this proxy alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
