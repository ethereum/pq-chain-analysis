---
id: mytokenv1-961d58a8-signed-shortcut-lost
format: 2
title: TST holders whose accounts take real code lose permit and signed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving to real code loses the signed paths; approve and transfer by direct call stay.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x961d58a8b3576d9d6e1f49015551222ee6a57634'
  name: MyTokenV1
  code: verified
  code_url: https://etherscan.io/address/0x961d58a8b3576d9d6e1f49015551222ee6a57634#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa12f7e404a02c9bd82c2ee5a64b35ad7428e716d'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve and transfer directly once their accounts take real code; an EIP-7702 delegation
  keeps the signed paths.
evidence_level: source
checks:
- id: name
  call: '0x961d58a8b3576d9d6e1f49015551222ee6a57634'
  fn: name()(string)
  is: TEST
  says: the token's name is TEST
  for:
  - what
- id: symbol
  call: '0x961d58a8b3576d9d6e1f49015551222ee6a57634'
  fn: symbol()(string)
  is: TST
  says: the token's symbol is TST
  for:
  - what
- id: decimals
  call: '0x961d58a8b3576d9d6e1f49015551222ee6a57634'
  fn: decimals()(uint8)
  is: '6'
  says: the token has 6 decimals
  for:
  - what
- id: supply
  call: '0x961d58a8b3576d9d6e1f49015551222ee6a57634'
  fn: totalSupply()(uint256)
  is: '1000000000'
  says: the supply is 1,000,000,000 base units, 1,000 TST
  for:
  - what
  - whose
- id: owner
  call: '0x961d58a8b3576d9d6e1f49015551222ee6a57634'
  fn: owner()(address)
  is: '0xa12f7e404a02c9bd82c2ee5a64b35ad7428e716d'
  says: the token's owner
  for:
  - what
  - whose
- id: owner-eoa
  code: '0xa12f7e404a02c9bd82c2ee5a64b35ad7428e716d'
  is: empty
  says: the owner account holds no code
  for:
  - notes
- id: owner-balance
  call: '0x961d58a8b3576d9d6e1f49015551222ee6a57634'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa12f7e404a02c9bd82c2ee5a64b35ad7428e716d'
  is: '1000000000'
  says: the owner holds the whole supply
  for:
  - what
  - whose
- id: owner-allowed
  call: '0x961d58a8b3576d9d6e1f49015551222ee6a57634'
  fn: isRegulatedAccount(address)(bool)
  args:
  - '0xa12f7e404a02c9bd82c2ee5a64b35ad7428e716d'
  is: true
  says: the owner is on the token's allowlist
  for:
  - notes
- id: permit-src
  source: '0x961d58a8b3576d9d6e1f49015551222ee6a57634'
  file: MyTokenV1.sol
  lines:
  - 364
  - 366
  has: require(signer == owner, "Invalid signature");
  says: permit recovers the signer with ECDSA, reverts unless it is the named holder, then sets the holder's allowance
  for:
  - evidence-1
  - justification
  - what
