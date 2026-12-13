---
id: cantonbridgehtlc-592a00eb-rotate-signer-before-migrating
format: 2
title: Canton swap fee attestor key must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: New swaps stop if the attestor's account takes real code; the owner can install another attestor
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x592a00ebf2ea48dd6c4894f6e405a95f924b143e'
  name: CantonBridgeHTLC
  code: verified
  code_url: https://etherscan.io/address/0x592a00ebf2ea48dd6c4894f6e405a95f924b143e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdfe69c549e3fef403d0ac737c728b846ff88382d'
value:
  usd: 7
  whose: operator
  basis: held
activity:
  txs_90d: 45
impact: liveness
action: Install a new fee attestor key, in the fee registry or with setFeeRegistry, before moving the current attestor's
  account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x592a00ebf2ea48dd6c4894f6e405a95f924b143e'
  file: src/CantonBridgeHTLC.sol
  line: 448
  has: if (_hashTypedDataV4(structHash).recover(signature) != attestorAddr) {
  says: the attestation is accepted only if its ECDSA recovery equals the attestor
  for:
  - evidence-1
  - justification
  - what
- id: attestor-read
  source: '0x592a00ebf2ea48dd6c4894f6e405a95f924b143e'
  file: src/CantonBridgeHTLC.sol
  line: 423
  has: address attestorAddr = feeRegistry.attestor();
  says: the attestor is read from the fee registry
  for:
  - evidence-1
  - justification
  - what
- id: lock-path
  source: '0x592a00ebf2ea48dd6c4894f6e405a95f924b143e'
  file: src/CantonBridgeHTLC.sol
  lines:
  - 385
  - 386
  has: _calculateExactFee(attestation, recipient, token, amount, hashlock, signature);
  says: every lock goes through the attestation check
  for:
  - what
- id: record
  source: '0x592a00ebf2ea48dd6c4894f6e405a95f924b143e'
  file: src/CantonBridgeHTLC.sol
  lines:
  - 392
  - 393
  has: 'sender: msg.sender,'
  says: the contract holds swaps deposited by their senders
  for:
  - notes
- id: claim
  source: '0x592a00ebf2ea48dd6c4894f6e405a95f924b143e'
  file: src/CantonBridgeHTLC.sol
  lines:
  - 477
  - 481
  has: if (sha256(abi.encodePacked(preimage)) != s.hashlock) revert InvalidPreimage();
  says: a claim needs only the preimage
  for:
  - what
- id: refund
  source: '0x592a00ebf2ea48dd6c4894f6e405a95f924b143e'
  file: src/CantonBridgeHTLC.sol
  lines:
  - 513
  - 517
  has: if (msg.sender != s.sender) revert NotSender();
  says: a refund needs only the sender's own call after the timelock
  for:
  - what
- id: setreg
  source: '0x592a00ebf2ea48dd6c4894f6e405a95f924b143e'
  file: src/CantonBridgeHTLC.sol
  lines:
  - 282
  - 286
  has: feeRegistry = IFeeRegistry(_registry);
  says: the owner can point the contract at another fee registry, and so another attestor
  for:
  - action
  - justification
- id: owner
  call: '0x592a00ebf2ea48dd6c4894f6e405a95f924b143e'
  fn: owner()(address)
  is: '0xdfe69c549e3fef403d0ac737c728b846ff88382d'
  says: the HTLC's owner at the block
  for:
  - action
  - justification
- id: owner-live
  nonce: '0xdfe69c549e3fef403d0ac737c728b846ff88382d'
  is: 14
  says: the owner is an account that has sent transactions
  for:
  - notes
- id: registry
  call: '0x592a00ebf2ea48dd6c4894f6e405a95f924b143e'
  fn: feeRegistry()(address)
  is: '0x0f396d447622739ccd7132cb3c3643f5a70702f9'
  says: the fee registry in use
  for:
  - notes
- id: attestor
  call: '0x0f396d447622739ccd7132cb3c3643f5a70702f9'
  fn: attestor()(address)
  is: '0x844fab6fcaeb26b7b78812e3451f22761aaa27f5'
  says: the current attestor
  for:
  - evidence-2
  - what
- id: attestor-code
  code: '0x844fab6fcaeb26b7b78812e3451f22761aaa27f5'
  is: empty
  says: the attestor has no code today
  for:
  - notes
- id: setattestor-owner
  call: '0x0f396d447622739ccd7132cb3c3643f5a70702f9'
  data: '0xf5770b1f000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xdfe69c549e3fef403d0ac737c728b846ff88382d'
  is: ''
  says: the owner can call the registry's setAttestor(address)
  for:
  - action
- id: setattestor-other
  call: '0x0f396d447622739ccd7132cb3c3643f5a70702f9'
  data: '0xf5770b1f000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x118cdaa7'
  says: anyone else calling setAttestor is refused as unauthorized
  for:
  - notes
- id: collector
  call: '0x0f396d447622739ccd7132cb3c3643f5a70702f9'
  fn: feeCollector()(address)
  is: '0xc6d8ab616427e145fc63b7f7347f2c08a5eadbe0'
  says: the fee collector named by the registry
  for:
  - whose
- id: fees-eth
  call: '0x592a00ebf2ea48dd6c4894f6e405a95f924b143e'
  fn: accumulatedFees(address,address)(uint256)
  args:
  - '0xc6d8ab616427e145fc63b7f7347f2c08a5eadbe0'
  - '0x0000000000000000000000000000000000000000'
  is: 3265675300000000
  says: ETH fees recorded for the collector
  for:
  - whose
- id: bal-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x592a00ebf2ea48dd6c4894f6e405a95f924b143e'
  is: 3265675300000000
  says: the contract's whole ETH balance equals the collector's fees
  for:
  - whose
- id: fees-usdc
  call: '0x592a00ebf2ea48dd6c4894f6e405a95f924b143e'
  fn: accumulatedFees(address,address)(uint256)
  args:
  - '0xc6d8ab616427e145fc63b7f7347f2c08a5eadbe0'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 1000026
  says: USDC fees recorded for the collector
  for:
  - whose
- id: bal-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x592a00ebf2ea48dd6c4894f6e405a95f924b143e'
  is: 1000026
  says: the contract's whole USDC balance equals the collector's fees
  for:
  - whose
- id: paused
  call: '0x592a00ebf2ea48dd6c4894f6e405a95f924b143e'
  fn: paused()(bool)
  is: false
  says: locks are open at the block
  for:
  - notes
- id: tx-lock
  tx: '0x87b14b483310ea52d53f818cc48f65ae336ebab448fdcfc79f75dbe5283faf78'
  to: '0x592a00ebf2ea48dd6c4894f6e405a95f924b143e'
  ok: true
  says: a successful call to this contract that checked an attestation
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-592a00eb, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the $7 held is entirely accrued fees owed to the fee collector (accumulatedFees equals
    both balances), so value.whose should be operator, not users (the card was edited after this answer)'
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CantonBridgeHTLC: every new swap needs a fee attestation recovering by ECDSA to the fee registry''s
    attestor; claims and refunds need none, and the owner (live EOA) can install a new attestor or registry. INFORMATIONAL
    PQ-17 notice, not LOW. Refuter objected that the whole balance is fees owed to the collector: reader had whose
    set to operator with checks.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: line 448 accepts only an ECDSA recovery equal to the registry attestor (423); owner EOA can setAttestor or setFeeRegistry; claim and refund need no attestation"
  claims: "8f4601c4ca1934ca9a75215b5164b639ef934be7cd5ad4d917dd437220e766be"
related: []
---

## What happens

This swap contract opens a new ETH or token swap only with a fee attestation that recovers, by ECDSA, to the attestor its fee registry names. If that attestor's account takes real code, new swaps stop; claims and refunds need no attestation. An EIP-7702 delegation keeps working.

## Evidence

- [_calculateExactFee](https://etherscan.io/address/0x592a00ebf2ea48dd6c4894f6e405a95f924b143e#code) reads the registry's attestor and reverts unless the signature recovers to it.
- [A swap lock](https://etherscan.io/tx/0x87b14b483310ea52d53f818cc48f65ae336ebab448fdcfc79f75dbe5283faf78) that checked a fee attestation signed by the current attestor.

## Reviewer notes

### Mechanism

lockETHExact and lockERC20Exact (lines 304-362) call _recordSwapExact, which calls _calculateExactFee (line 386). That reads feeRegistry.attestor() (line 423), currently 0x844fab6f..., an account with no code and nonce 0 that signs off chain, and reverts InvalidFeeAttestation unless the EIP-712 digest recovers to it (line 448). The registry 0x0f396d44... (unverified) has setAttestor(address) (selector 0xf5770b1f), which the owner 0xdfe69c54... can call and others cannot (OwnableUnauthorizedAccount). The HTLC's owner, the same EOA, can also point it at a new registry with setFeeRegistry (lines 282-288). claim (line 477) and refund (line 513) do not check any attestation, so open swaps settle regardless. The contract is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an attestor with code: line 448 only compares the ECDSA recovery with the attestor.
- Ruled out: a lock path without attestation: both lock functions go through _calculateExactFee (line 386).
- Ruled out: dormancy: the HTLC is not paused at the block and its attestor is set (non-zero).
- Ruled out: a fixed gas amount: the recovery uses OpenZeppelin ECDSA through a plain staticcall to the precompile with all gas; the dossier lists no replays failing.
- Ruled out: copies: the dossier and copies_at_block list none for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
