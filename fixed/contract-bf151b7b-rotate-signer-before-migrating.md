---
id: contract-bf151b7b-rotate-signer-before-migrating
format: 2
title: Bridge claims stop if its stored signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account moves to real code; the admin multisig can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf151b7be7208afb5f13040a2308bb84b55f5044'
  code: bytecode
  code_url: https://etherscan.io/address/0xbf151b7be7208afb5f13040a2308bb84b55f5044#code
  proxy_of: '0x662720be41289dbd6a1d574be7202f1e3487d216'
  copies: 2
  family: 0bd524d180baa71c30767430e627bfde
  upgradeable: 'yes'
  admin: '0x716ca912728505438eeb118db014104cc74e6f0d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Set a new signer with setSigner from the admin multisig before the current signer's account moves to real
  code.
evidence_level: executed
checks:
- id: pfallback
  bytecode: '0xbf151b7be7208afb5f13040a2308bb84b55f5044'
  has: 5b6001546001600160a01b03163660008037600080366000845af4
  says: the fallback delegate-calls the address stored in slot 1
  for:
  - proxy_of
- id: slot1
  storage: '0xbf151b7be7208afb5f13040a2308bb84b55f5044'
  slot: '0x1'
  is: '0x000000000000000000000000662720be41289dbd6a1d574be7202f1e3487d216'
  says: slot 1 holds the implementation
  for:
  - proxy_of
- id: impl
  call: '0xbf151b7be7208afb5f13040a2308bb84b55f5044'
  fn: implementation()(address)
  is: '0x662720bE41289Dbd6a1D574bE7202F1e3487D216'
  says: the proxy reports its implementation
  for:
  - proxy_of
- id: pset
  bytecode: '0xbf151b7be7208afb5f13040a2308bb84b55f5044'
  has: 5b6000546001600160a01b0316331461027957604051634755657960e01b815260040160405180910390fd5b600180546001600160a01b0319166001600160a01b03
  says: setImplementation checks the caller against the admin in slot 0 and overwrites slot 1
  for:
  - upgradeable
- id: admin
  call: '0xbf151b7be7208afb5f13040a2308bb84b55f5044'
  fn: admin()(address)
  is: '0x716Ca912728505438eeb118Db014104CC74E6f0d'
  says: the admin of the bridge
  for:
  - action
  - evidence-3
  - upgradeable
  - what
- id: admins
  call: '0x716ca912728505438eeb118db014104cc74e6f0d'
  fn: getAllAdmins()(address[])
  is:
  - '0x67bfd33a75d8b17e838bebdaf7e646344936dde6'
  - '0xfaa8e0400317d90d3006ddcc49d94d01661492c0'
  - '0xf89d02465310b1574f2d007ff6d5d3788917bef9'
  - '0xa8e6642e1244b8286254e57eee6354b674e13c67'
  says: the admin contract is a multisig with four admins
  for:
  - action
  - evidence-3
  - justification
  - what
- id: confirms
  call: '0x716ca912728505438eeb118db014104cc74e6f0d'
  fn: numConfirmationsRequired()(uint256)
  is: '3'
  says: the multisig needs three confirmations
  for:
  - action
  - evidence-3
- id: signer
  call: '0xbf151b7be7208afb5f13040a2308bb84b55f5044'
  fn: signer()(address)
  is: '0x0edCDd8C104691aAF7ed876311b52435E8382d3e'
  says: the stored signer at the block
  for:
  - evidence-2
  - what
- id: recover
  bytecode: '0x662720be41289dbd6a1d574be7202f1e3487d216'
  has: 60019060a0016020604051602081039080840390855afa1580156108bf573d6000803e3d6000fd5b5050604051601f1901516002549092506001600160a01b038084169116149050
  says: claim calls the ecrecover precompile with all gas and compares the result with the signer in slot 2
  for:
  - evidence-2
  - justification
  - what
- id: unauth
  bytecode: '0x662720be41289dbd6a1d574be7202f1e3487d216'
  has: 576f726d686f6c652e636c61696d3a20756e617574686f72697a6564
  says: 'a mismatch reverts with ''Wormhole.claim: unauthorized'''
  for:
  - what
- id: setsigner
  bytecode: '0x662720be41289dbd6a1d574be7202f1e3487d216'
  has: 5b6000546001600160a01b031633146105e557604051634755657960e01b815260040160405180910390fd5b600280546001600160a01b0319166001600160a01b039290921691909117905556
  says: setSigner requires the admin in slot 0 as caller and overwrites the signer in slot 2
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  bytecode: '0x662720be41289dbd6a1d574be7202f1e3487d216'
  has: 5b60405163a9059cbb60e01b8152336004820152
  says: a valid claim transfers tokens to the caller
  for:
  - what
- id: token
  call: '0xbf151b7be7208afb5f13040a2308bb84b55f5044'
  fn: tokenAddress()(address)
  is: '0xA487bF43cF3b10dffc97A9A744cbB7036965d3b9'
  says: the token the bridge pays out
  for:
  - what
- id: tokensym
  call: '0xa487bf43cf3b10dffc97a9a744cbb7036965d3b9'
  fn: symbol()(string)
  is: DERI
  says: the token is DERI
  for:
  - notes
- id: mintburn
  call: '0xbf151b7be7208afb5f13040a2308bb84b55f5044'
  fn: allowMintBurn()(bool)
  is: 'false'
  says: claims pay from the bridge's balance rather than minting
  for:
  - notes
