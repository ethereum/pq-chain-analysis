---
id: sponsoredcctpsrcperiphery-6769155b-sender-gas-limits
format: 2
title: A sponsored CCTP deposit runs out of gas once the recovery costs more
status: candidate
severity: LOW
justification: The sender's gas limit leaves less room than the change's 3,100 gas on the cold recovery; a new estimate
  fixes it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6769155b16f25d317819efef011e0a50a48e83c5'
  name: SponsoredCCTPSrcPeriphery
  label: 'Across: Sponsored CCTP Src Periphery'
  code: verified
  code_url: https://etherscan.io/address/0x6769155b16f25d317819efef011e0a50a48e83c5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb524735356985d2f267fa010d681f061dff03715'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 216
impact: liveness
action: Re-estimate the gas limit for deposits through this periphery after EIP-8151 activates; the sender 0xd016…b67a
  can re-send with more.
evidence_level: source
checks:
- id: sigcheck
  source: '0x6769155b16f25d317819efef011e0a50a48e83c5'
  file: contracts/periphery/mintburn/sponsored-cctp/SponsoredCCTPSrcPeriphery.sol
  line: 79
  has: if (!SponsoredCCTPQuoteLib.validateSignature($.signer, quote, signature)) revert InvalidSignature();
  says: depositForBurn checks the quote against the stored signer and reverts when it fails
  for:
  - evidence-1
  - justification
  - what
- id: quotelib
  source: '0x6769155b16f25d317819efef011e0a50a48e83c5'
  file: contracts/libraries/SponsoredCCTPQuoteLib.sol
  line: 201
  has: return SignatureChecker.isValidSignatureNow(signer, typedDataHash, signature);
  says: the quote hash is checked with SignatureChecker against that signer
  for:
  - evidence-1
  - what
- id: ecdsa-first
  source: '0x6769155b16f25d317819efef011e0a50a48e83c5'
  file: node_modules/@openzeppelin/contracts-v4/utils/cryptography/SignatureChecker.sol
  line: 25
  has: (address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature);
  says: the signature is recovered with ECDSA first, before any ERC-1271 answer
  for:
  - what
- id: ecrecover
  source: '0x6769155b16f25d317819efef011e0a50a48e83c5'
  file: node_modules/@openzeppelin/contracts-v4/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover builtin, which no gas amount in the code limits
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bytecode-ec
  bytecode: '0x6769155b16f25d317819efef011e0a50a48e83c5'
  has: 606082015282805260015afa156107fc575f516001600160a01b03
  says: the runtime code calls address 1 with GAS and reads the returned word
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x6769155b16f25d317819efef011e0a50a48e83c5'
  fn: signer()(address)
  is: '0xddb199ca909901299adcab370c3c8212cea80afe'
  says: the stored quote signer at the block
  for:
  - evidence-1
- id: signer-code
  code: '0xddb199ca909901299adcab370c3c8212cea80afe'
  is: empty
  at: 26368250
  says: the quote signer has no code at the transaction's block
  for:
  - what
- id: tx
  tx: '0xd4b2d2eabadf570198852449bc0fd5438e0094575ece7b3c9c16206a78cd2aad'
  to: '0x97ccdbea4632140639ad5ea9b944aa034eb15fd4'
  ok: true
  says: the deposit's transaction was sent to a router and succeeded
  for:
  - evidence-2
  - what
