---
id: finneytoken-77913191-signed-shortcut-lost
format: 2
title: 'FINN token: permit would stop for holders whose accounts take real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder loses permit and still approves
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x77913191b1c86e809779b025c8f8fb6d46299266'
  name: FinneyToken
  code: verified
  code_url: https://etherscan.io/address/0x77913191b1c86e809779b025c8f8fb6d46299266#code
  copies: 2
  family: 9f1d85a519f5808b4b24d0a237c5eb31
  admin: '0x75c9623b2e3b9c143021762d918740f1a4010c2c'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell FINN holders to use approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x77913191b1c86e809779b025c8f8fb6d46299266'
  file: '@thirdweb-dev/contracts/external-deps/openzeppelin/token/ERC20/extensions/ERC20Permit.sol'
  line: 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x77913191b1c86e809779b025c8f8fb6d46299266'
  file: '@thirdweb-dev/contracts/external-deps/openzeppelin/token/ERC20/extensions/ERC20Permit.sol'
  line: 70
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x77913191b1c86e809779b025c8f8fb6d46299266'
  file: '@thirdweb-dev/contracts/external-deps/openzeppelin/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 141
  has: if (signer == address(0)) {
  says: a zero result of ecrecover is reported as an invalid signature
  for:
  - justification
  - what
- id: throw
  source: '0x77913191b1c86e809779b025c8f8fb6d46299266'
  file: '@thirdweb-dev/contracts/external-deps/openzeppelin/utils/cryptography/ECDSA.sol'
  lines:
  - 151
  - 154
  has: _throwError(error);
  says: recover reverts on an invalid signature
  for:
  - justification
  - what
- id: approve
  source: '0x77913191b1c86e809779b025c8f8fb6d46299266'
  file: '@thirdweb-dev/contracts/external-deps/openzeppelin/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 140
  has: address owner = _msgSender();
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x77913191b1c86e809779b025c8f8fb6d46299266'
  file: '@thirdweb-dev/contracts/base/ERC20Base.sol'
  lines:
  - 108
  - 110
  has: return msg.sender;
  says: 'the caller is msg.sender: a direct call acts for its sender'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x77913191b1c86e809779b025c8f8fb6d46299266'
  file: '@thirdweb-dev/contracts/base/ERC20Base.sol'
  lines:
  - 49
  - 54
  has: require(_canMint(), "Not authorized to mint.");
  says: mintTo mints only when _canMint allows the caller
  for:
  - what
- id: can-mint
  source: '0x77913191b1c86e809779b025c8f8fb6d46299266'
  file: '@thirdweb-dev/contracts/base/ERC20Base.sol'
  lines:
  - 93
  - 95
  has: return msg.sender == owner();
  says: only the owner can mint
  for:
  - what
- id: owner
  call: '0x77913191b1c86e809779b025c8f8fb6d46299266'
  fn: owner()(address)
  is: '0x75c9623b2e3b9c143021762d918740f1a4010c2c'
  says: the token's owner
  for:
  - evidence-2
  - what
  - whose
- id: owner-code
  code: '0x75c9623b2e3b9c143021762d918740f1a4010c2c'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0x75c9623b2e3b9c143021762d918740f1a4010c2c'
  is: 1280
  says: the owner has sent 1,280 transactions
  for:
  - notes
- id: supply
  call: '0x77913191b1c86e809779b025c8f8fb6d46299266'
  fn: totalSupply()(uint256)
  is: '414000000000000000000'
  says: 414 FINN exist
  for:
  - evidence-2
  - what
  - whose
- id: owner-bal
  call: '0x77913191b1c86e809779b025c8f8fb6d46299266'
  fn: balanceOf(address)(uint256)
  args:
  - '0x75c9623b2e3b9c143021762d918740f1a4010c2c'
  is: '414000000000000000000'
  says: the owner holds all 414 FINN
  for:
  - evidence-2
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-77913191, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FinneyToken (FINN) at 0x77913191 is thirdweb ERC20Base. Its permit checks the holder''s signature
    with ECDSA.recover only and requires the result to equal the named owner. Under EIP-8151, ecrecover returns
    zero for an owner whose account has real code, so permit reverts with ''ECDSA: invalid signature''. There is
    no ERC-1271 branch. approve still sets the caller''s allowance directly (_msgSender is msg.sender). Live at
    block 26438999: owner() is 0x75c9623b, an account with no code at nonce 1280. The owner holds all 414 FINN of
    totalSupply and is the only address that can mint. Recovery forwards all gas, and multicall relays no one''s
    signature. Rated INFORMATIONAL, PQ-19 signed-shortcut-lost, impact liveness, whose operator. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit and approve code establish PQ-19; permit has no global closure guard, pinned reads confirm ownership and all 414 FINN, and no duplicate is listed."
  claims: "449d46839ccd69a1aafb21dd2dbcb05cb6bcb59349392affcab5858caad5a8d9"
related: []
---

## What happens

FINN is an ERC-20 whose owner, an account without code, holds the whole supply of 414 FINN and can mint more. Its permit accepts only an ECDSA signature of the holder: a holder whose account takes real code loses permit and keeps approve. An EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x77913191b1c86e809779b025c8f8fb6d46299266#code) accepts a signature only when ECDSA recovers the named owner; approve sets the caller's allowance with no signature.
- [owner](https://etherscan.io/address/0x77913191b1c86e809779b025c8f8fb6d46299266#code) is an account without code that holds all 414 FINN.

## Reviewer notes

### Mechanism

permit (ERC20Permit lines 54-73) requires block.timestamp <= deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover (line 69) and requires it to equal the owner named in the call (line 70), then sets the allowance. ECDSA.tryRecover calls the built-in ecrecover with all gas (line 139) and reports InvalidSignature when it returns zero (lines 140-141); recover then reverts (lines 151-153). Under EIP-8151 ecrecover returns zero for an owner with real code, so permit reverts with ECDSA: invalid signature. There is no ERC-1271 branch. approve (ERC20 lines 136-140) sets the allowance of _msgSender(), which ERC20Base returns as msg.sender (lines 108-110). State at the block: owner() is 0x75c9623b2e3b9c143021762d918740f1a4010c2c, an account without code at nonce 1,280, which holds 414 FINN, the whole totalSupply; only the owner mints (mintTo, _canMint).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: permit has none (ERC20Permit lines 54-73).
- Ruled out: a rated issue: the recovery forwards all gas, and no other party holds a permit that the token checks later; permit sets the allowance at once.
- Ruled out: a relayed path: multicall delegatecalls this contract with the caller's own msg.sender, since _msgSender is msg.sender (ERC20Base lines 108-110), so it relays nobody's signature.
- Ruled out: a closed path: permit has no pause or switch, and the owner is an account without code that has sent 1,280 transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
