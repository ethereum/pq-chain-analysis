---
id: probecleantoken-1d29b4b8-signed-shortcut-lost
format: 2
title: PRBC holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d29b4b85d9373ab69de56c4ef9e490d6f00c158'
  name: ProbeCleanToken
  code: verified
  code_url: https://etherscan.io/address/0x1d29b4b85d9373ab69de56c4ef9e490d6f00c158#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x1d29b4b85d9373ab69de56c4ef9e490d6f00c158'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 59
  - 61
  has: if (signer != owner) {
  says: permit recovers the signer with ECDSA and reverts unless it is the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-fn
  selector: '0x1d29b4b85d9373ab69de56c4ef9e490d6f00c158'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x1d29b4b85d9373ab69de56c4ef9e490d6f00c158'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: approve-body
  source: '0x1d29b4b85d9373ab69de56c4ef9e490d6f00c158'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 122
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x1d29b4b85d9373ab69de56c4ef9e490d6f00c158'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1d29b4b85d9373ab69de56c4ef9e490d6f00c158'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x1d29b4b85d9373ab69de56c4ef9e490d6f00c158'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0x1d29b4b85d9373ab69de56c4ef9e490d6f00c158'
  fn: symbol()(string)
  is: PRBC
  says: the token's symbol is PRBC
  for:
  - what
- id: owner
  call: '0x1d29b4b85d9373ab69de56c4ef9e490d6f00c158'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: ownership is renounced at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1d29b4b8, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ProbeCleanToken (PRBC): standard OpenZeppelin ERC20Permit, which accepts only the holder''s ECDSA
    signature with no ERC-1271 path; a holder whose account takes real code loses permit, while approve still works.
    Re-rated LOW to INFORMATIONAL PQ-19. Owner renounced and not a proxy, so it cannot change; the source calls
    it a scanner probe token, but it has a 1e9 supply and is filed as an address in use. Refuter agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: OpenZeppelin permit recovers with ECDSA and requires the holder, no ERC-1271 selector, direct approve present, PRBC has supply. INFORMATIONAL PQ-19 fits."
  claims: "01de5897c0d1971f8e6a4af3100c915d9a3d2514cbaa4ef555aea50227bd0b28"
related: []
---

## What happens

The PRBC token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x1d29b4b85d9373ab69de56c4ef9e490d6f00c158#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x1d29b4b85d9373ab69de56c4ef9e490d6f00c158#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 42-65) builds the EIP-712 digest, recovers the signer with ECDSA.recover on line 59 and reverts unless it equals the holder (line 60) before setting the allowance. ECDSA.recover calls the ecrecover precompile (ECDSA.sol, line 148). approve (ERC20.sol, lines 120-122) sets the caller's own allowance. Neither isValidSignature selector is in the runtime code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with real code: neither selector 1626ba7e nor 20c13b0b is in the runtime code, and permit has no such branch.
- Ruled out: another signed function: ProbeCleanToken adds only burn, unguard and a transfer guard; permit is the only function that recovers a signature.
- Ruled out: an unused address: totalSupply() is 1,000,000,000 tokens at the block and the dossier counts 9 calls in the 90 days before it.
- Ruled out: an owner who could change the token: owner() is the zero address at the block (ownership renounced) and the code is not a proxy; nothing changes the permit path, which a notice does not need.
- Ruled out: a break with nobody migrating: permit forwards all gas to the recovery through Solidity's ecrecover, no fixed gas amount; the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
