---
id: ticketmanager-80ba159a-signer-upgrade-only
format: 2
title: Omnuum ticket minting stops if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the Omnuum signer's account takes real code; minters cannot make it vouch, so an upgrade
  must replace it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80ba159a1d187a4c4f8722f1262316aa3976eec0'
  name: TicketManager
  project: omnuum
  code: verified
  code_url: https://etherscan.io/address/0x80ba159a1d187a4c4f8722f1262316aa3976eec0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Replace the Omnuum collection signer through a new implementation behind its beacon before that signer's
  account takes real code.
evidence_level: source
checks:
- id: compare
  source: '0x80ba159a1d187a4c4f8722f1262316aa3976eec0'
  file: contracts/V1/TicketManager.sol
  line: 92
  has: require(_signer == recoverSigner(_ticket), 'VR1');
  says: the recovered ticket signer must equal the signer passed to the call
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x80ba159a1d187a4c4f8722f1262316aa3976eec0'
  file: contracts/V1/TicketManager.sol
  line: 108
  has: return ECDSA.recover(digest, _ticket.signature);
  says: the ticket signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x80ba159a1d187a4c4f8722f1262316aa3976eec0'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover call with no gas amount set
  for:
  - evidence-1
  - what
- id: zero
  source: '0x80ba159a1d187a4c4f8722f1262316aa3976eec0'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 171
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is an invalid signature and reverts
  for:
  - justification
  - what
- id: useticket
  source: '0x80ba159a1d187a4c4f8722f1262316aa3976eec0'
  file: contracts/V1/TicketManager.sol
  lines:
  - 63
  - 73
  has: verify(_signer, msg.sender, _minter, _quantity, _ticket);
  says: useTicket checks the caller's signer argument and records the caller as the collection
  for:
  - evidence-1
  - what
