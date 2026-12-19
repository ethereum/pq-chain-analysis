---
id: dctokenfull-f8d263fb-signed-shortcut-lost
format: 2
title: DC Token (DCT) holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf8d263fb8c1919da57a2131f025c2ca490744229'
  name: DCTokenFull
  code: verified
  code_url: https://etherscan.io/address/0xf8d263fb8c1919da57a2131f025c2ca490744229#code
  copies: 6
  family: 247f456826cab531ae1363b4eb8f2431
  admin: '0x103ebe0feca4ae67710a76e37c76201d456e78ec'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell DCT holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0xf8d263fb8c1919da57a2131f025c2ca490744229'
  fn: name()(string)
  is: DC Token
  says: the token's name is DC Token
  for:
  - what
- id: symbol
  call: '0xf8d263fb8c1919da57a2131f025c2ca490744229'
  fn: symbol()(string)
  is: DCT
  says: the token's symbol is DCT
  for:
  - what
- id: supply
  call: '0xf8d263fb8c1919da57a2131f025c2ca490744229'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: the supply is 1,000,000 DCT (18 decimals) at the block
  for:
  - evidence-3
  - what
  - whose
- id: owner
  call: '0xf8d263fb8c1919da57a2131f025c2ca490744229'
  fn: owner()(address)
  is: '0x103eBe0fEca4Ae67710A76e37C76201D456e78EC'
  says: the owner is 0x103ebe0f at the block
  for:
  - evidence-3
  - what
  - whose
- id: owner-bal
  call: '0xf8d263fb8c1919da57a2131f025c2ca490744229'
  fn: balanceOf(address)(uint256)
  args:
  - '0x103ebe0feca4ae67710a76e37c76201d456e78ec'
  is: '1000000000000000000000000'
  says: the owner holds the whole supply at the block
  for:
  - evidence-3
  - what
  - whose
- id: owner-code
  code: '0x103ebe0feca4ae67710a76e37c76201d456e78ec'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: 'the owner''s account holds an EIP-7702 delegation: an ECDSA key still controls it'
  for:
  - notes
- id: paused
  call: '0xf8d263fb8c1919da57a2131f025c2ca490744229'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-3
- id: permit-fn
  selector: '0xf8d263fb8c1919da57a2131f025c2ca490744229'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: recover
  source: '0xf8d263fb8c1919da57a2131f025c2ca490744229'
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
  source: '0xf8d263fb8c1919da57a2131f025c2ca490744229'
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
  source: '0xf8d263fb8c1919da57a2131f025c2ca490744229'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: the library calls ecrecover and flags a zero result as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-throw
  source: '0xf8d263fb8c1919da57a2131f025c2ca490744229'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature() on that error
  for:
  - evidence-1
  - justification
  - what
- id: zero-permit
  call: '0xf8d263fb8c1919da57a2131f025c2ca490744229'
  data: '0xd505accf000000000000000000000000a05c224126203c19384544483e2ef9bb8ddd4265000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf645eedf'
  says: a permit whose signature recovers to zero reverts with ECDSAInvalidSignature() at the block
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0xf8d263fb8c1919da57a2131f025c2ca490744229'
  data: '0xd505accf000000000000000000000000a05c224126203c19384544483e2ef9bb8ddd4265000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b56ab776c3d49309c1c1ebf67c4404bef51ffcb19451e0ed3d137de098740f63930eb611ad425a5360a2b3e349d92afcc8a2e8e6f3b17bc51440d08d90edeefcf'
  is: 0x
  says: 'a permit a fresh key signed for its own address is accepted at the block: the signed path is open'
  for:
  - evidence-1
- id: no1271
  call: '0xf8d263fb8c1919da57a2131f025c2ca490744229'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b56ab776c3d49309c1c1ebf67c4404bef51ffcb19451e0ed3d137de098740f63930eb611ad425a5360a2b3e349d92afcc8a2e8e6f3b17bc51440d08d90edeefcf'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x4b800e46'
  says: 'a holder whose code answers every call with the ERC-1271 magic value is still refused: permit never asks
    the account'
  for:
  - action
  - evidence-1
  - what
