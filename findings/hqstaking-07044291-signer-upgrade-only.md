---
id: hqstaking-07044291-signer-upgrade-only
format: 2
title: 'Staked tokens lock if HQStaking''s signer takes real code'
status: confirmed
severity: HIGH
justification: 'If the signer takes real code, users can''t unstake their tokens or make it vouch; only the live admin''s upgrade helps.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x070442919a7f627b81013e4b69ad0dd22b689d41'
  name: HQStaking
  code: verified
  code_url: https://etherscan.io/address/0xd850897e26b7b77061b9c97b2d6bd8340d57b92c#code
  proxy_of: '0xd850897e26b7b77061b9c97b2d6bd8340d57b92c'
  copies: 2
  family: a5187ec3dd7f14587cffe613723dc3e5
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: 'Upgrade the proxy so that users can unstake without the signer, before its account takes real code.'
evidence_level: source
checks:
- id: recover
  source: '0xd850897e26b7b77061b9c97b2d6bd8340d57b92c'
  file: contracts/HQStaking/HQStaking.sol
  lines:
  - 96
  - 100
  has: address _signer = messageHash.toEthSignedMessageHash().recover(_signature);
  says: _getSigner recovers the signer of a signed message with ECDSA
  for:
  - evidence-1
  - what
- id: cmp-stake
  source: '0xd850897e26b7b77061b9c97b2d6bd8340d57b92c'
  file: contracts/HQStaking/HQStaking.sol
  lines:
  - 38
  - 40
  has: if (_getSigner(messageHash, signature) != signer) revert InvalidSignature();
  says: stakeToken reverts unless the recovered address equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: stake-pull
  source: '0xd850897e26b7b77061b9c97b2d6bd8340d57b92c'
  file: contracts/HQStaking/HQStaking.sol
  lines:
  - 24
  - 47
  has: token.transferFrom(msg.sender, address(this), amount);
  says: stakeToken then pulls the caller's tokens into the contract
  for:
  - what
- id: cmp-unstake
  source: '0xd850897e26b7b77061b9c97b2d6bd8340d57b92c'
  file: contracts/HQStaking/HQStaking.sol
  lines:
  - 66
  - 68
  has: if (_getSigner(messageHash, signature) != signer) revert InvalidSignature();
  says: unstakeToken reverts unless the recovered address equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: unstake-pay
  source: '0xd850897e26b7b77061b9c97b2d6bd8340d57b92c'
  file: contracts/HQStaking/HQStaking.sol
  lines:
  - 49
  - 75
  has: token.transfer(msg.sender, amount);
  says: unstakeToken then sends the tokens to the caller
  for:
  - what
- id: init-signer
  source: '0xd850897e26b7b77061b9c97b2d6bd8340d57b92c'
  file: contracts/HQStaking/HQStaking.sol
  lines:
  - 18
  - 22
  has: signer = _signer;
  says: initialize stores the signer
  for:
  - action
  - evidence-1
- id: whole
  source: '0xd850897e26b7b77061b9c97b2d6bd8340d57b92c'
  file: contracts/HQStaking/HQStaking.sol
  lines:
  - 11
  - 103
  has: address public signer;
  says: 'the whole contract: signer is written only in initialize; no function replaces it'
  for:
  - action
  - evidence-1
  - what
- id: no-setter
  selector: '0xd850897e26b7b77061b9c97b2d6bd8340d57b92c'
  fn: setSigner(address)
  absent: true
  says: the implementation has no setSigner function
  for:
  - action
  - what
- id: inited
  storage: '0x070442919a7f627b81013e4b69ad0dd22b689d41'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized (version 1), so initialize cannot run again
  for:
  - what
- id: impl-slot
  storage: '0x070442919a7f627b81013e4b69ad0dd22b689d41'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d850897e26b7b77061b9c97b2d6bd8340d57b92c'
  says: the proxy runs HQStaking 0xd850897e
  for:
  - what
- id: signer
  call: '0x070442919a7f627b81013e4b69ad0dd22b689d41'
  fn: signer()(address)
  is: '0xa46e4c74e90cc9052a34174ad01a43c65e543a19'
  says: the stored signer is 0xa46e4c74
  for:
  - action
  - what
- id: signer-code
  code: '0xa46e4c74e90cc9052a34174ad01a43c65e543a19'
  is: empty
  says: the signer account has no code at the block
  for:
  - justification
- id: signer-nonce
  nonce: '0xa46e4c74e90cc9052a34174ad01a43c65e543a19'
  is: 0
  says: the signer account has sent no transactions
  for:
  - notes
