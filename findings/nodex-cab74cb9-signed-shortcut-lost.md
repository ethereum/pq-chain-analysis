---
id: nodex-cab74cb9-signed-shortcut-lost
format: 2
title: NodeX holders whose accounts take real code lose signed permits
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcab74cb95fb8b1cb6d4356770ad3c610c9d2f9f9'
  name: NodeX
  code: verified
  code_url: https://etherscan.io/address/0xcab74cb95fb8b1cb6d4356770ad3c610c9d2f9f9#code
  copies: 2
  family: 1b2a22873c0e0c5a6bd4db2027a7a697
  upgradeable: 'no'
  admin: '0x32ff7648863ee606044500000d51dd5887d69ea5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0xcab74cb95fb8b1cb6d4356770ad3c610c9d2f9f9'
  fn: name()(string)
  is: NodeX
  says: the token names itself NodeX
  for:
  - what
- id: permit-recover
  source: '0xcab74cb95fb8b1cb6d4356770ad3c610c9d2f9f9'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the holder's EIP-712 message with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xcab74cb95fb8b1cb6d4356770ad3c610c9d2f9f9'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 62
  - 66
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer is the holder, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xcab74cb95fb8b1cb6d4356770ad3c610c9d2f9f9'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 143
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271-final
  bytecode: '0xcab74cb95fb8b1cb6d4356770ad3c610c9d2f9f9'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is not in the code
  for:
  - what
- id: no1271-legacy
  bytecode: '0xcab74cb95fb8b1cb6d4356770ad3c610c9d2f9f9'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature(bytes,bytes) selector
  for:
  - what
- id: supply
  call: '0xcab74cb95fb8b1cb6d4356770ad3c610c9d2f9f9'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: 1,000,000 NODEX exist
  for:
  - what
- id: owner
  call: '0xcab74cb95fb8b1cb6d4356770ad3c610c9d2f9f9'
  fn: owner()(address)
  is: '0x32ff7648863ee606044500000d51dd5887d69ea5'
  says: the token's owner
  for:
  - what
- id: owner-bal
  call: '0xcab74cb95fb8b1cb6d4356770ad3c610c9d2f9f9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x32ff7648863ee606044500000d51dd5887d69ea5'
  is: '0'
  says: the owner holds no NODEX
  for:
  - what
- id: pair-bal
  call: '0xcab74cb95fb8b1cb6d4356770ad3c610c9d2f9f9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8f2092367098d051af0c3bcc5150a2bda85d97aa'
  is: '12728687585852739912152'
  says: the Uniswap V2 NODEX/WETH pair holds about 12,729 NODEX
  for:
  - notes
- id: self-bal
  call: '0xcab74cb95fb8b1cb6d4356770ad3c610c9d2f9f9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcab74cb95fb8b1cb6d4356770ad3c610c9d2f9f9'
  is: '7313830434727129764'
  says: the token contract holds about 7.31 NODEX of its own
  for:
  - notes
- id: owner-nonce
  nonce: '0x32ff7648863ee606044500000d51dd5887d69ea5'
  is: 38
  says: the owner is an account that has sent 38 transactions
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
- who: r-cab74cb9, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-122, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice, INFORMATIONAL (study had LOW): NodeX OZ v5 permit ECDSA-only, approve is the
    direct twin; 1,000,000 NODEX with real EOA holders; owner live. Refuter agrees.'
- who: "reader-122"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: permit (ERC20Permit.sol:61-66) needs ECDSA.recover == owner with no ERC-1271 selector in bytecode, while approve (ERC20.sol:136-143) is the direct twin: PQ-19. Supply, owner and balances match the node."
  claims: "7ad01c8d2e8319e5a96c5857d608bbe231a7de2efd3d1f4ea8b75bec8afbaf36"
related: []
---

## What happens

The NodeX token lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call; permit never asks the holder's account. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its 1,000,000 NODEX are minted; its owner holds none.

## Evidence

- [permit](https://etherscan.io/address/0xcab74cb95fb8b1cb6d4356770ad3c610c9d2f9f9#code) recovers the signer with ECDSA and reverts unless it equals the holder, then sets the allowance.
- [approve](https://etherscan.io/address/0xcab74cb95fb8b1cb6d4356770ad3c610c9d2f9f9#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

NodeX (contracts/token/RoyaltyToken.sol) is an OpenZeppelin v5 ERC20 + ERC20Permit + Ownable token. permit (ERC20Permit.sol 44-67) checks the deadline, builds the EIP-712 hash with the holder's nonce, recovers the signer with ECDSA.recover (plain ecrecover, all gas) and reverts unless it equals owner, then calls _approve. There is no ERC-1271 branch. Under EIP-8151 a holder whose account has real code recovers to zero and permit reverts; a 7702 delegation still recovers. approve (ERC20.sol 136-143) sets msg.sender's allowance directly, so the holder keeps the same act. The token's own source adds no other signed function: its owner functions set fees, exemptions, pairs, trading and the marketing wallet, none with a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither 1626ba7e nor 20c13b0b is in the runtime code.
- Ruled out: a fixed gas amount: OZ v5 ECDSA.recover uses the ecrecover builtin, which forwards all gas.
- Ruled out: a signature rechecked later: permit sets the allowance in the same call that checks it.
- Ruled out: other signed paths in NodeX's own source (RoyaltyToken.sol): none; makeVolume and the owner functions take no signature.
- Ruled out: an implementation behind a proxy: it is a plain token, not upgradeable, with a minted supply of 1,000,000 NODEX; its Uniswap V2 pair with WETH holds about 12,729 NODEX at the block. Another address reported to run the same code is not named in the dossier and is not covered by this card.
- Ruled out: funds held: value is 0 USD; the contract holds about 7.31 NODEX of its own token (fees), which are unpriced and not counted.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