- id: call-tx
  call: '0x97ccdbea4632140639ad5ea9b944aa034eb15fd4'
  data: '0x711bc67b000000000000000000000000f3c4708796fa188fb99d51162b644567f0e7300500000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000006af0111b000000000000000000000000000000000000000000000000000000006af162b900000000000000000000000000000000000000000000000000000000000008800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000298d6d27000000000000000000000000003743372098aa51e1fce537d51025f08b55c41440000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000298d6d270000000000000000000000000f3c4708796fa188fb99d51162b644567f0e730050000000000000000000000000f7ae28de1c8532170ad4ee566b5801485c13a0e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006af01157000000000000000000000000000000000000000000000000000000006af02d770000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000005a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000040000000000000000000000000f3c4708796fa188fb99d51162b644567f0e73005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000120000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044095ea7b30000000000000000000000006769155b16f25d317819efef011e0a50a48e83c50000000000000000000000000000000000000000000000000000000298d6d270000000000000000000000000000000000000000000000000000000000000000000000000000000006769155b16f25d317819efef011e0a50a48e83c5000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000364b9051e86000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000008deda155e446f5d90579c3dce560e5b00e93f7730000000000000000000000000000000000000000000000000000000298d6d270000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000008deda155e446f5d90579c3dce560e5b00e93f773000000000000000000000000000000000000000000000000000000000011051700000000000000000000000000000000000000000000000000000000000003e83815a36ec32b2b98d6052463fe801bc1b067fea63ae4eaa9e5a2ab39764bd4d6000000000000000000000000000000000000000000000000000000006af162d600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000032000000000000000000000000133243d447026345c2b368d7ffe435dbe3c566eb000000000000000000000000833589fcd6edb6e08f4c7c32d4f71b54bda0291300000000000000000000000000000000000000000000000000000000ffffffff00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000024000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417b0d9599699637ce025e95a452691d64b3006244f9711d3ee1ccbf4ddb29402d072c08c2d78ef1adf82ffcdbd4faed615b7ee31b1fe9ee17fd2ab500357690ea1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000414a72e09704b690ba8bffb7ad53f074b643f11393ec5b4c0cda847712259f5ab72dfc4d39eb3390f5af9293781dfa2c8ab6fdf983db4ae844fc855c45dfba21a61c000000000000000000000000000000000000000000000000000000000000001dc0de00cf'
  from: '0xd01644b971cbf9f4577894b4f3207b79f301b67a'
  at: 26368249
  is: 0x
  says: the same calldata from its sender completes at the block before it
  for:
  - evidence-2
  - what
- id: deposit-log
  logs: '0x6769155b16f25d317819efef011e0a50a48e83c5'
  topic: '0xea13ffabfd15f5cd4925423116c7a022f5173777ce2b2e8f0dfc6802effe2bba'
  topics:
  - '0x3815a36ec32b2b98d6052463fe801bc1b067fea63ae4eaa9e5a2ab39764bd4d6'
  - '0x0000000000000000000000000f7ae28de1c8532170ad4ee566b5801485c13a0e'
  from: 26368250
  to: 26368250
  count: 1
  has: 7b0d9599699637ce025e95a452691d64b3006244f9711d3ee1ccbf4ddb29402d
  says: this periphery logged this deposit in that block, with 0x0f7ae28d as caller
  for:
  - evidence-2
  - what
  - whose
- id: sig-recovers
  call: '0x0000000000000000000000000000000000000001'
  data: '0x7be27fdf1a17292f14f5d55d6d9e0328b32b3a9fce98545e1bb893d4d20a064a000000000000000000000000000000000000000000000000000000000000001c7b0d9599699637ce025e95a452691d64b3006244f9711d3ee1ccbf4ddb29402d072c08c2d78ef1adf82ffcdbd4faed615b7ee31b1fe9ee17fd2ab500357690ea'
  is: '0x000000000000000000000000ddb199ca909901299adcab370c3c8212cea80afe'
  says: the deposit's signature recovers the address this periphery stores
  for:
  - what
- id: usdc-user
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000f3c4708796fa188fb99d51162b644567f0e73005'
  - '0x00000000000000000000000097ccdbea4632140639ad5ea9b944aa034eb15fd4'
  from: 26368250
  to: 26368250
  count: 1
  says: the USDC that funded the deposit moved from 0xf3c47087 in that block
  for:
  - whose
- id: deposit-tokens
  source: '0x6769155b16f25d317819efef011e0a50a48e83c5'
  file: contracts/periphery/mintburn/sponsored-cctp/SponsoredCCTPSrcPeriphery.sol
  line: 97
  has: IERC20(burnToken).safeTransferFrom(msg.sender, address(this), amount);
  says: the tokens the call moves are taken from its caller
  for:
  - what
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 adds 3,100 gas to a recovery of a cold address, 200 of a warm one
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6769155b2, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: PQ-18, LOW, a candidate from verified source: the real relayed sponsored CCTP deposit 0xd4b2d2eabadf570198852449bc0fd5438e0094575ece7b3c9c16206a78cd2aad
    (block 26,368,250) was sent with a 440,600 gas limit, and its own calldata at block 26,368,249 succeeds at 439,755
    gas and reverts at 439,754, leaving 845 spare. This periphery''s cold recovery of the quote signer 0xddb199ca909901299adcab370c3c8212cea80afe
    (no code at the block) adds 3,100 under EIP-8151, which exceeds the spare, so the call runs out; the sender
    can re-send with more gas, which is why the rating is LOW. The refuter re-ran the bisection and the control
    runs: with this periphery''s code no-op''d, the CCTP messenger reverted, or usedNonces set, the threshold falls
    to 259,077, 372,624 and 290,215, so the margin really measures this deposit; it also recomputed the quote hash
    and confirmed it recovers the stored signer. The card cites no replay check (the transaction is absent from
    the published replay record, which the gate now refuses), so it stays a candidate because no more-gas run exists.
    The first draft was a not-affected disproof; a refuter objected with the tight-limit measurement, I checked
    it myself and rewrote the row as this finding. The transaction is sent to the router 0x97CCDBea, which reaches
    this periphery through 0x0f7ae28d, so a row was added for the router''s own sender-gas question.'
