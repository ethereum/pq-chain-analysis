---
id: contract-69b4ac8a-rotate-signer-before-migrating
format: 2
title: Mint signer keys must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Mints need a signature from the owner or an authorized key; the owner can replace those keys.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x69b4ac8ae8b435f228c5e9e59fced5d9b0ee14c0'
  code: bytecode
  code_url: https://etherscan.io/address/0x69b4ac8ae8b435f228c5e9e59fced5d9b0ee14c0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x66af92cd0f2fe2c1501a7a1307d64b982b3edfc2'
value:
  usd: 1533
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move signing to a new authorized key with addAuthorized (or hand ownership over) before the signing account
  takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x69b4ac8ae8b435f228c5e9e59fced5d9b0ee14c0'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls precompile 1 (ecrecover) forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x69b4ac8ae8b435f228c5e9e59fced5d9b0ee14c0'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash uses the Ethereum signed-message prefix
  for:
  - evidence-1
- id: gate
  bytecode: '0x69b4ac8ae8b435f228c5e9e59fced5d9b0ee14c0'
  has: 61097f61041b8285612a4056
  says: the recovered signer is passed to the authorized-or-owner check
  for:
  - evidence-1
  - justification
  - what
- id: gate-call
  call: '0x69b4ac8ae8b435f228c5e9e59fced5d9b0ee14c0'
  data: '0x1a1dc74800000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000001c6bf5263400000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000939393939393939393900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009393939393939393939000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000204b696e64426c6f6f647956756c74757265414d50456e6572677943686572727900000000000000000000000000000000000000000000000000000000000000416ca84226133e19c965a3ba0da31f7161749814b1d70f7f8a24cc023f0f85da9a4c68dc0c5e27e8494700fceb70d1926672693af6e441cdbab176fd00e089cf841c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Not authed
  says: the payable mint 0x1a1dc748 with a wrong signature reverts Not authed
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: value-check
  bytecode: '0x69b4ac8ae8b435f228c5e9e59fced5d9b0ee14c0'
  has: 4e6f7420656e6f756768
  says: the code holds the payment check message Not enough
  for:
  - what
  - whose
- id: no-1271
  bytecode: '0x69b4ac8ae8b435f228c5e9e59fced5d9b0ee14c0'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x69b4ac8ae8b435f228c5e9e59fced5d9b0ee14c0'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - what
- id: owner
  call: '0x69b4ac8ae8b435f228c5e9e59fced5d9b0ee14c0'
  fn: owner()(address)
  is: '0x66af92cd0f2fe2c1501a7a1307d64b982b3edfc2'
  says: the owner at the block
  for:
  - evidence-2
- id: owner-auth
  call: '0x69b4ac8ae8b435f228c5e9e59fced5d9b0ee14c0'
  fn: isAuthorized(address)(bool)
  args:
  - '0x66af92cd0f2fe2c1501a7a1307d64b982b3edfc2'
  is: true
  says: the owner counts as an authorized signer
  for:
  - notes
- id: owner-code
  code: '0x66af92cd0f2fe2c1501a7a1307d64b982b3edfc2'
  is: empty
  says: the owner's account has no code
  for:
  - evidence-2
- id: add-owner-only
  call: '0x69b4ac8ae8b435f228c5e9e59fced5d9b0ee14c0'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can add a key
  data: '0xcf1c316a0000000000000000000000000000000000000000000000000000000000000001'
  for:
  - action
  - evidence-2
  - justification
- id: add-by-owner
  call: '0x69b4ac8ae8b435f228c5e9e59fced5d9b0ee14c0'
  from: '0x66af92cd0f2fe2c1501a7a1307d64b982b3edfc2'
  is: 0x
  says: the owner can add a key at the block
  data: '0xcf1c316a0000000000000000000000000000000000000000000000000000000000000001'
  for:
  - action
  - justification
- id: fn-remove
  selector: '0x69b4ac8ae8b435f228c5e9e59fced5d9b0ee14c0'
  fn: removeAuthorized(address)
  says: the code has removeAuthorized
  for:
  - evidence-2
