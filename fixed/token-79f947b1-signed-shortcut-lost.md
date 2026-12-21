---
id: token-79f947b1-signed-shortcut-lost
format: 2
title: TEST token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x79f947b13dec3444c8c7ceda65172d379179943b'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x79f947b13dec3444c8c7ceda65172d379179943b#code
  copies: 10
  family: 3617907a4e9ca4d92a4fa652562296e5
  upgradeable: 'no'
  admin: '0xe57174a40e2604d12b41e8dc9efd258326efbb5d'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0x79f947b13dec3444c8c7ceda65172d379179943b'
  fn: name()(string)
  is: Test Token
  says: the token's name is Test Token
  for:
  - what
- id: symbol
  call: '0x79f947b13dec3444c8c7ceda65172d379179943b'
  fn: symbol()(string)
  is: TEST
  says: the token's symbol is TEST
  for:
  - what
- id: decimals
  call: '0x79f947b13dec3444c8c7ceda65172d379179943b'
  fn: decimals()(uint8)
  is: 18
  says: the token has 18 decimals
  for:
  - evidence-3
- id: supply
  call: '0x79f947b13dec3444c8c7ceda65172d379179943b'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000000'
  says: the supply is 1e28 base units, 10,000,000,000 tokens
  for:
  - evidence-3
  - what
  - whose
- id: owner
  call: '0x79f947b13dec3444c8c7ceda65172d379179943b'
  fn: owner()(address)
  is: '0xe57174a40e2604d12b41e8dc9efd258326efbb5d'
  says: the owner is 0xe57174a4
  for:
  - evidence-3
  - what
  - whose
- id: owner-bal
  call: '0x79f947b13dec3444c8c7ceda65172d379179943b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe57174a40e2604d12b41e8dc9efd258326efbb5d'
  is: '10000000000000000000000000000'
  says: the owner holds the whole supply
  for:
  - evidence-3
  - what
  - whose
