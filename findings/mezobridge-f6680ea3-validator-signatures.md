---
id: mezobridge-f6680ea3-validator-signatures
format: 2
title: Mezo bridge pays out locked tBTC on seven validators' ECDSA signatures
status: confirmed
severity: MEDIUM
justification: Seven forged validator keys pay out what users locked; the owner Safe can upgrade the bridge to a new scheme.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xf6680ea3b480ca2b72d96ea13ccaf2cfd8e6908c"
  name: "MezoBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf6680ea3b480ca2b72d96ea13ccaf2cfd8e6908c#code
  proxy_of: "0x58d28da13cb18d1560d3eb0f992d58a1d773a625"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xef619b73f424506b8ada0e05c2935ab36ec096a2"
value:
  usd: 4243077
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the bridge to check post-quantum validator signatures before attesting withdrawals.
evidence_level: source
checks:
- id: ecdsa
  source: '0x58d28da13cb18d1560d3eb0f992d58a1d773a625'
  file: contracts/MezoBridge.sol
  lines:
  - 483
  - 487
  has: address signer = digest.recover(signature);
  says: each signature in a batch is recovered with ECDSA and must be a stored validator
  for:
  - what
  - evidence-1
  - justification
- id: count
  source: '0x58d28da13cb18d1560d3eb0f992d58a1d773a625'
  file: contracts/MezoBridge.sol
  line: 465
  has: if (signaturesCount != attestationThreshold()) {
  says: a batch must carry exactly the threshold number of signatures
  for:
  - what
  - evidence-1
- id: threshold
  call: '0xf6680ea3b480ca2b72d96ea13ccaf2cfd8e6908c'
  fn: attestationThreshold()(uint256)
  is: 7
  says: 7 attestations confirm a withdrawal
  for:
  - what
  - evidence-1
- id: vcount
  call: '0xf6680ea3b480ca2b72d96ea13ccaf2cfd8e6908c'
  fn: bridgeValidatorsCount()(uint256)
  is: 10
  says: the bridge has 10 validators
  for:
  - what
- id: anyone
  source: '0x58d28da13cb18d1560d3eb0f992d58a1d773a625'
  file: contracts/MezoBridge.sol
  lines:
  - 451
  - 455
  has: validateAssetsUnlocked(entry);
  says: anyone may submit a signed batch; the entry is only checked for form, a supported token and not being confirmed before
  for:
  - what
  - evidence-2
- id: batch-pay
  source: '0x58d28da13cb18d1560d3eb0f992d58a1d773a625'
  file: contracts/MezoBridge.sol
  lines:
  - 518
  - 520
  has: _withdraw(entry);
  says: a valid batch marks the entry confirmed and pays it out
  for:
  - what
  - evidence-2
  - justification
- id: pay
  source: '0x58d28da13cb18d1560d3eb0f992d58a1d773a625'
  file: contracts/MezoBridge.sol
  lines:
  - 639
  - 641
  has: '!IERC20(entry.token).trySafeTransfer(recipient, amountAfterFee)'
  says: the payout sends the entry's token and amount, less the fee, to the entry's recipient
  for:
  - what
  - evidence-2
  - justification
- id: deposit-tbtc
  source: '0x58d28da13cb18d1560d3eb0f992d58a1d773a625'
  file: contracts/BitcoinBridge.sol
  line: 280
  has: IERC20(_tbtcToken).safeTransferFrom(msg.sender, address(this), amount);
  says: tBTC is held here when a user bridges it to Mezo
  for:
  - whose
- id: deposit-erc20
  source: '0x58d28da13cb18d1560d3eb0f992d58a1d773a625'
  file: contracts/ERC20Bridge.sol
  line: 213
  has: IERC20(ERC20Token).safeTransferFrom(msg.sender, address(this), amount);
  says: other tokens are held here when a user bridges them to Mezo
  for:
  - whose
- id: tbtc
  call: '0x18084fba666a33d37592fa2633fd49a74dd93a88'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf6680ea3b480ca2b72d96ea13ccaf2cfd8e6908c'
  is: 84843503858926288600
  says: the bridge holds 84.84 tBTC
  for:
  - whose
  - notes
- id: add
  source: '0x58d28da13cb18d1560d3eb0f992d58a1d773a625'
  file: contracts/MezoBridge.sol
  line: 757
  has: 'function addBridgeValidator(address validator) external onlyOwner {'
  says: the owner adds a validator, which is again an ECDSA key
  for:
  - notes
- id: owner
  call: '0xf6680ea3b480ca2b72d96ea13ccaf2cfd8e6908c'
  fn: owner()(address)
  is: '0x98D8899c3030741925BE630C710A98B57F397C7a'
  says: the bridge's owner is the Safe 0x98d8...7c7a
  for:
  - notes
- id: proxyadmin-owner
  call: '0xef619b73f424506b8ada0e05c2935ab36ec096a2'
  fn: owner()(address)
  is: '0x98D8899c3030741925BE630C710A98B57F397C7a'
  says: the proxy admin that can upgrade the bridge is owned by the same Safe
  for:
  - evidence-3
  - justification
  - action
- id: safe-threshold
  call: '0x98d8899c3030741925be630c710a98b57f397c7a'
  fn: getThreshold()(uint256)
  is: 4
  says: the Safe needs 4 owner approvals
  for:
  - evidence-3
- id: safe-owners
  storage: '0x98d8899c3030741925be630c710a98b57f397c7a'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000003'
  is: '0x0000000000000000000000000000000000000000000000000000000000000007'
  says: the Safe has 7 owners (ownerCount, slot 3)
  for:
  - evidence-3
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a262dd-6be5-718f-954d-1f3f26e6c7e8, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: attestBridgeOutWithSignatures takes any caller's batch, recovers exactly 7 stored validators' ECDSA signatures (threshold 7 of 10, no guards) and pays the entry's recipient; the bridge holds 84.84 tBTC"
  claims: "6323e71d188b458d0bb0cfb8b8d3d5b0fbc0367755b074500fe918b48a45c337"
related: [gnosissafe-98d8899c-admin-owner-keys]
---

## What happens

This bridge holds the tBTC and tokens users bridge to Mezo and pays a withdrawal when 7 of its 10 validators sign it with ECDSA; anyone can submit the signatures. A quantum attacker who derives seven validator keys can sign withdrawals of everything the bridge holds to any address.

## Evidence

- [attestBridgeOutWithSignatures](https://etherscan.io/address/0x58d28da13cb18d1560d3eb0f992d58a1d773a625#code) takes a batch from any caller and needs ECDSA signatures of exactly 7 stored validators.
- It then [pays the entry's token and amount](https://etherscan.io/address/0x58d28da13cb18d1560d3eb0f992d58a1d773a625#code) to the recipient named in the signed entry.
- The [proxy admin](https://etherscan.io/address/0xef619b73f424506b8ada0e05c2935ab36ec096a2#readContract) is owned by a 4-of-7 Safe, which can upgrade the bridge.

## Reviewer notes

### Mechanism

Transparent proxy 0xf6680ea3 runs MezoBridge 0x58d28da1. attestBridgeOutWithSignatures (lines 451-521), callable by anyone, runs validateAssetsUnlocked (558-607: recipient form, a supported token, not confirmed before), requires exactly attestationThreshold() = 2n/3+1 signatures (7 of 10), recovers each over keccak256(chainid, entry) with OpenZeppelin ECDSA and requires a stored validator in ascending order, then marks the entry confirmed and calls _withdraw (619-652), which pays the token and amount less the fee to the entry's recipient (Ethereum) or marks a BTC redemption pending. No pause, cap or delay guards the path. attestBridgeOut (363-425) is the same quorum by validators' own transactions, which a quantum attacker holding the same keys also sends while the validators' accounts have no post-quantum authorisation. The owner Safe adds and removes validators (ECDSA keys only) and owns the proxy admin, so the fix is an upgrade. Rated MEDIUM (exposure rubric, step 3): the verification can be changed by a contract upgrade.

### Checks

- eth_getCode at block 26,600,000: 1,159 bytes
- EIP-1967 implementation slot at block 26,600,000: 0x58d28da13cb18d1560d3eb0f992d58a1d773a625
- EIP-1967 admin slot at block 26,600,000: 0xef619b73f424506b8ada0e05c2935ab36ec096a2
- Sourcify/Blockscout for 0xf6680ea3b480ca2b72d96ea13ccaf2cfd8e6908c: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x58d28da13cb18d1560d3eb0f992d58a1d773a625: verified, name MezoBridge
- value at block 26,600,000: 0.00 ETH + 7 priced tokens = $4,243,077
- Guards read on the batch path: no whenNotPaused, cap or delay on attestBridgeOutWithSignatures or _withdraw; validateAssetsUnlocked checks only form, token and replay.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked at block 26,600,000 and moved to findings.
