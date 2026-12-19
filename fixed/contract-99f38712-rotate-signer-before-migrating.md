---
id: contract-99f38712-rotate-signer-before-migrating
format: 2
title: Audio NFT invite signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the admin can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x99f387121f0c391d31a58076c20ce0687b86f168'
  code: bytecode
  code_url: https://etherscan.io/address/0x99f387121f0c391d31a58076c20ce0687b86f168#code
  proxy_of: '0x2cbae416ef56b860c2ed695755dfd907edbb7eed'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3298d7d1a3136e97abad2ce2a6a348efc3aef40a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the invite signer with setSignAddress before that key's account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: executed
checks:
- id: impl
  storage: '0x99f387121f0c391d31a58076c20ce0687b86f168'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x2cbae416ef56b860c2ed695755dfd907edbb7eed'
  says: the proxy runs implementation 0x2cbae416
  for:
  - notes
- id: signer
  storage: '0x99f387121f0c391d31a58076c20ce0687b86f168'
  slot: 3
  is: '0x9e8fd2f1914eab58d239aec032e412b55c7587c0'
  says: slot 3, the key the mint signature must recover to, holds 0x9e8f…87c0
  for:
  - evidence-2
- id: signer-eoa
  code: '0x9e8fd2f1914eab58d239aec032e412b55c7587c0'
  is: empty
  says: the stored signer has no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0x9e8fd2f1914eab58d239aec032e412b55c7587c0'
  is: 0
  says: the stored signer has never sent a transaction
  for:
  - notes
- id: admin
  call: '0x99f387121f0c391d31a58076c20ce0687b86f168'
  fn: admin()(address)
  is: '0xb64064c281c5b02d6ccd6f6dbc0739055d0fe28e'
  says: the contract's admin is 0xb640…e28e
  for:
  - evidence-2
- id: admin-eoa
  code: '0xb64064c281c5b02d6ccd6f6dbc0739055d0fe28e'
  is: empty
  says: the admin is an account without code
  for:
  - justification
- id: admin-nonce
  nonce: '0xb64064c281c5b02d6ccd6f6dbc0739055d0fe28e'
  min: 14
  says: the admin has sent transactions
  for:
  - notes
- id: proxyadmin-owner
  call: '0x3298d7d1a3136e97abad2ce2a6a348efc3aef40a'
  fn: owner()(address)
  is: '0xb64064c281c5b02d6ccd6f6dbc0739055d0fe28e'
  says: the same admin owns the ProxyAdmin that can upgrade the proxy
  for:
  - notes
- id: rotate-code
  bytecode: '0x2cbae416ef56b860c2ed695755dfd907edbb7eed'
  has: 5b6000546201000090046001600160a01b03163314610ae25760405162461bcd60e51b815260040161086590613177565b600380546001600160a01b0319166001600160a01b0392909216919091
  says: setSignAddress requires caller == admin (slot 0 >> 16) and writes the new address into slot 3
  for:
  - action
  - evidence-2
- id: rotate-ok
  call: '0x99f387121f0c391d31a58076c20ce0687b86f168'
  from: '0xb64064c281c5b02d6ccd6f6dbc0739055d0fe28e'
  fn: setSignAddress(address)()
  args:
  - '0x00000000000000000000000000000000a99f3871'
  is: []
  says: the admin's call to setSignAddress passes at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-guard
  call: '0x99f387121f0c391d31a58076c20ce0687b86f168'
  from: '0x00000000000000000000000000000000a99f3871'
  fn: setSignAddress(address)()
  args:
  - '0x00000000000000000000000000000000a99f3871'
  reverts_with: onlyAdmin
  says: any other caller is refused with onlyAdmin
  for:
  - action
  - evidence-2
  - justification
- id: mint-guard
  bytecode: '0x2cbae416ef56b860c2ed695755dfd907edbb7eed'
  has: 5b600033803b8015801561128357503233145b8061129d57503360009081526001602052604090205460ff165b6112
  says: mint requires a caller without code that is tx.origin, or one on the auth list
  for:
  - what
