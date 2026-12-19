---
id: contract-ca44df21-signed-shortcut-lost
format: 2
title: MortgageFi Earn token permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder who moves that account to real code loses only the permit path; approve keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xca44df218631207ae288a424144d3bd8c9cfc753'
  project: mortgagefi
  label: 'MortgageFi: Earn USDT-stETH vault'
  code: bytecode
  code_url: https://etherscan.io/address/0xca44df218631207ae288a424144d3bd8c9cfc753#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use a direct approve call, or keep an EIP-7702 delegation, before moving the holding account to real code.
evidence_level: bytecode
checks:
- id: code
  code: '0xca44df218631207ae288a424144d3bd8c9cfc753'
  is: contract
  bytes: 23289
  says: the address runs its own 23,289-byte contract code, unverified on Etherscan or Sourcify
  for:
  - notes
- id: tokname
  call: '0xca44df218631207ae288a424144d3bd8c9cfc753'
  fn: name()(string)
  is: mortgagefi-earn-usdt-steth
  says: the token names itself a MortgageFi Earn USDT-stETH vault share
  for:
  - project
  - what
- id: symbol
  call: '0xca44df218631207ae288a424144d3bd8c9cfc753'
  fn: symbol()(string)
  is: mf-e-usdt-steth
  says: the token's symbol is mf-e-usdt-steth
  for:
  - notes
- id: decimals
  call: '0xca44df218631207ae288a424144d3bd8c9cfc753'
  fn: decimals()(uint8)
  is: 6
  says: the token has 6 decimals, so its 11,000,000 supply units are 11 whole tokens
  for:
  - notes
- id: supply
  call: '0xca44df218631207ae288a424144d3bd8c9cfc753'
  fn: totalSupply()(uint256)
  is: 11000000
  says: the supply is 11,000,000 units of 6 decimals
  for:
  - evidence-2
- id: holder
  call: '0xca44df218631207ae288a424144d3bd8c9cfc753'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3cCd98FE6d07C79dd14d541624653FcD5820b046'
  is: 11000000
  says: one EOA, the July 2025 depositor, holds the whole supply
  for:
  - evidence-2
- id: stablecoin
  call: '0xca44df218631207ae288a424144d3bd8c9cfc753'
  fn: stablecoin()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the vault's stablecoin is USDT
  for:
  - what
- id: contractcoin
  call: '0xca44df218631207ae288a424144d3bd8c9cfc753'
  fn: contractCoin()(address)
  is: '0xae7ab96520DE3A18E5e111B5EaAb095312D7fE84'
  says: the vault's mortgage contracts are denominated in Lido stETH
  for:
  - what
- id: usdtbal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xca44df218631207ae288a424144d3bd8c9cfc753'
  is: 0
  says: the vault holds no USDT
  for:
  - evidence-2
- id: stethbal
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: balanceOf(address)(uint256)
  args:
  - '0xca44df218631207ae288a424144d3bd8c9cfc753'
  is: 485337
  says: the vault holds 485,337 wei of stETH, its only priced holding
  for:
  - evidence-2
- id: nonces
  call: '0xca44df218631207ae288a424144d3bd8c9cfc753'
  fn: nonces(address)(uint256)
  args:
  - '0x3cCd98FE6d07C79dd14d541624653FcD5820b046'
  is: 0
  says: 'the holder''s permit nonce is 0: the signed path has never been used'
  for:
  - notes
- id: slotimpl
  storage: '0xca44df218631207ae288a424144d3bd8c9cfc753'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: no proxy points here'
  for:
  - upgradeable
- id: slotadmin
  storage: '0xca44df218631207ae288a424144d3bd8c9cfc753'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - upgradeable
- id: typehash
  bytecode: '0xca44df218631207ae288a424144d3bd8c9cfc753'
  has: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the code holds the standard EIP-2612 permit typehash constant
  for:
  - evidence-1
- id: recgas
  bytecode: '0xca44df218631207ae288a424144d3bd8c9cfc753'
  has: '0x855afa'
  says: in the permit body the precompile call is fed the remaining gas (stack, GAS, STATICCALL), not a fixed amount
  for:
  - evidence-1
- id: nofixedgas
  bytecode: '0xca44df218631207ae288a424144d3bd8c9cfc753'
  has: '0x610bb8'
  absent: true
  says: no 3,000-gas push constant exists anywhere in the code
  for:
  - notes
- id: deadline
  call: '0xca44df218631207ae288a424144d3bd8c9cfc753'
  data: '0xd505accf000000000000000000000000bedbe033e66fb1b8fc73012c4f7b1509306b74a3000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c01cabb8cd6616459ca0abd2bd67ac6163722d1ba65f3ce24ceff3f71263f4188620b3500ac2c15b8dbfe5b98cb717e2032f60df49f806a844e5f268943f9f743'
  reverts_with: PERMIT_DEADLINE_EXPIRED
  says: a permit whose deadline is past, correctly signed for deadline 0, reverts PERMIT_DEADLINE_EXPIRED
  for:
  - notes
- id: no1271
  bytecode: '0xca44df218631207ae288a424144d3bd8c9cfc753'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 selector is absent from the code
  for:
  - what
- id: no1271b
  bytecode: '0xca44df218631207ae288a424144d3bd8c9cfc753'
  has: '0x20c13b0b'
  absent: true
  says: the legacy ERC-1271 selector is absent from the code
  for:
  - notes
- id: permit
  call: '0xca44df218631207ae288a424144d3bd8c9cfc753'
  data: '0xd505accf000000000000000000000000bedbe033e66fb1b8fc73012c4f7b1509306b74a3000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cfb7c2cee13eb4d23821bb297a90e265d175ec02918cf3d912eb9403a08817fce37586d2986ac740b2566374544daf53543d100f3976baf155218a66e5c89a3f8'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: a fresh valid permit succeeds, sent by an unrelated address
  for:
  - evidence-1
  - justification
  - what
