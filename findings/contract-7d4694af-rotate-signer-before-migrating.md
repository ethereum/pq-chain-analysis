---
id: contract-7d4694af-rotate-signer-before-migrating
format: 2
title: NFT voucher signer must name a new key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the voucher signer moves to real code; that signer can name a new key first by a direct
  call.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7d4694af2b34f2c35120d2a5a03fcb83184c05ce'
  code: bytecode
  code_url: https://etherscan.io/address/0x7d4694af2b34f2c35120d2a5a03fcb83184c05ce#code
  copies: 1
  upgradeable: 'no'
  admin: '0x32e3f85a99fd6ae8f70410aaeb0d30e57fba8613'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call setVoucherCreator from the voucher signer to name a new key before moving that signer's account to
  real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x7d4694af2b34f2c35120d2a5a03fcb83184c05ce'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) by STATICCALL with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp-owner
  bytecode: '0x7d4694af2b34f2c35120d2a5a03fcb83184c05ce'
  has: 5b610f9a611ba3565b600c546001600160a01b0316610faf82611c8f565b6001600160a01b03161461100557
  says: the owner's redeem path runs the owner check, then compares the recovered voucher signer with the address
    in slot 0x0c
  for:
  - evidence-1
  - justification
  - what
- id: cmp-paid
  bytecode: '0x7d4694af2b34f2c35120d2a5a03fcb83184c05ce'
  has: 600c546001600160a01b031661128182611c8f565b6001600160a01b0316146112d757
  says: the paid redeem path compares the recovered voucher signer with the address in slot 0x0c
  for:
  - evidence-1
  - justification
  - what
- id: owner-gate
  bytecode: '0x7d4694af2b34f2c35120d2a5a03fcb83184c05ce'
  has: 5b6009546001600160a01b03163314
  says: the owner check compares the caller with the owner in slot 9
  for:
  - what
- id: paid
  bytecode: '0x7d4694af2b34f2c35120d2a5a03fcb83184c05ce'
  has: 457468657220416d6f756e742044656e696564
  says: the paid redeem path checks the ether sent ('Ether Amount Denied')
  for:
  - what
- id: supply-msg
  bytecode: '0x7d4694af2b34f2c35120d2a5a03fcb83184c05ce'
  has: 537570706c7920686173206265656e2065786365656465642e
  says: the redeem paths check a supply cap ('Supply has been exceeded.')
  for:
  - what
- id: setter-sel
  selector: '0x7d4694af2b34f2c35120d2a5a03fcb83184c05ce'
  fn: setVoucherCreator(address)
  says: the code has a setVoucherCreator(address) function
  for:
  - action
  - evidence-2
- id: setter-gate
  bytecode: '0x7d4694af2b34f2c35120d2a5a03fcb83184c05ce'
  has: 5b600c546001600160a01b0316336001600160a01b031614610ea557
  says: setVoucherCreator requires the caller to be the address in slot 0x0c ('Caller is not a VOUCHER_CREATOR.')
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-store
  bytecode: '0x7d4694af2b34f2c35120d2a5a03fcb83184c05ce'
  has: 5b600c80546001600160a01b0319166001600160a01b039290921691909117905556
  says: setVoucherCreator then writes the new address into slot 0x0c
  for:
  - action
  - evidence-2
  - justification
  - what
- id: creator
  call: '0x7d4694af2b34f2c35120d2a5a03fcb83184c05ce'
  fn: VOUCHER_CREATOR()(address)
  is: '0x08c25de9bc1c552c4c783f79bfd5b980737e9744'
  says: the stored voucher signer at the block
  for:
  - evidence-1
- id: creator-code
  code: '0x08c25de9bc1c552c4c783f79bfd5b980737e9744'
  is: empty
  says: the voucher signer's account has no code at the block
  for:
  - evidence-1
- id: sale
  call: '0x7d4694af2b34f2c35120d2a5a03fcb83184c05ce'
  fn: sale()(bool)
  is: 'true'
  says: the sale is on at the block
  for:
  - what
- id: supply
  call: '0x7d4694af2b34f2c35120d2a5a03fcb83184c05ce'
  fn: totalSupply()(uint256)
  is: '91'
  says: 91 tokens exist at the block
  for:
  - what
- id: max
  call: '0x7d4694af2b34f2c35120d2a5a03fcb83184c05ce'
  fn: maxSupply()(uint256)
  is: '1000'
  says: the cap is 1,000 tokens
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7d4694af, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-178, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified NFT: both voucher-redeem paths compare the recovered signer with the stored voucher creator
    (slot 0x0c, 0x08c2...9744, no code); setVoucherCreator lets the current signer replace itself by a direct call.
    PQ-17 INFORMATIONAL, covered, so no unfixed; the old ''third-party'' reading does not hold, and a buyer whose
    redeem fails loses nothing because the payment reverts with it. Refuter agreed; no correction by the reader.'
- who: "reader-178"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both redeem paths compare the recovered signer with slot 0x0c (cmp-owner, cmp-paid); setVoucherCreator lets that signer replace it by a direct call (setter-gate, setter-store); sale on, 91 of 1,000 minted"
  claims: "9afcdf6d5bbd7d1f30638d0757017e1a0147fb9d420b94131d958c3b6c136463"
related: []
---

## What happens

This NFT mints tokens for vouchers signed by its stored voucher signer, sent by a paying buyer or by the owner; the sale is on and 91 of at most 1,000 tokens exist. If the signer's account takes real code, every voucher fails until it names a new key; an EIP-7702 delegation keeps working.

## Evidence

- [Both redeem paths](https://etherscan.io/address/0x7d4694af2b34f2c35120d2a5a03fcb83184c05ce#code) recover the voucher's signer and require it to equal the stored VOUCHER_CREATOR, an account with no code.
- [setVoucherCreator](https://etherscan.io/address/0x7d4694af2b34f2c35120d2a5a03fcb83184c05ce#code) replaces the stored signer and accepts a call only from the current signer.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. redeem((uint256,string,bytes)) (0xc585710a, payable) and an owner-only twin (0x8f4c30c6, gated by the owner in slot 9) both require msg.sender == tx.origin, hash the voucher (EIP-712, typehash 0xf60a9d4c...) and recover its signer with OpenZeppelin ECDSA (STATICCALL to precompile 1 with all remaining gas, revert on a zero result). Each then loads slot 0x0c (VOUCHER_CREATOR(), 0x08c25de9..., no code, nonce 0) and reverts 'Unknown voucher signer.' when the recovered address differs. The paid path also requires the sale flag ('It's not on sale.') and the price ('Ether Amount Denied'); both check the supply cap. setVoucherCreator(address) (0x7f23775b) requires msg.sender == slot 0x0c and a non-zero argument, then writes slot 0x0c; it is the only write of that slot in the runtime code. Under EIP-8151, once the signer's account has real code the recovery returns nothing, the ECDSA library reverts and no voucher redeems, until the signer calls setVoucherCreator directly, which still works, or vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b appears in the code.
- Ruled out: a fixed gas amount: the recovery STATICCALL passes GAS (all remaining gas), not a constant.
- Ruled out: a mint without a voucher: the owner's own redeem path compares the same stored signer.
- Ruled out: a signature checked later after another party acted on it: the buyer pays in the same call that checks the voucher.
- Ruled out: not covered by the amended text: the signer replaces itself by a direct call behind a plain caller check, before or after migrating, so no unfixed reason applies.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
