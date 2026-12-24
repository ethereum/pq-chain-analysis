---
id: harvestcrossswap-d844c69e-signer-key
format: 2
title: "Cross-chain swap contract pays out on one forgeable ECDSA signer key"
status: confirmed
severity: MEDIUM
justification: "One forged key pays out the contract's USDC; the owner can move the funds to a new contract."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xd844c69ed51ea9842a4974bea5d41901c76620fd"
  name: "HarvestCrossSwap"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd844c69ed51ea9842a4974bea5d41901c76620fd#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x44f213f13b36ba1fde9164167dc1661e24cbf3e0"
value:
  usd: 161
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Withdraw the balance, or move it to a contract that checks a post-quantum signature."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0xd844c69ed51ea9842a4974bea5d41901c76620fd"
  file: "HarvestCrossSwap.sol"
  line: 465
  has: "require(isSigner(ecrecover(toEthSignedMessageHash(hash), sig.v, sig.r, sig.s)), \"Incorrect Signer\");"
  says: "the payout signature is recovered with ecrecover and must come from a signer"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "pay"
  source: "0xd844c69ed51ea9842a4974bea5d41901c76620fd"
  file: "HarvestCrossSwap.sol"
  lines: [474, 475]
  has: "uint256 amount = _payToAddress(_user, toSwapAmount, pairs);"
  says: "after the check the contract pays the user"
  for:
  - what
  - evidence-1
- id: "rotate"
  source: "0xd844c69ed51ea9842a4974bea5d41901c76620fd"
  file: "HarvestCrossSwap.sol"
  lines: [283, 289]
  has: "function addSigner(address account) public onlySigner {"
  says: "a signer can add a key, and any signer can renounce its own"
  for:
  - notes
- id: "onlysigner"
  source: "0xd844c69ed51ea9842a4974bea5d41901c76620fd"
  file: "HarvestCrossSwap.sol"
  line: 275
  has: "require(isSigner(_msgSender()), \"SignerRole: caller does not have the Signer role\");"
  says: "addSigner checks the caller, not a signature"
  for:
  - notes
- id: "signer"
  call: "0xd844c69ed51ea9842a4974bea5d41901c76620fd"
  fn: "isSigner(address)(bool)"
  args: ["0x8c796940ac6c83a57dc3d84d0d1f0a3758d10f8b"]
  is: "true"
  says: "the deployer is a signer at the block"
  for:
  - what
  - evidence-2
- id: "deposit"
  source: "0xd844c69ed51ea9842a4974bea5d41901c76620fd"
  file: "HarvestCrossSwap.sol"
  line: 393
  has: "if (sourceToken.transferFrom(msg.sender, address(this), value)) {"
  says: "users' deposits are pulled into this contract"
  for:
  - what
  - whose
- id: "withdraw"
  source: "0xd844c69ed51ea9842a4974bea5d41901c76620fd"
  file: "HarvestCrossSwap.sol"
  lines: [413, 414]
  has: "IERC20(stableTokenAddress).transfer(_msgSender(), amount);"
  says: "the owner can withdraw the stable token"
  for:
  - evidence-3
  - justification
- id: "usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd844c69ed51ea9842a4974bea5d41901c76620fd"]
  is: "161371247"
  says: "the contract holds 161.37 USDC"
  for:
  - what
  - evidence-3
  - whose
- id: "sender-gate"
  source: "0xd844c69ed51ea9842a4974bea5d41901c76620fd"
  file: "HarvestCrossSwap.sol"
  lines: [467, 470]
  has: "require(isSigner(msg.sender), \"Anti Bot\");"
  says: "a payout sent by someone other than its user must come from a signer; the user may send its own"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa0c-fe38-727a-b2a4-cbbf3fbd287f, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: payWithPermit requires isSigner(ecrecover(...)) (HarvestCrossSwap.sol:465) and pays the named user from the USDC float; the deployer is a signer; no pause"
  claims: "5657408e92d5be66092ffc705de579e5641e27e846d75a3629acb70fc462ea69"
related:
- harvestcrossswap-d844c69e-rotate-signer-before-migrating
---

## What happens

This contract holds USDC for cross-chain swaps. It pays a message signed with ECDSA by any address on its signer list. A quantum attacker who derives one signer's key can sign payouts of the balance to any address.

## Evidence

- [payWithPermit](https://etherscan.io/address/0xd844c69ed51ea9842a4974bea5d41901c76620fd#code) recovers the signature with ecrecover and requires a listed signer, then pays the user it names.
- The [deployer](https://etherscan.io/address/0x8c796940ac6c83a57dc3d84d0d1f0a3758d10f8b) is a signer at the block.
- The owner can withdraw the [USDC](https://etherscan.io/address/0xd844c69ed51ea9842a4974bea5d41901c76620fd) by a direct call.

## Reviewer notes

### Mechanism

payWithPermit (lines 448-478) hashes the payout with this address and the chain ids, refuses a hash already paid, checks isSigner(ecrecover(...)) and pays from the stable-token balance. addSigner is for signers. The contract isn't a proxy. Rated MEDIUM (exposure rubric, step 3): a new deployment; the owner can move the balance.

### Checks

- eth_getCode at block 26,700,000: 8,166 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x44f213f13b36ba1fde9164167dc1661e24cbf3e0
- Sourcify for 0xd844c69ed51ea9842a4974bea5d41901c76620fd: verified, name HarvestCrossSwap
- value at block 26,700,000: 0.00 ETH + 1 priced token = $161
- Ruled out: a pause on payouts: none.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Guards on payWithPermit at the block: the chain id, a key account as sender (a sender other than the user must be a signer), an unpaid hash and a listed signer's signature; no pause exists. The path is live.
- whose: users' swap deposits enter this float, and the owner can withdraw any of it (withdraw, sendToken), so both have a part.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: guards checked; MEDIUM kept (step 3: a new deployment, the owner moving the balance meanwhile).
