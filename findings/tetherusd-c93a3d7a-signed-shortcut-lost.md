---
id: tetherusd-c93a3d7a-signed-shortcut-lost
format: 2
title: Token permit approvals fail for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing is locked: a migrated holder loses only the signed way to approve, which a direct approve
  replaces.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc93a3d7ad53b3665c38b7c03d137acb86321144c'
  name: TetherUSD
  code: verified
  code_url: https://etherscan.io/address/0xc93a3d7ad53b3665c38b7c03d137acb86321144c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x95b9a9784032ab1fc198864d2f47c59bec358e94'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve by calling approve directly, or keep the account on an EIP-7702 delegation, before the signing account
  takes real code.
evidence_level: source
checks:
- id: permit
  source: '0xc93a3d7ad53b3665c38b7c03d137acb86321144c'
  file: ERC20Permit.sol
  lines:
  - 64
  - 65
  has: address signer = ECDSA.recover(hash, v, r, s); require(signer == owner
  says: permit recovers the signature with ECDSA and requires it to equal the owner the call names
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xc93a3d7ad53b3665c38b7c03d137acb86321144c'
  file: ERC20.sol
  lines:
  - 136
  - 138
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { address owner
    = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the allowance from the caller directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-erc1271
  bytecode: '0xc93a3d7ad53b3665c38b7c03d137acb86321144c'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 isValidSignature selector is absent from the runtime code
  for:
  - what
- id: tether-name
  source: '0xc93a3d7ad53b3665c38b7c03d137acb86321144c'
  file: N USDT.sol
  line: 107
  has: ERC20("Tether USD", "USDT")
  says: the token takes the name Tether USD and the symbol USDT
  for:
  - what
- id: real-usdt-name
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: name()(string)
  is: Tether USD
  says: Tether's own contract answers the same name
  for:
  - what
- id: builtin-recover
  source: '0xc93a3d7ad53b3665c38b7c03d137acb86321144c'
  file: ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the Solidity builtin ecrecover, not an assembly call with a fixed gas amount
  for:
  - notes
- id: pair
  call: '0xc93a3d7ad53b3665c38b7c03d137acb86321144c'
  fn: pair()(address)
  is: '0x6e3705cf2024d0d09997fea8f62212562162e4d7'
  says: the address of the token's Uniswap trading pair
  for:
  - what
- id: pair-reserves
  call: '0x6e3705cf2024d0d09997fea8f62212562162e4d7'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 0
  - 0
  - 0
  says: 'the pair''s reserves and last-update time are zero: it has never held liquidity'
  for:
  - what
- id: supply
  call: '0xc93a3d7ad53b3665c38b7c03d137acb86321144c'
  fn: totalSupply()(uint256)
  is: 54983749000000
  says: 'the supply is still the amount the constructor mints: nothing minted or burnt since deployment'
  for:
  - what
- id: mint-wallet-balance
  call: '0xc93a3d7ad53b3665c38b7c03d137acb86321144c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3Ac541a110016534C419794F2d5f4d6A529D8D50'
  is: 41982127
  says: the wallet the constructor mints to holds only about 42 of the 54.98 million tokens
  for:
  - what
- id: owner-balance
  call: '0xc93a3d7ad53b3665c38b7c03d137acb86321144c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x95b9A9784032aB1Fc198864D2f47c59BeC358e94'
  is: 216000000
  says: the owner address holds 216 tokens, a rounding error against the supply
  for:
  - what
- id: self-balance
  call: '0xc93a3d7ad53b3665c38b7c03d137acb86321144c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc93a3d7ad53b3665c38b7c03d137acb86321144c'
  is: 0
  says: the token contract holds none of its own token
  for:
  - what
- id: is-contract
  code: '0xc93a3d7ad53b3665c38b7c03d137acb86321144c'
  is: contract
  bytes: 9955
  says: the address holds the 9,955-byte contract the verified source compiles to
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c93a3d7a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — Tether-lookalike (name/symbol taken, real USDT kept as constant,
    no project claimed); permit is the only signature path, no ERC-1271 in the 9,955 bytes; approve direct; pair
    never held liquidity and the card claims nothing about the other holders.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 13 checks re-ran clean at the block: the card states plainly that this is a token named like Tether's USDT (real USDT kept as a constant, no project claimed), permit's recovery is the only signature path with no ERC-1271 in the 9,955 bytes, approve works directly, and the no-liquidity-pair and holder claims stay within what the reads show."
  claims: "9722033408ad5ad9451ac1f42b6801d5fea21eb8012b33c5daddb9481544bb71"
related: []
---

## What happens

A token named like Tether's USDT lets a holder approve a spender by permit or direct call. A holder whose account takes real code loses the permit path; approve works, and an EIP-7702 delegation still recovers. Its pair has never held liquidity and nearly all of its tokens sit at other addresses.

## Evidence

- [permit](https://etherscan.io/address/0xc93a3d7ad53b3665c38b7c03d137acb86321144c#code) recovers the holder's signature and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0xc93a3d7ad53b3665c38b7c03d137acb86321144c#code) sets the allowance from the caller, with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 49-68) hashes the EIP-2612 struct with this token's domain, recovers with ECDSA.recover — the Solidity builtin ecrecover, which forwards all gas — and requires the recovered address to equal the owner argument, then sets that owner's allowance. Under EIP-8151 the precompile returns nothing when the account at the recovered address holds real code, so a valid permit from such a holder reverts ('ERC20Permit: invalid signature' or 'ECDSA: invalid signature'); an account holding only an EIP-7702 delegation still recovers. approve (ERC20.sol, lines 136-140) takes the owner from msg.sender, so the same act stays open with no signature. This contract is a token that takes Tether's name, symbol and 6 decimals and keeps the real USDT's address as a constant; it is not a proxy, nothing can upgrade the permit logic, and permit is the only function that recovers a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer's contract: none. The final isValidSignature selector (0x1626ba7e) is absent from the runtime code, and the only signature check in the source is permit's ECDSA recovery.
- Ruled out: A failure for everyone under the change with nobody acting: the recovery is the builtin ecrecover with all gas forwarded, no fixed amount, and the study's trace window and replay list hold no recovery by this address.
- Ruled out: A missing direct path: approve sets the allowance from the caller without a signature, so the same act stays open.
- Ruled out: Unused or retired code: this address is the token itself — the pair was created at deployment, a call reached it in the 90 days before the block, and nearly all of its 54,983,749 tokens sit at addresses other than the three the reads cover.
- Ruled out: Wrong contract: the code at the address is the 9,955-byte contract the verified source compiles to, and the dossier's source is this address's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
