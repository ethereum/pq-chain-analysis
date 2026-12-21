---
id: burnablemintablecappederc20-b62f2214-signed-shortcut-lost
format: 2
title: OM token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb62f22148fb5c699f953a6b0ff1cf167420857df'
  name: BurnableMintableCappedERC20
  code: verified
  code_url: https://etherscan.io/address/0xb62f22148fb5c699f953a6b0ff1cf167420857df#code
  copies: 38
  family: 7ccb68bd58e87d96be9df7952cb0203e
  upgradeable: 'no'
  admin: '0x4f4495243837681061c4743b74b3eedf548d56a5'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: symbol
  call: '0xb62f22148fb5c699f953a6b0ff1cf167420857df'
  fn: symbol()(string)
  is: OM
  says: the token's symbol is OM
  for:
  - what
- id: supply
  call: '0xb62f22148fb5c699f953a6b0ff1cf167420857df'
  fn: totalSupply()(uint256)
  is: 98730846
  says: the token has a supply held by its holders at this address
  for:
  - what
  - whose
- id: permit-fn
  selector: '0xb62f22148fb5c699f953a6b0ff1cf167420857df'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xb62f22148fb5c699f953a6b0ff1cf167420857df'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: permit-ok
  call: '0xb62f22148fb5c699f953a6b0ff1cf167420857df'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000001c02eddf9be516587a8458d82a422839e7d34e431eae24e3cf2498137d45cde8875946f7b7cbe07af18fd2af92bbf81e05fe08809209523ff5d0a292ba91372b75'
  is: ''
  says: a permit signed with ECDSA by the holder it names (the key 1 account) is accepted
  for:
  - evidence-1
  - justification
  - what
- id: permit-wrong
  call: '0xb62f22148fb5c699f953a6b0ff1cf167420857df'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000001c02eddf9be516587a8458d82a422839e7d34e431eae24e3cf2498137d45cde8875946f7b7cbe07af18fd2af92bbf81e05fe08809209523ff5d0a292ba91372b75'
  reverts_with: '0x8baa579f'
  says: 'the same signature naming another holder reverts with InvalidSignature: the recovered address must be the
    holder'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-ok
  call: '0xb62f22148fb5c699f953a6b0ff1cf167420857df'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x000000000000000000000000000000000000beef'
  is: true
  says: any holder can set its allowance by a direct call, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-1271
  bytecode: '0xb62f22148fb5c699f953a6b0ff1cf167420857df'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb62f22148fb5c699f953a6b0ff1cf167420857df'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: all-gas
  bytecode: '0xb62f22148fb5c699f953a6b0ff1cf167420857df'
  has: 5afa
  says: the recovery call forwards all remaining gas (GAS then STATICCALL)
  for:
  - notes
- id: name-src
  source: '0xb62f22148fb5c699f953a6b0ff1cf167420857df'
  file: contracts/BurnableMintableCappedERC20.sol
  line: 11
  has: contract BurnableMintableCappedERC20 is
  says: the verified source at this address names the contract BurnableMintableCappedERC20
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b62f2214, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: header/evidence-1: the card shows ''Code: verified'' and links #code as verified source, but
    the dossier reads this address as unverified (facts.verified false, no source). The card should say code: bytecode
    and link the bytecode page, or show the verified page (the card was edited after this answer)'
- who: reader-54, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. This OM token copy (MANTRA native asset) accepts permit
    only when ECDSA recovers the holder, shown by calls at the block, with no ERC-1271 selector, while a direct
    approve works; it breaks only if a holder moves its own account to code, so the old LOW becomes an INFORMATIONAL
    migration notice. The refuter objected that the card says verified while the dossier read no source; Blockscout
    matches this bytecode to verified source named BurnableMintableCappedERC20, so I kept code: verified and added
    a source check naming the contract, which the tool''s name read needs. The old label and the family replay belong
    to another copy and are not used; it stays a candidate.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit recovers only to the named holder with no ERC-1271 path, and approve does the same act directly: exactly PQ-19; every check in brief.md returned ok"
  claims: "68687be9d6a97ccc59d54218ffb32a975a7d102f6238e91d355ab4933978b01d"
related: []
---

## What happens

This OM token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. Permit accepts only a signature that recovers to the holder, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xb62f22148fb5c699f953a6b0ff1cf167420857df#code) rejects a valid signature when the holder named is not its signer, and the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xb62f22148fb5c699f953a6b0ff1cf167420857df#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The code is unverified; its selectors and custom errors match the BurnableMintableCappedERC20 token template (permit, nonces, approve, mint and burn by owner). permit (0xd505accf) recovers the signer through a single STATICCALL to the ecrecover precompile that forwards all remaining gas, and reverts with InvalidSignature (0x8baa579f) unless the recovered address equals the holder named in the call. Executed at the block: a permit signed with ECDSA by the holder succeeds; the same signature naming another holder reverts with InvalidSignature. approve (0x095ea7b3) sets the caller's allowance with no signature. Neither ERC-1271 selector is in the code, so a holder with real code is never asked. Under EIP-8151 the recovery returns no address for such a holder, so its permit is refused; a delegated account still recovers. Blockscout matches this address's bytecode to verified source named BurnableMintableCappedERC20, so the code counts as verified; the permit behaviour is also shown by calls at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 38 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode.
- Ruled out: a fixed gas amount to the precompile: the only STATICCALL is preceded by GAS, so all remaining gas is forwarded; no rated gas finding.
- Ruled out: an unused address: totalSupply() is 98,730,846 base units (6 decimals) at the block, though the dossier records no call to it in the 90 days before the block.
- Ruled out: the family's replay (tx 0x34cb0d9c...) calls the copy 0x467719ad..., not this address; it is not cited.
- Ruled out: the explorer label in the old row (Axelar Network: AXL Token) belongs to the copy 0x467719ad...; this address's symbol is OM, so no label or project is set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
