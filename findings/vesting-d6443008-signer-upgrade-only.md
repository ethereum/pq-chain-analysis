---
id: vesting-d6443008-signer-upgrade-only
format: 2
title: Vesting signer key is replaceable only by upgrade before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, vesters lose the signed joining and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd64430085ca6b1563fb10c67c120d14a643df876'
  name: Vesting
  code: verified
  code_url: https://etherscan.io/address/0xc720b746f5363374754905bfb42b85c5565a414a#code
  proxy_of: '0xc720b746f5363374754905bfb42b85c5565a414a'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe1a287f1752968a7940d9e546193c7ac0d2bd72f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade to code that can replace the item signer before its account takes real code, or add vesters with
  addMultipleVesters.
evidence_level: source
checks:
- id: recover
  source: '0xc720b746f5363374754905bfb42b85c5565a414a'
  file: contracts/Vesting.sol
  line: 193
  has: bool recovered = ECDSAUpgradeable.recover(messageHash, signature) == items[_name].signer;
  says: the signature is recovered with ECDSA and compared with the item's stored signer
  for:
  - evidence-1
  - justification
  - what
- id: req
  source: '0xc720b746f5363374754905bfb42b85c5565a414a'
  file: contracts/Vesting.sol
  line: 195
  has: 'require(recovered == true, ''VESTING: Record not found'');'
  says: the vester is added only when the recovered address is the stored signer
  for:
  - evidence-1
  - what
- id: zero
  source: '0xc720b746f5363374754905bfb42b85c5565a414a'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 68
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: a recovery that returns no address reverts
  for:
  - justification
  - what
