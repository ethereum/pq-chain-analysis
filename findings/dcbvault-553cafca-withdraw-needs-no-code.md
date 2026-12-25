---
id: dcbvault-553cafca-withdraw-needs-no-code
format: 2
title: 'Stakers of this Decubate vault whose account has code cannot leave'
status: confirmed
severity: INFORMATIONAL
justification: 'The only exit refuses an account with code; 3 accounts with a stake already have some. An upgrade could change it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x553cafca30950bf1d6c131cd04d8b5dc3fa04422"
  name: "DCBVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x553cafca30950bf1d6c131cd04d8b5dc3fa04422#code
  proxy_of: '0x378dd49c82c64152fbe0441391f564c4f59aea18'
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x94bc6ef6fd7062698f91ee5aa2c92f0d1bf4aca4"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'In the next upgrade, let an account with code leave; a delegated staker can clear its delegation first and then leave.'
evidence_level: onchain
checks:
- id: impl
  storage: '0x553cafca30950bf1d6c131cd04d8b5dc3fa04422'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000378dd49c82c64152fbe0441391f564c4f59aea18'
  says: the proxy runs the code at 0x378dd49c
  for:
  - proxy_of
  - upgradeable
  - what
  - notes
- id: gate
  source: '0x378dd49c82c64152fbe0441391f564c4f59aea18'
  file: project:/contracts/DCBVault.sol
  line: 52
  has: require(!msg.sender.isContract(), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x378dd49c82c64152fbe0441391f564c4f59aea18'
  file: '@openzeppelin/contracts-upgradeable/utils/AddressUpgradeable.sol'
  line: 41
  has: return account.code.length > 0;
  says: the check reads the account's code size
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x378dd49c82c64152fbe0441391f564c4f59aea18'
  file: project:/contracts/DCBVault.sol
  lines:
  - 218
  - 218
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-withdrawall
  source: '0x378dd49c82c64152fbe0441391f564c4f59aea18'
  file: project:/contracts/DCBVault.sol
  lines:
  - 121
  - 121
  has: notContract
  says: withdrawAll carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x378dd49c82c64152fbe0441391f564c4f59aea18'
  file: project:/contracts/DCBVault.sol
  line: 240
  has: token.safeTransfer(msg.sender, currentAmount);
  says: the stake goes to the caller
  for:
  - what
  - notes
- id: plain-stake
  call: '0x553cafca30950bf1d6c131cd04d8b5dc3fa04422'
  data: '0xb9d02df40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e34f530821267c52036e8f36494f937ac672a024'
  is: '0x000000000000000000000000000000000000000000003221270a76b807367da20000000000000000000000000000000000000000000000000000000065c36b43000000000000000000000000000000000000000000003224f42723d4540000000000000000000000000000000000000000000000000000000000000000000000'
  says: 0xe34f5308 has 236,729.88 vault shares in pool 0
  for:
  - notes
- id: plain
  call: '0x553cafca30950bf1d6c131cd04d8b5dc3fa04422'
  data: '0x441a3e700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003221270a76b807367da2'
  from: '0xe34f530821267c52036e8f36494f937ac672a024'
  is: 0x
  says: a staker without code can leave through the proxy
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x553cafca30950bf1d6c131cd04d8b5dc3fa04422'
  data: '0x441a3e700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003221270a76b807367da2'
  from: '0xe34f530821267c52036e8f36494f937ac672a024'
  override:
    '0xe34f530821267c52036e8f36494f937ac672a024':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-code
  code: '0x8e224aee40af15849396c47eaf25f0669b26fcea'
  is: delegation
  says: another staker's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-stake
  call: '0x553cafca30950bf1d6c131cd04d8b5dc3fa04422'
  data: '0xb9d02df400000000000000000000000000000000000000000000000000000000000000000000000000000000000000008e224aee40af15849396c47eaf25f0669b26fcea'
  is: '0x000000000000000000000000000000000000000000002976361c1a020c5a9139000000000000000000000000000000000000000000000000000000006629f46b000000000000000000000000000000000000000000002c405b5bfc99e2ea00000000000000000000000000000000000000000000000000000000000000000000'
  says: 0x8e224aee has 195,797.64 vault shares in pool 0
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x553cafca30950bf1d6c131cd04d8b5dc3fa04422'
  data: '0x441a3e700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002976361c1a020c5a9139'
  from: '0x8e224aee40af15849396c47eaf25f0669b26fcea'
  reverts_with: contract not allowed
  says: that staker's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x553cafca30950bf1d6c131cd04d8b5dc3fa04422'
  data: '0x441a3e700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002976361c1a020c5a9139'
  from: '0x8e224aee40af15849396c47eaf25f0669b26fcea'
  override:
    '0x8e224aee40af15849396c47eaf25f0669b26fcea':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: exit-harvest
  source: '0x378dd49c82c64152fbe0441391f564c4f59aea18'
  file: project:/contracts/DCBVault.sol
  line: 249
  has: function harvest(uint256 _pid) public notContract whenNotPaused {
  says: harvest carries the same check
  for:
  - notes
- id: origin
  source: '0x378dd49c82c64152fbe0441391f564c4f59aea18'
  file: project:/contracts/DCBVault.sol
  line: 53
  has: require(msg.sender == tx.origin, "proxy contract not allowed");
  says: the check also requires the caller to be the transaction's sender
  for:
  - notes
- id: rescue
  source: '0x378dd49c82c64152fbe0441391f564c4f59aea18'
  file: project:/contracts/DCBVault.sol
  line: 177
  has: bool success = token.transfer(address(owner()), _amount);
  says: the owner's transferToken sends tokens only to the owner
  for:
  - notes
  - evidence-1
- id: masterchef
  call: '0x553cafca30950bf1d6c131cd04d8b5dc3fa04422'
  fn: masterchef()(address)
  is: '0x8704bb80e84ef740261c8ca3b728d246ba0648ec'
  says: the vault stakes in the master contract at 0x8704bb80
  for:
  - notes
  - whose
- id: mc-impl
  storage: '0x8704bb80e84ef740261c8ca3b728d246ba0648ec'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e23fa346eac4316bc2b070382461cd78c078a9e9'
  says: the master contract is a proxy that runs the code at 0xe23fa346
  for:
  - notes
- id: mc-rescue
  source: '0xe23fa346eac4316bc2b070382461cd78c078a9e9'
  file: project:/contracts/DecubateMasterChef.sol
  line: 108
  has: bool success = token.transfer(address(owner()), _amount);
  says: the master contract's transferToken sends tokens only to its owner
  for:
  - notes
  - evidence-1
- id: mc-unstake
  source: '0xe23fa346eac4316bc2b070382461cd78c078a9e9'
  file: project:/contracts/DecubateMasterChef.sol
  line: 340
  has: User storage user = users[_pid][msg.sender];
  says: the master contract's unStake pays only the staker that calls it, here the vault
  for:
  - notes
- id: pool-0
  call: '0x8704bb80e84ef740261c8ca3b728d246ba0648ec'
  fn: poolInfo(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,address)
  args:
  - 0
  is:
  - 500
  - 180
  - 2563744475748951281152286
  - 1706799851
  - 1743199200
  - 3000000000000000000000000
  - '0xfbcb5cbedeebcc55dcd136d34db1daaf74cf67e8'
  says: pool 0 of the master contract stakes ANIM (0xfbcb5cbe)
  for:
  - notes
- id: held-0
  call: '0x553cafca30950bf1d6c131cd04d8b5dc3fa04422'
  fn: balanceOf(uint256)(uint256)
  args:
  - 0
  is: 1775148254074756889360292
  says: the vault's stake in pool 0 is 1,775,148.25 ANIM
  for:
  - notes
  - whose
- id: mc-held
  call: '0xfbcb5cbedeebcc55dcd136d34db1daaf74cf67e8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8704bb80e84ef740261c8ca3b728d246ba0648ec'
  is: 17626279430087899692926126
  says: the master contract holds 17,626,279.43 ANIM for all its stakers
  for:
  - notes
- id: proxy-owner
  call: '0x94bc6ef6fd7062698f91ee5aa2c92f0d1bf4aca4'
  fn: owner()(address)
  is: '0x78b4fa341952b38396755af9c2031c5a588d6806'
  says: the proxy's admin, a ProxyAdmin, is owned by 0x78b4fa34
  for:
  - notes
  - justification
- id: proxy-owner-code
  code: '0x78b4fa341952b38396755af9c2031c5a588d6806'
  is: empty
  says: that owner has no code
  for:
  - notes
- id: proxy-owner-nonce
  nonce: '0x78b4fa341952b38396755af9c2031c5a588d6806'
  min: 1
  says: that owner has sent transactions
  for:
  - notes
- id: code-2
  code: '0x4128f29092cb7a2e26ac0d6528ad36f7ebe2fa09'
  is: delegation
  says: one of the 3 stakers with code has a delegation
  for:
  - notes
- id: stake-2
  call: '0x553cafca30950bf1d6c131cd04d8b5dc3fa04422'
  fn: users(uint256,address)(uint256,uint256,uint256,uint256)
  args:
  - 0
  - '0x4128f29092cb7a2e26ac0d6528ad36f7ebe2fa09'
  is:
  - 646911680143981743895
  - 1712379803
  - 700000000000000000000
  - 0
  says: one of the 3 coded stakers has shares in pool 0
  for:
  - notes
- id: code-3
  code: '0x657fd9babcd1521d9d0c98421a2bc0c0a99461c5'
  is: delegation
  says: one of the 3 stakers with code has a delegation
  for:
  - notes
- id: stake-3
  call: '0x553cafca30950bf1d6c131cd04d8b5dc3fa04422'
  fn: users(uint256,address)(uint256,uint256,uint256,uint256)
  args:
  - 0
  - '0x657fd9babcd1521d9d0c98421a2bc0c0a99461c5'
  is:
  - 34552713679899366591259
  - 1714028303
  - 37550000000000000000000
  - 0
  says: one of the 3 coded stakers has shares in pool 0
  for:
  - notes
- id: head-code
  code: '0x8e224aee40af15849396c47eaf25f0669b26fcea'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29fd6-ddf4-749b-9ec1-29aacddc4e9c, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: notContract gates withdraw, withdrawAll, harvest; a staker with code is refused, one without passes; 3 coded stakers read; transferToken pays only owners; ProxyAdmin owner is live"
  claims: "c4b3edf4714577295699dcbd50198701a6e904f899392c6ed3648fef90c2e694"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "f31a3d563913abec98a7270818a1e233fabcd31dfdffc252a6c6167dd1af2025"
related: []
---

## What happens

This Decubate staking vault gives users their stake back only when the user itself calls. That call refuses an account that has code. A staker whose account moves to code can't leave until the contract is upgraded. 3 stakers already have code.

## Evidence

- [withdraw and withdrawAll](https://etherscan.io/address/0x378dd49c82c64152fbe0441391f564c4f59aea18#code) refuse a caller that has code. No other function returns a stake to its owner.
- [A staker](https://etherscan.io/address/0x8e224aee40af15849396c47eaf25f0669b26fcea) with 195,797.64 vault shares in pool 0 already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0x378dd49c. withdraw, withdrawAll and harvest carry notContract, which reads the caller's code size, and pay only the caller. notContract also requires the caller to be the transaction's sender, which a migrated account that sends its own transactions passes. The stakes sit in Decubate's master contract 0x8704bb80, itself a proxy, not here: its pool 0 stakes ANIM, 1,775,148.25 ANIM recorded for this vault, the stakers' money; the master contract holds 17,626,279.43 ANIM for all its stakers. The owner's transferToken, here and in the master contract, sends tokens only to that owner; no function returns a stake to its holder. The proxy's admin is a ProxyAdmin owned by 0x78b4fa34, an account without code that has sent transactions. It can replace the code, and only that would let an account with code out in place; nothing obliges it to.

At the block, 21 accounts have a stake in 1 pool; 3 of them have code, all of it EIP-7702 delegations. A delegated account can clear its delegation with its key and then leave; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 3 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, through the proxy: 0xe34f5308, which has no code, can leave, and is refused once it has one byte of code. 0x8e224aee is refused as it is.
- Every account that ever sent the vault a transaction or appears in its events was listed, and its shares in every pool of the master contract and its code read at the block; the shares found add up to each pool's total.
- Read at the block: the master contract's pools and implementation, the vault's stakes, what the master contract holds, the ProxyAdmin's owner and that owner's code and nonce.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4605: filed as a PQ-26 candidate: the proxy runs a code whose exit refuses a caller with code; found by listing the delegate calls to those codes.
- 2026-12-22: #4649: every claim checked against the chain at the block; holdings, rescue paths and the proxy's owner added. The counts of 21 stakers and 3 with code stand.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 21 accounts; at 26,699,774, 3 have EIP-7702 delegations: 0x8e224aee40af15849396c47eaf25f0669b26fcea, 0x4128f29092cb7a2e26ac0d6528ad36f7ebe2fa09, 0x657fd9babcd1521d9d0c98421a2bc0c0a99461c5.
