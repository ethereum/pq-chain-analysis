---
id: contract-1671556e-rotate-signer-before-migrating
format: 2
title: Wallet's signed admin actions stop for an admin whose account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an admin moves its account to real code; an admin can add a new admin key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1671556e9e1d563d3a2795a31923de12e33b2274'
  code: bytecode
  code_url: https://etherscan.io/address/0x1671556e9e1d563d3a2795a31923de12e33b2274#code
  proxy_of: '0x42de0084a6c614692f7d8172a8c4e786fae49379'
  copies: 1300
  family: 8d7f208903df634282011596fb944bbb
  upgradeable: 'no'
value:
  usd: 299
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new admin key with addWhitelistAdmin before moving an admin's account to real code.
evidence_level: bytecode
checks:
- id: addmod
  call: '0x1671556e9e1d563d3a2795a31923de12e33b2274'
  from: '0x000000000000000000000000000000000000dEaD'
  data: '0x4db11f3e0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000030900000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041bc1b4a68ad9e898419d9ff3637d8635405564c0f0a652eea10477a2294ee406725b5a5c009b8d0082834703926f5c0f304e9537c792271ed5a02581765f253141b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Signer is not an admin
  says: a module addition sent by any account and signed by a non-admin key is recovered and refused because the
    signer is not an admin
  for:
  - evidence-1
  - justification
  - what
- id: remmod
  call: '0x1671556e9e1d563d3a2795a31923de12e33b2274'
  from: '0x000000000000000000000000000000000000dEaD'
  data: '0x0c070ff00000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000030900000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041bc1b4a68ad9e898419d9ff3637d8635405564c0f0a652eea10477a2294ee406725b5a5c009b8d0082834703926f5c0f304e9537c792271ed5a02581765f253141b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Signer is not an admin
  says: a module removal signed by a non-admin key is refused the same way
  for:
  - evidence-1
  - what
- id: sigstr
  bytecode: '0x42de0084a6c614692f7d8172a8c4e786fae49379'
  has: 6164644d6f64756c65
  says: the implementation holds the text 'addModule', the name its module signatures cover
  for:
  - evidence-1
- id: invoke-module
  call: '0x1671556e9e1d563d3a2795a31923de12e33b2274'
  from: '0xa3002c3d4d329711415b45b236903c44e5906de2'
  data: '0x8f6f03320000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Caller is not a valid module
  says: invoke, which makes calls for the wallet, is refused to anyone who is not a listed module, even an admin
  for:
  - what
- id: module0
  call: '0x1671556e9e1d563d3a2795a31923de12e33b2274'
  fn: modules(uint256)(address)
  args:
  - 0
  is: '0xcfcc4fc4ba326439a3248ae1eef0745106a4542c'
  says: the wallet has a module listed
  for:
  - what
- id: admin-set
  call: '0x1671556e9e1d563d3a2795a31923de12e33b2274'
  fn: isWhitelistAdmin(address)(bool)
  args:
  - '0xa3002c3d4d329711415b45b236903c44e5906de2'
  is: true
  says: 0xa300…6de2 is an admin of this wallet
  for:
  - evidence-2
  - what
- id: admin-eoa
  code: '0xa3002c3d4d329711415b45b236903c44e5906de2'
  is: empty
  says: the admin's account has no code
  for:
  - evidence-2
- id: admin-nonce
  nonce: '0xa3002c3d4d329711415b45b236903c44e5906de2'
  is: 0
  says: the admin has never sent a transaction itself
  for:
  - evidence-2
- id: awa-direct
  call: '0x1671556e9e1d563d3a2795a31923de12e33b2274'
  from: '0xa3002c3d4d329711415b45b236903c44e5906de2'
  data: '0x7362d9c80000000000000000000000001111111111111111111111111111111111111111'
  is: 0x
  says: addWhitelistAdmin called directly by the admin succeeds
  for:
  - action
  - justification
  - what
- id: awa-other
  call: '0x1671556e9e1d563d3a2795a31923de12e33b2274'
  from: '0x000000000000000000000000000000000000dEaD'
  data: '0x7362d9c80000000000000000000000001111111111111111111111111111111111111111'
  reverts_with: 'WhitelistAdminRole: caller does not have the WhitelistAdmin role'
  says: addWhitelistAdmin is refused to a caller that is not an admin
  for:
  - action
  - what
- id: no1271
  bytecode: '0x42de0084a6c614692f7d8172a8c4e786fae49379'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector does not occur in the implementation
  for:
  - notes
- id: no1271-legacy
  bytecode: '0x42de0084a6c614692f7d8172a8c4e786fae49379'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector does not occur in the implementation
  for:
  - notes
- id: signed-admin
  call: '0x1671556e9e1d563d3a2795a31923de12e33b2274'
  from: '0x000000000000000000000000000000000000dEaD'
  data: '0xe94e39ee000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041bc1b4a68ad9e898419d9ff3637d8635405564c0f0a652eea10477a2294ee406725b5a5c009b8d0082834703926f5c0f304e9537c792271ed5a02581765f253141b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: signer is not an admin
  says: addSignedWhitelistAdmin, sent by anyone, adds an admin on an admin's signature and refuses a non-admin signer
  for:
  - what
