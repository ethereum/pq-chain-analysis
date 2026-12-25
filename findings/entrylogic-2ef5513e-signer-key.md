---
id: entrylogic-2ef5513e-signer-key
format: 2
title: "Bridge entry accepts fee quotes signed with one ECDSA key"
status: confirmed
severity: LOW
justification: "A forged quote only changes the fee on the sender's own transfer; a 3-of-5 multisig can replace the key."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x2ef5513ed9c44ddff9ff10b5120426cabd27c49d"
  name: "EntryLogic"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2ef5513ed9c44ddff9ff10b5120426cabd27c49d#code
  proxy_of: "0x90d4d7753a5d7d623f25927b4d30ff34b9246551"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x9c968a4007979040a2c3dbcdbc8e78bb2d0a4ad2"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Upgrade the contract to check a post-quantum signature on fee quotes."
evidence_level: source
checks:
- id: "recover"
  source: "0x90d4d7753a5d7d623f25927b4d30ff34b9246551"
  file: "src/logic/EntryLogic.sol"
  line: 238
  has: "address recovered = ECDSA.recover(digest, feeQuote.signature);"
  says: "the fee quote's signer is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "compare"
  source: "0x90d4d7753a5d7d623f25927b4d30ff34b9246551"
  file: "src/logic/EntryLogic.sol"
  lines: [239, 241]
  has: "if (recovered != feeSigner) {"
  says: "the call reverts InvalidFeeSignature unless the recovered address equals the fee signer"
  for:
  - evidence-1
  - what
- id: "getsigner"
  source: "0x90d4d7753a5d7d623f25927b4d30ff34b9246551"
  file: "src/logic/EntryLogic.sol"
  line: 199
  has: "address feeSigner = fc.getFeeSigner();"
  says: "the fee signer is read from the FeeCollector"
  for:
  - evidence-1
  - what
- id: "entry"
  source: "0x90d4d7753a5d7d623f25927b4d30ff34b9246551"
  file: "src/logic/EntryLogic.sol"
  line: 419
  has: "_validateFeeQuote(fc, targetChain, tokenTargetAddress, payloadTargetAddress, tokenId, amount, payload, feeQuote);"
  says: "emitMessage checks the fee quote before moving funds"
  for:
  - evidence-1
  - what
- id: "fc-slot"
  storage: "0x2ef5513ed9c44ddff9ff10b5120426cabd27c49d"
  slot: 4
  is: "0xa42011b424b5bfd6781e16c5cf72d2f0873754bf"
  says: "the proxy's FeeCollector is 0xa420...54bf"
  for:
  - evidence-2
- id: "setter"
  call: "0xa42011b424b5bfd6781e16c5cf72d2f0873754bf"
  data: "0x7e1aa1780000000000000000000000000000000000000000000000000000000000000001"
  from: "0xd4090073472f02d860e65f71f8b96d3ac236d3ce"
  is: "0x"
  says: "setFeeSigner succeeds when the Safe calls it"
  for:
  - evidence-2
- id: "setter-denied"
  call: "0xa42011b424b5bfd6781e16c5cf72d2f0873754bf"
  data: "0x7e1aa1780000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x8e4a23d6"
  says: "setFeeSigner reverts Unauthorized for another caller"
  for:
  - evidence-2
- id: "safe-threshold"
  call: "0xd4090073472f02d860e65f71f8b96d3ac236d3ce"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the Safe needs 3 of its owners"
  for:
  - evidence-2
- id: "signer"
  call: "0xa42011b424b5bfd6781e16c5cf72d2f0873754bf"
  fn: "getFeeSigner()(address)"
  is: "0x80dff35ffb88ee93fa98bedb4063c9d6fd015895"
  says: "the fee signer at the block is set, so validation is on"
  for:
  - justification
  - action
- id: "setter-selector"
  selector: "0xa42011b424b5bfd6781e16c5cf72d2f0873754bf"
  fn: "setFeeSigner(address)"
  says: "the FeeCollector has setFeeSigner"
  for:
  - justification
  - action
