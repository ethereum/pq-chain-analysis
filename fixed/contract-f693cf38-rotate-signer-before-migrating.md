---
id: contract-f693cf38-rotate-signer-before-migrating
format: 2
title: Sale's ticket signer must be replaced before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the stored signer takes real code; the owner can then install a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf693cf3841bcd82e0114ebe85562f02b3f61a7e4'
  code: bytecode
  code_url: https://etherscan.io/address/0xf693cf3841bcd82e0114ebe85562f02b3f61a7e4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1491
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Install a new signer with setTrustedSigner before moving the signer's account to real code.
evidence_level: bytecode
checks:
- id: verify
  bytecode: '0xf693cf3841bcd82e0114ebe85562f02b3f61a7e4'
  has: 6001600160a01b0316610907
  says: the check masks the stored signer to an address and compares it with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: purchase-signer
  bytecode: '0xf693cf3841bcd82e0114ebe85562f02b3f61a7e4'
  has: 600154610d16906001600160a01b03163384846108d7
  says: the purchase loads the signer from slot 1 and checks the ticket against it and the caller
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0xf693cf3841bcd82e0114ebe85562f02b3f61a7e4'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the ticket hash is wrapped in the Ethereum signed-message prefix
  for:
  - evidence-1
- id: all-gas
  bytecode: '0xf693cf3841bcd82e0114ebe85562f02b3f61a7e4'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery calls precompile 0x01 with all remaining gas
  for:
  - what
- id: signer-state
  call: '0xf693cf3841bcd82e0114ebe85562f02b3f61a7e4'
  fn: trustedSigner()(address)
  is: '0x52eeba5f4e8d6166a4b7dfcd8caabc2ae882386e'
  says: the stored signer at the block
  for:
  - what
- id: signer-code
  code: '0x52eeba5f4e8d6166a4b7dfcd8caabc2ae882386e'
  is: empty
  says: the signer has no code yet
  for:
  - notes
- id: set-signer-sel
  selector: '0xf693cf3841bcd82e0114ebe85562f02b3f61a7e4'
  fn: setTrustedSigner(address)
  says: the code has setTrustedSigner
  for:
  - action
- id: set-signer-owner
  call: '0xf693cf3841bcd82e0114ebe85562f02b3f61a7e4'
  fn: setTrustedSigner(address)()
  args:
  - '0x04f42be2d76b9be79c28c24fe3fcc48b854e9f9b'
  from: '0x04f42be2d76b9be79c28c24fe3fcc48b854e9f9b'
  is: 0x
  says: the owner can replace the signer
  for:
  - action
  - justification
- id: set-signer-other
  call: '0xf693cf3841bcd82e0114ebe85562f02b3f61a7e4'
  fn: setTrustedSigner(address)()
  args:
  - '0x04f42be2d76b9be79c28c24fe3fcc48b854e9f9b'
  from: '0x52eeba5f4e8d6166a4b7dfcd8caabc2ae882386e'
  reverts: true
  says: another account cannot replace the signer
  for:
  - justification
- id: owner-slot
  storage: '0xf693cf3841bcd82e0114ebe85562f02b3f61a7e4'
  slot: '0x0'
  is: '0x00000000000000000000000004f42be2d76b9be79c28c24fe3fcc48b854e9f9b'
  says: slot 0 holds the owner that guards the setters and withdrawals
  for:
  - whose
- id: owner-eoa
  nonce: '0x04f42be2d76b9be79c28c24fe3fcc48b854e9f9b'
  min: 1
  says: the owner is a used account that can still call
  for:
  - action
  - justification
- id: disabled-flag
  call: '0xf693cf3841bcd82e0114ebe85562f02b3f61a7e4'
  data: '0xee070805'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the disabled flag is set at the block
  for:
  - what
- id: disabled-revert
  call: '0xf693cf3841bcd82e0114ebe85562f02b3f61a7e4'
  data: '0x9cbaacb900000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000131000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041aa025305f7b77af054731b73d2003f8351096dbc853ec5d6323baba06b7a789213681af784717095392eb28f47145b4790b210a69aa2d6461bd4d604317655bb1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x8c4da1776d27e7c15d7b0ae9a66b233c606d2695'
  reverts_with: disabled
  says: a purchase reverts with 'disabled' at the block
  for:
  - what
