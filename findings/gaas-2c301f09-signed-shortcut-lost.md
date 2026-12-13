---
id: gaas-2c301f09-signed-shortcut-lost
format: 2
title: Gaas holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: A holder loses the signed approval only by moving its account to real code; approve stays open to
  it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2c301f09d6fbe391ca4766eaeed1e5224996c8d4'
  name: Gaas
  code: verified
  code_url: https://etherscan.io/address/0x2c301f09d6fbe391ca4766eaeed1e5224996c8d4#code
  copies: 2
  family: f2f477934ad8da4e26dcb5d6350f60bb
  upgradeable: 'no'
  admin: '0x6e24f6e66a6c9c86cf4c5c60b7bce7c73bfa6666'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve instead of signing a permit once their accounts take real code, if Gaas is
  ever minted.
evidence_level: source
checks:
- id: name
  source: '0x2c301f09d6fbe391ca4766eaeed1e5224996c8d4'
  file: contracts/core/Gaas.sol
  line: 18
  has: ERC20("Congruent DAO Token", "Gaas", 9)
  says: the token is named Congruent DAO Token, symbol Gaas
  for:
  - what
- id: recover
  source: '0x2c301f09d6fbe391ca4766eaeed1e5224996c8d4'
  file: contracts/libs/ERC20Permit.sol
  line: 54
  has: address signer = ecrecover(_hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: permit-match
  source: '0x2c301f09d6fbe391ca4766eaeed1e5224996c8d4'
  file: contracts/libs/ERC20Permit.sol
  line: 55
  has: 'require(signer != address(0) && signer == owner, "ZeroSwapPermit: Invalid signature");'
  says: the recovered address must be the owner named in the call; no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x2c301f09d6fbe391ca4766eaeed1e5224996c8d4'
  file: contracts/libs/ERC20Permit.sol
  has: _approve(owner, spender, amount);
  says: a valid permit sets an allowance over the signing holder's own tokens
  line: 58
  for:
  - what
- id: approve
  source: '0x2c301f09d6fbe391ca4766eaeed1e5224996c8d4'
  file: contracts/libs/ERC20.sol
  lines:
  - 134
  - 137
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the same allowance for the caller with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x2c301f09d6fbe391ca4766eaeed1e5224996c8d4'
  file: contracts/core/Gaas.sol
  line: 51
  has: require(isLBPComplete || tx.origin == owner(), "no transfer");
  says: transferFrom, which spends an allowance, is open only once the LBP flag is set, or to the owner
  for:
  - what
- id: supply
  call: '0x2c301f09d6fbe391ca4766eaeed1e5224996c8d4'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no Gaas exists at the block
  for:
  - what
- id: transfers
  call: '0x2c301f09d6fbe391ca4766eaeed1e5224996c8d4'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  from: '0x0000000000000000000000000000000000000001'
  says: a zero transfer from a non-owner reverts, so the LBP flag is unset and transfers are closed
  reverts_with: no transfer
  for:
  - what
- id: open
  source: '0x2c301f09d6fbe391ca4766eaeed1e5224996c8d4'
  file: contracts/core/Gaas.sol
  lines:
  - 29
  - 31
  has: isLBPComplete = true;
  says: completeLBP, owner only, sets the flag that opens transfers
  for:
  - what
- id: vault-mint
  source: '0x2c301f09d6fbe391ca4766eaeed1e5224996c8d4'
  file: contracts/core/Gaas.sol
  lines:
  - 33
  - 36
  has: function mint(address account_, uint256 amount_) external onlyVault() {
  says: the vault mints Gaas up to maxSupply
  for:
  - action
- id: set-vault
  source: '0x2c301f09d6fbe391ca4766eaeed1e5224996c8d4'
  file: contracts/libs/VaultOwned.sol
  line: 12
  has: function setVault( address vault_ ) external onlyOwner() returns ( bool ) {
  says: the owner sets the vault
  for:
  - notes
- id: owner
  call: '0x2c301f09d6fbe391ca4766eaeed1e5224996c8d4'
  fn: owner()(address)
  args: []
  is: '0x6e24f6e66a6c9c86cf4c5c60b7bce7c73bfa6666'
  says: the owner at the block, who can open transfers and set the vault
  for:
  - what
- id: migration
  source: '0x2c301f09d6fbe391ca4766eaeed1e5224996c8d4'
  file: contracts/core/Gaas.sol
  lines:
  - 22
  - 26
  has: _mint(msg.sender , userBalance);
  says: migration burns the caller's aGaas and mints the same amount of Gaas to the caller
  for:
  - what
- id: agaas
  storage: '0x2c301f09d6fbe391ca4766eaeed1e5224996c8d4'
  slot: '0xa'
  is: '0x0000000000000000000000009d235f4b288fda05f3abdf92e7a68779cb2bd4a4'
  says: the aGaas token that migration burns is 0x9d235f4b288fda05f3abdf92e7a68779cb2bd4a4
  for:
  - what
- id: agaas-supply
  call: '0x9d235f4b288fda05f3abdf92e7a68779cb2bd4a4'
  fn: totalSupply()(uint256)
  is: 6500000000000
  says: aGaas has a supply of 6,500,000,000,000 units at the block, so holders exist who can migrate
  for:
  - what
- id: migration-call
  call: '0x2c301f09d6fbe391ca4766eaeed1e5224996c8d4'
  data: '0x1705a3bd'
  from: '0x0000000000000000000000000000000000000001'
  is: 0x
  says: migration does not revert for a caller at the block, so the path is open
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2c301f09, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: it presents the owner as the only way to create Gaas, but migration() (Gaas.sol lines
    22-26) lets any holder of the live aGaas (0x9d235f4b288fda05f3abdf92e7a68779cb2bd4a4, supply 6,500,000,000,000
    units) mint Gaas today, outside maxSupply. It should say: no Gaas exists yet, but aGaas holders can mint it
    by migration() at any time; transfers stay closed until the owner opens them, and no vault is set.'
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Gaas: permit needs ecrecover to return the owner, beside approve; no Gaas exists at the block,
    aGaas holders can mint it by migrating, and the owner can open transfers. Re-rated from LOW to INFORMATIONAL
    (PQ-19), a migration notice. The refuter disagreed because the card missed the open migration from aGaas; the
    reader added the checks of that path and reworded the question.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ecrecover == owner (permit-match); approve sets the same allowance (approve); supply 0 with an open migration from aGaas stated (supply, migration-call)"
  claims: "e60514b5116b08fcba237fb533c397cb9b09fd7250034ff7db288655e56a3c2e"
related: []
---

## What happens

Gaas, the Congruent DAO Token, lets a holder approve a spender by signed permit or by direct approve. A holder whose account takes real code loses permit, keeps approve; an EIP-7702 delegation keeps permit. No Gaas exists yet; aGaas holders can mint it by migrating; the owner can open transfers.

## Evidence

- [permit](https://etherscan.io/address/0x2c301f09d6fbe391ca4766eaeed1e5224996c8d4#code) recovers the signature with ECDSA and requires it to be the owner's; approve sets the same allowance directly.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 38-59) checks the deadline, builds the EIP-712 hash with the owner's nonce, recovers the signer with ecrecover and requires it to be non-zero and equal to owner, then increments the nonce and calls _approve(owner, spender, amount). There is no ERC-1271 branch. approve (ERC20, lines 134-137) calls _approve(msg.sender, spender, amount): the same allowance with no signature. Under EIP-8151 a holder whose account has real code recovers to zero, so permit reverts for it; approve does not. Spending an allowance goes through transferFrom, which Gaas gates with require(isLBPComplete || tx.origin == owner()); completeLBP (owner only) sets the flag and nothing clears it. permit itself has no state guard besides the per-owner nonce. At the block totalSupply is 0 and a zero transfer from a non-owner reverts with no transfer, so the flag is unset. Supply can come from mint (onlyVault, capped by maxSupply; setVault is owner only) or from migration, which burns the caller's aGaas.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: permit has none.
- Ruled out: a break with nobody migrating: ecrecover is the Solidity builtin with all gas forwarded, and the dossier lists no replays.
- Ruled out: use: the old row counted 10 transactions in 90 days, the dossier's use read shows none; neither changes the notice.

### Questions

- Whose money would permit move: who holds aGaas and will migrate it into Gaas?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
