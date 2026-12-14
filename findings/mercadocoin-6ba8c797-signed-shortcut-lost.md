---
id: mercadocoin-6ba8c797-signed-shortcut-lost
format: 2
title: Mercado Coin holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The permit accepts only an ECDSA signature, and the minter can still mint, so the path opens without
  a holder migrating.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6ba8c7972d588f3326fec96f1e1b2e2ae6e57b85'
  name: MercadoCoin
  code: verified
  code_url: https://etherscan.io/address/0x65965d70ac784a6e8de81288247f29ff4bb48b55#code
  proxy_of: '0x65965d70ac784a6e8de81288247f29ff4bb48b55'
  copies: 1
  upgradeable: 'yes'
  admin: '0x75f7e3260629e52ef3f378f0b4e1b6191b0b2a63'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve directly before moving their accounts to real code; permit stops working for
  them.
evidence_level: source
checks:
- id: permit-recover
  source: '0x65965d70ac784a6e8de81288247f29ff4bb48b55'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 62
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: the permit signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0x65965d70ac784a6e8de81288247f29ff4bb48b55'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 63
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovery must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x65965d70ac784a6e8de81288247f29ff4bb48b55'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 137
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve grants the same allowance from the caller
  for:
  - action
  - what
- id: minter-role
  source: '0x65965d70ac784a6e8de81288247f29ff4bb48b55'
  file: contracts/MercadoCoin.sol
  line: 35
  has: _setupRole(MINTER_ROLE, owner);
  says: the minter named at initialization can mint a supply
  for:
  - evidence-2
  - justification
  - what
- id: no-supply
  call: '0x6ba8c7972d588f3326fec96f1e1b2e2ae6e57b85'
  fn: totalSupply()(uint256)
  is: 0
  says: no supply exists here at the block
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6ba8c797, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A proxy over the MercadoCoin implementation 0x65965d70 whose permit requires the owner''s ECDSA
    signature and whose approve grants the same allowance from the caller; no supply exists yet, and the minter
    named at initialization holds MINTER_ROLE and can mint. PQ-19 migration notice, severity moved from the study''s
    LOW to INFORMATIONAL. The refuter agreed.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC20Permit recovers with ECDSA and requires signer == owner (lines 62-63), approve (ERC20Upgradeable.sol line 137) grants the caller's allowance, and initialize granted MINTER_ROLE at line 35."
  claims: "d625dc282598979b6f9bcce56f41a0fc2716a8db0e3a4a469b19e999046a09d3"
related: []
---

## What happens

This token's permit grants an allowance from an off-chain ECDSA signature, accepted only when it recovers to the owner in the call. No supply exists here, but the minter set at initialization holds MINTER_ROLE and can mint, after which a migrated holder loses permit while approve works.

## Evidence

- [The implementation](https://etherscan.io/address/0x65965d70ac784a6e8de81288247f29ff4bb48b55#code) recovers the permit signature and requires it to equal the owner named in the call.
- [MercadoCoin.sol](https://etherscan.io/address/0x65965d70ac784a6e8de81288247f29ff4bb48b55#code) grants MINTER_ROLE at initialization, so a supply can still be minted here.

## Reviewer notes

### Mechanism

The proxy runs the MercadoCoin implementation 0x65965d70ac784a6e8de81288247f29ff4bb48b55. Its permit recovers the signer at line 62 and requires it to equal the owner at line 63; approve (ERC20Upgradeable.sol line 137) grants the same allowance from the caller. The proxy's supply is 0 at the block, and initialize (MercadoCoin.sol line 30) granted MINTER_ROLE to its owner at line 35, so a supply can still be minted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the comparison is ECDSA recovery against the owner, with no signature check on that account.
- Ruled out: a direct path for the same act: approve grants the same allowance from the caller.
- Ruled out: a closed address: the minter holds MINTER_ROLE and can mint a supply.
- Ruled out: a live path at the block: no supply exists here, so the card states the dormancy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