- id: "signer-code"
  code: "0x80dff35ffb88ee93fa98bedb4063c9d6fd015895"
  is: "empty"
  says: "the fee signer has no code at the block"
  for:
  - notes
  - justification
- id: "safe-owners"
  call: "0xd4090073472f02d860e65f71f8b96d3ac236d3ce"
  fn: "getOwners()(address[])"
  is: ["0xb47c72b96e495383302c7780d76a42174dfd3bda", "0x7b845a87e7b892b5e58ab0c2e0620719b367bef5", "0x4379b2fb78fc84b03bb9ccc7bebdbc3e232081f7", "0x325157bbf176640750d975dd1be69ec4178ce782", "0x9977d8c8023c9bef000a516162171879198913f8"]
  says: "the Safe has 5 owners"
  for:
  - notes
  - justification
- id: "safe-nonce"
  call: "0xd4090073472f02d860e65f71f8b96d3ac236d3ce"
  fn: "nonce()(uint256)"
  is: "26"
  says: "the Safe has executed 26 transactions, so it is live"
  for:
  - notes
  - justification
- id: "paused"
  call: "0x9047d3093777adb3cb3406ba4a18a65310f030b5"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused at the block"
  for:
  - notes
  - justification
- id: "auth-slot"
  storage: "0x2ef5513ed9c44ddff9ff10b5120426cabd27c49d"
  slot: "0"
  is: "0x9047d3093777adb3cb3406ba4a18a65310f030b5"
  says: "the proxy's Authorization contract is 0x9047...30b5"
  for:
  - notes
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateFeeQuote requires the stored fee signer; codeless signer, unpaused bridge, a 3-of-5 Safe replaces it; the quote releases nothing held"
  claims: "ebd0246d5d8a5efab5cf789cb75eb3e619a326236868d8501654f700b496e9eb"
related:
- entrylogic-2ef5513e-rotate-signer-before-migrating
---

## What happens

This bridge takes a transfer only with a fee quote that its fee service has signed with ECDSA. A quantum attacker who derives that key can quote itself a lower fee. The signature releases nothing the bridge holds.

## Evidence

- [_validateFeeQuote](https://etherscan.io/address/0x90d4d7753a5d7d623f25927b4d30ff34b9246551#code) recovers the quote's signer with ECDSA and reverts unless it equals the fee signer.
- The [fee settings](https://etherscan.io/address/0xa42011b424b5bfd6781e16c5cf72d2f0873754bf) accept a new fee signer from a 3-of-5 [multisig](https://etherscan.io/address/0xd4090073472f02d860e65f71f8b96d3ac236d3ce) and refuse other callers.

## Reviewer notes

### Mechanism

emitMessage, emitMessagePayload and emitMessageToken (EntryLogic, behind this EIP-1967 proxy) all call _validateFeeQuote. It reads the fee signer from the FeeCollector at proxy slot 4 (0xa420...54bf), returns early when that signer is zero (validation off), checks the fee token and the quote's ttl, builds the EIP-712 digest bound to msg.sender and the message, recovers with OpenZeppelin ECDSA.recover and reverts InvalidFeeSignature unless it equals the fee signer (lines 199-241). Setting the fee signer to zero also turns the signature check off. Rated LOW (exposure rubric): the check guards only a fee quote on the sender's own transfer. The path is live at the block: the bridge's Authorization contract is not paused and a fee signer without code is set; the 3-of-5 Safe that replaces it has executed transactions.

### Checks

- eth_getCode at block 26,700,000: 1,490 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x90d4d7753a5d7d623f25927b4d30ff34b9246551
- EIP-1967 admin slot at block 26,700,000: 0x9c968a4007979040a2c3dbcdbc8e78bb2d0a4ad2
- Sourcify for 0x2ef5513ed9c44ddff9ff10b5120426cabd27c49d: verified, name EntryLogicProxy
- Sourcify for 0x90d4d7753a5d7d623f25927b4d30ff34b9246551: verified, name EntryLogic
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the fee signer, the pause flag and the Safe read at the block; LOW kept (exposure rubric, step 3: one known operator changes a setting, and the quote releases nothing held).