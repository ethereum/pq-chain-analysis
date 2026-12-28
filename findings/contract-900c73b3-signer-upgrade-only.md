---
id: contract-900c73b3-signer-upgrade-only
format: 2
title: NatGold sale refuses purchases if its KYC signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the purchase and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x900c73b3cad6520bd2042d5a53a622afb31c513f'
  code: bytecode
  code_url: https://etherscan.io/address/0x900c73b3cad6520bd2042d5a53a622afb31c513f#code
  proxy_of: '0x73e22397bc905bc3bcf4796083925633bedee215'
  copies: 2
  family: e647cdafb95b959e0acc41cbbfc94cd3
  upgradeable: 'yes'
  admin: '0x3c1363c020baaf863590e62fbdd5330864016b63'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade the contract to install a new KYC signer before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x900c73b3cad6520bd2042d5a53a622afb31c513f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000073e22397bc905bc3bcf4796083925633bedee215'
  says: the proxy runs the code at 0x73e2...e215
  for:
  - evidence-1
- id: signer
  call: '0x900c73b3cad6520bd2042d5a53a622afb31c513f'
  fn: kycSigner()(address)
  is: '0x45d7d402d80b108c0ca2b6581a1c092678dab58a'
  says: the stored KYC signer key
  for:
  - action
  - what
- id: signer-slot
  storage: '0x900c73b3cad6520bd2042d5a53a622afb31c513f'
  slot: '0x1'
  is: '0x00000000000000000000000045d7d402d80b108c0ca2b6581a1c092678dab58a'
  says: the KYC signer sits in slot 1, the slot purchase compares the recovered address with
  for:
  - evidence-1
- id: signer-code
  code: '0x45d7d402d80b108c0ca2b6581a1c092678dab58a'
  is: empty
  says: the KYC signer's account has no code today
  for:
  - action
- id: recover
  bytecode: '0x73e22397bc905bc3bcf4796083925633bedee215'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code holds OpenZeppelin ECDSA's signature-malleability bound, used before calling the ecrecover precompile
  for:
  - evidence-1
  - what
- id: gas
  bytecode: '0x73e22397bc905bc3bcf4796083925633bedee215'
  has: 855afa15801561
  says: the precompile call forwards all remaining gas (GAS then STATICCALL)
  for:
  - justification
- id: gate
  call: '0x900c73b3cad6520bd2042d5a53a622afb31c513f'
  data: '0xfaf5b95e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041845c2c1e3df7a82efc2947349d6ecc7943446872b02cfa4df96c8a223f6200f91182801dcee5e1ad4a5b515a2898a859c82ff69f6262f06bacb8747d4f1bd3761c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x82b42900'
  says: a purchase with a valid ECDSA signature from another key reverts Unauthorized
  for:
  - evidence-1
  - justification
  - what
- id: status
  call: '0x900c73b3cad6520bd2042d5a53a622afb31c513f'
  fn: status()(uint8)
  is: '0'
  says: status is 0, the state in which purchase accepts calls
  for:
  - what
- id: closed-msg
  bytecode: '0x73e22397bc905bc3bcf4796083925633bedee215'
  has: 283ab931b430b9b2b99030b9329031b637b9b2b217
  says: the code holds the revert 'Purchases are closed.' for any other status
  for:
  - what
- id: deposited
  call: '0x900c73b3cad6520bd2042d5a53a622afb31c513f'
  fn: totalUsdtDeposited()(uint256)
  is: '0'
  says: no USDT has been paid in through purchases
  for:
  - what
- id: token
  call: '0x900c73b3cad6520bd2042d5a53a622afb31c513f'
  fn: natGoldToken()(address)
  is: '0x59c323346f4f62ae18289f346501389392cf5939'
  says: the token the contract hands out
  for:
  - what
- id: token-name
  call: '0x59c323346f4f62ae18289f346501389392cf5939'
  fn: name()(string)
  is: NatGold
  says: that token is named NatGold
  for:
  - what
- id: usdt
  call: '0x900c73b3cad6520bd2042d5a53a622afb31c513f'
  fn: usdtToken()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: purchases are paid in USDT
  for:
  - what
- id: reinit
  call: '0x900c73b3cad6520bd2042d5a53a622afb31c513f'
  data: '0x95b6ef0c000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3c1363c020baaf863590e62fbdd5330864016b63'
  reverts_with: '0xf92ee8a9'
  says: initialize, the only writer of the KYC signer slot, reverts InvalidInitialization even for the owner
  for:
  - evidence-2
  - justification
- id: init-slot
  storage: '0x900c73b3cad6520bd2042d5a53a622afb31c513f'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the initializer has run (version 1)
  for:
  - evidence-2
- id: upgrade
  call: '0x900c73b3cad6520bd2042d5a53a622afb31c513f'
  data: '0x4f1ef28600000000000000000000000073e22397bc905bc3bcf4796083925633bedee21500000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: upgradeToAndCall exists and is reserved to the owner (OwnableUnauthorizedAccount for anyone else)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x900c73b3cad6520bd2042d5a53a622afb31c513f'
  fn: owner()(address)
  is: '0x3c1363c020baaf863590e62fbdd5330864016b63'
  says: the owner that can upgrade
  for:
  - action
  - evidence-2
  - justification
