---
id: vesting-d6443008-vesting-signer
format: 2
title: Vesting adds vesters of any amount on an item signer's ECDSA key
status: confirmed
severity: MEDIUM
justification: A forged item signer adds any vested amount and withdraws the pool; the admin can upgrade or a manager can drain first.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-16
block: 26641000
contract:
  address: "0xd64430085ca6b1563fb10c67c120d14a643df876"
  name: "Vesting"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd64430085ca6b1563fb10c67c120d14a643df876#code
  proxy_of: "0xc720b746f5363374754905bfb42b85c5565a414a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xe1a287f1752968a7940d9e546193c7ac0d2bd72f"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the vester check to a post-quantum scheme, or take the tokens out with withdrawTokens.
evidence_level: source
checks:
- id: recover
  source: "0xc720b746f5363374754905bfb42b85c5565a414a"
  file: "contracts/Vesting.sol"
  line: 193
  has: "bool recovered = ECDSAUpgradeable.recover(messageHash, signature) == items[_name].signer;"
  says: "joining needs an ECDSA signature of the item's signer"
  for: [what, evidence-1, justification]
- id: add
  source: "0xc720b746f5363374754905bfb42b85c5565a414a"
  file: "contracts/Vesting.sol"
  line: 84
  has: "amount: _amount,"
  says: "the signed amount becomes the vester record"
  for: [what, evidence-1]
- id: pay
  source: "0xc720b746f5363374754905bfb42b85c5565a414a"
  file: "contracts/Vesting.sol"
  line: 227
  has: "IERC20(record.token).transfer(msg.sender, leftToWithdraw);"
  says: "withdrawals pay the vester from the item's tokens"
  for: [what]
- id: rescue
  source: "0xc720b746f5363374754905bfb42b85c5565a414a"
  file: "contracts/Vesting.sol"
  line: 120
  has: "function withdrawTokens(address _token, address _to) external onlyManager {"
  says: "a manager can take every token out"
  for: [justification, action]
- id: item-skrt
  call: "0xd64430085ca6b1563fb10c67c120d14a643df876"
  fn: items(string)(address,string,uint256,uint256,uint256,uint256,uint256,address)
  args: ["Sekuritance"]
  is: ["0x887168120cb89fb06f3e74dc4af20d67df0977f6", "Sekuritance", 9999999999999950000000000, 1626134400, 2592000, 107345, 1625257800, "0x5feab9462510218ca71221d08502f9ad5ebd86e3"]
  says: "the Sekuritance item and its signer"
  for: [what, evidence-2]
- id: item-vab
  call: "0xd64430085ca6b1563fb10c67c120d14a643df876"
  fn: items(string)(address,string,uint256,uint256,uint256,uint256,uint256,address)
  args: ["Vabble"]
  is: ["0xe7ae6d0c56cacaf007b7e4d312f9af686a9e9a04", "Vabble", 20702872916666700000000000, 1640962780, 1, 1, 1625257800, "0x5feab9462510218ca71221d08502f9ad5ebd86e3"]
  says: "the Vabble item, same signer"
  for: [what, notes]
- id: item-dw
  call: "0xd64430085ca6b1563fb10c67c120d14a643df876"
  fn: items(string)(address,string,uint256,uint256,uint256,uint256,uint256,address)
  args: ["Direwolf Fundraiser"]
  is: ["0xbdea5bb640dbfc4593809deec5cdb8f99b704cd2", "Direwolf Fundraiser", 4944410933374270, 1627128000, 0, 0, 1627128000, "0x5feab9462510218ca71221d08502f9ad5ebd86e3"]
  says: "the Direwolf Fundraiser item, same signer"
  for: [what, notes]
- id: item-skrtb
  call: "0xd64430085ca6b1563fb10c67c120d14a643df876"
  fn: items(string)(address,string,uint256,uint256,uint256,uint256,uint256,address)
  args: ["Sekuritance Bonus"]
  is: ["0x887168120cb89fb06f3e74dc4af20d67df0977f6", "Sekuritance Bonus", 6752448334992000000000000, 1636804800, 2592000, 86400, 1636804800, "0x5feab9462510218ca71221d08502f9ad5ebd86e3"]
  says: "the Sekuritance Bonus item, same signer: one key reaches all four items"
  for: [what, notes]
- id: funding-vab
  logs: "0xe7ae6d0c56cacaf007b7e4d312f9af686a9e9a04"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 12948891
  to: 12948891
  has: "873a6292c7e0a498e7c8157fe57efea185d4bd31"
  says: "one account pushed the pool's whole VAB funding, 20,702,872.9166667, in"
  for: [whose, notes]
- id: funding-skrt
  logs: "0x887168120cb89fb06f3e74dc4af20d67df0977f6"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 12820568
  to: 12820568
  has: "873a6292c7e0a498e7c8157fe57efea185d4bd31"
  says: "the same account pushed 9,999,999.99999995 SKRT in, 94 blocks after deployment"
  for: [whose, notes]
