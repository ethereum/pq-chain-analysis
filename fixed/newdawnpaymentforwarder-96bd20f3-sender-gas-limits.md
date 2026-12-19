---
id: newdawnpaymentforwarder-96bd20f3-sender-gas-limits
format: 2
title: Accepting an offer with a tight gas limit fails under EIP-8151
status: candidate
severity: LOW
justification: The call fails under the change only on the gas limit its sender chose; the contract fixes no gas
  amount.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x96bd20f3206de8a1c138b245e203000ae7e972db'
  name: NewDawnPaymentForwarder
  code: bytecode
  code_url: https://etherscan.io/address/0x96bd20f3206de8a1c138b245e203000ae7e972db#code
  copies: 1
  upgradeable: 'no'
  admin: '0xddcc87f1d5801ba46dee90932fb83509d5c9947c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Re-estimate the gas limit of acceptDirectOffer transactions under EIP-8151, leaving margin for the dearer
  recovery.
evidence_level: onchain
checks:
- id: clone-code
  code: '0x96bd20f3206de8a1c138b245e203000ae7e972db'
  is: contract
  bytes: 43
  says: the address runs 43 bytes of code, a fixed forwarder
  for:
  - notes
- id: clone-target
  bytecode: '0x96bd20f3206de8a1c138b245e203000ae7e972db'
  has: b77fb305b97d405dd7a25759d3f4a0b3b3f9
  says: the clone's own bytes name 0x0000b77f... as the address it delegatecalls
  for:
  - upgradeable
  - what
- id: impl-code
  code: '0x0000b77fb305b97d405dd7a25759d3f4a0b3b3f9'
  is: contract
  bytes: 8553
  says: the implementation the clone delegates to holds 8,553 bytes
  for:
  - notes
- id: impl-admin
  call: '0x0000b77fb305b97d405dd7a25759d3f4a0b3b3f9'
  fn: admin()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'the implementation was never set up: its admin is zero'
  for:
  - notes
- id: impl-treasury
  call: '0x0000b77fb305b97d405dd7a25759d3f4a0b3b3f9'
  fn: treasury()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'the implementation was never set up: its treasury is zero'
  for:
  - notes
- id: impl-trading
  call: '0x0000b77fb305b97d405dd7a25759d3f4a0b3b3f9'
  fn: tradingToggle()(bool)
  is: false
  says: the implementation's own trading is off
  for:
  - notes
- id: impl-prices
  call: '0x0000b77fb305b97d405dd7a25759d3f4a0b3b3f9'
  fn: returnPrices()(uint256,uint256,uint256,uint256)
  is:
  - 0
  - 0
  - 0
  - 0
  says: the implementation's own four prices are zero
  for:
  - notes
