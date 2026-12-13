---
id: gigalegendnft-17501063-sender-gas-limits
format: 2
title: Giga Legends claims sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: A claim had 977 gas spare, under the 3,100 more a recovery can cost; whoever sends it can raise the
  limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x17501063de376195de2505ef561d9d44c26b4a58'
  name: GigaLegendNFT
  code: verified
  code_url: https://etherscan.io/address/0x17501063de376195de2505ef561d9d44c26b4a58#code
  copies: 1
  upgradeable: 'no'
  admin: '0x20702cefe728119830b76861e19f6f15e88724ed'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 548
impact: liveness
action: Re-estimate the gas limit of claim under EIP-8151 rules wherever claims are sent, by players and gas sponsors
  alike.
evidence_level: executed
checks:
- id: verify
  source: '0x17501063de376195de2505ef561d9d44c26b4a58'
  file: src/legends/GigaLegendNFT.sol
  line: 136
  has: _verifySignature(_claimDigest(to, voucherIds, deadline), signature);
  says: claim checks the voucher signature before minting
  for:
  - what
- id: recover
  source: '0x17501063de376195de2505ef561d9d44c26b4a58'
  file: src/legends/GigaLegendNFT.sol
  lines:
  - 152
  - 155
  has: if (err != ECDSA.RecoverError.NoError || recovered != signer) revert InvalidSignature();
  says: the recovered address must equal the stored voucherSigner
  for:
  - evidence-2
  - what
- id: ecr
  source: '0x17501063de376195de2505ef561d9d44c26b4a58'
  file: lib/creator-token-standards/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the plain ecrecover builtin
  for:
  - evidence-2
  - what
- id: gas-all
  bytecode: '0x17501063de376195de2505ef561d9d44c26b4a58'
  has: 855afa15
  says: 'the recovery''s STATICCALL takes GAS: no fixed gas amount'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sponsor
  source: '0x17501063de376195de2505ef561d9d44c26b4a58'
  file: src/legends/GigaLegendNFT.sol
  line: 125
  has: Anyone may submit (gas sponsorship).
  says: claims are sent by players or by gas sponsors
  for:
  - action
- id: signer
  call: '0x17501063de376195de2505ef561d9d44c26b4a58'
  fn: voucherSigner()(address)
  is: '0xed97d561afbf7efb4934807f4c67aaa607e5c6b8'
  says: the stored voucher signer is 0xed97d561
  for:
  - evidence-2
  - what
- id: open
  call: '0x17501063de376195de2505ef561d9d44c26b4a58'
  fn: claimsOpen()(bool)
  is: true
  says: claims are open at the block
  for:
  - what
- id: tx
  tx: '0x626f9e2392ae88e751b5280ee601ce60c8be8b8440eae71f15bea77f6470f824'
  to: '0x17501063de376195de2505ef561d9d44c26b4a58'
  ok: true
  says: a claim sent straight to this contract, gas limit 100,326, gas used 99,349
  for:
  - evidence-1
  - justification
  - what
- id: r-today
  replay: '0x626f9e2392ae88e751b5280ee601ce60c8be8b8440eae71f15bea77f6470f824'
  run: today
  ok: true
  says: the claim succeeds as sent today
  for:
  - evidence-1
  - justification
  - what
- id: r-eip
  replay: '0x626f9e2392ae88e751b5280ee601ce60c8be8b8440eae71f15bea77f6470f824'
  run: eip8151
  ok: false
  says: under EIP-8151 it runs out of gas at its 100,326 limit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a recovery costs 3,100 more when the recovered address is cold
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-17501063, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: GigaLegend claim gives the voucher check all gas; a real claim left 977 gas spare and runs out under
    EIP-8151: LOW under PQ-18, a sender''s gas limit. Stays a candidate: the more-gas replay was not run. Refuter
    agreed; no reader corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: tx 0x626f9e23 (node): limit 100,326, used 99,349, empty access list, direct claim; one ecrecover (GigaLegendNFT.sol:136,152-155) of cold signer 0xed97d561 needs 3,100 more than the 977 spare"
  claims: "a5faa09e39306a55b0f2e8347d59c642306effe899a1cf2ec47d9d091ff0836a"
related: []
---

## What happens

GigaLegendNFT mints Legends when its stored voucher signer signed the batch, recovered with ecrecover and no fixed gas amount; claims are open at the block. A claim on 2026-11-16 left 977 gas spare, under the 3,100 more a recovery can cost; under EIP-8151 it runs out of gas.

## Evidence

- [A claim](https://etherscan.io/tx/0x626f9e2392ae88e751b5280ee601ce60c8be8b8440eae71f15bea77f6470f824) used 99,349 of its 100,326 gas limit; replayed under EIP-8151 it runs out of gas.
- [_verifySignature](https://etherscan.io/address/0x17501063de376195de2505ef561d9d44c26b4a58#code) recovers the signer with the plain ecrecover, given no fixed gas amount, and requires the stored voucherSigner.

## Reviewer notes

### Mechanism

claim (GigaLegendNFT.sol lines 128-148) checks claimsOpen, the deadline and the batch size, then _verifySignature (151-156): it reads voucherSigner, recovers the EIP-712 digest with OpenZeppelin ECDSA.tryRecover, which calls Solidity's ecrecover builtin (ECDSA.sol line 152), and requires the result to equal voucherSigner, 0xed97d561 (no code). It then mints one token per voucher. The code's STATICCALLs take GAS, so no gas amount is fixed in the code: the sender's limit decides. Transaction 0x626f9e23 (block 26,430,203) was sent by the player 0x08066b24 straight to this contract, gas limit 100,326, gas used 99,349: 977 spare. The voucher signer is not otherwise touched in it (empty access list, neither sender nor target), so its recovery costs 3,100 more under EIP-8151. The study's replay succeeds as sent today and runs out of gas under EIP-8151, at the full 100,326.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the code's STATICCALLs take GAS (855afa15), and the scanner found no constant gas for the recovery; this is not a fixed-gas card.
- Ruled out: other signed steps in 0x626f9e23: it is a direct call from the sender to this contract; the sender's EIP-7702 delegation code does not run, and claim makes one recovery.
- Ruled out: a closed path: claimsOpen() is true and voucherSigner() is set at the block; 4,237 of 8,500 are minted.
- Ruled out: the voucher signer's migration notice (setVoucherSigner by the admin) is the separate card gigalegendnft-17501063-rotate-signer-before-migrating; not folded here.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature has none (lines 151-156).

### Questions

- The dossier lists no eip8151_more_gas run for 0x626f9e23, so that a higher limit lets the claim pass rests on the code giving the recovery all but 1/64 of the gas left, and the action gives no figure.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