- id: price
  call: '0x99f387121f0c391d31a58076c20ce0687b86f168'
  fn: mintPrice()(uint256)
  is: '100000000000000000'
  says: a mint costs 0.1 ETH at the block
  for:
  - what
- id: invite-on
  call: '0x99f387121f0c391d31a58076c20ce0687b86f168'
  fn: isInviteCode()(bool)
  is: true
  says: invite codes, and so the signature, are required at the block
  for:
  - what
- id: paused
  call: '0x99f387121f0c391d31a58076c20ce0687b86f168'
  fn: isPaused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: supply
  call: '0x99f387121f0c391d31a58076c20ce0687b86f168'
  fn: totalSupply()(uint256)
  is: 1
  says: one token has been minted
  for:
  - notes
- id: cmp
  bytecode: '0x2cbae416ef56b860c2ed695755dfd907edbb7eed'
  has: 5b6003546001600160a01b0316611cda8261097f857f19457468657265756d205369676e6564204d6573736167653a0a3332000000006000908152601c91909152603c902090565b6001600160a01b031614611d0157604051632057875960e21b815260040160405180910390fd
  says: the mint recovers the signer of the eth_sign-prefixed code hash and reverts with 0x815e1d64 unless it equals
    slot 3
  for:
  - evidence-1
  - what
- id: mint-ok
  call: '0x99f387121f0c391d31a58076c20ce0687b86f168'
  from: '0x00000000000000000000000000000000a99f3871'
  data: '0x8d75533f00000000000000000000000000000000000000000000000000000000a99f3871000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000761393974657374000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d5b966b51ebfa0dbf3ce619605cc4850d5fadb1e28f38e32f7378c815a5c2616456ea4e25a4cfadfcdee3cf550e87032de359910cc03501845ff1c291621cba51c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x99f387121f0c391d31a58076c20ce0687b86f168':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x000000000000000000000000438e45775a1c46736eaa49aa936ac138afe9ff8a'
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000b4'
  says: with slot 3 set to a test key and a zero price, a mint with that key's 65-byte invite signature mints token
    180
  for:
  - justification
  - what
- id: mint-real
  call: '0x99f387121f0c391d31a58076c20ce0687b86f168'
  from: '0x00000000000000000000000000000000a99f3871'
  data: '0x8d75533f00000000000000000000000000000000000000000000000000000000a99f3871000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000761393974657374000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d5b966b51ebfa0dbf3ce619605cc4850d5fadb1e28f38e32f7378c815a5c2616456ea4e25a4cfadfcdee3cf550e87032de359910cc03501845ff1c291621cba51c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x99f387121f0c391d31a58076c20ce0687b86f168':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x815e1d64'
  says: the same mint with the real stored signer reverts with the signer-mismatch error
  for:
  - evidence-1
  - what
- id: no1271
  call: '0x99f387121f0c391d31a58076c20ce0687b86f168'
  from: '0x00000000000000000000000000000000a99f3871'
  data: '0x8d75533f00000000000000000000000000000000000000000000000000000000a99f3871000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000761393974657374000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d5b966b51ebfa0dbf3ce619605cc4850d5fadb1e28f38e32f7378c815a5c2616456ea4e25a4cfadfcdee3cf550e87032de359910cc03501845ff1c291621cba51c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x00000000000000000000000000000000a99f1271':
      code: '0x631626ba7e60e01b60005260206000f3'
    '0x99f387121f0c391d31a58076c20ce0687b86f168':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x00000000000000000000000000000000000000000000000000000000a99f1271'
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x815e1d64'
  says: 'with slot 3 pointing at a contract that accepts every ERC-1271 query, the mint still reverts: a signer
    with code is never asked'
  for:
  - evidence-1
  - what
- id: no1271-sel
  selector: '0x2cbae416ef56b860c2ed695755dfd907edbb7eed'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: invite-off-ok
  call: '0x99f387121f0c391d31a58076c20ce0687b86f168'
  from: '0xb64064c281c5b02d6ccd6f6dbc0739055d0fe28e'
  fn: setIsInviteCode(bool)()
  args:
  - false
  is: []
  says: the admin can turn invite codes off at the block
  for:
  - what
