---
id: harvestcrossswap-d844c69e-rotate-signer-before-migrating
format: 2
title: Bridge payout signers must add a new key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Payouts stop only if a signer moves its account to real code; any signer can add a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd844c69ed51ea9842a4974bea5d41901c76620fd'
  name: HarvestCrossSwap
  code: verified
  code_url: https://etherscan.io/address/0xd844c69ed51ea9842a4974bea5d41901c76620fd#code
  copies: 2
  family: 4c9b6db746acc49fade8c4f013132f3a
  upgradeable: 'no'
  admin: '0x44f213f13b36ba1fde9164167dc1661e24cbf3e0'
value:
  usd: 161
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer with addSigner, then renounceSigner the old key, before moving a signer's account to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd844c69ed51ea9842a4974bea5d41901c76620fd'
  file: HarvestCrossSwap.sol
  line: 465
  has: require(isSigner(ecrecover(toEthSignedMessageHash(hash), sig.v, sig.r, sig.s)), "Incorrect Signer");
  says: the payout signature is recovered with ecrecover and must come from a signer
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xd844c69ed51ea9842a4974bea5d41901c76620fd'
  file: HarvestCrossSwap.sol
  lines:
  - 474
  - 475
  has: uint256 amount = _payToAddress(_user, toSwapAmount, pairs);
  says: after the check the contract pays the user
  for:
  - what
- id: rotate
  source: '0xd844c69ed51ea9842a4974bea5d41901c76620fd'
  file: HarvestCrossSwap.sol
  lines:
  - 283
  - 289
  has: function addSigner(address account) public onlySigner {
  says: a signer can add a key, and any signer can renounce its own
  for:
  - action
  - evidence-2
  - justification
- id: onlysigner
  source: '0xd844c69ed51ea9842a4974bea5d41901c76620fd'
  file: HarvestCrossSwap.sol
  line: 275
  has: 'require(isSigner(_msgSender()), "SignerRole: caller does not have the Signer role");'
  says: addSigner checks the caller, not a signature
  for:
  - evidence-2
- id: deploy
  tx: '0x8cc0f0447b7d75da3f1e13b7240007b0b34d607fac6cbdcb4e5dd1bcad0fd79a'
  ok: true
  says: the transaction from 0x8c796940ac6c83a57dc3d84d0d1f0a3758d10f8b that created this contract
  for:
  - evidence-3
- id: added
  logs: '0xd844c69ed51ea9842a4974bea5d41901c76620fd'
  topic: '0x47d1c22a25bb3a5d4e481b9b1e6944c2eade3181a0a20b495ed61d35b5323f24'
  from: 14429160
  to: 14429160
  has: 8c796940ac6c83a57dc3d84d0d1f0a3758d10f8b
  says: the deployer was added as signer at creation
  for:
  - evidence-3
- id: signer
  call: '0xd844c69ed51ea9842a4974bea5d41901c76620fd'
  fn: isSigner(address)(bool)
  args:
  - '0x8c796940ac6c83a57dc3d84d0d1f0a3758d10f8b'
  is: 'true'
  says: the deployer is a signer at the block
  for:
  - action
  - evidence-3
- id: eoa
  code: '0x8c796940ac6c83a57dc3d84d0d1f0a3758d10f8b'
  is: empty
  says: the deployer's account has no code at the block
  for:
  - action
  - evidence-3
- id: deposit
  source: '0xd844c69ed51ea9842a4974bea5d41901c76620fd'
  file: HarvestCrossSwap.sol
  line: 393
  has: if (sourceToken.transferFrom(msg.sender, address(this), value)) {
  says: users' deposits are pulled into this contract
  for:
  - whose
- id: withdraw
  source: '0xd844c69ed51ea9842a4974bea5d41901c76620fd'
  file: HarvestCrossSwap.sol
  lines:
  - 413
  - 414
  has: IERC20(stableTokenAddress).transfer(_msgSender(), amount);
  says: the owner can withdraw the stable token
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd844c69ed51ea9842a4974bea5d41901c76620fd'
  is: '161371247'
  says: the contract holds 161.37 USDC
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d844c69e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HarvestCrossSwap (verified): payWithPermit pays USDC only on a plain ecrecover from a listed signer,
    no ERC-1271; open, idle 90 days. The deployer, still a signer and live, can rotate with addSigner and renounceSigner.
    PQ-17, INFORMATIONAL. Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HarvestCrossSwap (verified): payWithPermit pays USDC only on a plain ecrecover from a listed signer, no ERC-1271; open, idle 90 days. The deployer, still a signer and live, can rotate with addSigne..."
  claims: "0c0bcead7db35da2b061edf9652e9b2020d5f1dbe47013d1c02451672519e8ae"
related: []
---

## What happens

This cross-chain swap pays out USDC or swapped tokens when a payout message carries an ECDSA signature from an address in its signer list. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [payWithPermit](https://etherscan.io/address/0xd844c69ed51ea9842a4974bea5d41901c76620fd#code) recovers the payout signature with ecrecover and requires the result to be a signer.
- [addSigner and renounceSigner](https://etherscan.io/address/0xd844c69ed51ea9842a4974bea5d41901c76620fd#code) let a current signer add a key and drop its own.
- The [deployer](https://etherscan.io/tx/0x8cc0f0447b7d75da3f1e13b7240007b0b34d607fac6cbdcb4e5dd1bcad0fd79a), an account without code, is still a signer.

## Reviewer notes

### Mechanism

payWithPermit (lines 448-478) hashes the payout fields with this address and the chain ids, rejects a hash already paid, and requires isSigner(ecrecover(eth-signed hash, v, r, s)) at line 465. It then pays the user from the stable-token balance (line 475, _payToAddress). The signer set is a Roles mapping (lines 262-300): the constructor adds the deployer; addSigner is onlySigner (msg.sender must be a signer), renounceSigner removes the caller. The owner has no function over the signer set. The path is open at the block: nothing pauses it; the owner's setters (setStableToken, setRouterAddress, setFee) change what it pays, not whether. A signer whose account takes real code no longer passes line 465, but can still call addSigner from its account, because onlySigner checks msg.sender, not a signature. The deployer 0x8c79...0f8b created the contract in block 14,429,160, emitted SignerAdded there, and isSigner returns true for it at the block; it has no code. The owner 0x44f2...f3e0 is not a signer. The contract holds 161.37 USDC (its stable token, slot 2); users' deposits enter through swap (line 393) and the owner can withdraw the stable token (line 413-414).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: line 465 compares the recovered address with the signer list only.
- Ruled out: a closed path: payWithPermit has no pause, window or cap; its guards are the chain id, an account without code as caller, the stable token as first hop and the replay mapping (lines 459-464).
- Ruled out: an effect without migration: the recovery is a plain ecrecover with all gas forwarded, and no replay of this family exists.
- Ruled out: the full signer set: only the deployer is shown as a signer; others added later would show in SignerAdded logs after block 14,429,160, not read here.
- Ruled out: callers: payWithPermit already refuses callers with code, EIP-7702 delegated accounts included (line 460, extcodesize); this is current behaviour, not a change under EIP-8151.
- Ruled out: the other address running this code (the family has two) was not identified here; this address is initialized, holds USDC and has a live signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
