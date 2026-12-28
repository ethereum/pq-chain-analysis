---
id: mynbtoken-5bb0e775-signed-shortcut-lost
format: 2
title: MYNB holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses only the signed permit; a direct approve call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5bb0e775a8ee40f0b3a80ee2d9bef67a3bae71b0'
  name: MYNBToken
  code: verified
  code_url: https://etherscan.io/address/0x5bb0e775a8ee40f0b3a80ee2d9bef67a3bae71b0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to set any allowance they need with approve before moving their account to real code.
evidence_level: source
checks:
- id: name
  call: '0x5bb0e775a8ee40f0b3a80ee2d9bef67a3bae71b0'
  fn: name()(string)
  is: My Neobank Token
  says: the token's name is My Neobank Token
  for:
  - what
- id: supply
  call: '0x5bb0e775a8ee40f0b3a80ee2d9bef67a3bae71b0'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000000'
  says: 10 billion tokens (18 decimals) exist at the block
  for:
  - what
  - whose
- id: paused
  call: '0x5bb0e775a8ee40f0b3a80ee2d9bef67a3bae71b0'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: permit-override
  source: '0x5bb0e775a8ee40f0b3a80ee2d9bef67a3bae71b0'
  file: project/contracts/MYNBToken.sol
  lines:
  - 103
  - 109
  has: super.permit(account, spender, value, deadline, v, r, s);
  says: the token's permit applies the blacklist rules and then runs OpenZeppelin's ERC20Permit.permit
  for:
  - what
- id: permit-recover
  source: '0x5bb0e775a8ee40f0b3a80ee2d9bef67a3bae71b0'
  file: npm/@openzeppelin/contracts@5.6.1/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 59
  - 64
  has: if (signer != owner) {
  says: permit recovers the signer with ECDSA, reverts unless it equals the holder, then sets the allowance
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: ecrecover
  source: '0x5bb0e775a8ee40f0b3a80ee2d9bef67a3bae71b0'
  file: npm/@openzeppelin/contracts@5.6.1/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x5bb0e775a8ee40f0b3a80ee2d9bef67a3bae71b0'
  file: project/contracts/MYNBToken.sol
  lines:
  - 92
  - 96
  has: return super.approve(spender, value);
  says: approve sets the caller's own allowance with no signature, under the same blacklist rules as permit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x5bb0e775a8ee40f0b3a80ee2d9bef67a3bae71b0'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x5bb0e775a8ee40f0b3a80ee2d9bef67a3bae71b0'
  is: true
  says: a direct approve succeeds at the block with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x5bb0e775a8ee40f0b3a80ee2d9bef67a3bae71b0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x5bb0e775a8ee40f0b3a80ee2d9bef67a3bae71b0'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for an account with real code unless its own code vouched in that transaction; an
    EIP-7702 delegation still recovers
  for:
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
- who: r-5bb0e775, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MYNBToken: permit is ECDSA-only, approve stays open. PQ-19, INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ECDSA-only under the token's blacklist rules; approve stays open and neither path is paused: PQ-19, INFORMATIONAL."
  claims: "3cc65626e4c36b4e5246992f22b7d4fce8baf8ec8ceb5f959b066957867ee6c3"
related: []
---

## What happens

My Neobank Token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. Its 10 billion tokens exist and it is not paused at the block. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x5bb0e775a8ee40f0b3a80ee2d9bef67a3bae71b0#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x5bb0e775a8ee40f0b3a80ee2d9bef67a3bae71b0#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

MYNBToken.permit (MYNBToken.sol, lines 103-109) rejects a blacklisted holder or, for a non-zero value, a blacklisted spender, then calls ERC20Permit.permit (lines 42-65). That builds the EIP-712 digest from PERMIT_TYPEHASH, owner, spender, value, the holder's nonce and deadline, recovers the signer with ECDSA.recover (line 59), which calls the ecrecover precompile with all gas (ECDSA.sol line 190), and reverts unless the signer equals the owner (lines 60-62), then calls _approve. Under EIP-8151 a valid signature of an account whose address holds real code recovers nothing and permit reverts; an EIP-7702 delegation still recovers. Under the amended text the holder's wallet can vouch in the same transaction; any account may send permit, and a spender that sends it gains from it, so it can call the holder's wallet first. approve (MYNBToken.sol lines 92-96, ERC20.sol lines 120-123) sets the caller's own allowance with no signature, under the same blacklist rules as permit. Pause acts only on _update (ERC20Pausable line 30), so neither approve nor permit is paused. totalSupply is 1e28 (10 billion tokens, minted to the initial admin in the constructor) and paused() is false at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and permit never calls the owner's account.
- Ruled out: another signed function: the only recovery in the verified source is ECDSA.recover, reached only from permit; transfer, transferFrom, burn, blacklist and the role functions check no signature.
- Ruled out: a fixed gas amount on the recovery (a rated issue beside this notice): ECDSA.recover calls the ecrecover builtin, which forwards all gas, and the dossier holds no replay of a transaction at this address.
- Ruled out: a signature another party holds and the contract checks later: the permit is checked and used in the same call.
- Ruled out: a closed path: paused() is false, and pause does not reach approve or permit; the contract is not a proxy and has no upgrade function.
- Ruled out: copies: the dossier lists none; this card is about this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
