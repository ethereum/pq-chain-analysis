---
id: mintlayerbridgev2-81964aca-validator-signatures
format: 2
title: Mintlayer bridge releases and mints tokens on two validators' ECDSA keys
status: confirmed
severity: MEDIUM
justification: Two forged validator keys release escrow or mint bridge tokens; no upgrade, so the owner must sweep and redeploy.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x81964aca18bc56a4494a9203fb8eed9fa44d9330"
  name: "MintlayerBridgeV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x81964aca18bc56a4494a9203fb8eed9fa44d9330#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xfe50faddda6f2ff3a06e6fe7067867ec8d02f265"
value:
  usd: 38
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Sweep the escrow to the cold wallet and deploy a bridge that checks post-quantum validator signatures.
evidence_level: source
checks:
- id: recover
  source: '0x81964aca18bc56a4494a9203fb8eed9fa44d9330'
  file: contracts/MintlayerBridgeV2.sol
  line: 227
  has: address signer = ECDSA.recover(digest, sigs[i]);
  says: each withdrawal signature is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: member
  source: '0x81964aca18bc56a4494a9203fb8eed9fa44d9330'
  file: contracts/MintlayerBridgeV2.sol
  line: 228
  has: require(validators[signer], "Not a validator");
  says: the recovered address must be a stored validator
  for:
  - what
  - evidence-1
- id: count
  source: '0x81964aca18bc56a4494a9203fb8eed9fa44d9330'
  file: contracts/MintlayerBridgeV2.sol
  line: 224
  has: require(sigs.length >= validatorThreshold, "Insufficient signatures");
  says: a withdrawal needs at least the threshold of signatures
  for:
  - what
  - evidence-1
- id: threshold
  call: '0x81964aca18bc56a4494a9203fb8eed9fa44d9330'
  fn: validatorThreshold()(uint256)
  is: 2
  says: two signatures are required
  for:
  - what
  - evidence-1
- id: vcount
  call: '0x81964aca18bc56a4494a9203fb8eed9fa44d9330'
  fn: activeValidatorCount()(uint256)
  is: 3
  says: the bridge has three validators
  for:
  - what
- id: mint
  source: '0x81964aca18bc56a4494a9203fb8eed9fa44d9330'
  file: contracts/MintlayerBridgeV2.sol
  line: 200
  has: IBridgeToken(auth.token).mint(auth.to, auth.amount);
  says: a signed withdrawal of a Mintlayer-native token mints it to the recipient
  for:
  - what
  - evidence-2
  - justification
- id: release
  source: '0x81964aca18bc56a4494a9203fb8eed9fa44d9330'
  file: contracts/MintlayerBridgeV2.sol
  line: 202
  has: IERC20(auth.token).safeTransfer(auth.to, auth.amount);
  says: a signed withdrawal of an external token releases it from escrow
  for:
  - what
  - evidence-2
  - justification
- id: deposit
  source: '0x81964aca18bc56a4494a9203fb8eed9fa44d9330'
  file: contracts/MintlayerBridgeV2.sol
  line: 171
  has: IERC20(token).safeTransferFrom(msg.sender, address(this), amount);
  says: users' external tokens are held in escrow when they bridge to Mintlayer
  for:
  - whose
  - evidence-2
- id: noupgrade
  source: '0x81964aca18bc56a4494a9203fb8eed9fa44d9330'
  file: contracts/MintlayerBridgeV2.sol
  line: 51
  has: contract MintlayerBridgeV2 is Ownable2Step, ReentrancyGuard {
  says: the bridge inherits no upgrade mechanism
  for:
  - upgradeable
  - evidence-3
  - justification
- id: sweep
  source: '0x81964aca18bc56a4494a9203fb8eed9fa44d9330'
  file: contracts/MintlayerBridgeV2.sol
  line: 418
  has: function sweepToColdWallet(address token, uint256 amount) external onlyOwner nonReentrant {
  says: the owner can sweep escrowed tokens to the cold wallet
  for:
  - evidence-3
  - action
- id: owner
  call: '0x81964aca18bc56a4494a9203fb8eed9fa44d9330'
  fn: owner()(address)
  is: '0xFE50fADdda6f2Ff3A06E6FE7067867Ec8d02f265'
  says: the bridge's owner
  for:
  - evidence-3
- id: rotate
  source: '0x81964aca18bc56a4494a9203fb8eed9fa44d9330'
  file: contracts/MintlayerBridgeV2.sol
  line: 334
  has: function executeValidatorChange(
  says: the owner installs new validators after a 48-hour timelock; they are ECDSA keys again
  for:
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a262dd-6be5-718f-954d-1f3f26e6c7e8, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is settled: _verifyQuorum recovers each sig with ECDSA against stored validators (227-228) needing threshold 2 of 3 (node), withdraw mints/releases (200/202), no upgrade (51)"
  claims: "170908f50a757463e4097965894b047b29310e457ec1f328a4dadcefaccae6f9"
related: []
---

## What happens

This bridge holds tokens users send to Mintlayer and mints Mintlayer's own tokens back on Ethereum when 2 of its 3 validators sign a withdrawal with ECDSA; anyone may submit it. A quantum attacker who derives two validator keys can release the escrow or mint tokens to any address.

## Evidence

- [_verifyQuorum](https://etherscan.io/address/0x81964aca18bc56a4494a9203fb8eed9fa44d9330#code) recovers each signature with ECDSA and needs two of the three stored validators.
- [withdraw](https://etherscan.io/address/0x81964aca18bc56a4494a9203fb8eed9fa44d9330#code) then mints a Mintlayer-native token or releases an escrowed one to the recipient in the signed message.
- The [bridge](https://etherscan.io/address/0x81964aca18bc56a4494a9203fb8eed9fa44d9330#code) has no upgrade; its owner can sweep escrow to a cold wallet and rotate validators after 48 hours.

## Reviewer notes

### Mechanism

withdraw (MintlayerBridgeV2.sol 187-205, any caller) checks deadline, nonce and token support, then _verifyQuorum (223-232): at least validatorThreshold (2) signatures, each recovered with OpenZeppelin ECDSA, a stored validator, ascending. It mints native bridge tokens (200) or releases escrow (202) to auth.to. deposit (155-176) burns native tokens or escrows external ones. The contract inherits only Ownable2Step and ReentrancyGuard: no upgrade. executeValidatorChange (334) installs ECDSA validators after a 48-hour timelock; sweepToColdWallet (418) lets the owner move escrow out. Rated MEDIUM (exposure rubric, step 3): no upgrade; the fix is the owner sweeping the escrow and a new deployment users move to.

### Checks

- eth_getCode at block 26,600,000: 14,778 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,600,000: 0xfe50faddda6f2ff3a06e6fe7067867ec8d02f265
- Sourcify/Blockscout for 0x81964aca18bc56a4494a9203fb8eed9fa44d9330: verified, name MintlayerBridgeV2
- value at block 26,600,000: 0.00 ETH + 4 priced tokens = $38
- Project left empty: no check names the team; the contract's name is a lead only.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked at block 26,600,000 and moved to findings.
