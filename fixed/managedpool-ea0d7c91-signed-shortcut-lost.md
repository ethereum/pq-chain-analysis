---
id: managedpool-ea0d7c91-signed-shortcut-lost
format: 2
title: EXP10 pool token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea0d7c91cab95bd9eefcca27ce610662cbb62be9'
  name: ManagedPool
  code: verified
  code_url: https://etherscan.io/address/0xea0d7c91cab95bd9eefcca27ce610662cbb62be9#code
  copies: 4
  family: cd4b726fc3b3a893907588a6dde7a460
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 22
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0xea0d7c91cab95bd9eefcca27ce610662cbb62be9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xea0d7c91cab95bd9eefcca27ce610662cbb62be9'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: typehash
  bytecode: '0xea0d7c91cab95bd9eefcca27ce610662cbb62be9'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit typehash
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0xea0d7c91cab95bd9eefcca27ce610662cbb62be9'
  has: 6000600182888888604051600081526020016040526040516113ed94939291906159fc565b6020604051602081039080840390855afa
  says: permit calls the ecrecover precompile (address 1) with the digest, v, r and s, passing all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  bytecode: '0xea0d7c91cab95bd9eefcca27ce610662cbb62be9'
  has: 6001600160a01b0382161580159061144957508b6001600160a01b0316826001600160a01b0316145b6101f8611ba856
  says: the recovered address must be non-zero and equal the owner argument, else the call reverts with error 0x1f8
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xea0d7c91cab95bd9eefcca27ce610662cbb62be9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xea0d7c91cab95bd9eefcca27ce610662cbb62be9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xea0d7c91cab95bd9eefcca27ce610662cbb62be9'
  fn: totalSupply()(uint256)
  is: '757706659707461273184'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: swaps
  call: '0xea0d7c91cab95bd9eefcca27ce610662cbb62be9'
  fn: getSwapEnabled()(bool)
  is: 'true'
  says: swaps are enabled at the block
  for:
  - notes
- id: paused
  call: '0xea0d7c91cab95bd9eefcca27ce610662cbb62be9'
  fn: getPausedState()(bool,uint256,uint256)
  is:
  - false
  - 1687201475
  - 1689793475
  says: the pool is not paused and its pause window ended at 1689793475
  for:
  - notes
- id: symbol
  call: '0xea0d7c91cab95bd9eefcca27ce610662cbb62be9'
  fn: symbol()(string)
  is: EXP10
  says: the token's symbol is EXP10
  for:
  - what
- id: name-src
  source: '0xea0d7c91cab95bd9eefcca27ce610662cbb62be9'
  file: contracts/smart/ManagedPool.sol
  line: 50
  has: contract ManagedPool is BaseWeightedPool
  says: the verified source names the contract ManagedPool
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ea0d7c91, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts: the card shows ''Code: verified'', but the code at this address is not verified (dossier
    verified=false, no source); contract.code should be ''bytecode'', linking the Etherscan bytecode page (the card
    was edited after this answer)'
- who: reader-61, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EXP10 Balancer ManagedPool token: permit is ECDSA only (error 0x1f8), no ERC-1271; approve stays
    open; pool in use (757.7 supply, swaps on). INFORMATIONAL PQ-19, candidate from bytecode reading. The refuter
    objected that the header says code verified while the dossier says unverified; the reader checked that the repo''s
    own lookup (Sourcify, then Blockscout) finds it verified as ManagedPool, so the header stands, and corrected
    the mechanism note. After verify_card, the reader set the name to ManagedPool with a source check of ManagedPool.sol
    line 50.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover signer == owner with no ERC-1271 (ERC20Permit.sol:53-54, bytecode checks pass); approve stays open (ERC20.sol:135); supply 757.7 shows use"
  claims: "e74c91019d74e1d8acf2739f8d03538657dfc8b14bef9df25ba458cf61f70c90"
related: []
---

## What happens

The EXP10 pool token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xea0d7c91cab95bd9eefcca27ce610662cbb62be9#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xea0d7c91cab95bd9eefcca27ce610662cbb62be9#code) is in the code beside permit, so a holder can still set an allowance by calling it directly.

## Reviewer notes

### Mechanism

The code is verified as Balancer's ManagedPool on Sourcify or Blockscout, not on Etherscan; this reading is from the bytecode. permit (selector 0xd505accf) reads the holder's nonce from mapping slot 6, hashes the EIP-2612 Permit typehash (0x6e71edae…) with the arguments, builds the EIP-712 digest, then STATICCALLs the ecrecover precompile (address 1) with all remaining gas (offsets 0x13c9-0x13fe). It then requires the recovered address to be non-zero and equal to the owner argument (offsets 0x1421-0x1448), else reverts with Balancer-style error code 0x1f8 (INVALID_SIGNATURE), and goes on to bump the nonce and set the allowance. Neither ERC-1271 selector is in the code, so a holder with real code is never asked. approve (0x095ea7b3) is in the dispatcher for a direct allowance. The pool reports getVault() = 0xBA12222222228d8Ba445958a75a0704d566BF2C8, swaps enabled, LP allowlist on, and a pause window that ended in July 2023 with the pool unpaused; it has a supply of about 757.7 pool tokens, so it is in use.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile passes GAS (all remaining gas), so the higher recovery price breaks nothing by itself.
- Ruled out: an unused address: totalSupply() is 757,706,659,707,461,273,184 base units and getSwapEnabled() is true at the block.
- Ruled out: a second recovery in this code: the scanner counts one ecrecover call, the one in permit; signed relayer approvals for the pool's users live in the vault, not here.
- Ruled out: a paused pool: getPausedState() returns false, with the pause window ended at 1689793475.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