- who: "reader-63"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: depositForBurn checks the quote against the stored signer 0xddb199ca with SignatureChecker/ECDSA.tryRecover, the runtime reaches ecrecover with PUSH1 1 GAS STATICCALL, the cited transaction carries a call to this periphery and was sent with 440,600 gas, and its calldata at block 26,368,249 needs 439,755, leaving 845 spare against the change's 3,100 cold surcharge."
  claims: "442f3433f335f12b1f6620ef47047d16bf841047c808c5e525f2a6ba93532a2c"
related: []
---

## What happens

This periphery checks a sponsored deposit's quote against its stored signer with a plain ecrecover, then moves the tokens to the CCTP messenger. A relayed deposit sent with the gas its sender chose runs out of gas once that cold recovery costs 3,100 more. The sender can re-send with more gas.

## Evidence

- [depositForBurn](https://etherscan.io/address/0x6769155b16f25d317819efef011e0a50a48e83c5#code) checks the quote against the stored signer 0xddb199ca… with a plain ecrecover before it moves the tokens.
- [This deposit](https://etherscan.io/tx/0xd4b2d2eabadf570198852449bc0fd5438e0094575ece7b3c9c16206a78cd2aad) was sent to a router and carries a call to this periphery, which logged it in that block; it succeeded with the gas its sender gave.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md) adds 3,100 gas to a recovery of a cold address, 200 of a warm one.

## Reviewer notes

### Mechanism

depositForBurn (SponsoredCCTPSrcPeriphery.sol 77-123) first checks the quote with SponsoredCCTPQuoteLib.validateSignature on the stored signer (line 79) and reverts InvalidSignature when it returns false. The library hashes the quote (lines 172-200) and calls OpenZeppelin 4.9 SignatureChecker.isValidSignatureNow (line 201), which recovers with ECDSA.tryRecover (SignatureChecker.sol line 25) and accepts the recovered address when it equals the signer (line 27); with no code at the signer no ERC-1271 answer is needed. ECDSA.tryRecover calls the ecrecover builtin (ECDSA.sol line 139), which the runtime code reaches with PUSH1 1, GAS, STATICCALL at 0x0da5-0x0db0, so no gas amount is fixed. Transaction 0xd4b2…2aad (block 26,368,250) was sent by 0xd016…b67a to the router 0x97CCDBea with a 440,600 gas limit; its calldata carries a call to this periphery with depositForBurn's selector and the quote whose signature recovers 0xddb199ca…, the stored signer. The periphery logged SponsoredDepositForBurn in that block with 0x0f7ae28d as the caller. An eth_call of the transaction's calldata from its sender at block 26,368,249 (0x19258f9) succeeds at 439,755 gas and fails at 439,754: the limit left 845 spare. The change charges 3,100 more for that cold recovery (the signer's address is in no calldata and the access list is empty), above the spare, so the deposit runs out of gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in the code: none; the runtime code gives the precompile GAS (0x0da5-0x0db0), so the extra 3,100 is paid and a higher limit is the sender's fix.
- Ruled out: A signer with real code: 0xddb199ca… has no code at the block, so the change leaves the recovery returning it and only raises its price; this is not a signer-migration row.
- Ruled out: Another contract's recovery: the deposit's signature is checked here (line 79), and the signature in the transaction's calldata recovers the address this periphery stores.
- Ruled out: The study's fork engine: its run of this transaction as sent under the change reverts; this card cites no replay of it, so the failure rests on the measurement above and on the code.
- Ruled out: The router 0x97CCDBea: the transaction is sent there and it carries the call into this periphery; the extra cost is this periphery's recovery, so the row is here and not on the router.
- Ruled out: Copies: the dossier lists no other address running this code.

### Questions

- Whether more gas makes the deposit succeed under the change is not re-run here: the published replay record has no run of this transaction with more gas, so that rests on the code forwarding all gas to the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
