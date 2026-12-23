---
id: ena-9ba83357-signed-shortcut-lost
format: 2
title: Ena token has no supply; permit would stop for holders taking real code
status: confirmed
severity: INFORMATIONAL
justification: The token has no supply at the block; if minted, holders who move to real code lose only permit,
  never approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ba83357d961b1185d2f6e679e038e85044d37a4'
  name: Ena
  code: verified
  code_url: https://etherscan.io/address/0x9ba83357d961b1185d2f6e679e038e85044d37a4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders, once minting starts, to use approve when their account takes real code; permit stops.
evidence_level: source
checks:
- id: name
  call: '0x9ba83357d961b1185d2f6e679e038e85044d37a4'
  fn: name()(string)
  is: Ena
  says: the token's name is Ena
  for:
  - what
- id: symbol
  call: '0x9ba83357d961b1185d2f6e679e038e85044d37a4'
  fn: symbol()(string)
  is: ENA
  says: the token's symbol is ENA
  for:
  - what
- id: supply
  call: '0x9ba83357d961b1185d2f6e679e038e85044d37a4'
  fn: totalSupply()(uint256)
  is: 0
  says: the token's total supply is zero at the block
  for:
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x9ba83357d961b1185d2f6e679e038e85044d37a4'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: permit-fn
  selector: '0x9ba83357d961b1185d2f6e679e038e85044d37a4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x9ba83357d961b1185d2f6e679e038e85044d37a4'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x9ba83357d961b1185d2f6e679e038e85044d37a4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9ba83357d961b1185d2f6e679e038e85044d37a4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x9ba83357d961b1185d2f6e679e038e85044d37a4'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 49
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x9ba83357d961b1185d2f6e679e038e85044d37a4'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9ba83357d961b1185d2f6e679e038e85044d37a4'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x9ba83357d961b1185d2f6e679e038e85044d37a4'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 139
  - 141
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero result from ecrecover is treated as an invalid signature
  for:
  - what
- id: approve-body
  source: '0x9ba83357d961b1185d2f6e679e038e85044d37a4'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  line: 136
  has: function approve(address spender, uint256 amount)
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x9ba83357d961b1185d2f6e679e038e85044d37a4'
  file: src/Ena.sol
  line: 36
  has: function mint(address to, uint256 amount) public onlyRole(MINTER_ROLE)
  says: the contract has a role-gated mint function
  for:
  - action
  - justification
- id: contract-head
  source: '0x9ba83357d961b1185d2f6e679e038e85044d37a4'
  file: src/Ena.sol
  line: 11
  has: contract Ena is ERC20, ERC20Burnable, Pausable, AccessControl, ERC20Permit
  says: Ena inherits OpenZeppelin ERC20Permit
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
- who: r-9ba83357, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ena is a standalone OpenZeppelin 4.9 ERC20Permit token (not a proxy, no other address runs its
    code) with zero supply at the block. A live admin can grant MINTER_ROLE and mint, so the token is dormant rather
    than closed. Its permit recovers the signer with ECDSA and requires the holder, with no ERC-1271 path; a holder
    whose account takes real code loses permit while direct approve acts for msg.sender. Migration notice, PQ-19,
    INFORMATIONAL (the study''s LOW is replaced). The fix is a notice: use approve directly once the account takes
    real code. Corrections to the author''s draft: none; the refuter agreed without objection.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires the holder with no ERC-1271 path, approve acts for msg.sender, and the token is dormant with zero supply while a live admin can grant MINTER_ROLE."
  claims: "82c74ca83938cf89fc3ab0f1e61ccfb6ad2a16b48eb5a1795398b8d676197b11"
related: []
---

## What happens

The Ena token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. Its total supply is zero at the block. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve stays open by a direct call.

## Evidence

- [permit](https://etherscan.io/address/0x9ba83357d961b1185d2f6e679e038e85044d37a4#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x9ba83357d961b1185d2f6e679e038e85044d37a4#code) sets the caller's own allowance without a signature; totalSupply is 0 at the block.

## Reviewer notes

### Mechanism

Ena inherits OpenZeppelin 4.9 ERC20Permit (src/Ena.sol line 11). permit (ERC20Permit.sol lines 49-68) checks the deadline, builds the EIP-712 digest with the holder's next nonce, recovers the signer with ECDSA.recover (line 64) and requires it to equal the holder (line 65). ECDSA.tryRecover calls ecrecover (ECDSA.sol line 139) and treats a zero result as an invalid signature (lines 140-142), so under EIP-8151 a permit for a holder whose account has real code reverts. There is no ERC-1271 branch. approve (ERC20.sol lines 136-140) sets the caller's own allowance with no signature. Ena defines no other signature check: only pause, unpause, mint and the pause hook (Ena.sol lines 28-46). State at the block: totalSupply is 0 and paused() is false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither selector is in the code, and permit has no such branch.
- Ruled out: a rated issue: permit checks the signature in the same call that uses it, and ECDSA.recover calls ecrecover with all remaining gas; no fixed gas and no later re-check.
- Ruled out: another signed function left out of the card: no function in the source recovers a signature except permit and the ECDSA library it calls.
- Ruled out: a closed path: paused() is false at the block and neither permit nor approve is role-gated; the token is dormant only because totalSupply() is 0.
- Ruled out: an unused implementation: the contract is not a proxy or clone; it has its own state, name Ena and symbol ENA at this address, and no other address runs this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
