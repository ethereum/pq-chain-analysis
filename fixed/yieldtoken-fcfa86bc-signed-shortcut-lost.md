---
id: yieldtoken-fcfa86bc-signed-shortcut-lost
format: 2
title: Napier rETH yield token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed permit path, and only by moving its account to real code; approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfcfa86bcb26549b5d2dd349fb255d57b0158038a'
  name: YieldToken
  project: napier-finance
  code: verified
  code_url: https://etherscan.io/address/0xfcfa86bcb26549b5d2dd349fb255d57b0158038a#code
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
- id: permit-fn
  source: '0xfcfa86bcb26549b5d2dd349fb255d57b0158038a'
  file: ERC20Permit.sol
  lines:
  - 49
  - 57
  has: function permit(
  says: the token has EIP-2612 permit beside the direct approve
  for:
  - what
- id: deadline
  source: '0xfcfa86bcb26549b5d2dd349fb255d57b0158038a'
  file: ERC20Permit.sol
  line: 58
  has: require(block.timestamp <= deadline
  says: permit reverts only past its signed deadline, with no pause or flag
  for:
  - what
- id: ecdsa-recover
  source: '0xfcfa86bcb26549b5d2dd349fb255d57b0158038a'
  file: ERC20Permit.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signature's signer with ECDSA
  for:
  - evidence-1
- id: precompile
  source: '0xfcfa86bcb26549b5d2dd349fb255d57b0158038a'
  file: ECDSA.sol
  lines:
  - 139
  - 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile; an empty answer reverts as an invalid signature
  for:
  - justification
  - what
- id: compare
  source: '0xfcfa86bcb26549b5d2dd349fb255d57b0158038a'
  file: ERC20Permit.sol
  line: 65
  has: require(signer == owner
  says: the recovered address must equal the holder named in the call, else permit reverts
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xfcfa86bcb26549b5d2dd349fb255d57b0158038a'
  file: ERC20.sol
  lines:
  - 136
  - 140
  has: function approve(
  says: a holder sets its own allowance by a direct approve call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0xfcfa86bcb26549b5d2dd349fb255d57b0158038a'
  file: YieldToken.sol
  lines:
  - 77
  - 81
  has: return super.transfer(to, amount);
  says: holders move their own balances by direct calls
  for:
  - whose
- id: supply
  call: '0xfcfa86bcb26549b5d2dd349fb255d57b0158038a'
  fn: totalSupply()(uint256)
  is: '101897553186556815330'
  says: the token has holders at the block
  for:
  - what
  - whose
- id: no-zero-holder
  call: '0xfcfa86bcb26549b5d2dd349fb255d57b0158038a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '0'
  says: none of the supply sits at the zero address
  for:
  - whose
- id: maturity
  call: '0xfcfa86bcb26549b5d2dd349fb255d57b0158038a'
  fn: maturity()(uint256)
  is: '1735541589'
  says: the token matured at 1735541589, 30 December 2024, before the block
  for:
  - what
- id: tranche
  call: '0xfcfa86bcb26549b5d2dd349fb255d57b0158038a'
  fn: tranche()(address)
  is: '0x79a5856906BDbf4e35e108E5F396b6B117204857'
  says: the tranche that mints and burns this token is set
  for:
  - notes
- id: napier-name
  call: '0xfcfa86bcb26549b5d2dd349fb255d57b0158038a'
  fn: name()(string)
  is: Napier Yield Token Napier rETH Adapter@30-12-2024
  says: on chain the token names itself a Napier yield token of the rETH adapter
  for:
  - project
  - what
- id: no-1271
  selector: '0xfcfa86bcb26549b5d2dd349fb255d57b0158038a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder's account through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfcfa86bcb26549b5d2dd349fb255d57b0158038a'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature(bytes,bytes) selector is not in the code either
  for:
  - notes
- id: no-upgrade
  selector: '0xfcfa86bcb26549b5d2dd349fb255d57b0158038a'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgrade function
  for:
  - what
- id: no-owner
  selector: '0xfcfa86bcb26549b5d2dd349fb255d57b0158038a'
  fn: owner()
  absent: true
  says: the token has no owner
  for:
  - what
- id: napier-src
  source: '0xfcfa86bcb26549b5d2dd349fb255d57b0158038a'
  file: YieldToken.sol
  line: 46
  has: ERC20("Napier Yield Token", "eYT") ERC20Permit("Napier Yield Token")
  says: the verified constructor names the token a Napier yield token
  for: [project]
- id: eip-ref
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns nothing from a recovery whose recovered account holds real code, and still recovers an
    EIP-7702 delegation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fcfa86bc, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A Napier YieldToken (YT-erETH@30-12-2024) running the same source as the removed 0xb178026c with
    different baked immutables: permit recovers the holder ECDSA signature and requires it to equal the holder,
    with no ERC-1271 path, no owner and no upgrade, beside a direct approve that needs no signature. The series
    is past maturity (2024-12-30) but the supply (101,897,553,186,556,815,330 base units, none at the zero address)
    is still held and permit answers at the block, guarded only by its deadline. PQ-19, INFORMATIONAL: a holder
    whose account takes real code loses permit, approve keeps working, nothing is locked. No correction; the refuter
    agreed and re-ran the deciding reads itself.'
- who: "reader-91"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999: permit (OpenZeppelin 4.9.3 ERC20Permit in the verified source) requires the signed deadline, recovers with the ecrecover precompile at full gas and requires the recovered address to equal the holder, with neither isValidSignature selector, no owner and no upgrade path, while approve sets the caller's own allowance with no signature; the supply (101,897,553,186,556,815,330 wei, none at the zero address) is held past the 30 December 2024 maturity, which permit does not check. PQ-19 fits by the decision order (a signed shortcut beside a direct same-act call) and the holder loses only by moving its own account to real code, so migration-notice INFORMATIONAL is right. Nothing voids it: no other card covers this contract, the refuter's independent reads match, and the one skip is a written-record EIP reference, which does not back a chain claim."
  claims: "ddc3f83bb746829ebd4f81737cf387f88db474f299fae9135a3aa9b461556fad"
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, claude"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Project napier-finance is named by the verified source and on-chain name 'Napier Yield Token'; permit's ecrecover/owner check, EIP-8151 reference and direct approve path all hold."
  claims: "ddc3f83bb746829ebd4f81737cf387f88db474f299fae9135a3aa9b461556fad"
related: []
---

## What happens

This Napier yield token (matured 30 December 2024) lets a holder approve a spender by signed permit or by direct approve call. Permit is live: only its deadline guards it, and nobody can change the code. A holder whose account takes real code loses permit; an EIP-7702 delegation still works.

## Evidence

- [permit](https://etherscan.io/address/0xfcfa86bcb26549b5d2dd349fb255d57b0158038a#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xfcfa86bcb26549b5d2dd349fb255d57b0158038a#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

YieldToken (src/YieldToken.sol) is BaseToken = OpenZeppelin 4.9.3 ERC20Permit, deployed by Napier's Tranche factory with baked immutables: tranche 0x79a5856906BDbf4e35e108E5F396b6B117204857, underlying WETH 0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2, target the rETH adapter 0x4ab76d0676e38315787F4c63406546E4B6039584, maturity 1735541589. permit (ERC20Permit.sol lines 49-68) requires block.timestamp <= deadline (line 58), hashes the typed data, recovers with ECDSA (line 64), which calls the ecrecover precompile with all remaining gas (ECDSA.sol line 139) and reverts on an empty answer (lines 140-142), then requires the recovered address to equal the owner argument (line 65) before _approve (line 67). There is no ERC-1271 branch anywhere: neither isValidSignature selector is in the 9,603-byte code. Under EIP-8151 a recovered account with real code makes the precompile return nothing, so permit reverts for a holder whose account has real code; an EIP-7702 delegation still recovers. The same act stays open: approve (ERC20.sol lines 136-140) sets the caller's own allowance with no signature, and transfer and transferFrom (YieldToken.sol lines 77-81 and 89-93) move balances, calling the tranche's updateUnclaimedYield first; mint and burn belong to the tranche alone. No owner and no upgrade path: the code cannot change.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector is in the code, and permit has no such branch (ERC20Permit.sol lines 49-68).
- Ruled out: a pause or owner that closes permit: only the deadline guards it; the token has no owner() and no upgrade function, so the code cannot change.
- Ruled out: an unused address: totalSupply() is 101,897,553,186,556,815,330 base units at the block and none of it sits at the zero address, so holders hold it.
- Ruled out: a fixed gas amount for the precompile: the recovery is Solidity's ecrecover, which forwards all remaining gas (ECDSA.sol line 139), so nothing fails under the change with nobody migrating.
- Ruled out: a second signed shortcut: permit is the only signature check in the verified source of the whole 9,603-byte runtime; no EIP-3009 or signed-order entry exists.
- Ruled out: another copy's state standing for this one: every check here is this address's own at the pinned block; the filed card for 0x9d0198d1c5f598c5e4378a952c2292ae47aa9bc5 is a different compilation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
