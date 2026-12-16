---
id: yieldtoken-4d605651-signed-shortcut-lost
format: 2
title: Napier yield token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4d6056514aa65223b92e61b018404dbf52d4dabd'
  name: YieldToken
  project: napier-finance
  code: verified
  code_url: https://etherscan.io/address/0x4d6056514aa65223b92e61b018404dbf52d4dabd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0x4d6056514aa65223b92e61b018404dbf52d4dabd'
  fn: name()(string)
  is: Napier Yield Token Napier FrxETH Adapter@30-12-2024
  says: on chain the token names itself a Napier yield token
  for:
  - project
  - what
- id: napier-src
  source: '0x4d6056514aa65223b92e61b018404dbf52d4dabd'
  file: src/YieldToken.sol
  line: 101
  has: 'Napier Yield Token '
  says: the verified source builds the token name with the Napier prefix
  for: [project]
- id: permit-body
  source: '0x4d6056514aa65223b92e61b018404dbf52d4dabd'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 49
  - 68
  has: function permit(
  says: 'permit''s whole body: deadline check, EIP-712 digest, ECDSA recover, signer must equal the holder, then
    the allowance'
  for:
  - what
- id: deadline
  source: '0x4d6056514aa65223b92e61b018404dbf52d4dabd'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 58
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit reverts only past the signed deadline, with no pause or flag
  for:
  - what
- id: ecrecover
  source: '0x4d6056514aa65223b92e61b018404dbf52d4dabd'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with the ecrecover precompile, giving it all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x4d6056514aa65223b92e61b018404dbf52d4dabd'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder, else permit reverts
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x4d6056514aa65223b92e61b018404dbf52d4dabd'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 136
  - 140
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x4d6056514aa65223b92e61b018404dbf52d4dabd'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an account through the final ERC-1271 selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x4d6056514aa65223b92e61b018404dbf52d4dabd'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature(bytes,bytes) selector is not in the code
  for:
  - evidence-1
- id: no-owner
  selector: '0x4d6056514aa65223b92e61b018404dbf52d4dabd'
  fn: owner()
  absent: true
  says: the token has no owner
  for:
  - what
- id: no-upgrade
  selector: '0x4d6056514aa65223b92e61b018404dbf52d4dabd'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgrade function
  for:
  - what
- id: supply
  call: '0x4d6056514aa65223b92e61b018404dbf52d4dabd'
  fn: totalSupply()(uint256)
  is: '113968390746962080045'
  says: holders hold yield tokens at the block
  for:
  - what
  - whose
- id: zero
  call: '0x4d6056514aa65223b92e61b018404dbf52d4dabd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '0'
  says: none of the supply sits at the zero address, so holders hold it
  for:
  - what
  - whose
- id: maturity
  call: '0x4d6056514aa65223b92e61b018404dbf52d4dabd'
  fn: maturity()(uint256)
  is: '1735541589'
  says: maturity is 30 December 2024 UTC, past at the block
  for:
  - what
- id: permit-call
  call: '0x4d6056514aa65223b92e61b018404dbf52d4dabd'
  data: '0xd505accf000000000000000000000000553401bfca735f62fe5cee82f59470302e1e1bba000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b89a93daefa69778b1da0c5f4a7cc91e99721ffec0dd5f4ed98822dd3e9c93cb4601f70fcd13392f9276b56947fea88b708579383c32ff2f61a50636988379add'
  is: 0x
  says: a fresh key without code signs a permit that the token accepts at the block
  for:
  - what
- id: tranche
  call: '0x4d6056514aa65223b92e61b018404dbf52d4dabd'
  fn: tranche()(address)
  is: '0x6fd9581e71786a4fe3f533b3c64c896c6c186231'
  says: the tranche that mints and burns this token, read at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-4d605651, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A Napier YieldToken (YT-eFrxETH@30-12-2024) running the same source as the removed 0xb178026c with
    different baked immutables: permit recovers the holder ECDSA signature and requires it to equal the holder,
    with no ERC-1271 path, no owner and no upgrade, beside a direct approve that needs no signature. The series
    is past maturity but the supply (113,968,390,746,962,080,045 base units, none at the zero address) is still
    held, and a fresh permit executed at the block, guarded only by its deadline. PQ-19, INFORMATIONAL: a holder
    whose account takes real code loses permit, approve keeps working, nothing is locked. No correction; the refuter
    agreed and re-ran the deciding reads itself.'
- who: "reader-91"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999: permit's whole body recovers the holder's signature with the ecrecover precompile and requires it to equal the holder, guarded only by the signed deadline, with neither isValidSignature selector, no owner and no upgrade function in the verified code, while approve sets the caller's own allowance with no signature; the supply (113,968,390,746,962,080,045 wei, none at the zero address) is held past the series' December 2024 maturity, which permit does not check. PQ-19 fits by the decision order (a signed shortcut beside a direct same-act call) and the holder loses only by moving its own account to real code, so migration-notice INFORMATIONAL is right. Nothing voids it: no other card covers this contract, the refuter's independent execution of a fresh permit, a flipped-v revert and a direct approve matches the card, and the node answers matched every check."
  claims: "9917bb907cac9622cb407c1fb5f8435beaf8fd6a278f3cc191284f8893ed3627"
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, claude"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Project napier-finance is named by the verified source and on-chain name 'Napier Yield Token'; the permit body, fresh permit call, deadline-only guard and direct approve path all hold."
  claims: "9917bb907cac9622cb407c1fb5f8435beaf8fd6a278f3cc191284f8893ed3627"
related: []
---

## What happens

This Napier yield token lets a holder approve a spender by signed permit or direct approve. Permit is live at the block, past its 2024 maturity: its only guard is the deadline, and no owner or upgrade exists. A holder whose account takes real code loses permit; an EIP-7702 delegation still works.

## Evidence

- [permit](https://etherscan.io/address/0x4d6056514aa65223b92e61b018404dbf52d4dabd#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x4d6056514aa65223b92e61b018404dbf52d4dabd#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 49-68) reverts past the signed deadline (line 58), builds the EIP-712 digest from the domain fixed at construction (lines 60-62) and recovers the signer with the ecrecover precompile (line 64; ECDSA.sol, line 139), which receives all remaining gas; require(signer == owner) (line 65) must pass before the holder's allowance is set (line 67). The nonce (lines 73-75, 90-94) is the holder's own. No branch asks the holder's account through ERC-1271. approve (ERC20.sol, lines 136-140) sets the caller's own allowance with no signature. The token is a standalone deployment: its tranche (0x6fD9581e71786A4fE3F533b3c64c896c6C186231, read at the block) mints and burns and is the only other contract the token calls, and it is not involved in permit; there is no owner() and no upgrade function. Under EIP-8151 the precompile returns nothing for an account with real code, so recover reverts and permit fails; an account that holds an EIP-7702 delegation still recovers. The maturity (1735541589, 30 December 2024 UTC) is past at the block, but permit has no maturity guard.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither the final nor the legacy isValidSignature selector is in the runtime code, and permit has no such branch (lines 49-68).
- Ruled out: an owner, pause or upgrade that could change or close permit: owner() is absent, no upgrade selector exists, and the token is not a proxy; the only guard in permit is the deadline (lines 49-68).
- Ruled out: an unused or empty address: totalSupply() is 113968390746962080045 base units at the block and balanceOf(zero) is 0, so holders hold the supply; the removed copy 0xb178026c5552dacb2ad320851af2e04b0ceb8e60 (supply 0 at the block) is a different deployment.
- Ruled out: a fixed gas amount for the recovery: the Solidity ecrecover builtin forwards all remaining gas (ECDSA.sol, line 139).
- Ruled out: another signed shortcut beside permit: the only recovery in the verified source is permit's (ERC20Permit.sol, line 64); mint, burn and the tranche calls are direct functions gated by the tranche address, not signatures.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
