---
id: vault-c0f4a4cc-signer-key
format: 2
title: "Prize vault releases on one validator's forgeable ECDSA signature"
status: confirmed
severity: MEDIUM
justification: "One forged key releases every prize; the proxy admin can upgrade the vault."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc0f4a4cc1da6f3a1b64957069d3e65cc5bad4c10"
  name: "Vault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc0f4a4cc1da6f3a1b64957069d3e65cc5bad4c10#code
  proxy_of: "0x3abba26278f78a96d10b5778ad8cd31e8d9542a1"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x65ca21a83af05776d42f34d9d518e161e65dd293"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the vault to check a post-quantum validator signature."
evidence_level: source
checks:
- id: "release"
  source: "0x3abba26278f78a96d10b5778ad8cd31e8d9542a1"
  file: "contracts/Vault.sol"
  lines: [72, 85]
  has: "_validateSignatures(hash, signatures, requiredSignatures);"
  says: "release checks the signatures against the required count before paying out prizes"
  for: [what, justification, action]
- id: "ecdsa"
  source: "0x3abba26278f78a96d10b5778ad8cd31e8d9542a1"
  file: "contracts/Vault.sol"
  line: 174
  has: "address validator = ecrecover(hash, signatures[i].v, signatures[i].r, signatures[i].s);"
  says: "each signature is recovered with ecrecover"
  for: [evidence-1, what, justification, action]
- id: "count"
  source: "0x3abba26278f78a96d10b5778ad8cd31e8d9542a1"
  file: "contracts/Vault.sol"
  lines: [175, 184]
  has: "revert NotEnoughValidSignatures(counter, thresholdCount);"
  says: "only recovered addresses registered as validators count, and too few revert"
  for: [evidence-1, what]
- id: "add"
  source: "0x3abba26278f78a96d10b5778ad8cd31e8d9542a1"
  file: "contracts/Vault.sol"
  line: 122
  has: "function addValidator(address account, uint16 id) public onlyOwner {"
  says: "the owner adds validators"
  for: [evidence-2]
- id: "remove"
  source: "0x3abba26278f78a96d10b5778ad8cd31e8d9542a1"
  file: "contracts/Vault.sol"
  line: 130
  has: "function removeValidator(address account) public onlyOwner {"
  says: "the owner removes validators"
  for: [evidence-2]
- id: "owner"
  call: "0xc0f4a4cc1da6f3a1b64957069d3e65cc5bad4c10"
  fn: "owner()(address)"
  is: "0x909a0eaf261054f9c8be2e3d1a9a881cab8e968a"
  says: "the vault's owner at the block"
  for: [evidence-2]
- id: "total"
  call: "0xc0f4a4cc1da6f3a1b64957069d3e65cc5bad4c10"
  fn: "totalValidators()(uint32)"
  is: "1"
  says: "the vault has one validator at the block"
  for: [what]
- id: "required"
  call: "0xc0f4a4cc1da6f3a1b64957069d3e65cc5bad4c10"
  fn: "getRequiredSignatures()(uint32)"
  is: "1"
  says: "a release needs one valid validator signature at the block"
  for: [what]
- id: "proxy-admin"
  storage: "0xc0f4a4cc1da6f3a1b64957069d3e65cc5bad4c10"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x00000000000000000000000065ca21a83af05776d42f34d9d518e161e65dd293"
  says: "the proxy's admin contract is 0x65ca…d293"
  for: [justification, action, notes]
- id: "upgrader"
  call: "0x65ca21a83af05776d42f34d9d518e161e65dd293"
  fn: "owner()(address)"
  is: "0x47b36e9984d3edb1676c4011b3fb7af2d75a9036"
  says: "the admin contract's owner is 0x47b3…9036"
  for: [justification, action, notes]
- id: "do-upgrade"
  call: "0x65ca21a83af05776d42f34d9d518e161e65dd293"
  data: "0x99a88ec4000000000000000000000000c0f4a4cc1da6f3a1b64957069d3e65cc5bad4c100000000000000000000000003abba26278f78a96d10b5778ad8cd31e8d9542a1"
  from: "0x47b36e9984d3edb1676c4011b3fb7af2d75a9036"
  is: "0x"
  says: "an upgrade of this proxy passes when 0x47b3…9036 calls the admin contract"
  for: [justification, action, notes]
- id: "do-upgrade-other"
  call: "0x65ca21a83af05776d42f34d9d518e161e65dd293"
  data: "0x99a88ec4000000000000000000000000c0f4a4cc1da6f3a1b64957069d3e65cc5bad4c100000000000000000000000003abba26278f78a96d10b5778ad8cd31e8d9542a1"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes]
- id: "owner-withdraw"
  source: "0x3abba26278f78a96d10b5778ad8cd31e8d9542a1"
  file: "contracts/Vault.sol"
  lines: [109, 114]
  has: "function withdrawERC20(address tokenAddress, uint256 amount) public onlyOwner {"
  says: "the owner takes NFTs and ERC-20 prizes out by a direct call, with no signature"
  for: [evidence-2, notes]
- id: "release-any"
  source: "0x3abba26278f78a96d10b5778ad8cd31e8d9542a1"
  file: "contracts/Vault.sol"
  lines: [72, 73]
  has: "function release(address userAccount, uint64[] calldata lootBoxIds, NftPrize[] calldata nftPrizes,"
  says: "a signed release names its own recipient and prizes"
  for: [what]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: release (72-85) pays a signed recipient once one registered validator's ecrecover matches (174-184; 1 of 1); owner withdrawals at 109-114; the admin's owner upgrades it"
  claims: "55ead079efb54c5b56b85e8a95145961f94dd4abfd87d738ee628af26ca0cd46"
related:
- vault-c0f4a4cc-rotate-signer-before-migrating
---

## What happens

This vault holds loot box prizes and releases them when its one validator signs with ECDSA. A quantum attacker who derives that key can sign releases of every prize to any address.

## Evidence

- [release](https://etherscan.io/address/0x3abba26278f78a96d10b5778ad8cd31e8d9542a1#code) recovers each signature with ecrecover and counts only registered validators.
- The [owner](https://etherscan.io/address/0x909a0eaf261054f9c8be2e3d1a9a881cab8e968a) can replace the validator and take the prizes out by a direct call.

## Reviewer notes

### Mechanism

release recovers each signature with ecrecover, counts registered validators and needs getRequiredSignatures (1 of 1 at the block). addValidator and removeValidator (122-133) and the direct withdrawals (109-116) are the owner's. The last release was in block 19,595,345. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 2,206 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x3abba26278f78a96d10b5778ad8cd31e8d9542a1
- EIP-1967 admin slot at block 26,700,000: 0x65ca21a83af05776d42f34d9d518e161e65dd293
- Sourcify and Etherscan for 0xc0f4a4cc1da6f3a1b64957069d3e65cc5bad4c10: not verified
- Sourcify for 0x3abba26278f78a96d10b5778ad8cd31e8d9542a1: verified, name Vault
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a second validator being needed: one is registered and one signature is required.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: read again for #5237 (skylenet): a signed release pays any recipient any prizes and the owner can withdraw them directly; the upgrade is the fix, so MEDIUM stands.
