---
id: vault-ee693f38-signed-shortcut-lost
format: 2
title: Staked Frankencoin Dollar permit stops for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xee693f38e5d86c1eae6a99702f65d2ea89d504b0'
  name: Vault
  project: frankencoin
  code: verified
  code_url: https://etherscan.io/address/0xee693f38e5d86c1eae6a99702f65d2ea89d504b0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell depositors that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: code
  code: '0xee693f38e5d86c1eae6a99702f65d2ea89d504b0'
  is: contract
  bytes: 6177
  says: the address holds its own contract code (6,177 bytes), not a delegation
  for:
  - notes
- id: slot-impl
  storage: '0xee693f38e5d86c1eae6a99702f65d2ea89d504b0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: no implementation behind this address'
  for:
  - notes
- id: slot-admin
  storage: '0xee693f38e5d86c1eae6a99702f65d2ea89d504b0'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - notes
- id: slot-beacon
  storage: '0xee693f38e5d86c1eae6a99702f65d2ea89d504b0'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: 0
  says: the EIP-1967 beacon slot is empty
  for:
  - notes
- id: slot-1822
  storage: '0xee693f38e5d86c1eae6a99702f65d2ea89d504b0'
  slot: '0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5816e8a9d1c5b'
  is: 0
  says: the EIP-1822 implementation slot is empty
  for:
  - notes
- id: slot-zos
  storage: '0xee693f38e5d86c1eae6a99702f65d2ea89d504b0'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: 0
  says: the ZeppelinOS implementation slot is empty
  for:
  - notes
- id: permit-fn
  selector: '0xee693f38e5d86c1eae6a99702f65d2ea89d504b0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the share token has the permit function
  for:
  - notes
- id: approve-fn
  selector: '0xee693f38e5d86c1eae6a99702f65d2ea89d504b0'
  fn: approve(address,uint256)
  says: the share token has a direct approve
  for:
  - action
  - evidence-2
