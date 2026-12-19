---
id: xagentairdrop-d670a93c-rotate-signer-before-migrating
format: 2
title: Airdrop claims stop if the claim signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account moves to real code, and the Treasury Safe can replace
  the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd670a93c9a7fc8873e0f967be00b6fa6b6974931'
  name: XAgentAirdrop
  code: verified
  code_url: https://etherscan.io/address/0xd670a93c9a7fc8873e0f967be00b6fa6b6974931#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the claim signer with setSigner from the Treasury Safe before that key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd670a93c9a7fc8873e0f967be00b6fa6b6974931'
  file: src/XAgentAirdrop.sol
  line: 205
  has: if (ECDSA.recoverCalldata(_hashTypedDataV4(structHash), signature) != signer) {
  says: claim recovers the signature with ECDSA and reverts unless it is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: payout
  source: '0xd670a93c9a7fc8873e0f967be00b6fa6b6974931'
  file: src/XAgentAirdrop.sol
  line: 219
  has: IERC20(token).safeTransfer(recipient, netAmount);
  says: claim pays the net amount to the recipient after the signature check
  for:
  - what
- id: setter
  source: '0xd670a93c9a7fc8873e0f967be00b6fa6b6974931'
  file: src/XAgentAirdrop.sol
  lines:
  - 325
  - 332
  has: address newSigner ) external onlySafe { if (newSigner == address(0)) revert ZeroAddress(); address oldSigner
    = signer; signer = newSigner;
  says: setSigner, callable only by SAFE, stores a new signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlysafe
  source: '0xd670a93c9a7fc8873e0f967be00b6fa6b6974931'
  file: src/XAgentAirdrop.sol
  line: 136
  has: if (msg.sender != SAFE) revert OnlySafe();
  says: onlySafe admits only the SAFE address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe
  call: '0xd670a93c9a7fc8873e0f967be00b6fa6b6974931'
  fn: SAFE()(address)
  is: '0xa0812361bee0c443992d680b20bf5d0218f4a081'
  says: the Treasury Safe that administers the contract
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0xa0812361bee0c443992d680b20bf5d0218f4a081'
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe needs 2 owner signatures
  for:
  - evidence-2
  - justification
- id: owners
  call: '0xa0812361bee0c443992d680b20bf5d0218f4a081'
  fn: getOwners()(address[])
  is:
  - '0x07ff51923704c08e21c3fa94fa811330bb3273f3'
  - '0xa3f34ac3ae960cd7f4781d0029fd643a89da4bd1'
  - '0x2c9512cb09f29a303f1ee8b02d1a1f9f6dbfeae2'
  says: the Safe has 3 owners
  for:
  - evidence-2
- id: safenonce
  call: '0xa0812361bee0c443992d680b20bf5d0218f4a081'
  fn: nonce()(uint256)
  is: 0
  says: the Safe has executed no transaction
  for:
  - what
- id: signer
  call: '0xd670a93c9a7fc8873e0f967be00b6fa6b6974931'
  fn: signer()(address)
  is: '0x3c8768c1f2a47f8e673e96f72b7de197a33a9a8f'
  says: the stored claim signer
  for:
  - evidence-1
- id: signercode
  code: '0x3c8768c1f2a47f8e673e96f72b7de197a33a9a8f'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-1
- id: paused
  call: '0xd670a93c9a7fc8873e0f967be00b6fa6b6974931'
  fn: paused()(bool)
  is: false
  says: claims are not paused
  for:
  - notes
- id: module
  call: '0xa0812361bee0c443992d680b20bf5d0218f4a081'
  fn: isModuleEnabled(address)(bool)
  args:
  - '0x691f59471bfd2b7d639dcf74671a2d648ed1e331'
  is: false
  says: the AllowanceModule that refills the float is not enabled on the Safe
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
- who: r-d670a93c, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: XAgent airdrop claims need the stored signer; the Treasury Safe (2 of 3) can setSigner;
    not launched yet (dormant). LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "bfbb5f6070ff6136d9984cee27e04c002791d60ce0879d7e5d6084fbd8a9ba4b"
related: []
---

## What happens

This airdrop pays a self-service claim only with an ECDSA signature from one stored signer key, which the Treasury Safe can replace. If that key's account moves to real code, claims fail until the key is replaced; an EIP-7702 delegation keeps working. The Safe has run no transaction yet.

## Evidence

- [claim](https://etherscan.io/address/0xd670a93c9a7fc8873e0f967be00b6fa6b6974931#code) recovers the signature with ECDSA and reverts unless it matches the stored signer.
- [setSigner](https://etherscan.io/address/0xd670a93c9a7fc8873e0f967be00b6fa6b6974931#code) replaces the signer; only the [Treasury Safe](https://etherscan.io/address/0xa0812361bee0c443992d680b20bf5d0218f4a081), 2 of 3 owners, can call it.

## Reviewer notes

### Mechanism

claim (lines 178-220) checks recipient, deadline, amount, the token's cap (cap 0 reverts TokenNotEnabled), the fee and the claimId bitmap, then requires ECDSA.recoverCalldata of the EIP-712 digest to equal the stored signer (line 205), and pays the net amount from the contract's float (line 219), refilling it from the Safe through the AllowanceModule when short. Guards at block 26,438,999: not paused, epoch 0. setSigner (lines 325-332) is onlySafe; SAFE is an immutable Safe 1.5.0 with threshold 2 of 3 owners. The signer 0x3c87...9a8f has no code and nonce 0, so it is an EOA that has never sent a transaction (presumed live). settleManualClaim lets the Safe mark a claim paid when it pays from its own balance, without the signer. The Safe's nonce is 0 and the AllowanceModule is not enabled on it at the block, so no refill can run yet.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: claim uses ECDSA.recoverCalldata only (line 205); the source has no isValidSignature call.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA (ecrecover with all gas), so nothing breaks at activation by itself.
- Ruled out: an upgrade path: not a proxy, no DELEGATECALL; the key is rotated by setSigner, not by an upgrade.
- Ruled out: the guardian: it can only pause, advance the epoch and return the float to the Safe while paused (lines 307-323, 371-380); it cannot set the signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