- id: recover-lib
  source: '0x961d58a8b3576d9d6e1f49015551222ee6a57634'
  file: MyTokenV1.sol
  lines:
  - 160
  - 163
  has: if (signer == address(0)) {
  says: the ECDSA library marks a zero recovery as an invalid signature, so permit reverts
  for:
  - what
- id: twa-src
  source: '0x961d58a8b3576d9d6e1f49015551222ee6a57634'
  file: MyTokenV1.sol
  lines:
  - 412
  - 414
  has: require(_recover(_cachedDomainSeparatorV4, v, r, s, data) == from, "Invalid signature");
  says: transferWithAuthorization moves the holder's tokens only when the recovered signer is the holder
  for:
  - evidence-1
  - justification
  - what
- id: rwa-src
  source: '0x961d58a8b3576d9d6e1f49015551222ee6a57634'
  file: MyTokenV1.sol
  lines:
  - 441
  - 443
  has: require(_recover(_cachedDomainSeparatorV4, v, r, s, data) == from, "Invalid signature");
  says: receiveWithAuthorization moves the holder's tokens only when the recovered signer is the holder
  for:
  - what
- id: cancel-src
  source: '0x961d58a8b3576d9d6e1f49015551222ee6a57634'
  file: MyTokenV1.sol
  line: 454
  has: require(_recover(_cachedDomainSeparatorV4, v, r, s, data) == authorizer, "Invalid signature");
  says: cancelAuthorization needs the authorizer's ECDSA signature
  for:
  - notes
- id: recover-src
  source: '0x961d58a8b3576d9d6e1f49015551222ee6a57634'
  file: MyTokenV1.sol
  lines:
  - 520
  - 521
  has: require(recovered != address(0), "Invalid signature");
  says: the signed transfers call ecrecover and revert when it returns zero
  for:
  - evidence-1
  - justification
  - what
- id: allow-src
  source: '0x961d58a8b3576d9d6e1f49015551222ee6a57634'
  file: MyTokenV1.sol
  lines:
  - 262
  - 264
  has: require(isRegulatedAccount(from) && isRegulatedAccount(to), "Address not in allowlist");
  says: both parties of a transfer or approval must be on the allowlist
  for:
  - what
- id: approve-src
  source: '0x961d58a8b3576d9d6e1f49015551222ee6a57634'
  file: MyTokenV1.sol
  lines:
  - 325
  - 329
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's allowance by direct call, under the same allowlist check as permit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-src
  source: '0x961d58a8b3576d9d6e1f49015551222ee6a57634'
  file: MyTokenV1.sol
  lines:
  - 318
  - 322
  has: _transfer(msg.sender, to, amount);
  says: transfer moves the caller's tokens by direct call, under the same allowlist check as the signed transfers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-ok
  call: '0x961d58a8b3576d9d6e1f49015551222ee6a57634'
  fn: approve(address,uint256)(bool)
  args:
  - '0xa12f7e404a02c9bd82c2ee5a64b35ad7428e716d'
  - '1000'
  from: '0xa12f7e404a02c9bd82c2ee5a64b35ad7428e716d'
  is: true
  says: the owner sets an allowance by a direct call at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-ok
  call: '0x961d58a8b3576d9d6e1f49015551222ee6a57634'
  fn: transfer(address,uint256)(bool)
  args:
  - '0xa12f7e404a02c9bd82c2ee5a64b35ad7428e716d'
  - '1'
  from: '0xa12f7e404a02c9bd82c2ee5a64b35ad7428e716d'
  is: true
  says: the owner moves tokens by a direct call at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271-permit
  call: '0x961d58a8b3576d9d6e1f49015551222ee6a57634'
  data: '0xd505accf000000000000000000000000a12f7e404a02c9bd82c2ee5a64b35ad7428e716d000000000000000000000000a12f7e404a02c9bd82c2ee5a64b35ad7428e716d00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b8fb80ead7014f6c0c81495345350c3264badcc0697452504217dbd605092e9ee1c437a9495e9084dd6506097a7aff56946ec367931e8dc74a5124f21780c5e29'
  override:
    '0xa12f7e404a02c9bd82c2ee5a64b35ad7428e716d':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: Invalid signature
  says: 'with code at the owner that returns the ERC-1271 magic value to every call, a permit for the owner is still
    refused: permit never asks it'
  for:
  - evidence-1
  - what
- id: no1271-twa
  call: '0x961d58a8b3576d9d6e1f49015551222ee6a57634'
  data: '0xe3ee160e000000000000000000000000a12f7e404a02c9bd82c2ee5a64b35ad7428e716d000000000000000000000000a12f7e404a02c9bd82c2ee5a64b35ad7428e716d0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000713fb3000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b8fb80ead7014f6c0c81495345350c3264badcc0697452504217dbd605092e9ee1c437a9495e9084dd6506097a7aff56946ec367931e8dc74a5124f21780c5e29'
  override:
    '0xa12f7e404a02c9bd82c2ee5a64b35ad7428e716d':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: Invalid signature
  says: with the same code at the owner, transferWithAuthorization from the owner is still refused
  for:
  - evidence-1
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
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
- who: r-961d58a8, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MyTokenV1 TEST (TST) at 0x961d58a8, a standalone ERC-20 that is not a proxy and has an allowlist.
    permit, transferWithAuthorization and receiveWithAuthorization check the holder''s signature with ECDSA (ecrecover)
    and have no ERC-1271 path. A simulation with ERC-1271 magic code placed at the owner still reverts with Invalid
    signature. Under EIP-8151 a holder with real code recovers to zero and these calls revert. approve and transfer
    do the same acts by direct call under the same allowlist check, and the owner''s direct calls succeed at block
    26,438,999. The signed functions have no pause guard. The supply is 1,000 TST, all held by the owner 0xa12f7e40,
    an account with no code that is on the allowlist. Rating INFORMATIONAL, PQ-19, whose: operator. The refuter
    agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned-block checks establish live ECDSA-only shortcuts, surviving direct approve/transfer calls, and the allowlisted owner's full supply; no duplicate is filed."
  claims: "065159e4cca5824812d8ee5f2b07b7360fea1d3ef7647a2905b0f51e82cd9ecf"
related: []
---

## What happens

The TEST (TST) token lets allowlisted holders approve or transfer by an ECDSA-signed message or by a direct call. A holder whose account takes real code loses the signed paths, not approve or transfer; an EIP-7702 delegation keeps them. Its owner holds the whole supply of 1,000 TST.

## Evidence

- [permit and transferWithAuthorization](https://etherscan.io/address/0x961d58a8b3576d9d6e1f49015551222ee6a57634#code) accept only the holder's own ECDSA signature; neither asks ERC-1271.
- [approve and transfer](https://etherscan.io/address/0x961d58a8b3576d9d6e1f49015551222ee6a57634#code) act for the caller with no signature; the owner's direct calls succeed at the block.

## Reviewer notes

### Mechanism

MyTokenV1 is a standalone ERC-20 (no proxy) with an allowlist: transfer, approve, transferFrom, permit and the EIP-3009 transfers all require both parties to be allowlisted. permit hashes the EIP-712 permit with the holder's nonce, recovers the signer with the bundled ECDSA library and requires it to equal the named holder, then sets the allowance. transferWithAuthorization and receiveWithAuthorization hash the authorization, call ecrecover through _recover, which reverts on a zero result, and require the holder as signer before moving its tokens. cancelAuthorization uses the same recovery. Under EIP-8151 a holder with real code recovers to zero, so all four revert with Invalid signature; an EIP-7702 delegation still recovers. approve and transfer do the same acts for the caller with no signature, under the same allowlist check. A holder with real code cannot cancel an authorization, but its signed authorizations no longer pass either. At block 26,438,999 the supply is 1,000 TST (6 decimals), all held by the owner, an account without code, which is allowlisted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: with code at the owner that returns the ERC-1271 magic value, permit and transferWithAuthorization still revert (no1271-permit, no1271-twa).
- Ruled out: a break with nobody migrating: the recovery uses Solidity's ecrecover, which forwards all gas, with no fixed gas amount (recover-src, recover-lib).
- Ruled out: a closed path: the signed functions have no pause guard and the owner is allowlisted (owner-allowed, allow-src).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