- id: signed-wl
  call: '0x1671556e9e1d563d3a2795a31923de12e33b2274'
  from: '0x000000000000000000000000000000000000dEaD'
  data: '0xdb624af0000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041bc1b4a68ad9e898419d9ff3637d8635405564c0f0a652eea10477a2294ee406725b5a5c009b8d0082834703926f5c0f304e9537c792271ed5a02581765f253141b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: signer is not an admin
  says: addSignedWhitelisted takes an admin's signature too
  for:
  - what
- id: vault-withdraw
  call: '0x1671556e9e1d563d3a2795a31923de12e33b2274'
  from: '0x000000000000000000000000000000000000dEaD'
  data: '0x6b8a7d31000000000000000000000000acd43e627e64355f1861cec6d3a6688b31a6f95200000000000000000000000000000000000000000000000000000000000000010000000000000000000000006b175474e89094c44da98b954eedeac495271d0f000000000000000000000000000000000000000000000000000000000000030900000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041bc1b4a68ad9e898419d9ff3637d8635405564c0f0a652eea10477a2294ee406725b5a5c009b8d0082834703926f5c0f304e9537c792271ed5a02581765f253141b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: signer is not an admin
  says: vaultWithdraw on the supported yDAI vault reaches the same admin-signature check
  for:
  - what
- id: vault-deposit
  call: '0x1671556e9e1d563d3a2795a31923de12e33b2274'
  from: '0x000000000000000000000000000000000000dEaD'
  data: '0xf1f4453a000000000000000000000000acd43e627e64355f1861cec6d3a6688b31a6f9520000000000000000000000006b175474e89094c44da98b954eedeac495271d0f0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000030900000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041bc1b4a68ad9e898419d9ff3637d8635405564c0f0a652eea10477a2294ee406725b5a5c009b8d0082834703926f5c0f304e9537c792271ed5a02581765f253141b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: signer is not an admin
  says: vaultDeposit into the supported yDAI vault reaches the same admin-signature check
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1671556e-2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified wallet clone: module changes, admin and whitelist additions and vault moves run on
    an admin''s ECDSA signature; admins add admins and withdraw by direct calls. PQ-17, INFORMATIONAL, candidate.
    First refuter''s objection (only module changes named) fixed with its checks; the card check then found a ruled-out
    line saying the vault calls skip recovery, which was false and is removed. Second refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: eth_calls show signed module, admin, whitelist and vault functions refuse a non-admin ECDSA signer; addWhitelistAdmin works for the admin calling directly; no 1626ba7e/20c13b0b in the code"
  claims: "0bb59e08ca0f67627102e88990b7038a1744db699e8e9b6ae18f1a7f5b85a84b"
related: []
---

## What happens

Anyone can submit an admin's ECDSA signature to add or remove a module, add an admin or a whitelisted address, or move funds in and out of a vault. An admin whose account takes real code no longer counts; an EIP-7702 delegation keeps working. Admins add admins by a direct call.

## Evidence

- The [code](https://etherscan.io/address/0x42de0084a6c614692f7d8172a8c4e786fae49379#code) refuses a module change signed by a key that is not an admin: "Signer is not an admin".
- This wallet's [admin](https://etherscan.io/address/0xa3002c3d4d329711415b45b236903c44e5906de2) is an account without code that has never sent a transaction itself.

## Reviewer notes

### Mechanism

The address is a minimal clone of 0x42de…9379 (unverified). Selectors 0x4db11f3e (addModule-like) and 0x0c070ff0 (removeModule-like), both (address,uint256,bytes), first mark the nonce used, then build keccak256(name || module || nonce || this), apply the Ethereum signed-message prefix, recover with ECDSA (the call at 0x20ea forwards all gas) and require isWhitelistAdmin(recovered), reverting "Signer is not an admin". They then push to or delete from the modules list; invoke(address,uint256,bytes) is open only to listed modules. addSignedWhitelistAdmin and addSignedWhitelisted recover the same way over (name || account || this), and vaultDeposit and vaultWithdraw also reach the admin-signature check. The admin role is an OpenZeppelin-style role set: addWhitelistAdmin and addWhitelisted are callable directly by an admin, renounceWhitelistAdmin removes the caller. No function other than the signed pair and initialize (already done) writes the modules list.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,300 addresses run this code.
- Ruled out: ERC-1271: neither the final selector 0x1626ba7e nor the legacy 0x20c13b0b occurs in the implementation's code; the recovered address is only looked up in the admin role.
- Ruled out: A fixed gas amount: the recovery call passes GAS, so nothing fails with nobody migrating.
- Ruled out: Direct path for the module change: the dispatcher has no unsigned addModule or removeModule; the signed admin and whitelist additions do have direct equivalents (addWhitelistAdmin, addWhitelisted), and ETH withdrawals by an admin to an owner address are a direct call.
- Ruled out: The two current modules (0xcfcc…542c, 0xff6c…c0a4) are separate contracts; any signature check inside them is not judged here.
- Ruled out: Copies: 1,299 more addresses run the same code with their own admins; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