- id: nft-pass
  source: '0x89f0ee31c8256841ea06e4dbde24f72acc1e605c'
  file: contracts/V1/OmnuumNFT721.sol
  line: 155
  has: TicketManager(caManager.getContract('TICKET')).useTicket(omnuumSigner, msg.sender, _quantity, _ticket);
  says: the Omnuum collection passes its stored omnuumSigner to this contract's useTicket
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nft-init
  source: '0x89f0ee31c8256841ea06e4dbde24f72acc1e605c'
  file: contracts/V1/OmnuumNFT721.sol
  line: 91
  has: omnuumSigner = _omnuumSigner;
  says: the collection sets its signer in initialize
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nft-initializer
  source: '0x89f0ee31c8256841ea06e4dbde24f72acc1e605c'
  file: contracts/V1/OmnuumNFT721.sol
  line: 80
  has: public initializer {
  says: the signer is set in a one-time initializer
  for:
  - action
  - justification
  - what
- id: nft-decl
  source: '0x89f0ee31c8256841ea06e4dbde24f72acc1e605c'
  file: contracts/V1/OmnuumNFT721.sol
  line: 48
  has: address private omnuumSigner;
  says: the signer is stored in the collection's storage
  for:
  - evidence-2
- id: nft-storage
  storage: '0x89ad91225dc5415100af0155b7bf99e4c76d43df'
  slot: '0x00000000000000000000000000000000000000000000000000000000000000fe'
  is: '0x000000000000000100000d0581876853baef4001b844b11df010e9647b7c9a2b'
  says: collection slot 254 holds the stored signer in its low 20 bytes
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nft-inited
  storage: '0x89ad91225dc5415100af0155b7bf99e4c76d43df'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the collection initializer has already run
  for:
  - action
  - what
- id: nft-beacon
  storage: '0x89ad91225dc5415100af0155b7bf99e4c76d43df'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0x000000000000000000000000d4d7fd222ccc3b574cd6ca7df632df1db09ad388'
  says: the collection is a beacon proxy pointing at beacon 0xd4d7...9388
  for:
  - action
  - evidence-2
  - what
- id: ticket-reg
  call: '0xd52f874978c3b86ef4a8dc5e03adaa4f3c81b8ab'
  fn: getContract(string)(address)
  args:
  - TICKET
  is: '0x80ba159a1d187a4c4f8722f1262316aa3976eec0'
  says: the Omnuum manager returns this address for TICKET
  for:
  - what
- id: beacon-owner
  call: '0xd4d7fd222ccc3b574cd6ca7df632df1db09ad388'
  fn: owner()(address)
  is: '0x84803bbd4269f596d94e88fa4e697b21c39370d2'
  says: the beacon owner at the block is 0x8480...70d2
  for:
  - action
  - evidence-2
  - justification
  - what
- id: beacon-upgrade
  source: '0xd4d7fd222ccc3b574cd6ca7df632df1db09ad388'
  file: UpgradeableBeacon.sol
  line: 765
  has: function upgradeTo(address newImplementation) public virtual onlyOwner {
  says: the beacon owner can point collections at a new implementation
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x84803bbd4269f596d94e88fa4e697b21c39370d2'
  is: 37
  says: the beacon owner has sent 37 transactions
  for:
  - action
  - what
- id: owner-eoa
  code: '0x84803bbd4269f596d94e88fa4e697b21c39370d2'
  is: empty
  says: the beacon owner is an externally owned account
  for:
  - action
- id: signer-eoa
  code: '0x81876853baef4001b844b11df010e9647b7c9a2b'
  is: empty
  says: the stored signer has no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0x81876853baef4001b844b11df010e9647b7c9a2b'
  is: 0
  says: the stored signer's transaction count is 0
  for:
  - notes
- id: eip1967-impl
  storage: '0x80ba159a1d187a4c4f8722f1262316aa3976eec0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: EIP-1967 implementation slot is zero
  for:
  - upgradeable
- id: eip1967-beacon
  storage: '0x80ba159a1d187a4c4f8722f1262316aa3976eec0'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: EIP-1967 beacon slot is zero
  for:
  - upgradeable
- id: eip1967-admin
  storage: '0x80ba159a1d187a4c4f8722f1262316aa3976eec0'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: EIP-1967 admin slot is zero
  for:
  - upgradeable
- id: mint-tx
  tx: '0xd7fd37b02ee0ccbe8af064ce804da8169e7040bdcb137eaefc2cc91369d2d11f'
  to: '0x89ad91225dc5415100af0155b7bf99e4c76d43df'
  ok: true
  says: a ticket mint through the collection succeeded
  for:
  - evidence-3
- id: mint-log
  logs: '0x80ba159a1d187a4c4f8722f1262316aa3976eec0'
  topic: '0x524ff73e2243838b2e4413c1e8d7e63700f53b159dc058e6f1d38eff0ee8e1df'
  from: 17087297
  to: 17087297
  count: 1
  says: this contract emitted TicketMint in that block
  for:
  - evidence-3
- id: verify-ok
  call: '0x80ba159a1d187a4c4f8722f1262316aa3976eec0'
  fn: verify(address,address,address,uint32,(address,address,uint256,uint32,uint256,bytes))()
  args:
  - '0x81876853baef4001b844b11df010e9647b7c9a2b'
  - '0x89ad91225dc5415100af0155b7bf99e4c76d43df'
  - '0x979Da38c2a967A50b4CD7F6e2312e966E7B633c3'
  - 3
  - - '0x979Da38c2a967A50b4CD7F6e2312e966E7B633c3'
    - '0x89ad91225dc5415100af0155b7bf99e4c76d43df'
    - 500000000000000
    - 3
    - 993
    - '0x7c3815644383ca8db13bc9f047e79203c4dc13bfaf640e975aff3b950acb2791688957f80fa39fafc7dc1917c477c502cbbc09209478b5b73d5c828cf4a858ac1c'
  at: 17087296
  is: ''
  says: the ticket verifies with signer 0x8187...9a2b at block 17087296
  for:
  - evidence-2
- id: verify-bad
  call: '0x80ba159a1d187a4c4f8722f1262316aa3976eec0'
  fn: verify(address,address,address,uint32,(address,address,uint256,uint32,uint256,bytes))()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x89ad91225dc5415100af0155b7bf99e4c76d43df'
  - '0x979Da38c2a967A50b4CD7F6e2312e966E7B633c3'
  - 3
  - - '0x979Da38c2a967A50b4CD7F6e2312e966E7B633c3'
    - '0x89ad91225dc5415100af0155b7bf99e4c76d43df'
    - 500000000000000
    - 3
    - 993
    - '0x7c3815644383ca8db13bc9f047e79203c4dc13bfaf640e975aff3b950acb2791688957f80fa39fafc7dc1917c477c502cbbc09209478b5b73d5c828cf4a858ac1c'
  at: 17087297
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000035652310000000000000000000000000000000000000000000000000000000000'
  says: a different signer is rejected with VR1
  for:
  - evidence-1
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: amended EIP-8151 returns nothing for an account with real code and lets it vouch from its own code
  for:
  - justification
  - what
- id: team
  source: '0x80ba159a1d187a4c4f8722f1262316aa3976eec0'
  file: contracts/V1/TicketManager.sol
  line: 9
  has: '@author Omnuum Dev Team'
  says: the verified source names Omnuum Dev Team
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-80ba159a, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-179, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TicketManager (verified source, not a proxy, no upgrade; project omnuum): useTicket calls verify
    with the caller''s signer argument (TicketManager.sol 63-73); verify requires block.timestamp <= endDates and
    _signer == recoverSigner(_ticket) (lines 89, 92), where recoverSigner builds the EIP-712 Ticket digest and calls
    ECDSA.recover (line 108), whose tryRecover returns InvalidSignature when ecrecover gives address(0) (ECDSA.sol
    169-172). The Omnuum collection 0x89ad9122 (beacon proxy, beacon 0xd4d7fd22, implementation 0x89f0ee31 verified)
    passes its stored omnuumSigner 0x81876853 (slot 254, set only in the one-time initialize; the proxy is initialized)
    to useTicket. If that signer''s account takes real code, recovery returns nothing, minters cannot make the signer''s
    account vouch (unfixed: third-party), and minting stops until the collection''s beacon owner 0x84803bbd (EOA,
    nonce 37) upgrades the implementation. No gas amount fixed; a 2023 mint tx shows past use. PQ-17 INFORMATIONAL,
    impact liveness, confirmed (source). Refuter agreed with no objection; no correction.'
- who: "reader-179"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,438,999: useTicket recovers the ticket signer with ECDSA and compares it to the collection's stored signer, and the beacon owner can upgrade the collection."
  claims: "1a3a68a76439dcba7a6152e386e9b43fffa14c834f0811b9c0f2abc991904a43"
related: []
---

## What happens

Omnuum ticket checks recover the ticket signer with ECDSA and require it to equal the stored signer the collection passes, an EOA. If that account takes real code, recovery returns nothing; no gas limit is set, minters cannot make it vouch, and minting stops until an upgrade replaces the signer.

## Evidence

- The [verified source](https://etherscan.io/address/0x80ba159a1d187a4c4f8722f1262316aa3976eec0#code) recovers the ticket signer with ECDSA and requires it to equal the signer the caller passes.
- The [Omnuum collection code](https://etherscan.io/address/0x89f0ee31c8256841ea06e4dbde24f72acc1e605c#code) passes its stored signer, set at initialization; its beacon owner can upgrade the collection.
- A [2023 ticket mint](https://etherscan.io/tx/0xd7fd37b02ee0ccbe8af064ce804da8169e7040bdcb137eaefc2cc91369d2d11f) called this contract through that collection and emitted TicketMint.

## Reviewer notes

### Mechanism

TicketManager.useTicket(_signer, _minter, _quantity, _ticket) calls verify with _nft = msg.sender (TicketManager.sol lines 63-73). verify requires block.timestamp <= endDates[_nft][groupId] (line 89) and _signer == recoverSigner(_ticket) (line 92). recoverSigner builds the EIP-712 Ticket digest and calls ECDSA.recover (line 108); ECDSA.tryRecover calls ecrecover and returns InvalidSignature when it gives address(0) (ECDSA.sol lines 169-172), so verify reverts once the signer's account has real code, unless that account vouches in the same transaction, which the minter cannot make it do. The Omnuum collection at 0x89ad9122...43df is a beacon proxy (slot 0xa3f0ad... points to beacon 0xd4d7fd22...9388) whose implementation 0x89f0ee31...605c calls useTicket(omnuumSigner, msg.sender, _quantity, _ticket) (OmnuumNFT721.sol line 155). omnuumSigner is set only in initialize (line 91, a one-time initializer; the proxy's slot 0 is 1); its value is 0x81876853...9a2b in the low 20 bytes of slot 254. The beacon's upgradeTo is onlyOwner (UpgradeableBeacon.sol line 765); owner() is 0x84803bbd...70d2, an EOA with nonce 37. The Omnuum manager 0xd52f8749...b8ab returns this address for TICKET.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: verify compares only the ECDSA recovery (TicketManager.sol line 92; ECDSA.sol line 169).
- Ruled out: No other function writes the collection's omnuumSigner: the verified OmnuumNFT721 source assigns it only in initialize (line 91), and the proxy's slot 0 is 1, so that initializer has run.
- Ruled out: The signer is not fixed in immutable code: the collection is a beacon proxy, and the beacon owner (0x84803bbd...70d2, an EOA with nonce 37) can upgrade the implementation (UpgradeableBeacon.sol line 765).
- Ruled out: The stored signer 0x81876853...9a2b is an EOA with no code and nonce 0 at the block, so the check passes today; the fault needs that account to take real code.
- Ruled out: This address is not a proxy and has no upgrade path: its EIP-1967 implementation, beacon and admin slots are zero; the signer belongs to the calling collection, not to this contract's storage.
- Ruled out: The sample ticket mint 0xd7fd37b0...2d11f also calls SenderVerifier.verify with the same signer; it is cited only as past use of this contract, not as a failure replay.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
