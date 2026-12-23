---
id: altharomainnetcheckout-a452bd77-fixed-signer
format: 2
title: Checkout payments stop once the quote signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the quote signer's account takes real code; the key is immutable and payers cannot make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: "0xa452bd77a9744d4bf319e4ed62e1b4a87f0a29fd"
  name: "AltharoMainnetCheckout"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa452bd77a9744d4bf319e4ed62e1b4a87f0a29fd#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xfd810395f204648a75b0f70c4200cc9a7fc4d6c5"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Deploy a new checkout whose quote signer a function can replace, before the signer's account takes real code; a delegation is safe.
evidence_level: source
checks:
- id: compare
  source: "0xa452bd77a9744d4bf319e4ed62e1b4a87f0a29fd"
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
  source: "0xa452bd77a9744d4bf319e4ed62e1b4a87f0a29fd"
  file: Altharo/checkout.sol
  line: 24
  has: address public immutable quoteSigner;
  says: quoteSigner is an immutable, set only in the constructor
  for:
  - what
  - evidence-1
  - justification
- id: payer
  source: "0xa452bd77a9744d4bf319e4ed62e1b4a87f0a29fd"
  file: Altharo/checkout.sol
  line: 81
  has: USDC.safeTransferFrom(msg.sender, treasury, amount - fee);
  says: the caller pays its own USDC to the treasury
  for:
  - what
- id: signer
  call: "0xa452bd77a9744d4bf319e4ed62e1b4a87f0a29fd"
  fn: quoteSigner()(address)
  is: "0x28597708685bA57001BC4026802Cc25B56F69483"
  says: the quote signer at the block
  for:
  - what
  - evidence-2
- id: signer-code
  code: "0x28597708685ba57001bc4026802cc25b56f69483"
  is: delegation
  says: the quote signer is an account with an EIP-7702 delegation, not real code
  for:
  - evidence-2
- id: payment
  tx: "0x0f720db71d98a97506ef2f6837835dd8e615f65e2775ebbac2fb0e99e7f573a6"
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
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a021-e907-7568-ab1b-066251840959"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The verified source fixes quoteSigner in the constructor and binds the quote to the paying caller; only the fee has a setter. Payers lose, and cannot make the key vouch."
  claims: "365585643eb5dd3da01d68e6cdd9a90988d577177b8275edfcd458d1ade98673"
related: []
---

## What happens

This checkout takes a payer's USDC for an order only with a quote signed by one quote signer key, fixed when it was deployed. If that key's account takes real code, every payment fails. Payers send the call and cannot make the key vouch, and nothing replaces it.

## Evidence

- [pay](https://repo.sourcify.dev/1/0xa452bd77a9744d4bf319e4ed62e1b4a87f0a29fd) reverts unless the quote's recovered signer equals `quoteSigner`, an immutable set in the constructor.
- The [quote signer](https://etherscan.io/address/0x28597708685bA57001BC4026802Cc25B56F69483) holds an EIP-7702 delegation, which still recovers; real code would not.
- A [payment](https://etherscan.io/tx/0x0f720db71d98a97506ef2f6837835dd8e615f65e2775ebbac2fb0e99e7f573a6) was made by a payer, not by the quote signer.

## Reviewer notes

### Mechanism

pay(orderId, amount, expiresAt, signature) checks the chain, the deadline and that the order is unpaid, builds an EIP-712 quote over the caller, recovers the signer and reverts unless it equals quoteSigner. It then moves the caller's USDC to the immutable treasury, less a fee. The owner can change only the fee configuration; quoteSigner is immutable, so only a new deployment changes it. Payers send pay; they lose the service when the key does not vouch, and cannot make it vouch: third-party. Nothing is held.

### Checks

- eth_getCode at block 26,680,000: 7,676 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,680,000: 0xfd810395f204648a75b0f70c4200cc9a7fc4d6c5
- Sourcify for 0xa452bd77a9744d4bf319e4ed62e1b4a87f0a29fd: verified, name AltharoMainnetCheckout
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0

- The verified source shows the compare and the immutable (the source checks); quoteSigner() returns the address.
- The signer is already an EIP-7702 delegation: under the amended text a delegation still recovers, so the card applies only if that account takes real code.
- Ruled out: ERC-1271 (pay calls ECDSA.recover only); a setter (setFeeConfiguration changes the fee alone).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: judged for task #4674 from the code and the state at the block.
- 2026-12-23: confirmed for task #4706 from the verified source  and the signer's state: the constructor alone sets the key, and the owner can change only the fee.
