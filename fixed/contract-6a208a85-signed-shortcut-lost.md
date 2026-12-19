---
id: contract-6a208a85-signed-shortcut-lost
format: 2
title: WETH10 holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a208a85b2fc07dfbeca925b26e4be492c542670'
  code: bytecode
  code_url: https://etherscan.io/address/0x6a208a85b2fc07dfbeca925b26e4be492c542670#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: symbol
  call: '0x6a208a85b2fc07dfbeca925b26e4be492c542670'
  fn: symbol()(string)
  is: WETH10
  says: the token's symbol is WETH10
  for:
  - what
- id: supply
  call: '0x6a208a85b2fc07dfbeca925b26e4be492c542670'
  fn: totalSupply()(uint256)
  is: 1000000000000000
  says: holders hold 0.001 WETH10 at this address
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6a208a85b2fc07dfbeca925b26e4be492c542670'
  is: 1000000000000000
  says: 'the address holds 0.001 ETH, the same as the token supply: the holders'' wrapped ETH'
  for:
  - whose
- id: permit-fn
  selector: '0x6a208a85b2fc07dfbeca925b26e4be492c542670'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - action
  - justification
  - what
- id: approve-fn
  selector: '0x6a208a85b2fc07dfbeca925b26e4be492c542670'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: invalid-permit
  bytecode: '0x6a208a85b2fc07dfbeca925b26e4be492c542670'
  has: 574554483a20696e76616c6964207065726d6974
  says: 'the code reverts with ''WETH: invalid permit'' when the recovered signer is not the holder'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6a208a85b2fc07dfbeca925b26e4be492c542670'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6a208a85b2fc07dfbeca925b26e4be492c542670'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6a208a85, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified copy of WETH10 (bytecode differs from the verified copies, which have their own cards).
    Permit recovers the holder with ecrecover, forwarding all gas, with no ERC-1271 path; approve by a direct call
    stays open. A migration notice (PQ-19, INFORMATIONAL, was LOW); a candidate on bytecode evidence. Refuter agreed;
    no corrections.'
- who: "reader-52"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit beside direct approve fits PQ-19; all checks ok: 0xd505accf and 0x095ea7b3 present, 'WETH: invalid permit' in bytecode, no 1271 selectors, supply/eth show use"
  claims: "c9949e472b77f8ce04483af5f56e9f36992e559f758fbc91fb5b1edd9578544f"
related: []
---

## What happens

This WETH10 token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x6a208a85b2fc07dfbeca925b26e4be492c542670#code) recovers the signer with ECDSA and reverts with "invalid permit" unless it is the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x6a208a85b2fc07dfbeca925b26e4be492c542670#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The code is unverified; read from the bytecode. permit (selector 0xd505accf) checks the deadline ('WETH: Expired permit'), builds the EIP-712 digest, calls the ecrecover precompile with STATICCALL forwarding all remaining gas (GAS before STATICCALL at byte 8,988), requires the recovered address to be non-zero and equal to the owner argument, else reverts 'WETH: invalid permit', then sets the allowance. approve (0x095ea7b3) sets the caller's allowance directly. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for it; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither the final (1626ba7e) nor the legacy (20c13b0b) isValidSignature selector is in the code.
- Ruled out: a fixed gas amount for the recovery: the only STATICCALL to the precompile is preceded by GAS, so it forwards all gas.
- Ruled out: another signed function: the bytecode holds one STATICCALL; the other calls are ETH transfers and flash-loan or transferAndCall callbacks.
- Ruled out: an unused address: totalSupply() is 1e15 and the address holds 0.001 ETH, so holders have wrapped ETH here; the verified WETH10 copies carry their own cards.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
