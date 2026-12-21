---
id: contract-2ef928dd-signed-shortcut-lost
format: 2
title: Pool share holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ef928dd5ae418191f7545a02dfe55dcbc22cbab'
  code: bytecode
  code_url: https://etherscan.io/address/0x2ef928dd5ae418191f7545a02dfe55dcbc22cbab#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 184
  basis: held
activity:
  txs_90d: 20
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0x2ef928dd5ae418191f7545a02dfe55dcbc22cbab'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x2ef928dd5ae418191f7545a02dfe55dcbc22cbab'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  bytecode: '0x2ef928dd5ae418191f7545a02dfe55dcbc22cbab'
  has: 600060018286868660405160008152602001604052604051611983949392919061307e565b6020604051602081039080840390855afa1580156119a5573d6000803e3d6000fd5b50506040517fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0015191505073ffffffffffffffffffffffffffffffffffffffff811615801590611a2057508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b611a5657
  says: permit gives ecrecover all remaining gas and goes on only if the result is non-zero and equals the owner
    argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-error
  bytecode: '0x2ef928dd5ae418191f7545a02dfe55dcbc22cbab'
  has: 45524332303a20494e56414c49445f5349474e4154555245
  says: 'the revert reason of a failed match is ''ERC20: INVALID_SIGNATURE'''
  for:
  - evidence-1
  - what
- id: permit-tail
  bytecode: '0x2ef928dd5ae418191f7545a02dfe55dcbc22cbab'
  has: 5b611a6189898961216856
  says: after the match, permit jumps to the internal allowance setter at 0x2168 with owner, spender and value
  for:
  - evidence-2
- id: approve-body
  bytecode: '0x2ef928dd5ae418191f7545a02dfe55dcbc22cbab'
  has: 6000610c8133848461216856
  says: approve jumps to the same allowance setter at 0x2168 with the caller as owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-allowance
  bytecode: '0x2ef928dd5ae418191f7545a02dfe55dcbc22cbab'
  has: 5b73ffffffffffffffffffffffffffffffffffffffff80841660008181526002602090815260408083209487168084529490915290819020849055517f8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925
  says: the setter at 0x2168 writes allowance[owner][spender] in mapping slot 2 and emits Approval
  for:
  - evidence-2
- id: approve-call
  call: '0x2ef928dd5ae418191f7545a02dfe55dcbc22cbab'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: a direct approve by any account succeeds without a signature
  for:
  - action
  - evidence-2
- id: no-1271
  bytecode: '0x2ef928dd5ae418191f7545a02dfe55dcbc22cbab'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2ef928dd5ae418191f7545a02dfe55dcbc22cbab'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: token0
  call: '0x2ef928dd5ae418191f7545a02dfe55dcbc22cbab'
  fn: token0()(address)
  is: '0x0D3BF70123D8F85c5e405Df5990ed9D93Eec6FA9'
  says: the pool's first token
  for:
  - what
- id: token0-symbol
  call: '0x0d3bf70123d8f85c5e405df5990ed9d93eec6fa9'
  fn: symbol()(string)
  is: VCP
  says: the first token's symbol is VCP
  for:
  - what
- id: token1
  call: '0x2ef928dd5ae418191f7545a02dfe55dcbc22cbab'
  fn: token1()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the pool's second token is WETH
  for:
  - what
- id: supply
  call: '0x2ef928dd5ae418191f7545a02dfe55dcbc22cbab'
  fn: totalSupply()(uint256)
  is: 31622776601683793319
  says: the share token has a supply at this address
  for:
  - what
- id: burnt
  call: '0x2ef928dd5ae418191f7545a02dfe55dcbc22cbab'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: only the 1,000 locked base units sit at the zero address
  for:
  - notes
- id: swaps
  logs: '0x2ef928dd5ae418191f7545a02dfe55dcbc22cbab'
  topic: '0xd78ad95fa46c994b6551d0da85fc275fe613ce37657fb8d5e3d130840159d822'
  from: 26414900
  to: 26415391
  min: 1
  says: the pool emitted Swap events in November 2026
  for:
  - notes
- id: no-proxy
  storage: '0x2ef928dd5ae418191f7545a02dfe55dcbc22cbab'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2ef928dd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified VCP/WETH V2-style pool token, live: permit gives ecrecover all remaining gas and accepts
    only a non-zero result equal to the owner, no ERC-1271; approve sets the same allowance directly. INFORMATIONAL
    PQ-19 notice; candidate because judged from bytecode; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: valid permit succeeds at the block, owner mismatch reverts INVALID_SIGNATURE; the precompile call is the only one in the code and approve writes via the same setter 0x2168"
  claims: "ba53bd5f4bedd7b84f01f52609a2060e1eec6a505474504fb0e533274d25b081"
related: []
---

## What happens

This VCP/WETH pool's share token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and so does approve.

## Evidence

- [permit](https://etherscan.io/address/0x2ef928dd5ae418191f7545a02dfe55dcbc22cbab#code) calls ecrecover with all gas and reverts unless the result is the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x2ef928dd5ae418191f7545a02dfe55dcbc22cbab#code) sets the caller's own allowance, by the same step permit ends with, without a signature.

## Reviewer notes

### Mechanism

Unverified code; read from the disassembly at the block. permit (selector 0xd505accf, body at 0x186b) checks the deadline against the block time, increments the holder's nonce, hashes the permit with the stored domain separator, and calls the ecrecover precompile with all remaining gas (0x1993: GAS STATICCALL). It reverts with 'ERC20: INVALID_SIGNATURE' unless the recovered address is non-zero and equals the owner argument (0x19e6-0x1a24), then jumps to the internal allowance setter at 0x2168 with owner, spender and value. approve (selector 0x095ea7b3, body at 0x0c74) jumps to the same setter with CALLER as owner. The setter writes allowance[owner][spender] (mapping slot 2) and emits Approval. Under EIP-8151 the precompile returns no address for an owner whose account has real code, so permit reverts for it; an EIP-7702 delegated account still recovers. The deadline is the only other guard on the path; nothing pauses permit. The pool's other functions (mint, burn, swap, skim, sync) take no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, and the permit body calls only the precompile.
- Ruled out: a failure with nobody migrating: the recovery gets all remaining gas (GAS STATICCALL), not a fixed amount.
- Ruled out: a retired or unused copy: the pool emitted Swap events in blocks 26,414,900 to 26,415,391, totalSupply() is 31,622,776,601,683,793,319 and only 1,000 base units sit at the zero address; it is not a proxy (EIP-1967 implementation slot empty).
- Ruled out: another signed function: the scan counts one recovery in this code, and the disassembly shows one call to the precompile, inside permit.

### Questions

- Who holds the pool's shares (31.62 tokens minted at creation; the Mint and Transfer logs of the pair's first block)? Until that is read, whose money the 184 USD of reserves is stays open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