- id: len
  source: '0xc720b746f5363374754905bfb42b85c5565a414a'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 28
  has: if (signature.length != 65) {
  says: only 65-byte signatures are accepted
  for:
  - evidence-1
- id: additem
  source: '0xc720b746f5363374754905bfb42b85c5565a414a'
  file: contracts/Vesting.sol
  line: 76
  has: 'require(items[_name].amount == 0, ''VESTING: Item already exists'');'
  says: addItem, which sets the signer, refuses an existing item
  for:
  - evidence-2
  - what
- id: addfail
  call: '0xd64430085ca6b1563fb10c67c120d14a643df876'
  from: '0xce2a22b4b52fc18e4343cc075e9fd8e6c438286f'
  fn: addItem(address,string,uint256,uint256,uint256,uint256,uint256,address)()
  args:
  - '0x887168120cb89fb06f3e74dc4af20d67df0977f6'
  - Sekuritance
  - 1
  - 1
  - 1
  - 1
  - 1
  - '0xce2a22b4b52fc18e4343cc075e9fd8e6c438286f'
  reverts_with: 'VESTING: Item already exists'
  says: the manager's attempt to re-add an existing item with a new signer reverts
  for:
  - evidence-2
  - justification
  - what
- id: edit
  source: '0xc720b746f5363374754905bfb42b85c5565a414a'
  file: contracts/Vesting.sol
  lines:
  - 104
  - 107
  has: if (_startTime != 0) items[_name].startTime = _startTime;
  says: editItem changes only the item's times, not its signer
  for:
  - evidence-2
  - justification
  - what
- id: n
  call: '0xd64430085ca6b1563fb10c67c120d14a643df876'
  fn: getNamesLength()(uint256)
  is: '4'
  says: the proxy has 4 vesting items
  for:
  - what
- id: i1
  call: '0xd64430085ca6b1563fb10c67c120d14a643df876'
  fn: items(string)(address,string,uint256,uint256,uint256,uint256,uint256,address)
  args:
  - Sekuritance
  is:
  - '0x887168120cb89fb06f3e74dc4af20d67df0977f6'
  - Sekuritance
  - '9999999999999950000000000'
  - '1626134400'
  - '2592000'
  - '107345'
  - '1625257800'
  - '0x5feab9462510218ca71221d08502f9ad5ebd86e3'
  says: item Sekuritance exists and trusts signer 0x5feab946...86e3
  for:
  - what
- id: i2
  call: '0xd64430085ca6b1563fb10c67c120d14a643df876'
  fn: items(string)(address,string,uint256,uint256,uint256,uint256,uint256,address)
  args:
  - Direwolf Fundraiser
  is:
  - '0xbdea5bb640dbfc4593809deec5cdb8f99b704cd2'
  - Direwolf Fundraiser
  - '4944410933374270'
  - '1627128000'
  - '0'
  - '0'
  - '1627128000'
  - '0x5feab9462510218ca71221d08502f9ad5ebd86e3'
  says: item Direwolf Fundraiser exists and trusts the same signer
  for:
  - what
- id: i3
  call: '0xd64430085ca6b1563fb10c67c120d14a643df876'
  fn: items(string)(address,string,uint256,uint256,uint256,uint256,uint256,address)
  args:
  - Vabble
  is:
  - '0xe7ae6d0c56cacaf007b7e4d312f9af686a9e9a04'
  - Vabble
  - '20702872916666700000000000'
  - '1640962780'
  - '1'
  - '1'
  - '1625257800'
  - '0x5feab9462510218ca71221d08502f9ad5ebd86e3'
  says: item Vabble exists and trusts the same signer
  for:
  - what
- id: i4
  call: '0xd64430085ca6b1563fb10c67c120d14a643df876'
  fn: items(string)(address,string,uint256,uint256,uint256,uint256,uint256,address)
  args:
  - Sekuritance Bonus
  is:
  - '0x887168120cb89fb06f3e74dc4af20d67df0977f6'
  - Sekuritance Bonus
  - '6752448334992000000000000'
  - '1636804800'
  - '2592000'
  - '86400'
  - '1636804800'
  - '0x5feab9462510218ca71221d08502f9ad5ebd86e3'
  says: item Sekuritance Bonus exists and trusts the same signer
  for:
  - what
- id: c1
  call: '0xd64430085ca6b1563fb10c67c120d14a643df876'
  fn: canceled(string)(bool)
  args:
  - Sekuritance
  is: false
  says: item Sekuritance is not canceled
  for:
  - what
- id: c2
  call: '0xd64430085ca6b1563fb10c67c120d14a643df876'
  fn: canceled(string)(bool)
  args:
  - Direwolf Fundraiser
  is: false
  says: item Direwolf Fundraiser is not canceled
  for:
  - what
- id: c3
  call: '0xd64430085ca6b1563fb10c67c120d14a643df876'
  fn: canceled(string)(bool)
  args:
  - Vabble
  is: false
  says: item Vabble is not canceled
  for:
  - what
- id: c4
  call: '0xd64430085ca6b1563fb10c67c120d14a643df876'
  fn: canceled(string)(bool)
  args:
  - Sekuritance Bonus
  is: false
  says: item Sekuritance Bonus is not canceled
  for:
  - what
- id: skey
  code: '0x5feab9462510218ca71221d08502f9ad5ebd86e3'
  is: empty
  says: the stored signer has no code at the block
  for:
  - what
- id: snonce
  nonce: '0x5feab9462510218ca71221d08502f9ad5ebd86e3'
  is: 553
  says: the stored signer has sent 553 transactions
  for:
  - notes
- id: upg
  call: '0xe1a287f1752968a7940d9e546193c7ac0d2bd72f'
  from: '0xce2a22b4b52fc18e4343cc075e9fd8e6c438286f'
  data: '0x99a88ec4000000000000000000000000d64430085ca6b1563fb10c67c120d14a643df876000000000000000000000000c720b746f5363374754905bfb42b85c5565a414a'
  is: 0x
  says: a simulated upgrade(proxy, implementation) from the admin's owner succeeds
  for:
  - action
  - evidence-3
  - justification
  - what
- id: upgno
  call: '0xe1a287f1752968a7940d9e546193c7ac0d2bd72f'
  from: '0x5feab9462510218ca71221d08502f9ad5ebd86e3'
  data: '0x99a88ec4000000000000000000000000d64430085ca6b1563fb10c67c120d14a643df876000000000000000000000000c720b746f5363374754905bfb42b85c5565a414a'
  reverts_with: 'Ownable: caller is not the owner'
  says: the same upgrade from another account reverts
  for:
  - evidence-3
- id: paowner
  call: '0xe1a287f1752968a7940d9e546193c7ac0d2bd72f'
  fn: owner()(address)
  is: '0xce2a22b4b52fc18e4343cc075e9fd8e6c438286f'
  says: the proxy admin's owner
  for:
  - action
  - evidence-3
  - what
- id: paimpl
  call: '0xe1a287f1752968a7940d9e546193c7ac0d2bd72f'
  fn: getProxyImplementation(address)(address)
  args:
  - '0xd64430085ca6b1563fb10c67c120d14a643df876'
  is: '0xc720b746f5363374754905bfb42b85c5565a414a'
  says: the proxy admin reports the Vesting implementation
  for:
  - notes
- id: ownercode
  code: '0xce2a22b4b52fc18e4343cc075e9fd8e6c438286f'
  is: empty
  says: the admin's owner has no code
  for:
  - evidence-3
- id: mgrsrc
  source: '0xc720b746f5363374754905bfb42b85c5565a414a'
  file: contracts/Vesting.sol
  line: 161
  has: function addMultipleVesters(AddMultipleVesters calldata vester) external onlyManager {
  says: a manager adds vesters without a signature
  for:
  - action
  - what
- id: mgr
  call: '0xd64430085ca6b1563fb10c67c120d14a643df876'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0xce2a22b4b52fc18e4343cc075e9fd8e6c438286f'
  is: true
  says: the admin's owner holds MANAGER_ROLE
  for:
  - action
  - what
- id: smgr
  call: '0xd64430085ca6b1563fb10c67c120d14a643df876'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0x5feab9462510218ca71221d08502f9ad5ebd86e3'
  is: false
  says: the stored signer does not hold MANAGER_ROLE
  for:
  - notes
- id: mgradd
  call: '0xd64430085ca6b1563fb10c67c120d14a643df876'
  from: '0xce2a22b4b52fc18e4343cc075e9fd8e6c438286f'
  data: '0x93733cdf000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000240000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000006566162626c6500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000640000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: a simulated addMultipleVesters from the manager, adding a vester to Vabble, succeeds
  for:
  - action
  - justification
  - what
- id: cancelsrc
  source: '0xc720b746f5363374754905bfb42b85c5565a414a'
  file: contracts/Vesting.sol
  line: 111
  has: function setCanceled(string memory _name, bool _canceled) external onlyManager {
  says: a manager can cancel or reopen an item
  for:
  - notes
- id: sweep
  source: '0xc720b746f5363374754905bfb42b85c5565a414a'
  file: contracts/Vesting.sol
  lines:
  - 120
  - 121
  has: IERC20(_token).transfer(_to, IERC20(_token).balanceOf(address(this)));
  says: a manager can move any token balance out
  for:
  - notes
- id: bskrt
  call: '0x887168120cb89fb06f3e74dc4af20d67df0977f6'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd64430085ca6b1563fb10c67c120d14a643df876'
  is: '12507681179782074358200000'
  says: the proxy's SKRT balance
  for:
  - notes
- id: bdw
  call: '0xbdea5bb640dbfc4593809deec5cdb8f99b704cd2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd64430085ca6b1563fb10c67c120d14a643df876'
  is: '1226563451582642'
  says: the proxy's DIREWOLF balance
  for:
  - notes
- id: bvab
  call: '0xe7ae6d0c56cacaf007b7e4d312f9af686a9e9a04'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd64430085ca6b1563fb10c67c120d14a643df876'
  is: '1523416562500029345000000'
  says: the proxy's VAB balance
  for:
  - notes
- id: bninu
  call: '0x19a7070ef09c26f787226ea8097e3d9346e72096'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd64430085ca6b1563fb10c67c120d14a643df876'
  is: '350000000000'
  says: the proxy's NINU balance
  for:
  - notes
- id: sskrt
  call: '0x887168120cb89fb06f3e74dc4af20d67df0977f6'
  fn: symbol()(string)
  is: SKRT
  says: token symbol SKRT
  for:
  - notes
- id: sdw
  call: '0xbdea5bb640dbfc4593809deec5cdb8f99b704cd2'
  fn: symbol()(string)
  is: DIREWOLF
  says: token symbol DIREWOLF
  for:
  - notes
- id: svab
  call: '0xe7ae6d0c56cacaf007b7e4d312f9af686a9e9a04'
  fn: symbol()(string)
  is: VAB
  says: token symbol VAB
  for:
  - notes
- id: sninu
  call: '0x19a7070ef09c26f787226ea8097e3d9346e72096'
  fn: symbol()(string)
  is: NINU
  says: token symbol NINU
  for:
  - notes
- id: "who-sends"
  source: "0xc720b746f5363374754905bfb42b85c5565a414a"
  file: "contracts/Vesting.sol"
  line: 174
  has: "function addVesterCryptography("
  says: "any account can call addVesterCryptography, each with a signature that names it"
  for:
  - what
  - justification
  - notes
- id: "way-out"
  source: "0xc720b746f5363374754905bfb42b85c5565a414a"
  file: "contracts/Vesting.sol"
  lines: [161, 172]
  has: "function addMultipleVesters(AddMultipleVesters calldata vester) external onlyManager {"
  says: "the manager can add vesters directly"
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-d6443008, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: signer-upgrade-only: items'' signer has no setter, only a proxy upgrade replaces it; the signer
    is not a manager, so not PQ-19; refuter agreed'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signer fixed per item: Vesting.sol:193-195 checks items[_name].signer, the addItem re-add reverts, editItem sets only times; upgrade from the admin owner succeeds; 4 items live, none canceled"
  claims: "df761034bc8874a9ed52235b26919910f3e3b24edf668a552974a545adf1aab4"
- who: "skylenet:T-01a2bde8-f984-75f4-bfa1-181262737cc4, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: addVesterCryptography recovers item signer (same 0x5feab\u202686e3 for all 4 items); addItem/edit cannot change it; admin can upgrade."
  claims: "2bd888674925dd24c192879c500adc83334539d9e9e6b225e6fd9b3895c2801b"
related: []
---

## What happens

Vesters join its 4 vesting items with an ECDSA signature from one stored signer key; no item is canceled. If that key's account takes real code, joining by signature stops. Vesters cannot make it vouch. Only a proxy upgrade replaces the key; the manager can still add vesters directly.

## Evidence

- [addVesterCryptography](https://etherscan.io/address/0xc720b746f5363374754905bfb42b85c5565a414a#code) recovers the signature with ECDSA and requires the item's stored signer.
- [addItem](https://etherscan.io/address/0xc720b746f5363374754905bfb42b85c5565a414a#code) refuses an existing item and editItem leaves the signer unchanged.
- The [proxy admin](https://etherscan.io/address/0xe1a287f1752968a7940d9e546193c7ac0d2bd72f#code) lets its owner, an account with no code, upgrade the proxy.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose admin contract reports implementation 0xc720...414a (Vesting). addVesterCryptography (lines 174-209) hashes the terms and msg.sender, recovers a 65-byte signature with ECDSA (line 193; the library requires a non-zero result, line 68) and requires it to equal items[_name].signer (line 195); it then records the vester and, once the item has started, pays the first withdrawal. All 4 items store signer 0x5feab946...86e3, an account with no code and nonce 553. The signer is written only by addItem (line 81-90), which refuses an existing name (line 76; a manager call reverts with that reason), and editItem (lines 104-107) changes only times. The proxy admin's owner 0xce2a...286f, an account with no code, can upgrade (a simulated upgrade from it returns; from another account it reverts). The same account holds MANAGER_ROLE, so it can add vesters without a signature through addMultipleVesters (line 161; simulated, it returns). setCanceled (line 111, manager) is the guard that would close an item: every item reads canceled false. withdrawTokens (lines 120-121, manager) moves any token balance out. Amended text: vesters need the key's signature and lose the signed joining when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Their way out needs no signature of it: withdraw pays vesters already registered, and the manager can add them directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the recovered address is compared directly with the stored signer (line 193) and the library takes only 65-byte signatures (line 28).
- Ruled out: a closed path: all 4 items exist with a non-zero amount and canceled reads false for each.
- Ruled out: a key already with code: the stored signer has no code at the block.
- Ruled out: rotate-signer-before-migrating: no function rewrites an existing item's signer; addItem reverts for an existing name and editItem sets only times.
- Ruled out: a signed path as the only exit: the manager's withdrawTokens moves token balances out (lines 120-121); the proxy holds SKRT, DIREWOLF, VAB and NINU balances.
- Ruled out: a signer that is the manager: the stored signer does not hold MANAGER_ROLE, so it cannot add vesters directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: #6034: the check on who sends the signature now says that it names the caller.