- id: no-1271
  bytecode: '0xee693f38e5d86c1eae6a99702f65d2ea89d504b0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xee693f38e5d86c1eae6a99702f65d2ea89d504b0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: permit-body
  source: '0xee693f38e5d86c1eae6a99702f65d2ea89d504b0'
  file: ERC20.sol
  line: 116
  has: function permit(
  says: permit is defined in the verified source of this address
  for:
  - evidence-1
  - what
- id: recover
  source: '0xee693f38e5d86c1eae6a99702f65d2ea89d504b0'
  file: ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xee693f38e5d86c1eae6a99702f65d2ea89d504b0'
  file: ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xee693f38e5d86c1eae6a99702f65d2ea89d504b0'
  file: ERC20.sol
  line: 68
  has: function approve(address spender, uint256 amount) public virtual returns (bool)
  says: approve sets an allowance by direct call, without a signature
  for:
  - evidence-2
  - justification
  - what
- id: deposit-body
  source: '0xee693f38e5d86c1eae6a99702f65d2ea89d504b0'
  file: Vault.sol
  lines:
  - 47
  - 54
  has: asset.safeTransferFrom(msg.sender, address(this), assets);
  says: deposit pulls the asset from the caller with an allowance, no signature, and has no access gate
  for:
  - what
- id: accrue-ok
  call: '0x876691f156e530a7913a8ec417956c55141c22d0'
  fn: accrueInterest()()
  is: ''
  says: the lender's accrual, which every vault deposit calls first, runs without reverting at the block
  for:
  - what
- id: supply
  call: '0xee693f38e5d86c1eae6a99702f65d2ea89d504b0'
  fn: totalSupply()(uint256)
  is: 0
  says: 'the share supply is 0: no deposit has ever happened'
  for:
  - what
- id: asset-balance
  call: '0xdef446239bd40d4dc0d4313cdad864edc4f543cd'
  fn: balanceOf(address)(uint256)
  args:
  - '0xee693f38e5d86c1eae6a99702f65d2ea89d504b0'
  is: 0
  says: the vault holds none of its deposit asset
  for:
  - what
- id: name
  call: '0xee693f38e5d86c1eae6a99702f65d2ea89d504b0'
  fn: name()(string)
  is: Staked Frankencoin Dollar
  says: the share token is the Staked Frankencoin Dollar, named after the Frankencoin project
  for:
  - project
- id: symbol
  call: '0xee693f38e5d86c1eae6a99702f65d2ea89d504b0'
  fn: symbol()(string)
  is: schfUSD
  says: the share token's symbol is schfUSD
  for:
  - notes
- id: asset
  call: '0xee693f38e5d86c1eae6a99702f65d2ea89d504b0'
  fn: asset()(address)
  is: '0xdef446239bd40d4dc0d4313cdad864edc4f543cd'
  says: the deposit asset is the token the lender issues
  for:
  - notes
- id: coin
  call: '0x876691f156e530a7913a8ec417956c55141c22d0'
  fn: coin()(address)
  is: '0xdef446239bd40d4dc0d4313cdad864edc4f543cd'
  says: the lender's coin is the vault's asset
  for:
  - notes
- id: lender
  call: '0xee693f38e5d86c1eae6a99702f65d2ea89d504b0'
  fn: lender()(address)
  is: '0x876691f156e530a7913a8ec417956c55141c22d0'
  says: the vault was built for the lender at 0x876691f1
  for:
  - notes
- id: lender-vault
  call: '0x876691f156e530a7913a8ec417956c55141c22d0'
  fn: vault()(address)
  is: '0xee693f38e5d86c1eae6a99702f65d2ea89d504b0'
  says: the lender names this vault as its vault
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ee693f38, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Staked Frankencoin Dollar is a 44-byte EIP-1167 clone of a Vault share token, not an EIP-1967 proxy,
    and is dormant at the block: supply 0, no ETH, none of its deposit asset held. The card''s shape still holds:
    permit is the only signer path (no ERC-1271 selector in the 6,177-byte runtime) and recovers with ecrecover,
    so a holder whose account takes real code loses permit while direct approve survives; PQ-19 migration notice
    at INFORMATIONAL, prospective depositors'' exposure only. Fix: warn depositors before they arrive and point
    at direct approve. Project frankencoin from the name and clone family only; refuter agreed.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by re-run checks at block 26438999: all five proxy slots are empty and the 6,177-byte code has no DELEGATECALL or upgrade selector, so the address runs its own verified Vault code and the row's original proxy claim is corrected. Permit is the only signature path (solmate ERC20 lines 116/130/154), approve is signature-free from line 68, deposit needs an allowance not a signature, and the vault is dormant at the block (supply 0, asset balance 0) with anyone free to deposit. PQ-19 migration notice at INFORMATIONAL follows; nothing fails with nobody migrating."
  claims: "149ad9d2e0b412ac22d7af3bb5b0322d2e6ae7b2afdf30a82171ed18bb3255f1"
related: []
---

## What happens

The vault's shares are an ERC20 with a signed permit beside a direct approve. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. At the block nobody has deposited: the share supply is 0 and the vault holds none of its deposit token; anyone may deposit.

## Evidence

- [permit](https://etherscan.io/address/0xee693f38e5d86c1eae6a99702f65d2ea89d504b0#code) recovers the signer with ECDSA and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0xee693f38e5d86c1eae6a99702f65d2ea89d504b0#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lib/solmate/src/tokens/ERC20.sol, line 116) builds the EIP-712 digest and recovers the signer with ecrecover (line 130); the recovered address must equal the owner named in the call (line 154) before that owner's allowance is set. approve (line 68) sets the caller's own allowance without any signature. The Vault inherits this permit from solmate's ERC4626 (lib/solmate/src/tokens/ERC4626.sol, line 10) and overrides none of it; deposit (src/Vault.sol, line 47) pulls the asset from the caller with safeTransferFrom, needing an allowance and not a signature, after calling the lender's accrueInterest, which ran without reverting at the block. totalSupply of 0 at the block means no deposit has ever happened: a first deposit permanently moves 1e16 shares (MIN_SHARES, line 21) to address 0 while leaving them counted in totalSupply, so the supply can never return to 0. The review context held that this address is a proxy whose implementation slot names an implementation settled not-affected at its own address; its EIP-1967 implementation, admin and beacon slots, its EIP-1822 slot and its ZeppelinOS slot are all empty, its 6,177-byte code has no DELEGATECALL opcode and no upgrade selector, and the verified Vault source is published for this address itself: it runs its own code. permit is the only function in the verified source that recovers a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A proxy: the EIP-1967 implementation, admin and beacon slots, the EIP-1822 slot and the ZeppelinOS slot are all empty at the block, and the code holds no DELEGATECALL opcode and no upgrade selector; the verified Vault source is published for this address itself.
- Ruled out: An ERC-1271 path for holders whose accounts have code: neither isValidSignature selector is in the code, and permit (lines 116-156) has no such branch.
- Ruled out: A second signed path: permit is the only function in the verified source that calls ecrecover.
- Ruled out: Use at the block: totalSupply is 0 and the vault holds none of its asset, so no deposit has ever happened; the lender's accrual runs without reverting, so nothing gates a first deposit, and the notice stands for future depositors.
- Ruled out: A PQ-15 recheck of a signature another party holds: permit is checked in the same call that sets the allowance, so a migrating signer cannot void a permit someone relied on.
- Ruled out: A gas issue beside the notice (PQ-14, PQ-18): permit gives ecrecover all its gas, and the study's replay tables hold no transaction of this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
