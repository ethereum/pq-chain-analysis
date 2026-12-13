---
id: hatcheryfeeescrow-f88a7ae2-rotate-signer-before-migrating
format: 2
title: Handle payouts fail once the fee escrow's attester key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the attester's account takes real code, and the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf88a7ae2ac664cab62554e120fc08bda4d4bc675'
  name: HatcheryFeeEscrow
  project: the-hatchery
  code: verified
  code_url: https://etherscan.io/address/0xf88a7ae2ac664cab62554e120fc08bda4d4bc675#code
  copies: 1
  upgradeable: 'no'
  admin: '0x793a5e8b8ff431cc2d8ee41e8ec2d9ad70247e60'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 322
impact: liveness
action: Set an attester whose account has no real code, and replace it with setAttester before that account takes
  real code.
evidence_level: source
checks:
- id: team
  source: '0xf88a7ae2ac664cab62554e120fc08bda4d4bc675'
  file: src/v2/HatcheryFeeEscrow.sol
  line: 5
  has: The Hatchery | Ethereum launchpad (https://thehatchery.site)
  says: the verified source names The Hatchery as the project
  for:
  - project
- id: handle-payee
  source: '0xf88a7ae2ac664cab62554e120fc08bda4d4bc675'
  file: src/v2/HatcheryFeeEscrow.sol
  lines:
  - 135
  - 141
  has: if (p.kind == HatcheryTerms.PayeeKind.HANDLE) {
  says: setPlan accepts an X handle as a payee of a launch's plan
  for:
  - what
- id: handle-credit
  source: '0xf88a7ae2ac664cab62554e120fc08bda4d4bc675'
  file: src/v2/HatcheryFeeEscrow.sol
  lines:
  - 209
  - 211
  has: _handleBalances[p.handle][asset] += share;
  says: a handle payee's share accrues to the handle's balance
  for:
  - what
- id: handle-recover
  source: '0xf88a7ae2ac664cab62554e120fc08bda4d4bc675'
  file: src/v2/HatcheryFeeEscrow.sol
  lines:
  - 293
  - 295
  has: if (_recover(digest, signature) != attester) revert BadAttestation();
  says: claimHandle accepts the attestation only if the recovery equals the stored attester
  for:
  - evidence-1
  - what
- id: digest
  source: '0xf88a7ae2ac664cab62554e120fc08bda4d4bc675'
  file: src/v2/HatcheryFeeEscrow.sol
  lines:
  - 277
  - 279
  has: keccak256(abi.encode("The Hatchery handle attestation", block.chainid, address(this), handle, wallet, deadline))
  says: the attestation names the chain, this escrow, the handle, the wallet and a deadline
  for:
  - what
- id: ecrecover
  source: '0xf88a7ae2ac664cab62554e120fc08bda4d4bc675'
  file: src/v2/HatcheryFeeEscrow.sol
  line: 312
  has: address signer = ecrecover(digest, v, r, s);
  says: the signature is recovered by the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: zero-signer
  source: '0xf88a7ae2ac664cab62554e120fc08bda4d4bc675'
  file: src/v2/HatcheryFeeEscrow.sol
  line: 313
  has: if (signer == address(0)) revert BadAttestation();
  says: an empty recovery answer is refused as a bad attestation
  for:
  - justification
  - what
- id: no-attester
  source: '0xf88a7ae2ac664cab62554e120fc08bda4d4bc675'
  file: src/v2/HatcheryFeeEscrow.sol
  line: 291
  has: if (attester == address(0)) revert NoAttester();
  says: a handle claim reverts while no attester is set
  for:
  - evidence-3
  - what
- id: attester-state
  call: '0xf88a7ae2ac664cab62554e120fc08bda4d4bc675'
  fn: attester()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no attester is set at the block
  for:
  - evidence-3
  - what
- id: attester-slot
  storage: '0xf88a7ae2ac664cab62554e120fc08bda4d4bc675'
  slot: 1
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the storage slot the escrow keeps its attester in is zero at the block
  for:
  - evidence-3
- id: slot-is-attester
  call: '0xf88a7ae2ac664cab62554e120fc08bda4d4bc675'
  fn: attester()(address)
  override:
    '0xf88a7ae2ac664cab62554e120fc08bda4d4bc675':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000001111111111111111111111111111111111111111'
  is: '0x1111111111111111111111111111111111111111'
  says: attester() reads the storage slot the setter writes
  for:
  - notes
- id: claimhandle-reverts
  call: '0xf88a7ae2ac664cab62554e120fc08bda4d4bc675'
  fn: claimHandle(bytes32,address,uint256,bytes)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x0000000000000000000000000000000000000000'
  - 9999999999
  - 0x
  from: '0x793a5e8b8ff431cc2d8ee41e8ec2d9ad70247e60'
  reverts_with: '0x4705d1ef'
  says: a handle claim reverts with the NoAttester error at the block
  for:
  - evidence-3
  - what
- id: setter-guard
  source: '0xf88a7ae2ac664cab62554e120fc08bda4d4bc675'
  file: src/v2/HatcheryFeeEscrow.sol
  lines:
  - 266
  - 267
  has: if (msg.sender != owner) revert NotOwner();
  says: only the owner can replace the attester
  for:
  - action
  - evidence-2
  - what
- id: setter-write
  source: '0xf88a7ae2ac664cab62554e120fc08bda4d4bc675'
  file: src/v2/HatcheryFeeEscrow.sol
  line: 268
  has: attester = attester_;
  says: setAttester writes the stored key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-call
  call: '0xf88a7ae2ac664cab62554e120fc08bda4d4bc675'
  fn: owner()(address)
  is: '0x793a5e8b8ff431cc2d8ee41e8ec2d9ad70247e60'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x793a5e8b8ff431cc2d8ee41e8ec2d9ad70247e60'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner's code is an EIP-7702 delegation, not real code
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0x793a5e8b8ff431cc2d8ee41e8ec2d9ad70247e60'
  is: 315
  says: the owner has sent 315 transactions, so it is a live key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-calls-escrow
  tx: '0x578f1e34ac58cce765c9605b3f4b6e4df1cc54ed1898c112d36dd8c8993fd301'
  to: '0xf88a7ae2ac664cab62554e120fc08bda4d4bc675'
  ok: true
  says: the owner's account calls this escrow itself
  for:
  - evidence-2
- id: claimhandle-selector
  selector: '0xf88a7ae2ac664cab62554e120fc08bda4d4bc675'
  fn: claimHandle(bytes32,address,uint256,bytes)
  says: claimHandle is in the runtime code
  for:
  - evidence-1
- id: no-1271
  selector: '0xf88a7ae2ac664cab62554e120fc08bda4d4bc675'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 path
  for:
  - evidence-1
- id: no-1271-legacy
  selector: '0xf88a7ae2ac664cab62554e120fc08bda4d4bc675'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 path
  for:
  - evidence-1
- id: claim-own
  source: '0xf88a7ae2ac664cab62554e120fc08bda4d4bc675'
  file: src/v2/HatcheryFeeEscrow.sol
  line: 335
  has: return _claimNative(_nativeBalances[msg.sender]);
  says: claim() pays only the caller's own ledger
  for:
  - notes
- id: handle-move
  source: '0xf88a7ae2ac664cab62554e120fc08bda4d4bc675'
  file: src/v2/HatcheryFeeEscrow.sol
  lines:
  - 297
  - 301
  has: _creditAsset(msg.sender, asset, amount);
  says: a claimed handle balance is credited to the caller's own ledger
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf88a7ae2ac664cab62554e120fc08bda4d4bc675'
  is: 0
  says: the escrow holds no ETH at the block
  for:
  - notes
- id: impl-slot
  storage: '0xf88a7ae2ac664cab62554e120fc08bda4d4bc675'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f88a7ae2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HatcheryFeeEscrow, verified, holds no ETH or priced tokens (its only balance is 151,643.637 of an
    unpriced token). It moves an X handle''s booked share to a wallet only on an ECDSA attestation from one stored
    attester key, which the owner replaces with setAttester. At the block attester() and its slot are zero and claimHandle
    reverts NoAttester (0x4705d1ef), so the card is a dormant notice: the owner 0x793a…7e60 (nonce 315, an EIP-7702
    delegated account that has called the escrow itself) can appoint a key, and a stranger''s setAttester reverts
    NotOwner. A key whose account takes real code is refused until replaced. PQ-17, INFORMATIONAL, liveness. project
    the-hatchery from the verified source''s header line. The refuter agreed.'
- who: "reader-62"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimHandle recovers with ecdsa and accepts only the stored attester (no ERC-1271), and the card states the dormancy it read: attester unset, claimHandle reverts NoAttester, and the live owner's setAttester succeeds while a stranger's reverts."
  claims: "bb8d5d3dac6c5031bdfa1ac802e45245bbde867f9303c2158a5779aafcd089e5"
related: []
---

## What happens

A launch's plan can name an X handle, whose share accrues to its balance here. Moving it to a wallet needs the stored attester key's signature, which the owner can replace. No attester is set at the block, so handle claims revert; an attester whose account takes real code is refused until replaced.

## Evidence

- [claimHandle](https://etherscan.io/address/0xf88a7ae2ac664cab62554e120fc08bda4d4bc675#code) recovers the attestation with ECDSA and accepts only the attester key it stores; no ERC-1271 path.
- [setAttester](https://etherscan.io/address/0xf88a7ae2ac664cab62554e120fc08bda4d4bc675#code) replaces that key; only the owner can call it, and the owner has sent 315 transactions.
- [attester](https://etherscan.io/address/0xf88a7ae2ac664cab62554e120fc08bda4d4bc675#readContract) reads zero at this block, and a handle claim reverts with NoAttester.

## Reviewer notes

### Mechanism

claimHandle (HatcheryFeeEscrow.sol, lines 287-302) reverts NoAttester while attester is zero (line 291). Otherwise it rebuilds the eth-signed digest of attestationDigest(handle, msg.sender, deadline) (lines 293-294; lines 277-279 bind chainid, this address, the handle, the wallet and a deadline), recovers it in _recover with a bare ecrecover (line 312) after the 65-byte and high-s checks (lines 306-311), and requires the result to equal attester (line 295); an empty recovery reverts BadAttestation (line 313). On a match it zeroes _handleBalances[handle][asset] and credits msg.sender's own ledger (lines 297-301). setAttester (lines 266-270) is the only writer of attester and requires msg.sender == owner (line 267); owner is the immutable deployer (lines 87, 103-105). A plan's HANDLE payee is accepted by setPlan (lines 135-141) and accrues in _apply (lines 209-211). At the block attester() is zero (storage slot 1, shown by a state override) and owner() is 0x793a5e8b8ff431cc2d8ee41e8ec2d9ad70247e60, whose code is an EIP-7702 delegation (0xef0100...) and whose nonce is 315; it has called this escrow itself (claim at 308, claimToken at 309). Under EIP-8151 an attester whose account has real code recovers to address(0), which _recover turns into BadAttestation, so claimHandle reverts for every caller until the owner sets a new key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an attester with real code: _recover takes only 65-byte signatures (line 306) and calls ecrecover directly; the selectors 0x1626ba7e and 0x20c13b0b are absent from the runtime code.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas, so nothing here fails at activation.
- Ruled out: a signature another party relied on and this contract checks later: the attestation is checked in the same call that moves the balance (line 295).
- Ruled out: the path being closed for good: attester is zero at the block, but setAttester is owner-only (line 267) and the owner is a live account without real code (nonce 315), so it can appoint a key.
- Ruled out: a direct call that moves a handle's balance without the attester: claim() and claimToken() pay only the caller's own ledger (lines 334-348), and _handleBalances is written only in _apply (line 210) and zeroed in claimHandle (line 299).
- Ruled out: another address running this code: the dossier lists no copy and no proxy, and the EIP-1967 implementation slot is empty.
- Ruled out: something failing with nobody migrating: no attester is set, so no signature is checked today, and the code family lists no replay.
- Ruled out: a loss of funds at the block: the escrow holds 0 ETH, so no native handle balance waits here; nothing is claimed about tokens, which the tool reads for priced ones only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