- id: enable-owner
  call: '0xf693cf3841bcd82e0114ebe85562f02b3f61a7e4'
  data: '0x6c5a7d1e0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x04f42be2d76b9be79c28c24fe3fcc48b854e9f9b'
  is: 0x
  says: the owner can clear the disabled flag
  for:
  - what
- id: enable-other
  call: '0xf693cf3841bcd82e0114ebe85562f02b3f61a7e4'
  data: '0x6c5a7d1e0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x52eeba5f4e8d6166a4b7dfcd8caabc2ae882386e'
  reverts: true
  says: another account cannot clear it
  for:
  - what
- id: withdraw-to-owner
  call: '0xf693cf3841bcd82e0114ebe85562f02b3f61a7e4'
  data: '0x35faa416'
  from: '0x04f42be2d76b9be79c28c24fe3fcc48b854e9f9b'
  is: 0x
  says: the owner can withdraw the whole ETH balance to itself
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f693cf38, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified sale contract: a purchase needs a ticket signed by the stored trustedSigner 0x52ee…386e
    (no code), and the owner 0x04f4…9f9b (EOA, nonce 25) can replace it with setTrustedSigner. No ERC-1271 path.
    The sale is disabled at the block, but the owner-only 0x6c5a7d1e clears the flag the purchase checks (bit 0xb0
    of slot 4), so the signed path is not closed for good. Re-rated LOW -> INFORMATIONAL PQ-17. whose operator:
    both ETH exits are owner-only (0.826 ETH). Candidate on bytecode evidence (the setter was identified from a
    decompile, then run). The refuter agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks at the block hold: purchase 0x9cbaacb9 recovers via ecrecover and compares with slot-1 signer (EOA); owner EOA can setTrustedSigner and re-enable the disabled sale."
  claims: "538d7b162ad1eb4d42a0de5367e822db8072b8234d3430772884b980aa578282"
related: []
---

## What happens

This contract sells items for ETH when the buyer brings a ticket signed by a stored signer key; it is disabled at the block, and its owner can enable it again. If the signer's account takes real code, tickets stop verifying; an EIP-7702 delegation keeps working.

## Evidence

- The [deployed code](https://etherscan.io/address/0xf693cf3841bcd82e0114ebe85562f02b3f61a7e4#code) passes the stored signer and the buyer to a check that recovers the ticket's signer and compares the two.

## Reviewer notes

### Mechanism

Unverified bytecode. Selector 0x9cbaacb9 is payable: it reverts with 'disabled' while byte 22 of slot 4 is set (read as 1 through 0xee070805 at the block), refuses an order id already paid for, then loads the trusted signer from slot 1 (trustedSigner() 0xf74d5480 = 0x52eeba5f...386e) and calls an internal check with it and CALLER. That check hashes the ticket with the 'Ethereum Signed Message:\n32' prefix, recovers it with a STATICCALL to 0x01 that forwards all gas, and requires the result to equal the signer. setTrustedSigner(address) (0x56a1c701) writes slot 1 after requiring CALLER == slot 0 (owner 0x04f42be2...9f9b, an EOA with nonce 25). The owner-only 0x6c5a7d1e writes the disabled flag (decompiler reading; an eth_call from the owner with 0 succeeds, from another account reverts). ETH leaves only through two owner-only functions sending with the 2,300-gas stipend: 0x35faa416 (whole balance to owner) and 0x3e243f9c (amount to any address), so the owner can always pay out to an account without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a code-size branch: the code's only STATICCALL is the one to the precompile and its two CALLs are the owner's ETH transfers.
- Ruled out: A fixed gas amount: the recovery forwards all gas (GAS STATICCALL), so nothing fails under the change with nobody migrating.
- Ruled out: Closed for good: the sale is disabled at the block, but the owner is a live EOA that can enable it again.
- Ruled out: Locked funds: the owner withdraws by a direct call and can send to any address, though both exits use a 2,300-gas transfer.
- Ruled out: No PUSH20 address constants are in the code; the PUSH32 constants are the signed-message prefix, two revert strings and one event topic.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