- id: permit-other
  call: '0xca44df218631207ae288a424144d3bd8c9cfc753'
  data: '0xd505accf0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cfb7c2cee13eb4d23821bb297a90e265d175ec02918cf3d912eb9403a08817fce37586d2986ac740b2566374544daf53543d100f3976baf155218a66e5c89a3f8'
  reverts_with: INVALID_SIGNER
  says: the same valid signature naming a different owner reverts INVALID_SIGNER
  for:
  - evidence-1
  - what
- id: permit-1271
  call: '0xca44df218631207ae288a424144d3bd8c9cfc753'
  data: '0xd505accf000000000000000000000000bedbe033e66fb1b8fc73012c4f7b1509306b74a3000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001dfb7c2cee13eb4d23821bb297a90e265d175ec02918cf3d912eb9403a08817fce37586d2986ac740b2566374544daf53543d100f3976baf155218a66e5c89a3f8'
  override:
    '0xbedbe033e66fb1b8fc73012c4f7b1509306b74a3':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: INVALID_SIGNER
  says: when the recovery comes back empty, the owner's contract answering the final ERC-1271 selector is still
    not asked
  for:
  - evidence-1
  - what
- id: approve
  call: '0xca44df218631207ae288a424144d3bd8c9cfc753'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x3cCd98FE6d07C79dd14d541624653FcD5820b046'
  is: true
  says: the holder can grant the same allowance by calling approve directly
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ca44df21, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — unverified bytecode proven by live calls (fresh-key permit ok, INVALID_SIGNER
    on wrong owner, PERMIT_DEADLINE_EXPIRED, ERC-1271 stub never consulted); approve direct; activity conflict left
    as the card''s open question; name left unstated since the chain name is not an identifier.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 23 checks re-ran clean at the block: the unverified token's permit behaviors are proven by executed calls (fresh-key success, INVALID_SIGNER on a wrong owner, PERMIT_DEADLINE_EXPIRED, an ERC-1271 stub never consulted), approve works directly, the single-holder state is read from the vault, and both the upgradeable fact and the mortgagefi project claim carry the storage and on-chain-name checks the format asks for."
  claims: "aadbc2dd8e418dc7415dd10e7b86fdee42fa714dfefa77a8cb9bf2ecc3c28cff"
related: []
---

## What happens

This USDT-stETH Earn vault token lets its holder grant an allowance by calling approve or by signing a permit anyone can submit. The permit must recover the holder's own key, so a holder whose account takes real code loses the permit path, while an EIP-7702 delegation and approve keep working.

## Evidence

- [Permit](https://etherscan.io/address/0xca44df218631207ae288a424144d3bd8c9cfc753#code): a valid permit succeeds, a permit naming another owner reverts, and the code never asks the holder's contract.
- [The vault](https://etherscan.io/address/0xca44df218631207ae288a424144d3bd8c9cfc753#code): its one holder owns the whole 11-unit supply; the vault holds no USDT and 485,337 wei of stETH.

## Reviewer notes

### Mechanism

A 23,289-byte unverified token and vault: an ERC-20 (6 decimals, 11,000,000-unit supply = 11 whole tokens) wrapped around MortgageFi's Earn pool - stablecoin() is USDT, contractCoin() is stETH. Its permit checks the deadline against the block timestamp (else PERMIT_DEADLINE_EXPIRED), reads and bumps the holder's nonce (0 today), hashes keccak256(0x1901, DOMAIN_SEPARATOR, keccak256(abi.encode(PERMIT_TYPEHASH, owner, spender, value, nonce, deadline))) - the standard EIP-2612 digest, the typehash constant is in the code - calls the ecrecover precompile passing the remaining gas (no 3,000-gas constant exists), and requires the recovered address to be non-zero and equal the owner argument, else INVALID_SIGNER. On success it writes allowance[owner][spender] = value and emits Approval. The checks replay this at the block: a fresh valid permit succeeds from an unrelated sender; the same signature naming a different owner reverts INVALID_SIGNER; when the recovery comes back empty (an invalid v, EIP-8151's outcome for an account with real code), a contract answering the final ERC-1271 selector at the owner is still not asked; that selector is absent from the code. No mortgage function takes a signature, and the holder keeps the direct approve. The code is unverified: every statement comes from the bytecode and the calls at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 rescue: both signature-validation selectors are absent from the code, and a permit whose recovery comes back empty still reverts INVALID_SIGNER with a contract answering the final selector at the owner.
- Ruled out: A fixed 3,000-gas recovery: the precompile call is fed the remaining gas, and the code holds no 3,000-gas push constant.
- Ruled out: A dead path: a fresh valid permit succeeds at the pinned block from an unrelated sender; the call does not check who sent it.
- Ruled out: A signature checked later: permit grants the allowance in the same call; the signature is not stored.
- Ruled out: A second signed path: the mortgage functions take no signature; the scan counts one recovery site, in the permit.
- Ruled out: A proxy or an upgrade path: the EIP-1967 implementation, admin and beacon slots are all empty and the code sits at the address itself.
- Ruled out: Other copies: the dossier's scan holds one address running this code, so the card describes this address alone.
- Ruled out: Account-only issues: a token and vault, not an account, so the account's-own-key issues do not apply.

### Questions

- Which transaction called this address at block 26,318,048, the dossier's last call in its 90-day window? The explorer lists 8 lifetime transactions, the newest in November 2025, and none of the 3 in that block calls it directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