- id: owner-delegation
  code: '0xe57174a40e2604d12b41e8dc9efd258326efbb5d'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner's account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: recover
  source: '0x79f947b13dec3444c8c7ceda65172d379179943b'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x79f947b13dec3444c8c7ceda65172d379179943b'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 62
  - 66
  has: _approve(owner, spender, value);
  says: permit reverts unless the recovered address is the named owner, then sets that owner's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0x79f947b13dec3444c8c7ceda65172d379179943b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 149
  has: if (signer == address(0)) {
  says: the library calls ecrecover and flags a zero result as an invalid signature
  for:
  - evidence-1
  - what
- id: ecdsa-throw
  source: '0x79f947b13dec3444c8c7ceda65172d379179943b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature() on that error
  for:
  - evidence-1
  - what
- id: zero-permit
  call: '0x79f947b13dec3444c8c7ceda65172d379179943b'
  data: '0xd505accf000000000000000000000000367e7b6ea2729a9797f6f8fb7c42d27e4ba17c12000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf645eedf'
  says: a permit whose signature recovers to zero reverts with ECDSAInvalidSignature() at the block
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0x79f947b13dec3444c8c7ceda65172d379179943b'
  data: '0xd505accf000000000000000000000000367e7b6ea2729a9797f6f8fb7c42d27e4ba17c12000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c717a9660fd489f53b2c366166895ddcafe75b4007a4f0daf33cd3b6750d4a14f026620f821bedf4dd08eefddec11d325125408e9091a7db0f0cde03bc076f01f'
  is: 0x
  says: 'a permit a fresh key signed for its own address is accepted at the block: the signed path is open'
  for:
  - what
- id: no1271
  call: '0x79f947b13dec3444c8c7ceda65172d379179943b'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c717a9660fd489f53b2c366166895ddcafe75b4007a4f0daf33cd3b6750d4a14f026620f821bedf4dd08eefddec11d325125408e9091a7db0f0cde03bc076f01f'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x4b800e46'
  says: 'a holder whose code answers every call with the ERC-1271 magic value is still refused: permit never asks
    the account'
  for:
  - evidence-1
  - what
- id: no1271-sel
  selector: '0x79f947b13dec3444c8c7ceda65172d379179943b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature function
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0x79f947b13dec3444c8c7ceda65172d379179943b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve
  source: '0x79f947b13dec3444c8c7ceda65172d379179943b'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 126
  - 128
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender
  source: '0x79f947b13dec3444c8c7ceda65172d379179943b'
  file: '@openzeppelin/contracts/utils/Context.sol'
  line: 18
  has: return msg.sender;
  says: the caller is msg.sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  call: '0x79f947b13dec3444c8c7ceda65172d379179943b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0xe57174a40e2604d12b41e8dc9efd258326efbb5d'
  is: true
  says: the owner approves a spender by a direct call at the block
  for:
  - evidence-2
  - justification
  - what
- id: no-proxy
  storage: '0x79f947b13dec3444c8c7ceda65172d379179943b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot of this address is empty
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
- who: r-79f947b1, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Token (Test Token, TEST) 0x79f947b1, standalone OpenZeppelin ERC20Permit, not a proxy (EIP-1967
    slot empty). permit recovers the signer with ECDSA.recover and reverts unless it equals the named owner; a zero
    recovery reverts with ECDSAInvalidSignature, and the account is never asked through ERC-1271 (no selector; a
    magic-value override is refused). approve sets msg.sender''s allowance with no signature, so the same act stays
    available by a direct call. At block 26438999: supply 1e28 base units, all held by owner 0xe57174a4, whose account
    holds an EIP-7702 delegation to 0x63c0c19a. A fresh-key permit succeeds in eth_call, so the path is live. Rated
    INFORMATIONAL, PQ-19 signed-shortcut-lost, whose=operator. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks establish live ECDSA-only permit, surviving direct approve, the owner's full supply and delegation; PQ-19 fits and no duplicate is filed."
  claims: "fa0d1dfa6cb95cc8184755173ece805aa49dc535990d916d1ef13e0b4f136a31"
related: []
---

## What happens

The Test Token (TEST) lets a holder approve a spender with an ECDSA-signed permit or a direct approve call; its owner holds the whole supply. A holder whose account takes real code loses permit only; an EIP-7702 delegation, which the owner's account holds, keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x79f947b13dec3444c8c7ceda65172d379179943b#code) recovers the signer with ECDSA and requires it to equal the holder; a zero recovery reverts and the holder's account is never asked.
- [approve](https://etherscan.io/address/0x79f947b13dec3444c8c7ceda65172d379179943b#code) sets the caller's own allowance with no signature.
- [The token](https://etherscan.io/address/0x79f947b13dec3444c8c7ceda65172d379179943b#readContract) has a supply of 10,000,000,000 TEST, all held by its owner 0xe57174a4.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 44-67) builds the EIP-712 digest with the holder's nonce, recovers the signer with OpenZeppelin ECDSA.recover (line 61) and reverts unless it equals the named owner (line 62), then sets that owner's allowance (line 66). ECDSA.recover calls ecrecover with all remaining gas (line 148) and reverts with ECDSAInvalidSignature() when it returns zero (lines 149 and 173). Under EIP-8151 ecrecover returns zero for a holder whose account has real code, so that holder's permits revert; an account with an EIP-7702 delegation still recovers. approve (ERC20, lines 126-129) sets the allowance of msg.sender with no signature, so the holder keeps the same act by calling the token itself. Token.sol adds only recoverERC20, an owner sweep of other tokens, and no other signed function. The owner 0xe57174a4 holds the whole supply of 1e28 base units at the block and its account holds an EIP-7702 delegation.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code, and a holder whose code answers every call with the ERC-1271 magic value is refused by permit.
- Ruled out: a closed path: a permit signed by a fresh key for its own address succeeds in an eth_call at the block.
- Ruled out: an unused implementation: this address is not a proxy (its EIP-1967 slot is empty) and holds a minted supply; it is a standalone token.
- Ruled out: a rated failure: the recovery forwards all gas, and a permit grants an allowance the holder can also set by calling approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
