---
id: altharomainnetcheckout-f4539eba-fixed-signer
format: 2
title: Checkout payments stop once the quote signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the quote signer's account takes real code; the key is immutable and payers can't make it vouch.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xf4539ebab96c91db85ed09342820490ce0f52f39"
  name: "AltharoMainnetCheckout"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf4539ebab96c91db85ed09342820490ce0f52f39#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x28597708685ba57001bc4026802cc25b56f69483"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Deploy a checkout whose quote signer a function can replace, before the signer's account takes real code; an EIP-7702 delegation is safe.
evidence_level: source
checks:
- id: compare
  source: "0xf4539ebab96c91db85ed09342820490ce0f52f39"
  file: Altharo/checkout.sol
  line: 76
  has: "!= quoteSigner) revert InvalidSignature();"
  says: pay reverts unless the quote's recovered signer equals quoteSigner
  for:
  - what
  - evidence-1
  - justification
  - action
- id: immutable
  source: "0xf4539ebab96c91db85ed09342820490ce0f52f39"
  file: Altharo/checkout.sol
  line: 24
  has: address public immutable quoteSigner;
  says: quoteSigner is an immutable, set only in the constructor
  for:
  - what
  - evidence-1
  - justification
- id: payer
  source: "0xf4539ebab96c91db85ed09342820490ce0f52f39"
  file: Altharo/checkout.sol
  line: 81
  has: USDC.safeTransferFrom(msg.sender, treasury, amount - fee);
  says: the caller pays its own USDC to the treasury
  for:
  - what
- id: signer
  call: "0xf4539ebab96c91db85ed09342820490ce0f52f39"
  fn: quoteSigner()(address)
  is: "0xb800031e67B44649E767962Cc0aABd8F7cE06e8a"
  says: the quote signer at the block
  for:
  - what
  - evidence-2
- id: signer-code
  code: "0xb800031e67b44649e767962cc0aabd8f7ce06e8a"
  is: empty
  says: the quote signer account has no code
  for:
  - evidence-2
- id: signer-nonce
  nonce: "0xb800031e67b44649e767962cc0aabd8f7ce06e8a"
  is: 0
  says: the quote signer has never sent a transaction, so it is presumed live
  for:
  - evidence-2
- id: payment
  tx: "0xafd7276da8837681e16026f79e43a098f2ef2e620573d2a18f30358d3ba2d289"
  to: "0xdb9b1e94b5b69df7e401ddbede43491141047db3"
  ok: true
  says: a payer, not the quote signer, paid a quote through the delegation manager
  for:
  - evidence-3
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: real code recovers nothing unless its own code vouched; EIP-7702 delegations recover
  for:
  - action
  - justification
  - what
sources:
- who: "skylenet:T-01a2a0b8-243a-77bf-84f6-05f764c8126d"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pay (checkout.sol:76) needs the immutable quoteSigner; the owner sets only the fee; payers send pay and cannot make that key vouch."
  claims: "b74a227db5f761d5224fa07c3cb670028ceea2e04070a910cca606f45f36a774"
related: []
---

## What happens

This checkout takes a payer's USDC for an order only with a quote signed by one quote signer key, fixed when it was deployed. If that key's account takes real code, every payment fails. Payers send the call and cannot make the key vouch, and nothing replaces it.

## Evidence

- [pay](https://repo.sourcify.dev/1/0xf4539ebab96c91db85ed09342820490ce0f52f39) reverts unless the quote's recovered signer equals `quoteSigner`, an immutable set in the constructor.
- The [quote signer](https://etherscan.io/address/0xb800031e67B44649E767962Cc0aABd8F7cE06e8a) has no code and has never sent a transaction.
- A [payment](https://etherscan.io/tx/0xafd7276da8837681e16026f79e43a098f2ef2e620573d2a18f30358d3ba2d289) was made by a payer, not by the quote signer.

## Reviewer notes

### Mechanism

pay(orderId, amount, expiresAt, signature) checks the chain, the deadline and that the order is unpaid, builds an EIP-712 quote over the caller, recovers the signer and reverts unless it equals quoteSigner. It then moves the caller's USDC to the immutable treasury, less a fee. The owner can change only the fee configuration; quoteSigner is immutable, so only a new deployment changes it. Payers send pay; they lose the service when the key does not vouch, and cannot make it vouch: third-party. Nothing is held. This is a second deployment of the verified code of altharomainnetcheckout-a452bd77-fixed-signer, made after block 26,660,000 with its own quote signer and treasury, which is why it is read at block 26,690,000.

### Checks

- eth_getCode at block 26,690,000: 7,676 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0x28597708685ba57001bc4026802cc25b56f69483
- Sourcify for 0xf4539ebab96c91db85ed09342820490ce0f52f39: verified, name AltharoMainnetCheckout
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- The verified source shows the compare and the immutable (the source checks); quoteSigner() returns the address.
- The runtime code is that of 0xa452bd77 except for immutables: the quote signer, the treasury, the address itself and the EIP-712 domain separator.
- Ruled out: ERC-1271 (pay calls ECDSA.recover only); a setter (setFeeConfiguration changes the fee alone).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-23: judged for task #4708 as a copy of the Altharo checkout, from the verified source and the state at the block.
- 2026-12-23: confirmed for task #4736 (parithosh:01a25a43-beea): the code is that of the confirmed altharomainnetcheckout-a452bd77-fixed-signer except for the treasury, the quote signer, its own address and the domain separator; the compare and the lack of a setter were read in the source.