- id: src-name
  source: '0x0000b77fb305b97d405dd7a25759d3f4a0b3b3f9'
  file: contracts/NewDawnPaymentForwarder.sol
  line: 134
  has: contract NewDawnPaymentForwarder {
  says: the verified source of the code that runs names the contract NewDawnPaymentForwarder
  for:
  - name
- id: src-accept
  source: '0x0000b77fb305b97d405dd7a25759d3f4a0b3b3f9'
  file: contracts/NewDawnPaymentForwarder.sol
  lines:
  - 195
  - 197
  has: require(ECDSA.recover(ethSignedMsgHash, sig) == from, "Signer is not the from address");
  says: acceptDirectOffer recovers the poster's signature and requires it to be the named address
  for:
  - evidence-1
  - what
- id: src-clear
  source: '0x0000b77fb305b97d405dd7a25759d3f4a0b3b3f9'
  file: contracts/NewDawnPaymentForwarder.sol
  line: 200
  has: verifiedOffer[ethSignedMsgHash] = false;
  says: an accepted offer is cleared from storage, which refunds gas
  for:
  - evidence-1
  - what
- id: src-ecrecover
  source: '0x0000b77fb305b97d405dd7a25759d3f4a0b3b3f9'
  file: contracts/NewDawnPaymentForwarder.sol
  line: 111
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the Solidity builtin, which forwards all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: src-treasury
  source: '0x0000b77fb305b97d405dd7a25759d3f4a0b3b3f9'
  file: contracts/NewDawnPaymentForwarder.sol
  lines:
  - 302
  - 304
  has: '(bool success, ) = treasury.call{value: msg.value, gas: 3000}("");'
  says: the payment is sent to the treasury with 3,000 gas
  for:
  - what
- id: call-trading
  call: '0x96bd20f3206de8a1c138b245e203000ae7e972db'
  fn: tradingToggle()(bool)
  is: true
  says: trading is enabled at the clone at the block, so the offer functions are open
  for:
  - what
- id: call-prices
  call: '0x96bd20f3206de8a1c138b245e203000ae7e972db'
  fn: returnPrices()(uint256,uint256,uint256,uint256)
  is:
  - 2000000000000000
  - 2500000000000000
  - 2500000000000000
  - 3000000000000000
  says: the clone's four offer and acceptance prices are set at the block
  for:
  - notes
- id: tx
  tx: '0xf3428ad6581b757fce58264c6a82bb543996bdb784a84ee808257b70451e7bfa'
  to: '0x96bd20f3206de8a1c138b245e203000ae7e972db'
  ok: true
  says: a real acceptance was a direct call to this clone and succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender-code
  code: '0x0d6dd0b06569377e3544869f3fc5145709e069e8'
  is: empty
  says: the sender that set the gas limit is an account with no code
  for:
  - notes
- id: signer-code
  code: '0x480d4d05d1305af28e44943ed8699dff6c009e79'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the poster's account holds an EIP-7702 delegation, which EIP-8151 still recovers
  for:
  - notes
- id: slot-before
  storage: '0x96bd20f3206de8a1c138b245e203000ae7e972db'
  slot: '0xea04763b724c8314a439f3ec0f97180c6b91a7ffe5df13e9b27add0d542282e2'
  is: 1
  at: 26382560
  says: the offer's slot held 1 just before the transaction
  for:
  - evidence-2
  - what
- id: slot-after
  storage: '0x96bd20f3206de8a1c138b245e203000ae7e972db'
  slot: '0xea04763b724c8314a439f3ec0f97180c6b91a7ffe5df13e9b27add0d542282e2'
  is: 0
  at: 26382561
  says: the transaction cleared that slot to zero
  for:
  - evidence-2
  - what
- id: upg-to
  selector: '0x0000b77fb305b97d405dd7a25759d3f4a0b3b3f9'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgradeTo function
  for:
  - upgradeable
- id: upg-uups
  selector: '0x0000b77fb305b97d405dd7a25759d3f4a0b3b3f9'
  fn: proxiableUUID()
  absent: true
  says: the implementation is not a UUPS implementation
  for:
  - upgradeable
- id: spec-8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'EIP-8151 at the study''s commit: a successful recovery costs 200 gas more warm, 3,100 more cold'
  for:
  - action
  - justification
  - what
- id: spec-refund
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-3529.md
  says: 'EIP-3529: clearing a storage slot refunds 4,800 gas, capped at a fifth of what the transaction used'
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-96bd20f3, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: The NewDawnPaymentForwarder clone 0x96bd... is affected: its real acceptDirectOffer call used 54,086
    of the sender''s 56,781 gas, leaving 2,695 spare, less than the 3,100 a cold recovery costs more under the change,
    so the call runs out. PQ-18, LOW: the sender''s gas limit is the fix. Candidate: the row''s dossier carries
    no study replay, so the failure rests on the receipt''s headroom; the implementation is uninitialized and this
    clone is the address in use. Refuter agreed, reconciling the call stipend with the receipt.'
- who: "reader-89"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The real acceptDirectOffer call used 54,086 of 56,781 gas, leaving 2,695 spare, less than the extra a cold recovery costs under the change. PQ-18 and LOW fit; the card is a candidate because the row carries no replay."
  claims: "a95171deb84625778fa7e3f98b67bb9fe1bb34256997452676bdd106f128b54e"
related: []
---

## What happens

The clone runs a payment forwarder: accepting an NFT offer recovers the poster's signature and pays the treasury. A real acceptance used 54,086 of the 56,781 gas its sender gave, its 4,800 refund added back: 2,695 spare. EIP-8151 makes the recovery cost 3,100 more, so that call runs out of gas.

## Evidence

- [acceptDirectOffer](https://etherscan.io/address/0x0000b77fb305b97d405dd7a25759d3f4a0b3b3f9#code) recovers the poster's signature with ecrecover, which forwards all gas, then clears the stored offer.
- [A direct call to this clone in block 26,382,561](https://etherscan.io/tx/0xf3428ad6581b757fce58264c6a82bb543996bdb784a84ee808257b70451e7bfa) used 54,086 of the 56,781 gas its sender gave.

## Reviewer notes

### Mechanism

The address holds 43 bytes: PUSH18 of 0x0000b77fb305b97d405dd7a25759d3f4a0b3b3f9, DELEGATECALL and a revert fallback, so every call runs NewDawnPaymentForwarder's code on this address's storage. acceptDirectOffer (lines 195-203) hashes (txnId, nftId, msg.sender, from) with the poster's nonce, recovers it with ECDSA.recover (ecrecover at line 111, Solidity's builtin, which forwards all remaining gas), requires the recovered address to equal the from argument, requires the stored offer, clears verifiedOffer and sends msg.value to the treasury with 3,000 gas. No gas amount is fixed for the recovery. The cited transaction 0xf3428ad6581b757fce58264c6a82bb543996bdb784a84ee808257b70451e7bfa (block 26,382,561) is a direct call from the EOA 0x0d6dd0b06569377e3544869f3fc5145709e069e8 to this clone, selector 0x13d7f400, value 0.0025 ETH, gas limit 56,781, 49,286 used. Its offer slot (0xea04763b724c8314a439f3ec0f97180c6b91a7ffe5df13e9b27add0d542282e2) held 1 at block 26,382,560 and 0 at the transaction's block, so the call cleared a slot: EIP-3529 refunds 4,800, under the cap of a fifth of 49,286. The call therefore used 54,086 of 56,781, leaving 2,695, less than the 3,100 a cold recovery costs more. Trading is on and the four prices are set at the block; the implementation at 0x0000b77fb305b97d405dd7a25759d3f4a0b3b3f9 is uninitialized (admin and treasury zero, trading off, prices zero), so this clone is the address in use.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover builtin at line 111, which forwards all remaining gas; nothing in the code gives it a constant.
- Ruled out: the poster's code: 0x480d4d05d1305af28e44943ed8699dff6c009e79 holds an EIP-7702 delegation at the block, which EIP-8151 still recovers, so only the price of the recovery changes for it.
- Ruled out: the treasury transfer's 3,000-gas call (line 303): the change does not touch it, and the transaction succeeds today.
- Ruled out: the implementation 0x0000b77fb305b97d405dd7a25759d3f4a0b3b3f9 as a separate card: it was never set up and this clone is the address in use.
- Ruled out: a second issue on the same code: the poster's signature is checked on chain inside the acceptor's call, so a poster whose account takes real code could no longer have an offer accepted; that is a separate row's issue, not this gas limit.

### Questions

- This row's dossier holds no replay of the transaction (a row added in review carries no study leads). Does 0xf3428ad6581b757fce58264c6a82bb543996bdb784a84ee808257b70451e7bfa revert under EIP-8151 at its 56,781 gas limit, and does a higher limit fix it, as the code forwarding all gas suggests? The shipped dossier of the implementation's row records its runs; please add them, with eip8151_more_gas, to this row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
