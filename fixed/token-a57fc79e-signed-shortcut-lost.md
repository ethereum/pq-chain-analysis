---
id: token-a57fc79e-signed-shortcut-lost
format: 2
title: abcdTest token holders lose signed permits once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Permits and signed transfers stop for a holder with real code; direct transfer and approve still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa57fc79ee9c42158abbcfc516b6ee77a56bb2a74'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0xa57fc79ee9c42158abbcfc516b6ee77a56bb2a74#code
  copies: 2
  family: 0f63e725022d5bdee6f0f995ec5fdeef
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to call transfer and approve themselves, instead of signing, before their accounts take real
  code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xa57fc79ee9c42158abbcfc516b6ee77a56bb2a74'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 59
  - 62
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signature with ECDSA and reverts unless it is the owner's
  for:
  - evidence-1
  - justification
  - what
- id: auth-fn
  source: '0xa57fc79ee9c42158abbcfc516b6ee77a56bb2a74'
  file: src/Token.sol
  lines:
  - 105
  - 126
  has: Anyone can submit; gas paid by tx sender.
  says: transferWithAuthorization can be sent by anyone and checks the signature of from
  for:
  - what
- id: auth-recover
  source: '0xa57fc79ee9c42158abbcfc516b6ee77a56bb2a74'
  file: src/Token.sol
  lines:
  - 155
  - 159
  has: if (signer != expectedSigner) revert AuthorizationInvalid();
  says: the signed transfer reverts unless ECDSA recovers the named holder
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xa57fc79ee9c42158abbcfc516b6ee77a56bb2a74'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: direct-transfer
  source: '0xa57fc79ee9c42158abbcfc516b6ee77a56bb2a74'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 99
  - 103
  has: _transfer(owner, to, value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: direct-approve
  source: '0xa57fc79ee9c42158abbcfc516b6ee77a56bb2a74'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 124
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
- id: call-transfer
  call: '0xa57fc79ee9c42158abbcfc516b6ee77a56bb2a74'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: a direct transfer by a caller succeeds at the block
  for:
  - action
  - what
- id: call-approve
  call: '0xa57fc79ee9c42158abbcfc516b6ee77a56bb2a74'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: a direct approve by a caller succeeds at the block
  for:
  - action
  - what
- id: supply
  call: '0xa57fc79ee9c42158abbcfc516b6ee77a56bb2a74'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: not-paused
  call: '0xa57fc79ee9c42158abbcfc516b6ee77a56bb2a74'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the token is not paused
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for an account with real code unless its own code vouched in that transaction; delegations
    still recover
  for:
  - justification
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
- who: r-a57fc79e, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: abcdTest Token: permit and transferWithAuthorization are ECDSA-only, transfer and approve stay open.
    Supply 0. PQ-19, INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and transferWithAuthorization accept only the holder's ECDSA signature; transfer and approve stay open; supply 0: PQ-19, INFORMATIONAL."
  claims: "acd65d450a5ca50afc10ddad8117c2da322312dbebca6ed62a2913c7db80adb0"
related: []
---

## What happens

This token lets holders approve by permit and move tokens by a signed transfer authorization that anyone can submit. Real code on a holder's account makes it refuse that signature; direct calls and EIP-7702 delegations still work. No tokens exist at the block and it is not paused.

## Evidence

- [The token's code](https://etherscan.io/address/0xa57fc79ee9c42158abbcfc516b6ee77a56bb2a74#code) accepts a permit or a signed transfer only if ECDSA recovers the holder's address.
- [The same code](https://etherscan.io/address/0xa57fc79ee9c42158abbcfc516b6ee77a56bb2a74#code) keeps transfer and approve, which act for the caller with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 59-62) recovers the typed signature with ECDSA.recover and reverts unless it equals owner. transferWithAuthorization (Token.sol, lines 109-132) can be sent by anyone; _validateSig (lines 155-159) recovers the signature and reverts unless it equals from. ECDSA.recover calls ecrecover (ECDSA.sol, line 190). Neither path asks a signer with code through ERC-1271. transfer and approve (ERC20.sol, lines 99-124) act for msg.sender with no signature, so a holder with real code keeps both acts. At the block totalSupply is 0, tax is 0 and the token is not paused; a direct zero transfer and an approve from an arbitrary address succeed in read-only calls. Under the amended text a holder's wallet can vouch in the transaction that uses its signature, so the signed path is covered; nothing locks.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: permit and _validateSig compare only the ECDSA result (ERC20Permit.sol 59-62, Token.sol 155-159).
- Ruled out: locked funds: transfer and approve act for the caller directly and return true in read-only calls at the block.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards the gas left, so nothing fails with nobody migrating.
- Ruled out: a proxy or unused implementation: the tool read no proxy slots and no DELEGATECALL; the address is a standalone token.
- Ruled out: a signature checked for someone else: the mint and burn functions use roles held by callers, not signatures.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
