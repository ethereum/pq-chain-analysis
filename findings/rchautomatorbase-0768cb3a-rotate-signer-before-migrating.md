---
id: rchautomatorbase-0768cb3a-rotate-signer-before-migrating
format: 2
title: RCH automator mints stop once its maker key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the maker moves to real code, and the factory's owner can enable a replacement
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0768cb3ab4616d340c4adb42d948c76335476b4d'
  name: RCHAutomatorBase
  code: verified
  code_url: https://etherscan.io/address/0xea0c7a617b7ce0e82607eefabb54a74442bd034c#code
  proxy_of: '0xea0c7a617b7ce0e82607eefabb54a74442bd034c'
  copies: 17
  family: 7b9b7fbc1027a8bf1c5315359a6f05ff
  upgradeable: 'no'
  admin: '0x546170856e349eab3ef093343cb527504fd9f1d2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Enable a replacement maker key with enableMakers before the current maker moves its account to real code.
evidence_level: source
checks:
- id: deposit
  source: '0xea0c7a617b7ce0e82607eefabb54a74442bd034c'
  file: contracts/automators/bases/RCHAutomatorBase.sol
  line: 163
  has: collateral.safeTransferFrom(_msgSender(), address(this), amount);
  says: deposit takes the collateral token from the caller into the automator
  for:
  - what
- id: rch
  source: '0xea0c7a617b7ce0e82607eefabb54a74442bd034c'
  file: contracts/automators/bases/RCHAutomatorBase.sol
  line: 152
  has: 'require(RCH == collateral_, "Automator: invalid collateral");'
  says: the collateral is the RCH token
  for:
  - what
