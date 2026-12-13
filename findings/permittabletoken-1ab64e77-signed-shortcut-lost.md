---
id: permittabletoken-1ab64e77-signed-shortcut-lost
format: 2
title: ethHT5 token permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only gasless approval is lost when a holder moves to real code; a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ab64e77dbe3bc502aef897ebfec854c3b80a857'
  name: PermittableToken
  code: verified
  code_url: https://etherscan.io/address/0x02e0457b3fc201a4ef7ccb0992ffe7ed3bfe6b40#code
  proxy_of: '0x02e0457b3fc201a4ef7ccb0992ffe7ed3bfe6b40'
  copies: 1
  upgradeable: 'no'
  admin: '0xd1de8d37dfff41f8e79780dd6130de2c1a20379b'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders with a direct approve call before or after moving their accounts to real
  code.
evidence_level: source
checks:
- id: permit
  source: '0x02e0457b3fc201a4ef7ccb0992ffe7ed3bfe6b40'
  file: PermittableToken.sol
  line: 852
  has: require(_holder == ecrecover(digest, _v, _r, _s));
  says: permit accepts only an ECDSA signature whose recovered address is the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x02e0457b3fc201a4ef7ccb0992ffe7ed3bfe6b40'
  file: PermittableToken.sol
  lines:
  - 236
  - 237
  has: allowed[msg.sender][_spender] = _value;
  says: approve sets the caller's allowance by a direct call, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: balances
  source: '0x02e0457b3fc201a4ef7ccb0992ffe7ed3bfe6b40'
  file: PermittableToken.sol
  lines:
  - 103
  - 104
  has: require(_value <= balances[msg.sender]);
  says: balances belong to holders, who move them themselves
  for:
  - whose
- id: name
  call: '0x1ab64e77dbe3bc502aef897ebfec854c3b80a857'
  fn: name()(string)
  is: Test5 on HuobiChain
  says: the token is named Test5 on HuobiChain
  for:
  - what
- id: supply
  call: '0x1ab64e77dbe3bc502aef897ebfec854c3b80a857'
  fn: totalSupply()(uint256)
  is: '100000000000000000000'
  says: 100 tokens (18 decimals) are in circulation
  for:
  - what
  - whose
- id: owner
  call: '0x1ab64e77dbe3bc502aef897ebfec854c3b80a857'
  fn: owner()(address)
  is: '0xd1de8d37dfff41f8e79780dd6130de2c1a20379b'
  says: the token's owner, who can reconfigure it, is 0xd1de8d37
  for:
  - admin
- id: proxy-reads-slot
  bytecode: '0x1ab64e77dbe3bc502aef897ebfec854c3b80a857'
  has: 7f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc54
  says: the proxy's runtime code reads the EIP-1967 implementation slot (PUSH32 slot, SLOAD)
  for:
  - upgradeable
- id: impl-no-slot
  bytecode: '0x02e0457b3fc201a4ef7ccb0992ffe7ed3bfe6b40'
  has: 360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc
  absent: true
  says: the implementation's code never names the implementation slot, so it cannot rewrite it
  for:
  - upgradeable
- id: nonupgradeable
  source: '0x1ab64e77dbe3bc502aef897ebfec854c3b80a857'
  file: .sol
  line: 124
  has: Creates a non-upgradeable token proxy
  says: the proxy's source describes it as non-upgradeable
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1ab64e77, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The bridge token Test5 on HuobiChain (ethHT5, 100 tokens), a non-upgradeable proxy of the removed
    implementation 0x02e0457b: permit''s only check is ecrecover equal to the holder, with no ERC-1271 path; approve
    stays open. A PQ-19 migration notice, INFORMATIONAL (added at LOW). The refuter agreed; no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs _holder == ecrecover (PermittableToken.sol:852) while approve (line 236) sets the allowance directly; symbol ethHT5, name and supply read on the node"
  claims: "5b2b5e40430795bee375ddd3d39478f28053df189b3136ac1de2c7287028770c"
related: []
---

## What happens

This bridge token, Test5 on HuobiChain, has 100 tokens in circulation and lets a holder grant a spender unlimited allowance by an ECDSA-signed permit. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve stays open to every holder.

## Evidence

- [permit](https://etherscan.io/address/0x02e0457b3fc201a4ef7ccb0992ffe7ed3bfe6b40#code) requires the holder to equal the address recovered by ecrecover, with no other way to sign.
- [approve](https://etherscan.io/address/0x02e0457b3fc201a4ef7ccb0992ffe7ed3bfe6b40#code) sets the caller's allowance for a spender directly, without a signature.

## Reviewer notes

### Mechanism

The address is a TokenProxy that delegates every call to the PermittableToken code at 0x02e0457b. Its constructor wrote the EIP-1967 implementation slot once; the proxy only reads it, and the implementation has no code that writes it, so the token cannot be upgraded. permit (PermittableToken.sol, lines 830-861) builds an EIP-712 digest, requires _holder == ecrecover(digest, v, r, s) (line 852), increments the holder's nonce and sets an unlimited or zero allowance with an expiry. Under EIP-8151 ecrecover returns nothing for a holder whose account has real code, so the require fails for that holder. approve (line 236) sets allowed[msg.sender][spender] from a direct call, and transfer, transferFrom, push and move work without signatures. The owner and bridge, 0xd1de8d37, is a contract; it can mint, change the bridge address and transfer ownership, but none of these touch permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch in permit: lines 830-861 recover with ecrecover only.
- Ruled out: an unused implementation: this address is the initialized proxy with its own name, symbol and supply of 100 tokens; the implementation 0x02e0457b alone is not used.
- Ruled out: a fixed gas amount for the recovery: permit calls ecrecover through Solidity, which forwards all gas, so nothing breaks with nobody migrating.
- Ruled out: a signature checked later on chain: permit acts once when it is submitted, and the holder can revoke the allowance with approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
