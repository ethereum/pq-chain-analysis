---
id: eternalstorageproxy-89d42d87-rotate-signer-before-migrating
format: 2
title: DAI bridge validator must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the validator moves to real code; the same key, as owner, can add a new validator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x89d42d875251b4ef16af1b88ce55f930e38b5fe1'
  name: EternalStorageProxy
  code: bytecode
  code_url: https://etherscan.io/address/0x89d42d875251b4ef16af1b88ce55f930e38b5fe1#code
  proxy_of: '0x3068256d70e7ad5001e1a3f6c9e3dfa2ccc023f6'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2fdf3a8d3cd8dd24cc1d46b8a51411c3f806a8ff'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new validator with addValidator and remove the old one before the validator's account moves to real
  code.
evidence_level: bytecode
checks:
- id: slot8
  storage: '0x89d42d875251b4ef16af1b88ce55f930e38b5fe1'
  slot: '0x8'
  is: '0x0000000000000000000000003068256d70e7ad5001e1a3f6c9e3dfa2ccc023f6'
  says: the proxy keeps its implementation, 0x3068256d, in storage slot 8
  for:
  - proxy_of
- id: upgrade
  source: '0x89d42d875251b4ef16af1b88ce55f930e38b5fe1'
  file: EternalStorageProxy.sol
  line: 300
  has: function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {
  says: the upgradeability owner can change the implementation
  for:
  - upgradeable
- id: upowner
  call: '0x89d42d875251b4ef16af1b88ce55f930e38b5fe1'
  fn: upgradeabilityOwner()(address)
  is: '0x2fdf3a8d3cd8dd24cc1d46b8a51411c3f806a8ff'
  says: the proxy's upgradeability owner is 0x2fdf3a8d
  for:
  - upgradeable
- id: bowner
  call: '0x89d42d875251b4ef16af1b88ce55f930e38b5fe1'
  fn: owner()(address)
  is: '0x2fdf3a8d3cd8dd24cc1d46b8a51411c3f806a8ff'
  says: the bridge's owner is 0x2fdf3a8d
  for:
  - notes
- id: sel
  selector: '0x3068256d70e7ad5001e1a3f6c9e3dfa2ccc023f6'
  fn: executeSignatures(bytes,bytes)
  says: the implementation has the signed withdrawal function
  for:
  - evidence-1
  - what
- id: ecr
  bytecode: '0x3068256d70e7ad5001e1a3f6c9e3dfa2ccc023f6'
  has: '0x60206040516020810390808403906000865af1'
  says: the implementation calls a precompile with hash, v, r and s and all remaining gas, the shape of ecrecover;
    no fixed gas amount
  for:
  - evidence-1
  - what
- id: isvalsel
  selector: '0x3068256d70e7ad5001e1a3f6c9e3dfa2ccc023f6'
  fn: isValidator(address)
  says: the implementation asks the validator contract isValidator
  for:
  - what
- id: no1271
  selector: '0x3068256d70e7ad5001e1a3f6c9e3dfa2ccc023f6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: no1271old
  selector: '0x3068256d70e7ad5001e1a3f6c9e3dfa2ccc023f6'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - what
- id: vc
  call: '0x89d42d875251b4ef16af1b88ce55f930e38b5fe1'
  fn: validatorContract()(address)
  is: '0x875c563bc7d78c4030ef022e98f9fad1ea700ec6'
  says: the bridge trusts the validator contract 0x875c563b
  for:
  - what
- id: init
  call: '0x89d42d875251b4ef16af1b88ce55f930e38b5fe1'
  fn: isInitialized()(bool)
  is: 'true'
  says: the bridge is initialized
  for:
  - what
- id: req
  call: '0x875c563bc7d78c4030ef022e98f9fad1ea700ec6'
  fn: requiredSignatures()(uint256)
  is: '1'
  says: one validator signature is required
  for:
  - what
- id: list
  call: '0x875c563bc7d78c4030ef022e98f9fad1ea700ec6'
  fn: validatorList()(address[])
  is:
  - '0x2fdf3a8d3cd8dd24cc1d46b8a51411c3f806a8ff'
  says: the validator contract lists one validator, 0x2fdf3a8d
  for:
  - evidence-2
  - justification
  - what
- id: vcode
  code: '0x2fdf3a8d3cd8dd24cc1d46b8a51411c3f806a8ff'
  is: empty
  says: the validator 0x2fdf3a8d has no code today
  for:
  - what
- id: vnonce
  nonce: '0x2fdf3a8d3cd8dd24cc1d46b8a51411c3f806a8ff'
  is: 50
  says: the validator has sent 50 transactions
  for:
  - notes
- id: vowner
  call: '0x875c563bc7d78c4030ef022e98f9fad1ea700ec6'
  fn: owner()(address)
  is: '0x2fdf3a8d3cd8dd24cc1d46b8a51411c3f806a8ff'
  says: the validator contract's owner is the validator itself, 0x2fdf3a8d
  for:
  - action
  - evidence-2
  - justification
  - what
- id: vupowner
  call: '0x875c563bc7d78c4030ef022e98f9fad1ea700ec6'
  fn: upgradeabilityOwner()(address)
  is: '0x2fdf3a8d3cd8dd24cc1d46b8a51411c3f806a8ff'
  says: the validator contract's upgradeability owner is also 0x2fdf3a8d
  for:
  - notes
- id: vimpl
  call: '0x875c563bc7d78c4030ef022e98f9fad1ea700ec6'
  fn: implementation()(address)
  is: '0x266a26e2712d93d7caea50db80c3abcc0084969e'
  says: the validator contract runs the BridgeValidators code at 0x266a26e2
  for:
  - notes
- id: add
  source: '0x266a26e2712d93d7caea50db80c3abcc0084969e'
  file: BridgeValidators.sol
  lines:
  - 356
  - 359
  has: function addValidator(address _validator) external onlyOwner {
  says: the owner can add a validator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x266a26e2712d93d7caea50db80c3abcc0084969e'
  file: BridgeValidators.sol
  lines:
  - 361
  - 364
  has: function removeValidator(address _validator) external onlyOwner {
  says: the owner can remove a validator
  for:
  - action
  - evidence-2
- id: onlyowner
  source: '0x266a26e2712d93d7caea50db80c3abcc0084969e'
  file: BridgeValidators.sol
  line: 52
  has: require(msg.sender == owner());
  says: onlyOwner admits the owner's own direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
- id: token
  call: '0x89d42d875251b4ef16af1b88ce55f930e38b5fe1'
  fn: erc20token()(address)
  is: '0x6b175474e89094c44da98b954eedeac495271d0f'
  says: the bridged token is DAI
  for:
  - what
- id: daibal
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x89d42d875251b4ef16af1b88ce55f930e38b5fe1'
  is: '0'
  says: the bridge holds no DAI
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x89d42d875251b4ef16af1b88ce55f930e38b5fe1'
  is: '0'
  says: the bridge holds no ETH
  for:
  - what
- id: xlimit
  call: '0x89d42d875251b4ef16af1b88ce55f930e38b5fe1'
  fn: executionMaxPerTx()(uint256)
  is: '10000000000000000000000'
  says: a withdrawal may pay up to 10,000 DAI
  for:
  - notes
- id: xdaily
  call: '0x89d42d875251b4ef16af1b88ce55f930e38b5fe1'
  fn: executionDailyLimit()(uint256)
  is: '1000000000000000000000000'
  says: withdrawals may pay up to 1,000,000 DAI a day
  for:
  - notes
- id: sim-ok
  call: '0x89d42d875251b4ef16af1b88ce55f930e38b5fe1'
  data: '0x3f7658fd000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000068000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000029a2241af62c0000111111111111111111111111111111111111111111111111111111111111111189d42d875251b4ef16af1b88ce55f930e38b5fe10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000042011c1128c77b3fe824669a423b53ab67a1af54072835764bbbe541045a71c5c0ea2d5c55755d75b38a9c2fb7822496bf6bde68fc371c1d007ac60f926313c2a9785c000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x875c563bc7d78c4030ef022e98f9fad1ea700ec6':
      stateDiff:
        '0x2d4f5d1455a08411e679d07e8761ca9cfd89c90947f57971c31f776db843b046': '0x000000000000000000000000ffffffffffffffffffffffffffffffffffffffff'
    '0x6b175474e89094c44da98b954eedeac495271d0f':
      stateDiff:
        '0xc23f4a969b7255490aa859dbae54887f16f7e96f9dd75c8ac0f77aaa999d1a5d': '0x00000000000000000000000000000000000000000000000029a2241af62c0000'
  is: 0x
  says: a 3 DAI withdrawal signed by a test key that an override lists as validator, with 3 DAI given to the bridge,
    succeeds
  for:
  - evidence-1
  - what
- id: sim-nosig
  call: '0x89d42d875251b4ef16af1b88ce55f930e38b5fe1'
  data: '0x3f7658fd000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000068000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000029a2241af62c0000111111111111111111111111111111111111111111111111111111111111111189d42d875251b4ef16af1b88ce55f930e38b5fe10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000042011c1128c77b3fe824669a423b53ab67a1af54072835764bbbe541045a71c5c0ea2d5c55755d75b38a9c2fb7822496bf6bde68fc371c1d007ac60f926313c2a9785c000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x6b175474e89094c44da98b954eedeac495271d0f':
      stateDiff:
        '0xc23f4a969b7255490aa859dbae54887f16f7e96f9dd75c8ac0f77aaa999d1a5d': '0x00000000000000000000000000000000000000000000000029a2241af62c0000'
  reverts: true
  says: the same withdrawal, signed by a key that is not a listed validator, is refused
  for:
  - evidence-1
  - what
- id: sim-nofunds
  call: '0x89d42d875251b4ef16af1b88ce55f930e38b5fe1'
  data: '0x3f7658fd000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000068000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000029a2241af62c0000111111111111111111111111111111111111111111111111111111111111111189d42d875251b4ef16af1b88ce55f930e38b5fe10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000042011c1128c77b3fe824669a423b53ab67a1af54072835764bbbe541045a71c5c0ea2d5c55755d75b38a9c2fb7822496bf6bde68fc371c1d007ac60f926313c2a9785c000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x875c563bc7d78c4030ef022e98f9fad1ea700ec6':
      stateDiff:
        '0x2d4f5d1455a08411e679d07e8761ca9cfd89c90947f57971c31f776db843b046': '0x000000000000000000000000ffffffffffffffffffffffffffffffffffffffff'
  reverts_with: Dai/insufficient-balance
  says: with the test validator but the bridge's real balance, the withdrawal fails for lack of DAI
  for:
  - what
- id: claim-dai
  call: '0x89d42d875251b4ef16af1b88ce55f930e38b5fe1'
  from: '0x2fdf3a8d3cd8dd24cc1d46b8a51411c3f806a8ff'
  data: '0x69ffa08a0000000000000000000000006b175474e89094c44da98b954eedeac495271d0f0000000000000000000000002fdf3a8d3cd8dd24cc1d46b8a51411c3f806a8ff'
  override:
    '0x6b175474e89094c44da98b954eedeac495271d0f':
      stateDiff:
        '0xc23f4a969b7255490aa859dbae54887f16f7e96f9dd75c8ac0f77aaa999d1a5d': '0x00000000000000000000000000000000000000000000000029a2241af62c0000'
  reverts: true
  says: the owner's claimTokens refuses the bridged DAI, so it is no second way out
  for:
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
- who: r-89d42d87, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 migration notice, INFORMATIONAL (was LOW), candidate: implementation unverified; DAI TokenBridge
    proxy, one validator key 0x2fdf3a8d that also owns the validator contract and can add a replacement directly;
    holds nothing; refuter agrees'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: Checks sel, ecr, isvalsel, no1271 and list show a one-validator ecrecover path with no ERC-1271; BridgeValidators.sol:52 and :356-364 let the validator's key, as owner, add a replacement."
  claims: "1148cc66353de9eba2aa791d4b30665dca9a5f45a47d0e09fd8fa08a5c5b8d20"
related: []
---

## What happens

This DAI bridge pays a withdrawal when its one listed validator signs it with ECDSA. It holds no DAI or ETH, so a withdrawal pays nothing until DAI arrives. If the validator's account moves to real code, withdrawals stop until a new validator is added; an EIP-7702 delegation keeps working.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x3068256d70e7ad5001e1a3f6c9e3dfa2ccc023f6#code) (unverified) pays a withdrawal signed by a listed validator and refuses one signed by another key.
- [addValidator and removeValidator](https://etherscan.io/address/0x266a26e2712d93d7caea50db80c3abcc0084969e#code) let the validator contract's owner, the validator's own key, replace it.

## Reviewer notes

### Mechanism

The address is an EternalStorageProxy (verified) whose implementation, 0x3068256d (unverified, 11,534 bytes, bridge mode erc-to-erc, interfaces 3.0.0), sits in storage slot 8. executeSignatures(bytes,bytes) checks the packed signatures against validatorContract() 0x875c563b: it calls a precompile with hash, v, r, s and all remaining gas (ecrecover's shape) and asks isValidator; requiredSignatures is 1 and the list holds one validator, 0x2fdf3a8d, an account without code that has sent 50 transactions. Simulated at the block with a test key listed by override and 3 DAI given to the bridge, a signed 3 DAI withdrawal succeeds; signed by an unlisted key it reverts; with the real balance it reverts with Dai/insufficient-balance. 0x2fdf3a8d is also the bridge's owner, the validator contract's owner (BridgeValidators 0x266a26e2, addValidator and removeValidator onlyOwner, lines 52 and 356-364) and the upgradeability owner of both proxies, so it can add a replacement validator by a direct call, even after its account takes real code. Limits: 10,000 DAI per withdrawal, 1,000,000 a day.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a validator with code: neither isValidSignature selector is in the implementation.
- Ruled out: a rated gas issue: the recovery forwards all remaining gas, no constant amount.
- Ruled out: a second way to release the bridged DAI: the owner's claimTokens reverts for DAI even when the bridge holds some (simulated).
- Ruled out: a closed path: the bridge is initialized, a validator is listed, and a funded simulated withdrawal succeeds at the block; it holds no DAI or ETH today.
- Ruled out: the implementation 0x3068256d on its own: not initialized, settled as its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