- id: held
  call: '0xa487bf43cf3b10dffc97a9a744cbb7036965d3b9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbf151b7be7208afb5f13040a2308bb84b55f5044'
  is: '60182355205269167893208873'
  says: the bridge holds about 60.18 million DERI
  for:
  - notes
- id: signercode
  code: '0x0edcdd8c104691aaf7ed876311b52435e8382d3e'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: no1271
  selector: '0x662720be41289dbd6a1d574be7202f1e3487d216'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 call
  for:
  - notes
- id: tx
  tx: '0x3e0b30261285ff5d42c3a45b3374ca2c075db11922ec10b0c3ba87fee1738a90'
  to: '0xbf151b7be7208afb5f13040a2308bb84b55f5044'
  ok: true
  says: a real claim sent directly to the bridge
  for:
  - evidence-1
- id: rp-8151
  replay: '0x3e0b30261285ff5d42c3a45b3374ca2c075db11922ec10b0c3ba87fee1738a90'
  run: eip8151
  ok: true
  says: the claim succeeds under EIP-8151 with nobody migrating
  for:
  - evidence-1
  - justification
- id: rp-code
  replay: '0x3e0b30261285ff5d42c3a45b3374ca2c075db11922ec10b0c3ba87fee1738a90'
  run: eip8151_signer_code
  ok: false
  says: the claim reverts when the signer's account has real code
  for:
  - evidence-1
  - justification
  - what
- id: rp-deleg
  replay: '0x3e0b30261285ff5d42c3a45b3374ca2c075db11922ec10b0c3ba87fee1738a90'
  run: eip8151_signer_delegated
  ok: true
  says: the claim still succeeds when the signer holds an EIP-7702 delegation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bf151b7b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified bridge proxy (implementation 0x662720be): claim pays DERI only when the signer in slot
    2 signed it, recovered with all-gas ecrecover, no ERC-1271; the admin, a 3-of-4 multisig, can replace it with
    setSigner (test calls: admin passes, others revert OnlyAdmin). The study''s replays show a real claim succeeds
    under EIP-8151 and reverts only with code at the signer. Each voucher is checked in the call that pays it and
    the admin can rotate, so it is a migration notice, not a rechecked signature: PQ-17, INFORMATIONAL. Refuter
    agreed; it noted the bridge holds about 60.18M unpriced DERI and whose it is stays open. No corrections.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: implementation bytecode compares the all-gas ecrecover result with slot 2 and reverts 'unauthorized'; setSigner is admin-only (3-of-4 multisig); dossier replays show the claim fails only with signer code"
  claims: "ceb7cfe68a27990d4a1c33d131a47fdcccfeaa02782b31c043ad122f130ca327"
related: []
---

## What happens

This bridge pays out DERI tokens on a claim only when one stored signer key has signed that claim with ECDSA. If that key's account moves to real code, claims fail until the admin multisig sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [A real claim](https://etherscan.io/tx/0x3e0b30261285ff5d42c3a45b3374ca2c075db11922ec10b0c3ba87fee1738a90) succeeds under EIP-8151 and reverts when the signer's account has real code.
- The [contract's code](https://etherscan.io/address/0x662720be41289dbd6a1d574be7202f1e3487d216#code) compares the recovered address with the stored signer, which the admin replaces with setSigner.
- The [admin](https://etherscan.io/address/0x716ca912728505438eeb118db014104cc74e6f0d) is a multisig that needs 3 confirmations from its 4 admins.

## Reviewer notes

### Mechanism

The address is a small proxy: its fallback delegate-calls the implementation stored in slot 1, and setImplementation and setAdmin (proxy code, offsets 0x24e and 0x1ce) require the caller to be the admin in slot 0. The implementation's claim(uint256,uint256,address,uint256,uint8,bytes32,bytes32) builds an EIP-712 digest that includes the caller, marks it used (reverts 'Wormhole.claim: replay' if seen), calls the ecrecover precompile with all remaining gas, and compares the result with the signer in slot 2, reverting 'Wormhole.claim: unauthorized' on a mismatch. On success, with allowMintBurn false, it transfers DERI (0xa487...d3b9) from its balance to the caller. setSigner(address) (implementation offset 0x5ba) is admin-only and overwrites slot 2. The admin 0x716c...6f0d is a multisig contract with 4 admins and 3 confirmations required (queueTransaction, confirmTransaction, executeTransaction). The signer 0x0edc...2d3e has no code and a nonce of 2.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the recovered address is compared directly with slot 2, and the ERC-1271 selector 0x1626ba7e is absent from the implementation.
- Ruled out: a failure with nobody migrating: the replayed claim succeeds under EIP-8151 alone; the recovery forwards all gas, so no gas amount is fixed in code.
- Ruled out: a signature others already acted on: a claim voucher is checked in the same call that pays it, and after setSigner a new key can sign any claim still unpaid, so this is not a rated finding.
- Ruled out: a direct path: claim has no unsigned branch; migrateToken(address) is admin-only and pulls DERI into the bridge (transferFrom to this address), it does not pay out. The admin can also replace the implementation.
- Ruled out: a holdings claim: the bridge holds 60,182,355 DERI at the block, unpriced, so the card states no amount and leaves whose money it is open.
- Ruled out: one other address runs this code; this card covers this address alone, which was called 12 times in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