- id: zero-rec
  source: '0xd850897e26b7b77061b9c97b2d6bd8340d57b92c'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 139
  - 141
  has: if (signer == address(0)) {
  says: a zero recovery is reported as an invalid signature
  for:
  - what
- id: zero-revert
  source: '0xd850897e26b7b77061b9c97b2d6bd8340d57b92c'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts on an invalid signature
  for:
  - what
- id: no-1271
  bytecode: '0xd850897e26b7b77061b9c97b2d6bd8340d57b92c'
  has: 1626ba7e
  absent: true
  says: the implementation never asks ERC-1271
  for:
  - what
- id: upgrade-auth
  source: '0xd850897e26b7b77061b9c97b2d6bd8340d57b92c'
  file: contracts/HQStaking/HQStaking.sol
  line: 102
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(DEFAULT_ADMIN_ROLE) {}
  says: only a holder of DEFAULT_ADMIN_ROLE can upgrade the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade-fn
  source: '0xd850897e26b7b77061b9c97b2d6bd8340d57b92c'
  file: '@openzeppelin/contracts-upgradeable/proxy/utils/UUPSUpgradeable.sol'
  lines:
  - 74
  - 77
  has: _authorizeUpgrade(newImplementation);
  says: upgradeTo installs new code once _authorizeUpgrade passes
  for:
  - action
  - evidence-2
  - justification
- id: admin-role
  call: '0x070442919a7f627b81013e4b69ad0dd22b689d41'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xa9eabb6f799141270a4e9c6de735584e4b444e84'
  is: true
  says: 0xa9eabb6f holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-code
  code: '0xa9eabb6f799141270a4e9c6de735584e4b444e84'
  is: empty
  says: the admin account has no code
  for:
  - action
- id: admin-nonce
  nonce: '0xa9eabb6f799141270a4e9c6de735584e4b444e84'
  is: 155
  says: the admin account has sent 155 transactions
  for:
  - action
- id: admin-withdraw
  source: '0xd850897e26b7b77061b9c97b2d6bd8340d57b92c'
  file: contracts/HQStaking/HQStaking.sol
  lines:
  - 77
  - 94
  has: function adminWithdraw(address tokenAddress, uint256 amount) external onlyRole(DEFAULT_ADMIN_ROLE){
  says: an admin can withdraw any token the contract holds to itself, with no signature
  for:
  - notes
- id: hq-bal
  call: '0xde6aceaf7f2dceb3d425643c5f85351f2b38fcde'
  fn: balanceOf(address)(uint256)
  args:
  - '0x070442919a7f627b81013e4b69ad0dd22b689d41'
  is: 0
  says: the contract holds no HQ
  for:
  - what
- id: hq-name
  call: '0xde6aceaf7f2dceb3d425643c5f85351f2b38fcde'
  fn: name()(string)
  is: Metaverse HQ
  says: the token 0xde6aceaf is Metaverse HQ
  for:
  - what
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x070442919a7f627b81013e4b69ad0dd22b689d41'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: create
  tx: '0x7d1a8148da6b52786e8ad2a59bace402011b588ca745d3888df8e9ec8ac711f4'
  ok: true
  says: 0xa9eabb6f deployed the proxy in block 21,932,735
  for:
  - notes
- id: twin1-impl
  storage: '0xfdcc1622fc96d1d7aa37b81416c9122c72a4e55b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d2c2d1ac51ba7d1ec74da90b07b0fc3fb55294ec'
  says: proxy 0xfdcc1622 runs other code, 0xd2c2d1ac
  for:
  - notes
- id: twin1-signer
  call: '0xfdcc1622fc96d1d7aa37b81416c9122c72a4e55b'
  fn: signer()(address)
  is: '0xa46e4c74e90cc9052a34174ad01a43c65e543a19'
  says: proxy 0xfdcc1622 stores the same signer
  for:
  - notes
- id: twin2-impl
  storage: '0xf1c90054fce8109854124b0c5f2c5de2b982b96a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000091c26d49521864d0a22cf61f34baadb868fee590'
  says: proxy 0xf1c90054 runs other code, 0x91c26d49
  for:
  - notes
- id: twin2-signer
  call: '0xf1c90054fce8109854124b0c5f2c5de2b982b96a'
  fn: signer()(address)
  is: '0xa46e4c74e90cc9052a34174ad01a43c65e543a19'
  says: proxy 0xf1c90054 stores the same signer
  for:
  - notes
- id: builtin
  source: '0xd850897e26b7b77061b9c97b2d6bd8340d57b92c'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 139
  - 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses Solidity's ecrecover, which passes all remaining gas
  for:
  - notes
- id: "who-sends"
  source: "0xd850897e26b7b77061b9c97b2d6bd8340d57b92c"
  file: "contracts/HQStaking/HQStaking.sol"
  line: 74
  has: "token.transfer(msg.sender, amount);"
  says: "unstakeToken pays its sender: a user brings the signature"
  for:
  - what
  - justification
  - notes
- id: "sweep-self"
  source: "0xd850897e26b7b77061b9c97b2d6bd8340d57b92c"
  file: "contracts/HQStaking/HQStaking.sol"
  line: 93
  has: "token.transfer(msg.sender, amount);"
  says: "adminWithdraw pays the admin that calls it"
  for:
  - notes
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-07044291, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: HQStaking behind ERC1967 proxy 0x07044291 (implementation 0xd850897e). stakeToken and unstakeToken
    recover the signer with OZ ECDSA and revert unless it equals the stored signer 0xa46e4c74, an account with no
    code and nonce 0 at block 26438999. Only initialize sets the signer, and the proxy is already initialized (version
    1). There is no setter and no ERC-1271 path. If the signer''s account takes real code, recovery returns zero,
    recover reverts, and staking and unstaking fail. Only a UUPS upgrade fixes it, and that needs DEFAULT_ADMIN_ROLE,
    which deployer 0xa9eabb6f (an account with no code, nonce 155) holds at the block. adminWithdraw pays the admin,
    not the staker, so it is not the same act. The proxy holds 0 ETH and 0 HQ at the block. Rated INFORMATIONAL,
    PQ-17, filed as signer-upgrade-only rather than rotate-signer. Proxies 0xfdcc1622 and 0xf1c90054 run other implementations
    and store the same signer. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: HQStaking source and pinned checks confirm an ECDSA-only stored signer, no signer setter, and a live admin upgrade path; no duplicate is filed."
  claims: "ab1c655b9022195290e98982fd89ff3098ab6488fa94bcc55ab045aa7386e75d"
- who: "skylenet:T-01a2bde8-f984-75f4-bfa1-181262737cc4, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: stake/unstake recover stored signer 0xa46e\u20263a19 with no setter/ERC-1271; admin 0xa9ea\u20264e84 can upgrade, adminWithdraw pays only itself."
  claims: "c804512c8625457937e97a7679ee4da117e1c1eefe9e386c790cf67d8fd03db7"
related: []
---

## What happens

HQStaking gives staked tokens back only on an ECDSA signature from one stored signer. If that account takes real code, nobody can stake or unstake until an admin upgrades the code, and users can't make it vouch. The admin can take tokens out, but only to itself. It holds no HQ at the block.

## Evidence

- [HQStaking](https://etherscan.io/address/0xd850897e26b7b77061b9c97b2d6bd8340d57b92c#code) recovers the signer with ECDSA in stakeToken and unstakeToken and reverts unless it equals the signer set by initialize.
- [HQStaking](https://etherscan.io/address/0xd850897e26b7b77061b9c97b2d6bd8340d57b92c#code) lets only DEFAULT_ADMIN_ROLE upgrade the code; 0xa9eabb6f holds that role at the block.

## Reviewer notes

### Mechanism

The ERC-1967 proxy 0x07044291 runs HQStaking 0xd850897e (implementation slot). stakeToken (lines 24-47) and unstakeToken (lines 49-75) hash the action, the caller, the token, the amount, the caller's nonce, the contract and the chain id, recover the signer through _getSigner (lines 96-100, OpenZeppelin ECDSA.recover of the eth-signed hash) and revert InvalidSignature unless it equals the stored signer (lines 40, 68). Only initialize writes signer (lines 18-22); the proxy's initialized version is 1, so it cannot run again, and the code has no setter. At block 26,438,999 signer() is 0xa46e4c74, an account with no code and nonce 0. Under EIP-8151, once that account has real code ecrecover returns zero, tryRecover reports InvalidSignature (ECDSA lines 139-141) and recover reverts (lines 26-27), so every stake and unstake reverts. _authorizeUpgrade (line 102) requires DEFAULT_ADMIN_ROLE; 0xa9eabb6f, the account with no code and nonce 155 that deployed the proxy in block 21,932,735, holds it, so an upgrade can install a new signer. adminWithdraw (lines 77-94) lets an admin move any token to itself with no signature. Who loses: users with tokens staked. adminWithdraw pays its caller, so it returns nothing to a user. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). Rated HIGH: others' funds would lock for good, and an upgrade by the live admin prevents it. What it holds at the block doesn't set the rating.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the implementation's code has no 0x1626ba7e and _getSigner compares only the ECDSA result (lines 96-100).
- Ruled out: a function that replaces the signer: none in HQStaking (lines 11-103), no setSigner selector, and initialize is spent (initialized version 1).
- Ruled out: adminWithdraw as the same act as unstaking: it pays the admin, not the staker, so it is a different act.
- Ruled out: a fixed gas amount: OpenZeppelin's recover calls ecrecover with all remaining gas, so nothing fails with nobody migrating.
- Ruled out: the key unset or already real code: signer() is 0xa46e4c74, an account with no code at the block.
- Ruled out: other proxies with this signer: 0xfdcc1622 (code 0xd2c2d1ac) and 0xf1c90054 (code 0x91c26d49) run other implementations and store the same signer 0xa46e4c74; they are separate contracts, not this card's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to HIGH: someone other than the signer loses and can't make it vouch (#6011).