- id: onlyowner
  source: '0xea0c7a617b7ce0e82607eefabb54a74442bd034c'
  file: contracts/automators/bases/RCHAutomatorBase.sol
  line: 209
  has: ) external nonReentrant onlyOwner {
  says: mintProducts is restricted to the owner
  for:
  - what
- id: checkowner
  source: '0xea0c7a617b7ce0e82607eefabb54a74442bd034c'
  file: contracts/automators/bases/RCHAutomatorBase.sol
  line: 142
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: the owner check compares the caller with the stored owner
  for:
  - what
- id: recover
  source: '0xea0c7a617b7ce0e82607eefabb54a74442bd034c'
  file: contracts/automators/bases/RCHAutomatorBase.sol
  line: 232
  has: (address signer, ) = signatures.toEthSignedMessageHash().tryRecover(signature);
  says: mintProducts recovers the batch signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: maker
  source: '0xea0c7a617b7ce0e82607eefabb54a74442bd034c'
  file: contracts/automators/bases/RCHAutomatorBase.sol
  line: 233
  has: 'require(IAutomatorFactory(factory).makers(signer), "Automator: invalid maker");'
  says: the recovered address must be a maker in the factory's list
  for:
  - evidence-1
  - justification
  - what
- id: makers-map
  source: '0x3079993b5be4d18d504a6e58939ac6637d47dc1a'
  file: contracts/mocks/automators/RCHAutomatorFactory.sol
  line: 14
  has: mapping(address => bool) public makers;
  says: the trusted makers are stored in the factory, not in the automator
  for:
  - evidence-1
- id: ecdsa-zero
  source: '0xea0c7a617b7ce0e82607eefabb54a74442bd034c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 142
  has: if (signer == address(0))
  says: a recovery that returns no address yields address(0)
  for:
  - what
- id: maker-zero
  call: '0x3079993b5be4d18d504a6e58939ac6637d47dc1a'
  fn: makers(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address is not a maker, so a failed recovery reverts
  for:
  - what
- id: enable
  source: '0x3079993b5be4d18d504a6e58939ac6637d47dc1a'
  file: contracts/mocks/automators/RCHAutomatorFactory.sol
  line: 89
  has: function enableMakers(address[] calldata makers_) external onlyOwner {
  says: enableMakers adds makers and only the factory's owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: disable
  source: '0x3079993b5be4d18d504a6e58939ac6637d47dc1a'
  file: contracts/mocks/automators/RCHAutomatorFactory.sol
  line: 96
  has: function disableMakers(address[] calldata makers_) external onlyOwner {
  says: disableMakers removes makers and only the factory's owner can call it
  for:
  - evidence-2
  - what
- id: factory-owner
  call: '0x3079993b5be4d18d504a6e58939ac6637d47dc1a'
  fn: owner()(address)
  is: '0xd707a174ec84336214be93441e4c01cffb06bfaa'
  says: the factory's owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: factory-owner-code
  code: '0xd707a174ec84336214be93441e4c01cffb06bfaa'
  is: empty
  says: the factory's owner is an account without code
  for:
  - action
- id: factory-owner-nonce
  nonce: '0xd707a174ec84336214be93441e4c01cffb06bfaa'
  min: 1
  says: the factory's owner has sent transactions
  for:
  - action
- id: owner
  call: '0x0768cb3ab4616d340c4adb42d948c76335476b4d'
  fn: owner()(address)
  is: '0x546170856e349eab3ef093343cb527504fd9f1d2'
  says: the automator's owner at the block
  for:
  - notes
- id: owner-code
  code: '0x546170856e349eab3ef093343cb527504fd9f1d2'
  is: delegation
  target: '0x80296ff8d1ed46f8e3c7992664d13b833504c2bb'
  says: the automator's owner holds an EIP-7702 delegation, not real code
  for:
  - notes
- id: owner-nonce
  nonce: '0x546170856e349eab3ef093343cb527504fd9f1d2'
  min: 1
  says: the automator's owner has sent transactions
  for:
  - notes
- id: maker-on
  call: '0x3079993b5be4d18d504a6e58939ac6637d47dc1a'
  fn: makers(address)(bool)
  args:
  - '0xc59023d3fdd79fcee662d1f06eba0b1bfd49b8f3'
  is: true
  says: the maker whose signature the last mint carried is still enabled at the block
  for:
  - evidence-3
- id: maker-code
  code: '0xc59023d3fdd79fcee662d1f06eba0b1bfd49b8f3'
  is: empty
  says: that maker's account has no code at the block
  for:
  - evidence-3
- id: maker-nonce
  nonce: '0xc59023d3fdd79fcee662d1f06eba0b1bfd49b8f3'
  min: 1
  says: that maker has sent transactions
  for:
  - evidence-3
- id: vault-on
  call: '0x3079993b5be4d18d504a6e58939ac6637d47dc1a'
  fn: vaults(address)(bool)
  args:
  - '0xde417ea3a884a34a8f2dc32b4b0a1a9c3c9b61a0'
  is: true
  says: the vault of the last mint is still enabled at the block
  for:
  - notes
- id: tx
  tx: '0x1a72d59dd25dd7c9ea65c9e316f28bf359ae3961eb8596dd6cf06c528444fb64'
  to: '0x0768cb3ab4616d340c4adb42d948c76335476b4d'
  ok: true
  says: the owner's mint through this automator succeeded
  for:
  - evidence-3
- id: clone
  code: '0x0768cb3ab4616d340c4adb42d948c76335476b4d'
  is: contract
  bytes: 45
  says: this address is a 45-byte clone that delegates to the implementation
  for:
  - notes
- id: no-1271
  bytecode: '0xea0c7a617b7ce0e82607eefabb54a74442bd034c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xea0c7a617b7ce0e82607eefabb54a74442bd034c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: no-enable
  selector: '0xea0c7a617b7ce0e82607eefabb54a74442bd034c'
  fn: enableMakers(address[])
  absent: true
  says: the automator's code has no function to change the factory's maker list
  for:
  - what
- id: no-disable
  selector: '0xea0c7a617b7ce0e82607eefabb54a74442bd034c'
  fn: disableMakers(address[])
  absent: true
  says: the automator's code has no function to remove a maker
  for:
  - notes
- id: supply
  call: '0x0768cb3ab4616d340c4adb42d948c76335476b4d'
  fn: totalSupply()(uint256)
  is: 1000
  says: the automator has 1,000 shares in all at the block
  for:
  - notes
- id: dead-shares
  call: '0x0768cb3ab4616d340c4adb42d948c76335476b4d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  is: 1000
  says: all of its shares sit at the dead address
  for:
  - notes
- id: zrch-bal
  call: '0x893b33977395642039de1b04a0cc788b4af0ba08'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0768cb3ab4616d340c4adb42d948c76335476b4d'
  is: 880
  says: the automator holds 880 wei of its zRCH share token
  for:
  - notes
- id: rch-bal
  call: '0x57b96d4af698605563a4653d882635da59bf11af'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0768cb3ab4616d340c4adb42d948c76335476b4d'
  is: 0
  says: the automator holds no RCH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0768cb3a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17, INFORMATIONAL: this RCHAutomatorBase (behind the proxy 0xea0c7a617b7ce0e82607eefabb54a74442bd034c)
    authorises a signed batch only when the recovered address is a maker in its immutable factory (RCHAutomatorBase.sol
    233, IAutomatorFactory(factory).makers(signer); a failed recovery gives address(0), which is not a maker). The
    factory 0x3079993b...dc1a''s owner 0xD707A174ec84336214be93441e4c01cffb06bfaa (no code, nonce 32) enables and
    disables makers with enableMakers, onlyOwner, and the automator''s own code has no such setter, so a maker whose
    account takes real code needs the factory owner to enable another key before it migrates. The path is open but
    idle at the block: the automator''s owner 0x54617085...f1d2 is live (7702 delegation, nonce 1,185), maker 0xc59023d3...b8f3
    is enabled and code-less (nonce 1,172), the vault 0xde417ea3...61a0 is enabled, and the address had 0 calls
    in 90 days and holds 880 wei zRCH. The refuter agreed with no objection and re-decoded the batch transaction
    and the maker reads itself. The maker mapping cannot be enumerated, so the card does not claim this is the only
    maker.'
- who: "reader-63"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintProducts recovers the batch signature with ECDSA and requires the result to be a maker in the factory (RCHAutomatorBase.sol 228-233), and the factory's owner enables replacements with enableMakers, onlyOwner."
  claims: "543fd2b6c6522feb207a91843d8c97c17151385e5ebfd855eb5e2360c1ed5807"
related: []
---

## What happens

This automator takes RCH deposits; only its owner mints products, with a signature from a maker its factory lists. A maker whose account takes real code recovers to no address, so its batches revert; an EIP-7702 delegation still works. Only the factory's owner can enable a replacement key.

## Evidence

- [mintProducts](https://etherscan.io/address/0xea0c7a617b7ce0e82607eefabb54a74442bd034c#code) recovers the batch signature with ECDSA and accepts it only from an address the factory lists as a maker.
- [The factory](https://etherscan.io/address/0x3079993b5be4d18d504a6e58939ac6637d47dc1a#code) adds and removes makers with enableMakers and disableMakers, and only its owner can call them.
- The owner's mint through this automator went through in [this transaction](https://etherscan.io/tx/0x1a72d59dd25dd7c9ea65c9e316f28bf359ae3961eb8596dd6cf06c528444fb64); the maker it carries, 0xc590…b8f3, is still enabled and has no code at the block.

## Reviewer notes

### Mechanism

mintProducts (RCHAutomatorBase.sol, line 206) is onlyOwner (line 209): _checkOwner compares the caller with owner() (line 142). It XORs keccak256(abi.encodePacked(maker, makerSignature)) over the batch (line 228), recovers the batch signature with ECDSA (line 232) and requires the result to be a maker the factory lists (line 233). The factory is fixed at deployment (lines 64 and 103); its makers mapping (RCHAutomatorFactory.sol, line 14) is written by enableMakers and disableMakers, both onlyOwner (lines 89 to 101). A recovery that yields no address returns address(0) (ECDSA.sol, lines 139 to 142) and makers(address(0)) is false, so the call reverts. The automator has no function that writes the factory's maker list (its code holds no enableMakers or disableMakers selector).

### Checks

- Header facts: this address alone, at block 26,438,999; 17 addresses run this code.
- Ruled out: an ERC-1271 path for a maker with code: neither isValidSignature selector is in the implementation's code, and the recovered address is never called.
- Ruled out: the key unset, dead or another address: the factory lists 0xc590…b8f3 as a maker at the block, that account has no code and has sent transactions, and the input of the owner's mint in tx 0x1a72d59d…fb64 names it as the maker while the outer signature recovers to the same address.
- Ruled out: the path closed: the automator's owner is a live account (nonce 1,185, an EIP-7702 delegation, not real code), the vault of its last mint is still enabled, and the factory's owner is a live account (nonce 32) who can enable another maker. It is idle, not closed: the study's table records 102 recoveries by this address, all to 0xc590…b8f3, the last at block 22,773,055, nothing called it in the 90 days to the block, all 1,000 of its shares sit at the dead address, and it holds 880 wei of zRCH and no RCH.
- Ruled out: a fixed gas amount or a failing transaction under the change: no call gives the precompile a fixed amount of gas, and the dossier has no replay of this family.
- Ruled out: a direct call that mints without the signature: mintProducts is the only function that mints products and it always takes one; burnProducts, deposit, withdraw and claimRedemptions need no maker signature, so nothing else stops when the maker migrates.
- Ruled out: another party's reliance on a signature checked later: the maker's signature is checked in the same call that mints, so this is a notice rather than a rated finding.
- Ruled out: the other 16 addresses that run this code are their own rows: this card reads this address's state only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
