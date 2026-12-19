---
id: ethereumcontrollertokenv2-1-0-78a20b7a-signed-shortcut-lost
format: 2
title: Monerium GBPe holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x78a20b7af85156b4389a349aa4c96efc2e509768'
  name: EthereumControllerTokenV2_1_0
  project: monerium
  code: verified
  code_url: https://etherscan.io/address/0x763701a6ce1d8e4de678d2c8d9f2bca3fd089c35#code
  proxy_of: '0x763701a6ce1d8e4de678d2c8d9f2bca3fd089c35'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5591a6495d726c7efafb9a9dad32695d137b4d9f'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x763701a6ce1d8e4de678d2c8d9f2bca3fd089c35'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0x763701a6ce1d8e4de678d2c8d9f2bca3fd089c35'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 67
  - 71
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder, then sets the holder's allowance; no ERC-1271
    branch
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x763701a6ce1d8e4de678d2c8d9f2bca3fd089c35'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 157
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0x763701a6ce1d8e4de678d2c8d9f2bca3fd089c35'
  file: src/Token.sol
  line: 59
  has: require(validator.CONTRACT_ID() == keccak256("monerium.validator"), "Not Monerium Validator Contract");
  says: the token requires a Monerium validator contract
  for:
  - project
  - what
- id: name
  call: '0x78a20b7af85156b4389a349aa4c96efc2e509768'
  fn: name()(string)
  is: Monerium GBPe
  says: the token at this address is Monerium GBPe
  for:
  - what
- id: supply
  call: '0x78a20b7af85156b4389a349aa4c96efc2e509768'
  fn: totalSupply()(uint256)
  is: '0'
  says: no GBPe is issued through this address at the block
  for:
  - what
- id: controller
  call: '0x7ba92741bf2a568abc6f1d3413c58c6e0244f8fd'
  fn: getController()(address)
  is: '0x78a20b7af85156b4389a349aa4c96efc2e509768'
  says: the GBP v1 frontend names this proxy as its controller
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-78a20b7a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Monerium''s GBPe controller proxy (supply 0 here and on the v1 frontend): permit checks only
    an ECDSA signature against the holder; approve stays open. A PQ-19 migration notice, INFORMATIONAL (added at
    LOW). The refuter agreed; no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ECDSA-only beside a direct approve: ERC20PermitUpgradeable.sol:66-71 recovers and requires signer==owner, ERC20Upgradeable.sol:155-157 approve; Token.sol overrides neither"
  claims: "fd45449912c98bfe272829d19a1b46d0817ac47161a8d02319ebceacbe22898a"
related: []
---

## What happens

Monerium's GBPe token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No GBPe is issued through it at this block.

## Evidence

- [permit](https://etherscan.io/address/0x763701a6ce1d8e4de678d2c8d9f2bca3fd089c35#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x763701a6ce1d8e4de678d2c8d9f2bca3fd089c35#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy delegates to EthereumControllerTokenV2_1_0, which inherits OpenZeppelin ERC20PermitUpgradeable. permit (ERC20PermitUpgradeable.sol lines 49-72) builds the EIP-712 digest, recovers the signer with ECDSA.recover (line 66) and reverts unless it equals owner (lines 67-68), then calls _approve. There is no ERC-1271 branch. approve (ERC20Upgradeable.sol lines 155-157) sets the caller's allowance directly, and the v1 frontend 0x7ba92741 reaches approve_withCaller, so the act stays open by a direct call. The proxy's ticker is GBP and its frontend 0x7ba92741 names this proxy as its controller. totalSupply is 0 at the block, so no holder has a balance here now.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a rated issue from burn and recover: both use SignatureChecker.isValidSignatureNow (Token.sol lines 81 and 100), which falls back to ERC-1271 for an account with code, and no fixed gas is given to the precompile.
- Ruled out: an unused implementation: this address is the proxy the GBP v1 frontend names as its controller (getController at the block), initialized with ticker GBP and name Monerium GBPe.
- Ruled out: a path closed for good: permit has no pause or flag; the owner Safe 0x5591a649 (3 of 6) can upgrade the proxy (Token.sol _authorizeUpgrade, onlyOwner).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
