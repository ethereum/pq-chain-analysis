---
id: yield-f4ef3ba6-rotate-signer-before-migrating
format: 2
title: Yield reward payouts stop if their signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code; the admin Safe can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4ef3ba63593dfd0967577b2bb3c9ba51d78427b'
  name: Yield
  code: verified
  code_url: https://etherscan.io/address/0xa52bc229c750b35c10d54f23ad3cb6e8155df01a#code
  proxy_of: '0xa52bc229c750b35c10d54f23ad3cb6e8155df01a'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7c0b3adc8574c1d7801f787d2a72ca92d2069a9a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the signer role to a new key and revoke the old one before the signing account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa52bc229c750b35c10d54f23ad3cb6e8155df01a'
  file: contracts/core/Yield.sol
  line: 41
  has: address signer = ECDSA.recover(keccak256(abi.encodePacked(Constants.ETH_SIGNED_MESSAGE_PREFIX, _hash)), signature);
  says: the proof signature is recovered with ECDSA over the hash of the payload
  for:
  - evidence-1
  - justification
  - what
- id: signerrole
  source: '0xa52bc229c750b35c10d54f23ad3cb6e8155df01a'
  file: contracts/core/Yield.sol
  lines:
  - 42
  - 44
  has: if (!IRole(administrator).hasRole(Constants.SIGNER_ROLE, signer)) { revert Common.SignatureVerificationFailed();
  says: the recovered address must hold the administrator's signer role, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: entry
  source: '0xa52bc229c750b35c10d54f23ad3cb6e8155df01a'
  file: contracts/core/Yield.sol
  line: 60
  has: function distributeYield(bytes calldata data, bytes memory proofSignature) external notPaused onlyRewarder
  says: distributeYield is gated by notPaused and onlyRewarder
  for:
  - evidence-1
  - what
- id: payout
  source: '0xa52bc229c750b35c10d54f23ad3cb6e8155df01a'
  file: contracts/core/Yield.sol
  lines:
  - 51
  - 57
  has: IERC20(_sToken).safeTransfer(receiver, amount);
  says: a profit distribution transfers the vault's asset from this contract to the receiver
  for:
  - what
- id: pausemod
  source: '0xa52bc229c750b35c10d54f23ad3cb6e8155df01a'
  file: contracts/administrator/Access.sol
  line: 74
  has: require(!IPausable(administrator).isPaused(address(this)), "paused");
  says: notPaused asks the administrator whether this contract is paused
  for:
  - notes
- id: rewardmod
  source: '0xa52bc229c750b35c10d54f23ad3cb6e8155df01a'
  file: contracts/administrator/Access.sol
  line: 67
  has: IRole(administrator).hasRole(Constants.REWARDER_ROLE, msg.sender)
  says: onlyRewarder requires the caller to hold the rewarder role
  for:
  - what
- id: setadmin
  source: '0xa52bc229c750b35c10d54f23ad3cb6e8155df01a'
  file: contracts/administrator/Access.sol
  line: 83
  has: function setAdministrator(address _administrator) external onlyAdmin
  says: an admin can point the contract at another administrator
  for:
  - notes
- id: no1271
  bytecode: '0xa52bc229c750b35c10d54f23ad3cb6e8155df01a'
  has: 1626ba7e
  absent: true
  says: the code that runs here has no ERC-1271 isValidSignature call
  for:
  - what
- id: ecr
  source: '0xa52bc229c750b35c10d54f23ad3cb6e8155df01a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile with no fixed gas amount
  for:
  - notes
- id: impl
  storage: '0xf4ef3ba63593dfd0967577b2bb3c9ba51d78427b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xa52bc229c750b35c10d54f23ad3cb6e8155df01a'
  says: the proxy runs the Yield implementation
  for:
  - notes
- id: admin
  call: '0xf4ef3ba63593dfd0967577b2bb3c9ba51d78427b'
  fn: administrator()(address)
  is: '0x9305a0cc13293b69dee0b9d281d21144b029bdff'
  says: the administrator this proxy asks
  for:
  - notes
- id: paused
  call: '0x9305a0cc13293b69dee0b9d281d21144b029bdff'
  fn: isPaused(address)(bool)
  args:
  - '0xf4ef3ba63593dfd0967577b2bb3c9ba51d78427b'
  is: true
  says: the administrator reports this proxy paused at the block
  for:
  - evidence-2
  - what
- id: pausedall
  call: '0x9305a0cc13293b69dee0b9d281d21144b029bdff'
  fn: isPaused(address)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  is: true
  says: an unrelated address is paused too, so the pause is the administrator's global flag
  for:
  - notes
- id: pausesrc
  source: '0xf2de8048f002b70202d05249810e72914651aa26'
  file: contracts/administrator/Administrator.sol
  line: 102
  has: return paused[_sc] || __protoPause;
  says: isPaused is true when the contract or the whole protocol is paused
  for:
  - evidence-2
  - what
- id: unpausesrc
  source: '0xf2de8048f002b70202d05249810e72914651aa26'
  file: contracts/administrator/Administrator.sol
  lines:
  - 86
  - 88
  has: function unpause() external override onlyAdmin { __protoPause = false;
  says: an admin lifts the global pause with unpause
  for:
  - evidence-2
  - what
- id: grantsrc
  source: '0xf2de8048f002b70202d05249810e72914651aa26'
  file: contracts/administrator/Administrator.sol
  lines:
  - 60
  - 65
  has: function grantRoles( bytes32 _role, address[] calldata _accounts ) external override onlyAdmin { for (uint256
    i = 0; i < _accounts.length; i++) { roles[_role][_accounts[i]] = true;
  says: an admin grants any role, the signer role included
  for:
  - action
  - evidence-2
- id: revokesrc
  source: '0xf2de8048f002b70202d05249810e72914651aa26'
  file: contracts/administrator/Administrator.sol
  lines:
  - 70
  - 75
  has: function revokeRoles( bytes32 _role, address[] calldata _accounts ) external override onlyAdmin { for (uint256
    i = 0; i < _accounts.length; i++) { roles[_role][_accounts[i]] = false;
  says: an admin revokes any role
  for:
  - action
  - evidence-2
- id: payrevert
  call: '0xf4ef3ba63593dfd0967577b2bb3c9ba51d78427b'
  data: '0xda6ecfa60000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000001ce7d9942ff78c328a4181b9f3826fee6d845a9700000000000000000000000000000000000000000000008a581d4eecace00000000000000000000000000000000000000000000000000000000000000000009c00000000000000000000000000000000000000000000000000000000000000010b9821ae606ebc7c79bf3390bdd3dc93e1b4a7cda27aad60646e7b88ff55b001000000000000000000000000000000000000000000000000000000000000004159e811162d3e0394709baf7cf0ae6bde540b0002175f27fd2ce58bd56a2a1a2a348533684f208cfaa742bd7ebfa3232aa7c5a9461ae25de7d565da8a23acb2a81b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x09c5935836d75ee64052d9163e47535dcc5ff010'
  reverts_with: paused
  says: the last distribution's call, sent again by its rewarder at the block, reverts on the pause
  for:
  - what
- id: safeadmin
  call: '0x9305a0cc13293b69dee0b9d281d21144b029bdff'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xdf8b4c520ffe197c5343c6f5aec59570151ef9a492f2c624fd45ddde6135ec42'
  - '0x7c2c44a988e0b74bcae644fc8cd1200fcf727001'
  is: true
  says: the Safe holds the administrator's admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: unpausesim
  call: '0x9305a0cc13293b69dee0b9d281d21144b029bdff'
  data: '0x3f4ba83a'
  from: '0x7c2c44a988e0b74bcae644fc8cd1200fcf727001'
  is: ''
  says: unpause sent by the Safe goes through
  for:
  - evidence-2
  - what
- id: grantsim
  call: '0x9305a0cc13293b69dee0b9d281d21144b029bdff'
  data: '0xdeb9a3a22aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca4000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x7c2c44a988e0b74bcae644fc8cd1200fcf727001'
  is: ''
  says: grantRoles of the signer role sent by the Safe goes through
  for:
  - action
  - justification
  - what
- id: unpausedeny
  call: '0x9305a0cc13293b69dee0b9d281d21144b029bdff'
  data: '0x3f4ba83a'
  from: '0x09c5935836d75ee64052d9163e47535dcc5ff010'
  reverts_with: '!admin'
  says: unpause from the rewarder, which lacks the admin role, reverts
  for:
  - notes
- id: safethr
  call: '0x7c2c44a988e0b74bcae644fc8cd1200fcf727001'
  fn: getThreshold()(uint256)
  is: 3
  says: the Safe needs 3 signatures
  for:
  - notes
- id: safeowners
  call: '0x7c2c44a988e0b74bcae644fc8cd1200fcf727001'
  fn: getOwners()(address[])
  is:
  - '0xbe5a88438b6c9db69156616a02ea6b01b2c66b4c'
  - '0x7cf37712eb0b50644e70828d5f5c3ce5b054c479'
  - '0x81058f03147b742b0f519f659a3ea52479408f4d'
  - '0x7cd56089d8a753f4f98bf291f75b1adae19616f6'
  - '0x6ca6ac33dac00f93864ee90af45b64c985b2ac7a'
  says: the Safe has 5 owners
  for:
  - notes
- id: proxyadmin
  storage: '0xf4ef3ba63593dfd0967577b2bb3c9ba51d78427b'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x7c0b3adc8574c1d7801f787d2a72ca92d2069a9a'
  says: the proxy's admin contract
  for:
  - notes
- id: paowner
  call: '0x7c0b3adc8574c1d7801f787d2a72ca92d2069a9a'
  fn: owner()(address)
  is: '0x7c2c44a988e0b74bcae644fc8cd1200fcf727001'
  says: the same Safe owns the proxy's admin contract, which can upgrade it
  for:
  - notes
- id: signerx
  call: '0x9305a0cc13293b69dee0b9d281d21144b029bdff'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  - '0x09c5935836d75ee64052d9163e47535dcc5ff010'
  is: true
  says: 0x09c5…f010 holds the signer role at the block
  for:
  - evidence-3
- id: rewarderx
  call: '0x9305a0cc13293b69dee0b9d281d21144b029bdff'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x5a8bfb9223d93ad39e310233fff7bc65227887789e6e83c62b12f0dfdd782ec3'
  - '0x09c5935836d75ee64052d9163e47535dcc5ff010'
  is: true
  says: 0x09c5…f010 holds the rewarder role at the block
  for:
  - notes
- id: xcode
  code: '0x09c5935836d75ee64052d9163e47535dcc5ff010'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: lasttx
  tx: '0x5fd5bedd98ff8792680f2ce53f45f12260cb745f51274c1a633fbf586ac96e5d'
  to: '0xf4ef3ba63593dfd0967577b2bb3c9ba51d78427b'
  ok: true
  says: the last distribution to this proxy, a distributeYield call, succeeded
  for:
  - evidence-3
- id: recover
  call: '0x0000000000000000000000000000000000000001'
  data: '0x7554715df8d68ec6a2e1078ab1851337462e84e2cef472dd108f0e1202da629c000000000000000000000000000000000000000000000000000000000000001b59e811162d3e0394709baf7cf0ae6bde540b0002175f27fd2ce58bd56a2a1a2a348533684f208cfaa742bd7ebfa3232aa7c5a9461ae25de7d565da8a23acb2a81b'
  is: '0x00000000000000000000000009c5935836d75ee64052d9163e47535dcc5ff010'
  says: the signature in that transaction recovers, under the eth_sign prefix over the payload hash, to 0x09c5…f010
  for:
  - evidence-3
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf4ef3ba63593dfd0967577b2bb3c9ba51d78427b'
  is: 0
  says: the proxy holds no ETH
  for:
  - notes
- id: susd
  call: '0x4f8e1426a9d10bddc11d26042ad270f16ccb95f2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf4ef3ba63593dfd0967577b2bb3c9ba51d78427b'
  is: 0
  says: the proxy holds none of the token it paid out
  for:
  - notes
- id: susdsym
  call: '0x4f8e1426a9d10bddc11d26042ad270f16ccb95f2'
  fn: symbol()(string)
  is: sUSD
  says: that token's symbol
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
- who: r-f4ef3ba6, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: dormant PQ-17 notice; protocol-wide pause; the admin Safe can unpause and grant a signer, simulated
    end to end; refuter agreed'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Yield.sol:41-44 checks ECDSA.recover against the administrator's SIGNER role; paused at the block (dormant), Safe-simulated unpause and grantRoles go through"
  claims: "e2a2a1f4ec77b24737470157f29416e6656a448c53c5259c603b7c7f0c2fac3a"
related: []
---

## What happens

This contract pays rewards to vaults when a rewarder sends an ECDSA signature from a key with the signer role; no ERC-1271 check. It is paused at the block; an admin Safe can unpause it and replace the signer. A signer moved to real code stops counting; EIP-7702 delegation still works.

## Evidence

- [distributeYield](https://etherscan.io/address/0xa52bc229c750b35c10d54f23ad3cb6e8155df01a#code) recovers the signer with ECDSA and requires the administrator's signer role for it.
- The [administrator](https://etherscan.io/address/0x9305a0cc13293b69dee0b9d281d21144b029bdff#code) reports this contract paused; its admin Safe can unpause and grant or revoke roles.
- The [last distribution](https://etherscan.io/tx/0x5fd5bedd98ff8792680f2ce53f45f12260cb745f51274c1a633fbf586ac96e5d) carries a signature from 0x09c5…f010, which holds the signer role at the block.

## Reviewer notes

### Mechanism

distributeYield (Yield.sol line 60) runs notPaused, which asks the administrator isPaused(this), and onlyRewarder, which asks hasRole(REWARDER, caller). validate (lines 41-44) recovers the signer of the payload hash under the eth_sign prefix with ECDSA.recover and reverts unless the administrator gives it the SIGNER role; a profit payload then transfers the vault's asset to the vault. At the block the administrator reports this proxy and an unrelated address paused, so its global flag is set, and the last distribution's call sent again by its rewarder reverts with 'paused'. unpause, grantRoles and revokeRoles are onlyAdmin; the Safe 0x7c2c…7001, 3 of 5 owners, holds the admin role, and an unpause or a signer grant sent from it goes through, while an unpause from the rewarder reverts '!admin'. The same Safe owns the proxy's admin contract 0x7c0b…9a9a, and setAdministrator is onlyAdmin. The key that signed the last distribution, 0x09c5…f010, holds the signer and rewarder roles and has no code at the block. The proxy holds no ETH and no sUSD, the token it paid out.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation's code has no isValidSignature call, and validate uses ECDSA.recover alone.
- Ruled out: a closed path: the pause is a flag the admin Safe can lift; a simulated unpause from it goes through.
- Ruled out: a rated gas issue: ECDSA.recover calls ecrecover with no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
