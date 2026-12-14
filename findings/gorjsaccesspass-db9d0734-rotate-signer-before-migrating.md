---
id: gorjsaccesspass-db9d0734-rotate-signer-before-migrating
format: 2
title: GORJS Access Pass mint signer must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Public mints need one stored signer's ECDSA signature; admins can replace that key, and the sale
  is sold out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdb9d073439e5064312c60de43083071835d64998'
  name: GORJSAccessPass
  code: verified
  code_url: https://etherscan.io/address/0x24f3c63328b19d30c37ff37c0284e81bda14ba74#code
  proxy_of: '0x24f3c63328b19d30c37ff37c0284e81bda14ba74'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5fa0ea29d63ed62cbebb694771efcbb235d18567'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the mint signer with setDefender before its account moves to real code, if public minting is ever
  reopened.
evidence_level: source
checks:
- id: recover
  source: '0x24f3c63328b19d30c37ff37c0284e81bda14ba74'
  file: contracts/token/GORJSAccessPass.sol
  line: 422
  has: return ECDSAUpgradeable.recover(digest, signature);
  says: the public-sale signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x24f3c63328b19d30c37ff37c0284e81bda14ba74'
  file: contracts/token/GORJSAccessPass.sol
  line: 242
  has: require(signer == _defender, "Invalid signature");
  says: the recovered address must equal the stored defender
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x24f3c63328b19d30c37ff37c0284e81bda14ba74'
  file: contracts/token/GORJSAccessPass.sol
  lines:
  - 262
  - 264
  has: function setDefender(address defender_) external onlyAdmin {
  says: an admin can replace the defender key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: role
  call: '0xdb9d073439e5064312c60de43083071835d64998'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xc46948791d7bae7096999cff6224025b1bb54837'
  is: 'true'
  says: the Safe holds ADMIN_ROLE
  for:
  - action
  - evidence-2
- id: safe
  call: '0xc46948791d7bae7096999cff6224025b1bb54837'
  fn: getThreshold()(uint256)
  is: '2'
  says: the admin is a live Safe with a threshold of 2
  for:
  - action
  - evidence-2
- id: sold
  call: '0xdb9d073439e5064312c60de43083071835d64998'
  fn: totalSupply()(uint256)
  is: '1000'
  says: 1,000 passes are minted
  for:
  - justification
  - what
- id: cap
  call: '0xdb9d073439e5064312c60de43083071835d64998'
  fn: maximumSupply()(uint256)
  is: '1000'
  says: the supply cap is 1,000, so it is reached
  for:
  - justification
  - what
- id: status
  call: '0xdb9d073439e5064312c60de43083071835d64998'
  fn: salesStatus()(uint8)
  is: '0'
  says: the sale is in its whitelist phase, where no signature is checked
  for:
  - what
- id: price
  call: '0xdb9d073439e5064312c60de43083071835d64998'
  fn: tokenPrice()(uint256)
  is: '190000000000000000'
  says: buyers pay 0.19 ETH per pass to mint
  for:
  - notes
- id: no1271
  bytecode: '0x24f3c63328b19d30c37ff37c0284e81bda14ba74'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the implementation
  for:
  - what
- id: no1271b
  bytecode: '0x24f3c63328b19d30c37ff37c0284e81bda14ba74'
  has: 0b135d3f
  absent: true
  says: no shifted ERC-1271 selector in the implementation
  for:
  - what
- id: defender
  storage: '0xdb9d073439e5064312c60de43083071835d64998'
  slot: '0x105'
  is: '0x000000000000000000000000a0ac83d2599f76fc2913b8d2744a47d1c2ec94cd'
  says: the stored defender key is set
  for:
  - what
- id: defcode
  code: '0xa0ac83d2599f76fc2913b8d2744a47d1c2ec94cd'
  is: empty
  says: the defender account has no code today
  for:
  - what
- id: withdraw
  source: '0x24f3c63328b19d30c37ff37c0284e81bda14ba74'
  file: contracts/token/GORJSAccessPass.sol
  line: 386
  has: function withdraw() external onlyOwner {
  says: only the owner takes the ETH the contract holds
  for:
  - whose
- id: owner-op
  call: '0xdb9d073439e5064312c60de43083071835d64998'
  fn: owner()(address)
  is: '0xa14e7746071ca9d65b1954501b1e2b3a7d6f0342'
  says: the operator owner who withdraws
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-db9d0734, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the address can hold only mint proceeds, which withdraw() pays to the owner (0xa14e…),
    so value.whose should be operator, not users (the card was edited after this answer)'
- who: reader-73, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GORJS Access Pass proxy: public-sale mints need an ECDSA signature from the stored _defender key
    (no ERC-1271); a live 2-of-3 Safe holds ADMIN_ROLE (setDefender) and owns the ProxyAdmin. Sold out, reopenable
    only by an upgrade from that live Safe, so dormant (patterns.md). PQ-17, INFORMATIONAL. The refuter''s one objection
    was taken: whose is operator, since the only ETH here is mint proceeds that only the owner withdraws (checks
    added); the card was corrected after its refuter answered.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Public mint requires ECDSA recovery == _defender (GORJSAccessPass.sol:242, 422); onlyAdmin setDefender (262-264), admin a 2-of-3 Safe; supply at cap, whitelist phase: dormant."
  claims: "ee3c87543bc0081c1cf09bcb58063bca88a86ff6a590089fed3b76435fd3e6a5"
related: []
---

## What happens

In its public sale, this NFT pass mints only with an ECDSA signature of one stored signer, which admins can replace. If that account takes real code, public mints stop; an EIP-7702 delegation keeps working. Minting is dormant: all 1,000 passes are minted and the sale is in its whitelist phase.

## Evidence

- [mint](https://etherscan.io/address/0x24f3c63328b19d30c37ff37c0284e81bda14ba74#code) requires the recovered signer to equal the stored defender in the public sale.
- [setDefender](https://etherscan.io/address/0x24f3c63328b19d30c37ff37c0284e81bda14ba74#code) replaces the signer; a 2-of-3 Safe holds the admin role.

## Reviewer notes

### Mechanism

mint (GORJSAccessPass.sol, lines 203-256) requires totalSupply()+amount <= maximumSupply; in the Public status it calls _verify (lines 414-423), which recovers an EIP-712 signature over the receiver with ECDSAUpgradeable.recover, and requires the result to equal _defender (line 242). In the Whitelist status it checks a Merkle proof instead. setDefender (lines 262-265) is onlyAdmin; setSalesStatus (line 184) too. At the block: totalSupply 1000 = maximumSupply 1000, salesStatus 0 (Whitelist), _defender (slot 261) = 0xa0ac83d2599f76fc2913b8d2744a47d1c2ec94cd, an account with no code and nonce 0. The Safe 0xc469...4837 (1.3.0, 2 of 3) holds ADMIN_ROLE and DEFAULT_ADMIN_ROLE and owns the ProxyAdmin 0x5fa0...8567 of this proxy. maximumSupply is written only in initialize (line 133), so reopening public mints needs an upgrade by the ProxyAdmin, then setSalesStatus; the Safe can do both and can rotate the signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the implementation bytecode holds neither 1626ba7e nor 0b135d3f.
- Ruled out: path closed for good: the supply cap is reached and has no setter, but the ProxyAdmin owned by a live Safe can upgrade the implementation, so the path can reopen; the card states the dormancy.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA, which forwards all gas to the precompile.
- Ruled out: unused implementation: this address is the initialized proxy that users call (totalSupply 1000).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
