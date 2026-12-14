---
id: primoxtoken-f6a7c79e-signed-shortcut-lost
format: 2
title: PXT holders whose accounts take real code lose permit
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
  address: '0xf6a7c79eb17151712fedddafcf1135c8a8f378bf'
  name: PrimoXToken
  code: verified
  code_url: https://etherscan.io/address/0xf6a7c79eb17151712fedddafcf1135c8a8f378bf#code
  copies: 2
  family: 537c3308b4bbf6af1a398adffb1b0926
  upgradeable: 'no'
  admin: '0xbab664e8f6c0c58c1f2b7e39c993f89120afec4e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0xf6a7c79eb17151712fedddafcf1135c8a8f378bf'
  fn: name()(string)
  is: PrimoXToken
  says: the token's name is PrimoXToken
  for:
  - what
- id: symbol
  call: '0xf6a7c79eb17151712fedddafcf1135c8a8f378bf'
  fn: symbol()(string)
  is: PXT
  says: the token's symbol is PXT
  for:
  - what
- id: supply
  call: '0xf6a7c79eb17151712fedddafcf1135c8a8f378bf'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the supply is 1,000,000,000 PXT at the block
  for:
  - what
- id: max-supply
  source: '0xf6a7c79eb17151712fedddafcf1135c8a8f378bf'
  file: contracts/PrimoXToken.sol
  lines:
  - 21
  - 22
  has: uint256 public constant MAX_SUPPLY = 1_000_000_000 * 10**18;
  says: the supply cap is 1,000,000,000 PXT, the amount minted
  for:
  - what
- id: paused
  call: '0xf6a7c79eb17151712fedddafcf1135c8a8f378bf'
  fn: paused()(bool)
  is: false
  says: transfers are not paused at the block
  for:
  - what
- id: permit-fn
  selector: '0xf6a7c79eb17151712fedddafcf1135c8a8f378bf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: recover
  source: '0xf6a7c79eb17151712fedddafcf1135c8a8f378bf'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xf6a7c79eb17151712fedddafcf1135c8a8f378bf'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 60
  - 64
  has: _approve(owner, spender, value);
  says: permit reverts unless the recovered address is the named owner, then sets that owner's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0xf6a7c79eb17151712fedddafcf1135c8a8f378bf'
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
  source: '0xf6a7c79eb17151712fedddafcf1135c8a8f378bf'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature() on that error
  for:
  - evidence-1
  - what
- id: zero-permit
  call: '0xf6a7c79eb17151712fedddafcf1135c8a8f378bf'
  data: '0xd505accf000000000000000000000000c7055a3fdbe2c6475cd3a733f6322c32c580f1cf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf645eedf'
  says: a permit whose signature recovers to zero reverts with ECDSAInvalidSignature() at the block
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0xf6a7c79eb17151712fedddafcf1135c8a8f378bf'
  data: '0xd505accf000000000000000000000000c7055a3fdbe2c6475cd3a733f6322c32c580f1cf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001ba350d98838a10722e3a30efcd10b1d0aaaa97944689ba13e094bcfe246f2fee14121310e8052919e29b292dc46cf58aa2d9fff9ccaf1c68774647747aaec6999'
  is: 0x
  says: 'a permit a fresh key signed for its own address is accepted at the block: the signed path is open'
  for:
  - evidence-1
  - what
- id: no1271
  call: '0xf6a7c79eb17151712fedddafcf1135c8a8f378bf'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001ba350d98838a10722e3a30efcd10b1d0aaaa97944689ba13e094bcfe246f2fee14121310e8052919e29b292dc46cf58aa2d9fff9ccaf1c68774647747aaec6999'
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
  selector: '0xf6a7c79eb17151712fedddafcf1135c8a8f378bf'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature function
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0xf6a7c79eb17151712fedddafcf1135c8a8f378bf'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve
  source: '0xf6a7c79eb17151712fedddafcf1135c8a8f378bf'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 123
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender
  source: '0xf6a7c79eb17151712fedddafcf1135c8a8f378bf'
  file: '@openzeppelin/contracts/utils/Context.sol'
  line: 18
  has: return msg.sender;
  says: the caller is msg.sender
  for:
  - evidence-2
  - justification
  - what
- id: approve-direct
  call: '0xf6a7c79eb17151712fedddafcf1135c8a8f378bf'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0xC7055a3FDBE2C6475Cd3A733f6322C32C580f1cf'
  is: true
  says: an account approves a spender by a direct call at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-proxy
  storage: '0xf6a7c79eb17151712fedddafcf1135c8a8f378bf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot of this address is empty
  for:
  - notes
- id: ctor
  source: '0xf6a7c79eb17151712fedddafcf1135c8a8f378bf'
  file: contracts/PrimoXToken.sol
  lines:
  - 33
  - 40
  has: _mint(msg.sender, TOTAL_SUPPLY);
  says: the constructor sets the owner and mints the whole supply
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
- who: r-f6a7c79e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PrimoXToken (PXT) 0xf6a7c79e is a standalone OpenZeppelin 5 ERC20Permit token, not a proxy. It
    has a supply of 1,000,000,000 PXT, which is the cap, and transfers are not paused at block 26438999. permit
    recovers the signer with ECDSA.recover, requires it to match the named owner, and reverts on a zero recovery
    (ECDSAInvalidSignature). There is no ERC-1271 path: a holder whose code returns the magic value is still refused.
    A fresh-key permit succeeds in an eth_call, so the path is live. approve gives a holder the same act by direct
    call. Owner 0xbab664e8 has no code. Rated INFORMATIONAL as a migration notice (signed-shortcut-lost): a holder
    whose account takes real code loses only permit; an EIP-7702 delegation keeps working. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks establish live ECDSA-only permit, zero-recovery rejection and surviving direct approve, matching PQ-19; no duplicate is filed."
  claims: "f8185d32a0847c06aa548b34bb209df4b546f9dc719dda98e5f435205f283ea1"
related: []
---

## What happens

The PrimoXToken (PXT) token, with all 1 billion PXT minted and transfers not paused, lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xf6a7c79eb17151712fedddafcf1135c8a8f378bf#code) accepts only an ECDSA signature of the named holder; a zero recovery reverts, and the holder's account is never asked.
- [approve](https://etherscan.io/address/0xf6a7c79eb17151712fedddafcf1135c8a8f378bf#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 42-65) builds the EIP-712 digest with the holder's nonce, recovers the signer with OpenZeppelin ECDSA.recover (line 59) and requires it to equal the named owner (line 60) before _approve (line 64). ECDSA.recover calls ecrecover with all remaining gas (line 148) and reverts with ECDSAInvalidSignature() when it returns zero (lines 149 and 173). Under EIP-8151 ecrecover returns zero for a holder whose account has real code, so that holder's permits revert; an EIP-7702 delegation still recovers. approve (ERC20, lines 120-123) sets the allowance of msg.sender with no signature, so such a holder keeps the same act by a direct call. permit and approve are not gated by the pause, which is off at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and a holder whose code answers every call with the ERC-1271 magic value is refused by permit.
- Ruled out: a closed path: a permit signed by a fresh key for its own address succeeds in an eth_call at the block.
- Ruled out: an unused implementation: this address is not a proxy; its constructor minted the whole supply and set the owner, and totalSupply() is 1,000,000,000 PXT at the block.
- Ruled out: another signed function: the token's own source recovers no signature; only the inherited permit does.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