- id: threshold
  call: '0x3c1363c020baaf863590e62fbdd5330864016b63'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner is a Safe that needs 3 signatures
  for:
  - action
  - evidence-2
- id: safe-version
  call: '0x3c1363c020baaf863590e62fbdd5330864016b63'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner is a Safe 1.4.1
  for:
  - evidence-2
- id: safe-nonce
  call: '0x3c1363c020baaf863590e62fbdd5330864016b63'
  fn: nonce()(uint256)
  is: '22'
  says: the owner Safe has executed 22 transactions, so it is in use
  for:
  - action
- id: "who-sends"
  call: "0x900c73b3cad6520bd2042d5a53a622afb31c513f"
  data: "0xfaf5b95e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041845c2c1e3df7a82efc2947349d6ecc7943446872b02cfa4df96c8a223f6200f91182801dcee5e1ad4a5b515a2898a859c82ff69f6262f06bacb8747d4f1bd3761c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x82b42900"
  says: "an account with no role gets as far as the signature check: any account can bring the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-900c73b3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NatGold token sale proxy (unverified implementation 0x73e2...e215, bytecode): each USDT purchase
    needs an ECDSA approval from the KYC signer in slot 1 (no code, nonce 0), no ERC-1271, no setter; only an owner
    upgrade (3-of-5 Safe, nonce 22) replaces it. Purchases open (status 0), none made. Candidate. PQ-17, INFORMATIONAL.
    Refuter agreed.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NatGold token sale proxy (unverified implementation 0x73e2...e215, bytecode): each USDT purchase needs an ECDSA approval from the KYC signer in slot 1 (no code, nonce 0), no ERC-1271, no setter; on..."
  claims: "24702cf157d55c4094cdaefc51730f6f5ffd8c4975e132a480eeab9011ad6f07"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold; purchases pay USDT in the same call, none made, no funds held; the 3-of-5 Safe owner can upgrade the signer; buyers cannot make the KYC key vouch: third-party holds."
  claims: "71b8ce2a2f3327b16a016678dc63654655138dbd5183a4d0474a08f0a46fe899"
related: []
---

## What happens

This contract sells NatGold tokens for USDT. Each purchase needs an approval signed with ECDSA by one stored KYC signer key. Purchases are open; none has been made. If that key's account takes real code, purchases are refused until the owner upgrades the contract. Buyers cannot make it vouch.

## Evidence

- The [code](https://etherscan.io/address/0x73e22397bc905bc3bcf4796083925633bedee215#code) recovers the signer with ECDSA and reverts unless it is the stored KYC signer.
- The initializer cannot run again; the [owner](https://etherscan.io/address/0x3c1363c020baaf863590e62fbdd5330864016b63), a 3-of-5 Safe, can replace the code with upgradeToAndCall.

## Reviewer notes

### Mechanism

Proxy (EIP-1967) to unverified code 0x73e2...e215, read from its bytecode. purchase(uint256,bool,bytes,bytes) (0x16f2) requires amount > 0 and status (slot 0, low byte) == 0, else 'Purchases are closed.'; it then hashes the fourth argument with keccak256 and runs OpenZeppelin ECDSA.recover on the third (0x1da7, 0x1fdd, tryRecover at 0x2266, with the s upper bound constant), with all gas forwarded to the precompile (GAS then STATICCALL). The result is compared with slot 1, the KYC signer (0x1e03), and the call reverts Unauthorized (0x82b42900) otherwise. Slot 1 is written only in initialize (SSTORE at 0x14d5); the other SSTOREs write slot 0 (status byte), slot 2 (updateCustodianWallet), slots 3 to 5 (initialize), sale counters and mappings (checked additions, purchase records), the Ownable slot and the EIP-1967 slot. The initializer flag is set, so initialize reverts InvalidInitialization. upgradeToAndCall is onlyOwner (OwnableUnauthorizedAccount for others). The owner is a Safe 1.4.1 with threshold 3 of 5 owners and nonce 22. status leaves 0 only through transitionSettle, callable by the admin (slot 0, same Safe), which requires status 0. Amended text: buyers need the key's signature and lose the purchase when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the code, and the recovered address is only compared with slot 1.
- Ruled out: a fixed gas amount: the precompile call forwards all gas (GAS before STATICCALL), so nothing breaks under the change with nobody migrating.
- Ruled out: a setter for the KYC signer (which would make this a rotation notice): no function but initialize writes slot 1, and initialize cannot run again; updateCustodianWallet writes slot 2 only.
- Ruled out: a direct path that buys without the signature: purchase is the only function that records a purchase, and it always checks the signature.
- Ruled out: a closed path: status is 0 at the block, so purchases are open; nothing has been bought (totalUsdtDeposited 0, no ETH, no USDT or NatGold held).
- Ruled out: the KYC signer already having code: its account is empty, nonce 0, so it signs off-chain only and is presumed live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