- id: fn-transfer
  selector: '0x69b4ac8ae8b435f228c5e9e59fced5d9b0ee14c0'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
- id: stop-flag
  storage: '0x69b4ac8ae8b435f228c5e9e59fced5d9b0ee14c0'
  slot: '0x3'
  is: '0x0000000000000000000000006efa6d74dd7b8fd00203c7b8d6161708146c5d37'
  says: slot 3 holds the admin address with the stop flag clear
  for:
  - notes
- id: auth-a7b1
  call: '0x69b4ac8ae8b435f228c5e9e59fced5d9b0ee14c0'
  fn: authorized(address)(bool)
  args:
  - '0xa7b1c71909e8b3d105a2f413428252c879c53566'
  is: false
  says: 0xa7b1… is not in the authorized mapping
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-69b4ac8a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified NFT mint contract: the paid mint 0x1a1dc748 accepts a signature only from the owner
    (0x66af…, no code) or a key in the authorized list, which the owner manages. There is no ERC-1271 path, and
    no function lets the owner mint or airdrop directly. 0x1b58b0b3 only lets a bidder withdraw its own offer. Re-rated
    LOW -> INFORMATIONAL PQ-17. Dormant (no calls in 90 days, last recovery 2021) but not closed, since the owner
    can add keys. Candidate on bytecode evidence; which addresses are authorized needs logs. The refuter agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint 0x1a1dc748 reverts Not authed unless ecrecover signer is authorized/owner (gate-call, bytecode at 0x97b); no 1271; owner-only addAuthorized can rotate (add-by-owner)"
  claims: "0b44cfbbf551ca7276277b4613c15ab60edc4202da399e13754ecd27abd18190"
related: []
---

## What happens

A payable mint function takes ETH only with a signature that recovers to the owner or an authorized key. If that key's account takes real code, mints stop; an EIP-7702 delegation keeps working.

## Evidence

- [Bytecode](https://etherscan.io/address/0x69b4ac8ae8b435f228c5e9e59fced5d9b0ee14c0#code): the mint path recovers an Ethereum-signed hash with ecrecover and reverts "Not authed" unless the signer is authorized.
- [Bytecode](https://etherscan.io/address/0x69b4ac8ae8b435f228c5e9e59fced5d9b0ee14c0#code): addAuthorized and removeAuthorized are owner-only; the owner is an account with no code at the block.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Function 0x1a1dc748 (string,string,bytes,uint256,bytes, payable) rejects an id already minted, hashes the inputs under the Ethereum signed-message prefix, recovers the signer by STATICCALL to precompile 1 with all gas (0x2a40), then calls the internal check at 0x29f1: authorized[signer] (mapping at slot 1) or signer == owner (slot 0). On false it reverts "Not authed"; then it requires msg.value >= the price ("Not enough"). A read-only call at the block with a fresh id and a wrong signature reverts "Not authed". addAuthorized/removeAuthorized/transferOwnership are owner-only; the owner 0x66af… has no code. The stop flag in slot 3 (bit 160) is clear.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the code.
- Ruled out: a fixed gas amount: the recovery forwards GAS to the precompile.
- Ruled out: a voucher checked later (PQ-15): the signature is checked in the same call that mints and takes payment.
- Ruled out: dormancy: the dossier lists no call in the 90 days before the block and its last recorded recoveries end in 2021 (block 13,129,122); the owner can still add keys, so the path is not closed.
- Ruled out: the stopped flag: slot 3 holds only the admin address, the flag bit is clear.
- Ruled out: ETH exits (adminWithdrawBalance, 0xf9581dcd) send with a 2,300-gas transfer to the caller and need no signature; they are not part of this notice.

### Questions

- Which addresses hold authorized[...] = true at the block? Only event logs show them; the owner and 0xa7b1c71909e8b3d105a2f413428252c879c53566 (recovered once in 2021) both read false in that mapping.
- What does the payable function 0x1b58b0b3 (bytes,bytes,bytes) do? A read-only call with zero value returns without revert; whether it does the same act without a signature is not settled.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