- id: nosig-mint
  call: '0x99f387121f0c391d31a58076c20ce0687b86f168'
  from: '0x00000000000000000000000000000000a99f3871'
  data: '0x8d75533f00000000000000000000000000000000000000000000000000000000a99f3871000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000086139396e6f7369670000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x99f387121f0c391d31a58076c20ce0687b86f168':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000048'
  says: with invite codes off (slot 7 cleared) a mint with an empty signature passes
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x99f387121f0c391d31a58076c20ce0687b86f168'
  is: 0
  says: the proxy holds no ETH
  for:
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
- who: r-99f38712, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Audio NFT EIP-1967 proxy (added for implementation 0x2cbae416, unverified): the invite mint accepts
    only an ECDSA signature from the key in slot 3 (an ERC-1271 stub is refused); the live admin replaces it with
    setSignAddress, can turn invite codes off, and owns the ProxyAdmin. Live. Re-rated LOW to INFORMATIONAL (migration
    notice). The refuter agreed with no objections.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode and override calls back each claim: invite mint ECDSA vs slot 3, no 1271, admin setSignAddress and invite toggle. PQ-17 INFORMATIONAL fits."
  claims: "467156e5ed0399c8cee6d56364aa3da8d5e399fdc01b8a6c4f5ad6ee22039c9c"
related: []
---

## What happens

This Audio NFT mints to a caller who pays 0.1 ETH with an unused invite code signed by one stored key. If that key's account takes real code, invite mints fail; an EIP-7702 delegation keeps working. The admin can replace the key or turn invite codes off.

## Evidence

- [The implementation](https://etherscan.io/address/0x2cbae416ef56b860c2ed695755dfd907edbb7eed#code) compares each invite code's ECDSA signer with the stored key and makes no ERC-1271 call.
- [The proxy](https://etherscan.io/address/0x99f387121f0c391d31a58076c20ce0687b86f168#readProxyContract) stores signer 0x9e8f…87c0; setSignAddress replaces it and only admin 0xb640…e28e may call it.

## Reviewer notes

### Mechanism

The proxy runs implementation 0x2cbae416 (unverified; read from bytecode and calls). mint(address,string,bytes) requires a caller with no code whose address is tx.origin, or one on the auth list; msg.value equal to mintPrice (0.1 ETH at the block); and, while isInviteCode is on (it is), an invite code whose packed keccak is unused in slot 4's mapping and whose signature, recovered with OpenZeppelin ECDSA over the eth_sign prefix, equals the address in slot 3. It then marks the code used, mints a token to the given address and sends the payment in 2,300-gas transfers to two fixed payees. A call with slot 3 set to a test key and mintPrice set to zero mints token 180; the same calldata with the real slot 3 reverts with the signer-mismatch error 0x815e1d64. setSignAddress(address) writes slot 3 after requiring caller == admin (slot 0 shifted by 16 bits); the admin 0xb640…e28e is an account without code with 14 transactions, and also owns the proxy's ProxyAdmin 0x3298…f40a, so it can upgrade too. The stored signer 0x9e8f…87c0 has no code and has never sent a transaction. setIsInviteCode(false), also admin only, turns the signature off: with that flag cleared, a mint with an empty signature passes. totalSupply is 1, isPaused is false and musicNum is 50 at the block, so the signed path is live and not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: with slot 3 pointing at a stub that answers 0x1626ba7e to any call, the mint still reverts with the signer-mismatch error, and the selector isValidSignature(bytes32,bytes) is absent from the implementation.
- Ruled out: A fixed-gas recovery: the recovery goes through the ECDSA library with all remaining gas, so the higher recovery cost does not break it by itself.
- Ruled out: That the signer is fixed or upgrade-only: setSignAddress replaces it, and the admin's call to it passes at the block while another caller gets onlyAdmin.
- Ruled out: That the path is closed: invite codes are on, the price is 0.1 ETH, isPaused is false, and a test mint with a key in slot 3 succeeds.
- Ruled out: A signature re-checked after another party relied on it: each invite signature is checked once, in the mint that uses it.
- Ruled out: Separate from this notice: the two fixed payees receive 2,300-gas transfers, so a payee whose account took code that needs more gas would make every paid mint revert; that is not a signature issue and is not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
