---
id: contract-34f24561-signed-shortcut-lost
format: 2
title: GENE/USDT pair LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x34f24561936f1a64c397a999e0998cda87ca5a3c'
  code: bytecode
  code_url: https://etherscan.io/address/0x34f24561936f1a64c397a999e0998cda87ca5a3c#code
  copies: 4
  family: c575a77d1ce99780ce839f207aed0ffc
  upgradeable: 'no'
value:
  usd: 187
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell LP holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0x34f24561936f1a64c397a999e0998cda87ca5a3c'
  has: 73ffffffffffffffffffffffffffffffffffffffff811615801590611fbb57508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b612026
  says: permit goes on only if the recovered address is not zero and equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0x34f24561936f1a64c397a999e0998cda87ca5a3c'
  has: 855afa158015611f40573d6000803e3d6000fd
  says: permit's recovery is a STATICCALL given all remaining gas, and a failed call reverts
  for:
  - notes
- id: permit-revert
  call: '0x34f24561936f1a64c397a999e0998cda87ca5a3c'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'Geneswap: INVALID_SIGNATURE'
  says: 'a permit whose signature does not recover to the owner reverts with Geneswap: INVALID_SIGNATURE'
  for:
  - what
- id: approve
  call: '0x34f24561936f1a64c397a999e0998cda87ca5a3c'
  data: '0x095ea7b300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: any holder can approve a spender by a direct call with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x34f24561936f1a64c397a999e0998cda87ca5a3c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x34f24561936f1a64c397a999e0998cda87ca5a3c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: name
  call: '0x34f24561936f1a64c397a999e0998cda87ca5a3c'
  fn: name()(string)
  args: []
  is: Geneswap
  says: the LP token's name is Geneswap
  for:
  - notes
- id: token0
  call: '0x34f24561936f1a64c397a999e0998cda87ca5a3c'
  fn: token0()(address)
  args: []
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: token0 of the pair is USDT
  for:
  - what
- id: token1
  call: '0x34f24561936f1a64c397a999e0998cda87ca5a3c'
  fn: token1()(address)
  args: []
  is: '0xf6ec87dfe1ed3a7256cc0c38e3c8139103e9af3b'
  says: token1 of the pair is 0xf6ec87df...af3b
  for:
  - what
- id: gene
  call: '0xf6ec87dfe1ed3a7256cc0c38e3c8139103e9af3b'
  fn: symbol()(string)
  args: []
  is: GENE
  says: token1's symbol is GENE
  for:
  - what
- id: factory
  call: '0x34f24561936f1a64c397a999e0998cda87ca5a3c'
  fn: factory()(address)
  args: []
  is: '0xabc44f86563a9d557038412a3dee1c13bfff42f0'
  says: the pair's factory is 0xabc44f86...42f0
  for:
  - notes
- id: factory-pair
  call: '0xabc44f86563a9d557038412a3dee1c13bfff42f0'
  fn: getPair(address,address)(address)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '0xf6ec87dfe1ed3a7256cc0c38e3c8139103e9af3b'
  is: '0x34f24561936f1a64c397a999e0998cda87ca5a3c'
  says: the factory lists this address as its USDT/GENE pair
  for:
  - what
- id: pairs
  call: '0xabc44f86563a9d557038412a3dee1c13bfff42f0'
  fn: allPairsLength()(uint256)
  args: []
  is: '4'
  says: the factory has created four pairs
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x34f24561936f1a64c397a999e0998cda87ca5a3c'
  is: '186744173'
  says: the pair holds 186.744173 USDT
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x34f24561936f1a64c397a999e0998cda87ca5a3c'
  is: '0'
  says: the pair holds no ETH
  for:
  - notes
- id: reserves
  call: '0x34f24561936f1a64c397a999e0998cda87ca5a3c'
  fn: getReserves()(uint112,uint112,uint32)
  args: []
  is:
  - '186744173'
  - '11064084935564766238770414'
  - '1793436971'
  says: the reserves last changed at timestamp 1793436971 (2026-10-31)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-34f24561, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified Geneswap GENE/USDT pair whose permit accepts only an ECDSA signature from the owner
    named, beside a direct approve: INFORMATIONAL under PQ-19 (was LOW). Bytecode, so a candidate. Refuter agreed;
    no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show permit requires ecrecover == owner with no 1271 selector, approve works by direct call, and pair/factory/reserve reads match on the node."
  claims: "75cd7894675a346d363a55bf8747f27965c6ca1e82301d06d734ce4eae3ee389"
related: []
---

## What happens

This Uniswap V2-style pair (GENE/USDT, 186.74 USDT held) accepts a permit only when an ECDSA signature recovers to the owner named in the call. An owner whose account takes real code (not an EIP-7702 delegation) loses permit but can still call approve. Its reserves last changed on 2026-10-31.

## Evidence

- [Runtime code](https://etherscan.io/address/0x34f24561936f1a64c397a999e0998cda87ca5a3c#code): permit requires a nonzero recovered address equal to the owner; approve needs no signature.

## Reviewer notes

### Mechanism

Unverified Uniswap V2-style pair (LP token name Geneswap, symbol GENESWAP; token0 USDT, token1 GeneToken GENE 0xf6ec87dfe1ed3a7256cc0c38e3c8139103e9af3b; factory 0xabc44f86563a9d557038412a3dee1c13bfff42f0 lists it as its USDT/GENE pair and has 4 pairs), read from my own disassembly of the runtime code. permit (0xd505accf) builds the EIP-712 digest with the nonce, calls the precompile at address 1 by STATICCALL with all remaining gas (GAS at 0x1f2e; a failed call reverts), and requires the recovered address to be nonzero and equal to the owner named in the call, else 'Geneswap: INVALID_SIGNATURE'. approve (0x095ea7b3) sets the caller's own allowance. Neither isValidSignature selector is in the code. No DELEGATECALL, CALLCODE or SELFDESTRUCT opcode appears in the disassembly, so nothing can change the check.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: An ERC-1271 route for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code, and permit has no such branch.
- Ruled out: A stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can approve directly, so this is the signed-shortcut notice.
- Ruled out: A failure with nobody migrating: the recovery gets all remaining gas, not a fixed amount; the dossier lists no replay.
- Ruled out: An unused address: reserves last changed 2026-10-31 and the dossier counts one call in the 90 days to the block.
- Ruled out: Whose money: LP holders' claims on the reserves, but I did not establish who holds the LP supply, so whose is left empty.
- Ruled out: Copies: the factory has 4 pairs and the family counts 4 addresses with this code; each copy in use is its own row, and this card is about this address only.
- Ruled out: The old LOW rating: a holder must move its own account to real code first, so this is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
