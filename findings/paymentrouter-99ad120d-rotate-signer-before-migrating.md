---
id: paymentrouter-99ad120d-rotate-signer-before-migrating
format: 2
title: Payment router stops paying if its signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer key's account moves to real code, and the owner can replace the
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x99ad120deb718c0b1ff1cb01c7641858627a3f30'
  name: PaymentRouter
  code: verified
  code_url: https://etherscan.io/address/0x99ad120deb718c0b1ff1cb01c7641858627a3f30#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb6bb80d3737bd98a07d424e7fdde95eae40dbab8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before the signing key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x99ad120deb718c0b1ff1cb01c7641858627a3f30'
  file: src/PaymentRouter.sol
  line: 184
  has: require(recovered == signer, InvalidSignature());
  says: a payment goes through only if the recovered address equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x99ad120deb718c0b1ff1cb01c7641858627a3f30'
  file: src/PaymentRouter.sol
  line: 121
  has: return ECDSA.recover(_hashTypedDataV4(structHash), signature);
  says: the payment signature is recovered with ECDSA over the EIP-712 hash
  for:
  - evidence-1
  - what
- id: pull
  source: '0x99ad120deb718c0b1ff1cb01c7641858627a3f30'
  file: src/PaymentRouter.sol
  lines:
  - 192
  - 215
  has: params.erc20.safeTransferFrom(params.sender, address(this), params.amount);
  says: after the check the payment is sent in ETH or pulled from the sender in tokens and split between the fee
    recipients and the receiver
  for:
  - what
- id: zero
  source: '0x99ad120deb718c0b1ff1cb01c7641858627a3f30'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 149
  - 150
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is reported as an invalid signature
  for:
  - what
- id: throw
  source: '0x99ad120deb718c0b1ff1cb01c7641858627a3f30'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts on an invalid signature
  for:
  - what
- id: rotate
  source: '0x99ad120deb718c0b1ff1cb01c7641858627a3f30'
  file: src/PaymentRouter.sol
  lines:
  - 104
  - 107
  has: function changeSigner(address newSigner) external onlyOwner {
  says: the owner can set any non-zero signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x99ad120deb718c0b1ff1cb01c7641858627a3f30'
  fn: owner()(address)
  is: '0xB6bB80d3737Bd98A07d424e7fdde95EAE40DbaB8'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xb6bb80d3737bd98a07d424e7fdde95eae40dbab8'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: signer
  call: '0x99ad120deb718c0b1ff1cb01c7641858627a3f30'
  fn: signer()(address)
  is: '0x92d7CcF47E7b431718456D5e270AE3CEd07C17f6'
  says: the stored signer is set
  for:
  - notes
- id: signer-code
  code: '0x92d7ccf47e7b431718456d5e270ae3ced07c17f6'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - notes
- id: name
  source: '0x99ad120deb718c0b1ff1cb01c7641858627a3f30'
  file: src/PaymentRouter.sol
  line: 13
  has: contract PaymentRouter is IPaymentRouter, EIP712, ReentrancyGuard, Ownable {
  says: the contract's name in its source
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-99ad120d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PaymentRouter 0x99ad120d (verified source, not a proxy). pay, payETH and payERC20 all go through
    _pay. _pay recovers an EIP-712 payment signature with OZ ECDSA.recover and requires it to equal the stored signer
    (line 184). OZ turns a zero recovery into an ECDSAInvalidSignature revert. So if the signer''s account takes
    real code, every payment reverts. changeSigner (onlyOwner) can replace the signer. At block 26438999 the owner
    is 0xb6bb…dab8, an EOA, and the signer is 0x92d7…17f6, an EOA with nonce 0. Live: the signer is set and there
    is no pause. The contract holds 0 ETH. Rated INFORMATIONAL, impact liveness, PQ-17 rotate-signer-before-migrating.
    No ERC-1271 path and no unsigned payment path. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Pinned signer and owner reads plus PaymentRouter.sol confirm a live ECDSA-gated payment path and owner signer rotation; no alternative authorization or duplicate finding exists."
  claims: "4e5e2fcf95fda7ac303b294cc99a09bdf5277912f237672f3c17605860476d74"
related: []
---

## What happens

This payment router sends a payer's ETH or tokens to a receiver and two fee recipients when the payment carries an ECDSA signature from its stored signer key. If that key's account takes real code, payments revert until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x99ad120deb718c0b1ff1cb01c7641858627a3f30#code) recovers each EIP-712 payment signature with ECDSA and requires it to equal the stored signer.
- changeSigner lets the [owner](https://etherscan.io/address/0xb6bb80d3737bd98a07d424e7fdde95eae40dbab8), an account without code, replace the signer.

## Reviewer notes

### Mechanism

pay, payETH and payERC20 all call _pay. _pay checks the id is unused, the addresses are set, the fee rates and the expiry, then recovers the EIP-712 signature over the payment data with OpenZeppelin ECDSA.recover and requires the result to equal the stored signer. On a match it marks the id used and sends the amount, less two fees, to the receiver (ETH from msg.value, or tokens pulled from the sender with safeTransferFrom). Under EIP-8151 a signer whose account has real code recovers as zero; OpenZeppelin's tryRecover returns an InvalidSignature error for zero and recover reverts with ECDSAInvalidSignature, so every payment reverts. changeSigner (onlyOwner) sets any non-zero signer. At block 26,438,999 the signer is 0x92d7…17f6, an account without code, and the owner is 0xb6bb…dab8, an account without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _pay compares the ECDSA recovery only (line 184).
- Ruled out: a payment without a signature: pay, payETH and payERC20 all go through _pay (lines 37, 54, 85).
- Ruled out: a key already a contract or unset: the signer is a non-zero account without code at the block.
- Ruled out: a proxy or other code: no proxy slots, no DELEGATECALL; the verified source is this address's PaymentRouter.
- Ruled out: a failure under EIP-8151 alone: ECDSA.recover uses the precompile with all gas, no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