- id: no1271-sel
  bytecode: '0xf8d263fb8c1919da57a2131f025c2ca490744229'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0xf8d263fb8c1919da57a2131f025c2ca490744229'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-bysig
  selector: '0xf8d263fb8c1919da57a2131f025c2ca490744229'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the code has no delegateBySig
  for:
  - notes
- id: approve
  source: '0xf8d263fb8c1919da57a2131f025c2ca490744229'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 127
  - 129
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender
  source: '0xf8d263fb8c1919da57a2131f025c2ca490744229'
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
  call: '0xf8d263fb8c1919da57a2131f025c2ca490744229'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0x103ebe0feca4ae67710a76e37c76201d456e78ec'
  is: true
  says: the owner approves a spender by a direct call at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-proxy
  storage: '0xf8d263fb8c1919da57a2131f025c2ca490744229'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot of this address is empty
  for:
  - notes
- id: full-src
  source: '0xf8d263fb8c1919da57a2131f025c2ca490744229'
  file: contracts/DCTokenFull.sol
  line: 10
  has: contract DCTokenFull is ERC20, ERC20Burnable, ERC20Pausable, Ownable, ERC20Permit {
  says: the token adds pause, mint and a blacklist to OpenZeppelin's ERC20 with permit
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
- who: r-f8d263fb, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DCTokenFull (DC Token, DCT) at 0xf8d263fb: standalone OpenZeppelin ERC20 with permit, pause,
    mint and a blacklist. permit recovers the signer with ECDSA.recover, requires it to equal the holder, and reverts
    with ECDSAInvalidSignature() when the recovery returns zero. It has no ERC-1271 path, and an ERC-1271 mock holder
    is refused. A direct approve does the same thing without a signature. There is no delegateBySig. Live at block
    26438999: not paused, and a permit signed by a fresh key succeeds in an eth_call. Supply is 1,000,000 DCT, all
    held by owner 0x103ebe0f, whose account has an EIP-7702 delegation. Rated INFORMATIONAL PQ-19 signed-shortcut-lost:
    a holder whose account takes real code loses only permit. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned checks establish live ECDSA-only permit, zero-recovery rejection, surviving direct approve, and the stated supply and owner; no duplicate is listed."
  claims: "62ca5682f1bd26c7b48c0ea50beef19c5294706ad76382cc6bb645697ba87ec5"
related: []
---

## What happens

The DC Token (DCT) lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call; its owner holds the whole supply of 1,000,000 DCT. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xf8d263fb8c1919da57a2131f025c2ca490744229#code) recovers the signer with ECDSA and requires it to be the holder; a zero recovery reverts and the holder's account is never asked.
- [approve](https://etherscan.io/address/0xf8d263fb8c1919da57a2131f025c2ca490744229#code) sets the caller's own allowance with no signature.
- [The token](https://etherscan.io/address/0xf8d263fb8c1919da57a2131f025c2ca490744229#readContract) has a supply of 1,000,000 DCT, all held by its owner 0x103ebe0f; it is not paused.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 44-67) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with OpenZeppelin ECDSA.recover (line 61) and requires it to equal the named owner (line 62) before _approve (line 66). ECDSA.recover calls ecrecover with all remaining gas and reverts with ECDSAInvalidSignature() when it returns zero (ECDSA lines 148-150, 173). Under EIP-8151 ecrecover returns zero for a holder whose account has real code, so that holder's permits revert; an account with an EIP-7702 delegation still recovers. approve (ERC20, lines 127-129) sets the allowance of msg.sender with no signature. DCTokenFull adds pause, mint and a blacklist for the owner (DCTokenFull.sol lines 24-46); none of them recovers a signature. The code has no delegateBySig and no ERC-1271 selector.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and a holder whose code answers every call with the ERC-1271 magic value is refused by permit at the block.
- Ruled out: a closed path: a permit signed by a fresh key for its own address succeeds in an eth_call at the block, and the token is not paused.
- Ruled out: a second signed function: the code has no delegateBySig selector, and the DCTokenFull source recovers no signature outside permit.
- Ruled out: an unused implementation: the EIP-1967 implementation slot is empty and the token has its own name, owner and supply; it is a standalone token.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas, and the owner's account holds an EIP-7702 delegation, which still recovers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
