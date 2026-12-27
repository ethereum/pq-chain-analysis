---
id: usdtswvaultsplit-1b-v2-4a3409c7-rotate-signer-before-migrating
format: 2
title: USDTsw vault oracle key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Mints work until the oracle key moves to real code; the owner, the same account, can replace that
  key with one call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4a3409c76600e77537889de6bbbcfb4444ae99af'
  name: USDTswVaultSplit_1B_v2
  code: verified
  code_url: https://etherscan.io/address/0x4a3409c76600e77537889de6bbbcfb4444ae99af#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4400a22757597377c792c07cda162bd050107ff0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the oracle with updateOracle before moving the oracle key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4a3409c76600e77537889de6bbbcfb4444ae99af'
  file: USDTswVaultSplit_1B_v2.sol
  lines:
  - 1053
  - 1054
  has: require(signer == oracle, "invalid sig");
  says: the instruction signature is recovered with ECDSA and must equal the stored oracle
  for:
  - evidence-1
  - justification
  - what
- id: split
  source: '0x4a3409c76600e77537889de6bbbcfb4444ae99af'
  file: USDTswVaultSplit_1B_v2.sol
  line: 1085
  has: token.mint(commissionWallets[i], share);
  says: a mint instruction mints shares to the commission wallets
  for:
  - what
- id: setter
  source: '0x4a3409c76600e77537889de6bbbcfb4444ae99af'
  file: USDTswVaultSplit_1B_v2.sol
  lines:
  - 1100
  - 1105
  has: function updateOracle(address newOracle) external onlyOwner {
  says: updateOracle, owner-only, replaces the stored oracle key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: oracle
  call: '0x4a3409c76600e77537889de6bbbcfb4444ae99af'
  fn: oracle()(address)
  is: '0x4400a22757597377c792c07cda162bd050107ff0'
  says: the oracle key at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x4a3409c76600e77537889de6bbbcfb4444ae99af'
  fn: owner()(address)
  is: '0x4400a22757597377c792c07cda162bd050107ff0'
  says: the owner is the same account as the oracle
  for:
  - action
  - evidence-2
  - justification
  - what
- id: oraclecode
  code: '0x4400a22757597377c792c07cda162bd050107ff0'
  is: empty
  says: the oracle and owner account has no code at the block
  for:
  - evidence-2
- id: oraclenonce
  nonce: '0x4400a22757597377c792c07cda162bd050107ff0'
  is: 45
  says: the oracle and owner account has sent 45 transactions, so it is live
  for:
  - notes
- id: tokenowner
  call: '0xbf3fd017e3d9f610470618215a9f99ffdf7c1280'
  fn: owner()(address)
  is: '0x4a3409c76600e77537889de6bbbcfb4444ae99af'
  says: the vault owns the USDTsw token
  for:
  - evidence-3
  - what
- id: validated
  call: '0xbf3fd017e3d9f610470618215a9f99ffdf7c1280'
  fn: codesValidated()(bool)
  is: 'true'
  says: the token reports codesValidated, which execute requires
  for:
  - notes
- id: supply
  call: '0xbf3fd017e3d9f610470618215a9f99ffdf7c1280'
  fn: totalSupply()(uint256)
  is: '0'
  says: the USDTsw token has no supply at the block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-4a3409c7, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: USDTswVaultSplit_1B_v2. The vault mints only with a signature by one stored oracle key; the owner,
    the same live key, can replace it with updateOracle. PQ-17, INFORMATIONAL. No supply yet, but the path is open.
    The refuter agrees; no correction made.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute requires ECDSA recovery to equal the oracle; owner and oracle are one live key and updateOracle replaces it; token supply 0 at the block."
  claims: "80c53de946bba771f476f271cb0f87c4416d0b0161e4620095290032e972be68"
related: []
---

## What happens

This vault mints its USDTsw token, which it owns, split across commission wallets, when one stored oracle key signs an instruction. If that key's account takes real code, mints are refused until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [execute](https://etherscan.io/address/0x4a3409c76600e77537889de6bbbcfb4444ae99af#code) recovers the instruction signature with ECDSA and requires it to equal the stored oracle.
- [updateOracle](https://etherscan.io/address/0x4a3409c76600e77537889de6bbbcfb4444ae99af#code) lets the owner replace the key; owner and oracle are the same account, which has no code.
- At the block the [USDTsw token](https://etherscan.io/address/0xbf3fd017e3d9f610470618215a9f99ffdf7c1280) has a total supply of zero: nothing it mints is outstanding.

## Reviewer notes

### Mechanism

execute (lines 1027-1066) checks the deadline, that the swift hash is unused and that the token reports codesValidated, hashes the instruction with EIP-712, recovers the signer with OpenZeppelin ECDSA.recover (the ecrecover builtin, all gas forwarded, lines 145-155) and requires it to equal the stored oracle (lines 1053-1054). A mint instruction then calls _mintAndSplit (lines 1068-1094), which mints the amount to the commission wallets by their basis points and any rest to masterWallet; a burn instruction reverts. The vault is the token's owner, so its mint goes through. The owner replaces the oracle with updateOracle (lines 1100-1105), a plain onlyOwner call. At block 26,438,999 oracle, owner and masterWallet are all 0x4400a22757597377c792c07cda162bd050107ff0, an account without code (nonce 45); the token's codesValidated is true and its total supply is zero.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an oracle with code: execute has none (lines 1053-1054).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls the ecrecover builtin (line 150), which forwards all gas.
- Ruled out: a lost rotation: updateOracle is a plain owner call, and the owner is the oracle's own account, so it can replace the key by a direct call before or after it takes real code.
- Ruled out: a signature others already relied on: the signed instruction is checked in the same call that mints, and the oracle can sign a new one under a new key.
- Ruled out: a closed path: the token reports codesValidated true and the vault owns it, so a signed mint goes through at the block, though nothing has been minted.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
