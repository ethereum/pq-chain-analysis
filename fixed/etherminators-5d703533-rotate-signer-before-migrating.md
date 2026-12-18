---
id: etherminators-5d703533-rotate-signer-before-migrating
format: 2
title: Etherminators presale stops if its signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner can set a new signer, and minting is paused.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5d703533d86de1a55f4ba25b2789848c89723a6b'
  name: Etherminators
  code: verified
  code_url: https://etherscan.io/address/0x5d703533d86de1a55f4ba25b2789848c89723a6b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x936b6542193326d78f39e6b7f7c2a45e4a1e280d'
value:
  usd: 81
  whose: operator
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: Call setSigner with a new key before moving the signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x5d703533d86de1a55f4ba25b2789848c89723a6b'
  file: contracts/Etherminators.sol
  line: 208
  has: return _hash.recover(signature) == _account;
  says: the signature is recovered with ECDSA and compared with the account passed in
  for:
  - evidence-1
  - justification
  - what
- id: presale
  source: '0x5d703533d86de1a55f4ba25b2789848c89723a6b'
  file: contracts/Etherminators.sol
  line: 123
  has: checkHash(_hash, _signature, _SIGNER),
  says: presalePurchase checks the signature against the stored signer
  for:
  - evidence-1
  - what
- id: notpaused
  source: '0x5d703533d86de1a55f4ba25b2789848c89723a6b'
  file: contracts/Etherminators.sol
  line: 121
  has: external payable nonReentrant whenNotPaused
  says: presalePurchase runs only when the contract is not paused
  for:
  - evidence-1
  - what
- id: setsigner
  source: '0x5d703533d86de1a55f4ba25b2789848c89723a6b'
  file: contracts/Etherminators.sol
  lines:
  - 222
  - 224
  has: function setSigner(address _address) external onlyOwner {
  says: the owner replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: unpause
  source: '0x5d703533d86de1a55f4ba25b2789848c89723a6b'
  file: contracts/Etherminators.sol
  lines:
  - 240
  - 242
  has: function setPaused(bool _state) external onlyOwner {
  says: the owner can pause and unpause minting
  for:
  - what
- id: purchase
  source: '0x5d703533d86de1a55f4ba25b2789848c89723a6b'
  file: contracts/Etherminators.sol
  lines:
  - 96
  - 115
  has: require(!isPresale, "Presale only.");
  says: the public purchase mints without a signature when the presale flag is off
  for:
  - what
- id: cap
  source: '0x5d703533d86de1a55f4ba25b2789848c89723a6b'
  file: contracts/Etherminators.sol
  lines:
  - 142
  - 145
  has: _quantity + _owners.length <= PUBLIC_SUPPLY,
  says: sale mints are capped at PUBLIC_SUPPLY
  for:
  - what
- id: withdraw
  source: '0x5d703533d86de1a55f4ba25b2789848c89723a6b'
  file: contracts/Etherminators.sol
  lines:
  - 280
  - 284
  has: release(payable(payees[i]));
  says: the ETH the contract holds is paid out to the team's payees
  for:
  - whose
- id: signer
  storage: '0x5d703533d86de1a55f4ba25b2789848c89723a6b'
  slot: '0x18'
  is: '0x000000000000000000000000936b6542193326d78f39e6b7f7c2a45e4a1e280d'
  says: the stored signer _SIGNER is the owner's account
  for:
  - action
  - what
- id: owner
  call: '0x5d703533d86de1a55f4ba25b2789848c89723a6b'
  fn: owner()(address)
  is: '0x936b6542193326d78f39e6b7f7c2a45e4a1e280d'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x936b6542193326d78f39e6b7f7c2a45e4a1e280d'
  is: empty
  says: the owner and signer is an account without code
  for:
  - evidence-2
- id: paused
  call: '0x5d703533d86de1a55f4ba25b2789848c89723a6b'
  fn: paused()(bool)
  is: true
  says: minting is paused at the block
  for:
  - justification
  - what
- id: presaleflag
  call: '0x5d703533d86de1a55f4ba25b2789848c89723a6b'
  fn: isPresale()(bool)
  is: false
  says: the presale flag is off, so the public purchase is open once unpaused
  for:
  - what
- id: supply
  call: '0x5d703533d86de1a55f4ba25b2789848c89723a6b'
  fn: PUBLIC_SUPPLY()(uint128)
  is: 6904
  says: the sale cap is 6,904 tokens
  for:
  - what
- id: minted
  storage: '0x5d703533d86de1a55f4ba25b2789848c89723a6b'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000001023'
  says: _owners.length is 4,131, so 2,773 sale tokens are left
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5d703533, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Etherminators 0x5d703533: presalePurchase checks each ECDSA signature against _SIGNER (slot 0x18),
    which is the owner''s own account (no code, 420 transactions), replaceable with setSigner; no ERC-1271. INFORMATIONAL
    PQ-17 migration notice. Minting is paused at the block; only the owner can lift it (setPaused); presalePurchase
    never reads isPresale. 4,131 of 6,904 minted (slot 2 and totalSupply agree). Holds 0.045 ETH for the team''s
    payees. Refuter agreed; no corrections.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkHash (Etherminators.sol:208) compares ECDSA recover with _SIGNER (slot 0x18 = owner EOA), setSigner (222-224) rotates it; paused()=true and setPaused stated: dormant"
  claims: "ee3642f2a40d18f1c0954faaff2bff5dd23bc5491f86884187970d0df2681354"
related: []
---

## What happens

Presale mints need an ECDSA signature from a stored signer, today the owner's account. Minting is paused, 2,773 of 6,904 tokens left; the owner can unpause it, and the public sale then needs none. If the signer's account takes real code, presale signatures fail until the owner sets a new signer.

## Evidence

- [presalePurchase](https://etherscan.io/address/0x5d703533d86de1a55f4ba25b2789848c89723a6b#code) recovers the signature with ECDSA, compares it with the stored signer and runs only when not paused.
- [setSigner](https://etherscan.io/address/0x5d703533d86de1a55f4ba25b2789848c89723a6b#code) lets the [owner](https://etherscan.io/address/0x936b6542193326d78f39e6b7f7c2a45e4a1e280d), an account without code, replace the signer.

## Reviewer notes

### Mechanism

presalePurchase (Etherminators.sol lines 117-133, whenNotPaused) calls checkHash (199-209): the hash must equal the eth-signed hash of this address and msg.sender, and ECDSA recover of the signature must equal _SIGNER (storage slot 24, the owner 0x936b...280d). It then enforces the per-wallet presale limit (5, settable by setPresaleLimit) and _mint, which caps _owners.length (4,131) at PUBLIC_SUPPLY (6,904, no setter). The isPresale flag is not checked by presalePurchase. setSigner (222-224, onlyOwner, msg.sender) replaces _SIGNER. setPaused (240-242, onlyOwner) lifts the pause. purchase (96-115) mints without a signature when not paused and isPresale is false, which it is at the block; gift (228-238, onlyOwner) mints without payment or signature. A signer that takes real code makes recover return nothing, so presale buyers are refused; the owner can still call setSigner directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: checkHash has none (lines 199-209).
- Ruled out: a fixed gas amount: the recovery uses OpenZeppelin's ECDSA.recover, a plain Solidity ecrecover.
- Ruled out: executeMetaTransaction (NativeMetaTransaction.sol 90-106) recovers the user named in the call; that is the user's own signed shortcut, a separate issue, and users can call the functions directly.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