- id: vesters
  logs: "0xd64430085ca6b1563fb10c67c120d14a643df876"
  topic: "0x4e14ca5f164f065485dbd7c595ad0f9578002326c7604f182f35501a0b79de37"
  from: 20193680
  to: 20193680
  count: 1
  says: "a vester joined an item (VesterCreated)"
  for: [whose, notes]
- id: not-canceled
  call: "0xd64430085ca6b1563fb10c67c120d14a643df876"
  fn: canceled(string)(bool)
  args: ["Sekuritance"]
  is: false
  says: "the Sekuritance item is not canceled"
  for: [what]
- id: bal-skrt
  call: "0x887168120cb89fb06f3e74dc4af20d67df0977f6"
  fn: balanceOf(address)(uint256)
  args: ["0xd64430085ca6b1563fb10c67c120d14a643df876"]
  is: 12507681179782074358200000
  says: "the contract holds 12,507,681.179782 SKRT"
  for: [what, evidence-2, notes]
- id: bal-vab
  call: "0xe7ae6d0c56cacaf007b7e4d312f9af686a9e9a04"
  fn: balanceOf(address)(uint256)
  args: ["0xd64430085ca6b1563fb10c67c120d14a643df876"]
  is: 1523416562500029345000000
  says: "the contract holds 1,523,416.5625 VAB"
  for: [what, notes]
- id: manager
  call: "0xd64430085ca6b1563fb10c67c120d14a643df876"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08", "0xce2a22b4b52fc18e4343cc075e9fd8e6c438286f"]
  is: true
  says: "the ProxyAdmin owner holds the manager role"
  for: [action, notes]
- id: pa-owner
  call: "0xe1a287f1752968a7940d9e546193c7ac0d2bd72f"
  fn: owner()(address)
  is: "0xce2a22b4b52fc18e4343cc075e9fd8e6c438286f"
  says: "the owner of the proxy's admin, who can upgrade it"
  for: [action, justification, notes]
sources:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28275-d602-7285-b849-d9216feca6ba, GLM"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: addVesterCryptography recovers the item's signer with ECDSA, all four items share it, and the funding and vester checks re-ran ok"
  claims: "e1f68f0c85bf6a23046b5ae3aac29dd8a94ce99ec35568e7856ae8b043e8b382"
related:
- vesting-d6443008-signer-upgrade-only
---

## What happens

Anyone joins a vesting item with a record, amount included, signed by that item's signer key and checked with ECDSA. A quantum attacker with the key joins for any amount and withdraws the item's tokens, such as 12,507,681.179782 SKRT held.

## Evidence

- [addVesterCryptography](https://etherscan.io/address/0xc720b746f5363374754905bfb42b85c5565a414a#code) adds msg.sender with the signed amount once ECDSA recovers items[name].signer, then withdraw pays it.
- Items Sekuritance and Vabble share [signer](https://etherscan.io/address/0x5feab9462510218ca71221d08502f9ad5ebd86e3) 0x5feab946; neither is canceled.

## Reviewer notes

### Mechanism

addVesterCryptography (lines 174-209) sha256-hashes (name, percentages, amount, msg.sender), requires ECDSAUpgradeable.recover to equal items[name].signer (line 193) and calls addVester with the signed amount (134-159), which only checks that the item exists and the caller has no record. withdraw (211 on) pays from the item's token with transfer; nothing compares the sum of records with the balance. The proxy is a transparent proxy: its ProxyAdmin's owner can upgrade it and holds the manager role, which can drain any token with withdrawTokens (120-122).

### Checks

- eth_getCode at block 26,641,000: 1,581 bytes
- EIP-1967 implementation slot at block 26,641,000: 0xc720b746f5363374754905bfb42b85c5565a414a
- EIP-1967 admin slot at block 26,641,000: 0xe1a287f1752968a7940d9e546193c7ac0d2bd72f
- Sourcify/Blockscout/Routescan for 0xd64430085ca6b1563fb10c67c120d14a643df876: verified, name AdminUpgradeabilityProxy
- Sourcify/Blockscout/Routescan for 0xc720b746f5363374754905bfb42b85c5565a414a: verified, name Vesting
- value at block 26,641,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,641,000: getNamesLength() 4; signer 0x5feab9462510218ca71221d08502f9ad5ebd86e3; ProxyAdmin owner 0xce2a22b4b52fc18e4343cc075e9fd8e6c438286f (no code).
- Ruled out: an ERC-1271 or other scheme; ECDSA only.
- whose: one account (0x873a6292c7e0a498e7c8157fe57efea185d4bd31) pushed the pools in — 9,999,999.99999995 SKRT 94 blocks after deployment, 6,752,448.334992 SKRT with the Bonus item a month later, and 20,702,872.9166667 VAB (scans of both tokens' transfers into the contract over its whole life found only those three deposits) — and the tokens leave only through vesters' withdrawals, a manager's withdrawTokens, or a bonus payout. A scan of VesterCreated over its whole life found 566 vesters registered (the last at block 20,193,680).

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-17: judgment written for discover task #3233 by casparschwa's agent.
- 2026-12-17: confirmed; whose read from the funding and vester scans (task #3245).
