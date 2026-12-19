---
id: cryptohubairdropupgradable-ddaa5e6c-rotate-signer-before-migrating
format: 2
title: New CryptoHub airdrops stop if their admin signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until an admin key moves to real code; the owner multisig can add a new admin key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xddaa5e6c5657c5070234187679109730369c6f03'
  name: CryptoHubAirDropUpgradable
  code: verified
  code_url: https://etherscan.io/address/0xd6a457bb9ddbcb428b7553db1da3f9db6585872b#code
  proxy_of: '0xd6a457bb9ddbcb428b7553db1da3f9db6585872b'
  copies: 1
  upgradeable: 'yes'
  admin: '0xdd48fa33ab3e6a094b1ca89c1578b9ca96d0e563'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new admin key with addAdmin from the owner multisig, and remove the old one, before an admin's account
  moves to real code.
evidence_level: source
checks:
- id: addroot
  source: '0xd6a457bb9ddbcb428b7553db1da3f9db6585872b'
  file: CryptoHubAirDropUpgradable.sol
  line: 2542
  has: _verifySignature(_airdrop, _signature);
  says: addRoot checks the airdrop's signature first
  for:
  - what
- id: ecdsa
  source: '0xd6a457bb9ddbcb428b7553db1da3f9db6585872b'
  file: CryptoHubAirDropUpgradable.sol
  line: 2324
  has: return ecrecover(_hash, _v, _r, _s);
  says: the signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: isadmin
  source: '0xd6a457bb9ddbcb428b7553db1da3f9db6585872b'
  file: CryptoHubAirDropUpgradable.sol
  line: 2805
  has: 'require(isAdmin(signer), "CryptoHubAirDrop: invalid signature");'
  says: the recovered address must be an admin
  for:
  - evidence-1
  - justification
  - what
- id: addadmin
  source: '0xd6a457bb9ddbcb428b7553db1da3f9db6585872b'
  file: CryptoHubAirDropUpgradable.sol
  line: 1843
  has: function addAdmin(address _admin) external onlyOwner {
  says: the owner can add an admin key
  for:
  - action
  - evidence-2
  - justification
- id: removeadmin
  source: '0xd6a457bb9ddbcb428b7553db1da3f9db6585872b'
  file: CryptoHubAirDropUpgradable.sol
  line: 1847
  has: function removeAdmin(address _admin) external onlyOwner {
  says: the owner can remove an admin key
  for:
  - action
  - evidence-2
- id: pull
  source: '0xd6a457bb9ddbcb428b7553db1da3f9db6585872b'
  file: CryptoHubAirDropUpgradable.sol
  line: 2585
  has: IERC20(_airdrop.asset).safeTransferFrom(
  says: an airdrop's tokens come from the user who creates it
  for:
  - whose
- id: owner
  call: '0xddaa5e6c5657c5070234187679109730369c6f03'
  fn: owner()(address)
  is: '0xdd48fa33ab3e6a094b1ca89c1578b9ca96d0e563'
  says: the owner that can add and remove admins
  for:
  - action
  - evidence-2
  - justification
- id: safe-threshold
  call: '0xdd48fa33ab3e6a094b1ca89c1578b9ca96d0e563'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a multisig that needs two signatures
  for:
  - action
  - evidence-2
  - justification
- id: safe-nonce
  call: '0xdd48fa33ab3e6a094b1ca89c1578b9ca96d0e563'
  fn: nonce()(uint256)
  is: 64
  says: the owner multisig has executed 64 transactions, so it is in use
  for:
  - action
  - evidence-2
  - justification
- id: admin
  call: '0xddaa5e6c5657c5070234187679109730369c6f03'
  fn: isAdmin(address)(bool)
  args:
  - '0x330e7a0157bb93b03c21d3b59511a855322a7ffa'
  is: true
  says: 0x330e...7ffa is an admin
  for:
  - what
- id: admin-eoa
  code: '0x330e7a0157bb93b03c21d3b59511a855322a7ffa'
  is: empty
  says: that admin key has no code
  for:
  - what
- id: admin-nonce
  nonce: '0x330e7a0157bb93b03c21d3b59511a855322a7ffa'
  is: 230
  says: that admin key has sent 230 transactions, a live key
  for:
  - what
- id: fee
  call: '0xddaa5e6c5657c5070234187679109730369c6f03'
  fn: fees(uint256,address)(uint256)
  args:
  - 0
  - '0x0000000000000000000000000000000000000000'
  is: 6000000000000000
  says: the ETH fee for platform 0 is set, so addRoot's fee check passes
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xddaa5e6c5657c5070234187679109730369c6f03'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ddaa5e6c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: CryptoHub airdrop proxy (verified): addRoot creates an airdrop only with an admin''s ECDSA signature
    (plain ecrecover, no pause, fee 0.006 ETH, open); the owner, a live 2-of-2 Safe 1.3.0 (64 txs), can replace
    admins with addAdmin/removeAdmin: moved to rotate-signer-before-migrating. The admin read, 0x330e...7ffa (230
    txs), is the one found; others cannot be listed (no event). Airdrop deposits are users''; /bin/bash held. PQ-17,
    INFORMATIONAL. Refuter agreed; no correction by the reader.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CryptoHub airdrop proxy (verified): addRoot creates an airdrop only with an admin's ECDSA signature (plain ecrecover, no pause, fee 0.006 ETH, open); the owner, a live 2-of-2 Safe 1.3.0 (64 txs), c..."
  claims: "aab9835e76b3c07e9eded066163c68669bc11d3e6edc4531da69b535f897e26c"
related: []
---

## What happens

This airdrop contract lets anyone create a new airdrop only with an admin's ECDSA signature over its terms; fees are set and nothing pauses it. The one admin key read here is a plain account. If it moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xd6a457bb9ddbcb428b7553db1da3f9db6585872b#code) recovers the signer with ecrecover and accepts it only if isAdmin says so.
- [addAdmin and removeAdmin](https://etherscan.io/address/0xd6a457bb9ddbcb428b7553db1da3f9db6585872b#code) let the owner, a 2-of-2 multisig in use, change the admin keys.

## Reviewer notes

### Mechanism

The address is an ERC1967 (UUPS) proxy of CryptoHubAirDropUpgradable. addRoot (line 2535) calls _verifySignature (line 2542): an EIP-712 digest of the AirDrop struct, split into v, r, s and recovered by _recoverSigner with the ecrecover builtin (line 2324), then require(isAdmin(signer)) (line 2805). isAdmin is _admins[signer] or signer == owner() (line 1856). The owner is a Safe 1.3.0 proxy (2 of 2 owners, 64 transactions executed), whose own address never comes out of ecrecover, so in practice the signers are the _admins keys. addAdmin and removeAdmin (lines 1843, 1847) are onlyOwner and check msg.sender, so the Safe can replace admin keys at any time. At the block 0x330e...7ffa is an admin, an account without code that has sent 230 transactions; fees(0, ETH) is 0.006 ETH, so the fee check (fee > 0) passes, and the contract has no pause. claimDrop, recoverExpiredDrop and cancelDrop use no signature (a Merkle proof, a timeout, an admin call). Under EIP-8151 an admin whose account has real code recovers as nothing, isAdmin(0) is false, and addRoot reverts until the owner adds another key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only (the row's old root issue): the signer set is the _admins mapping, which the owner changes with addAdmin and removeAdmin (lines 1843-1849); an upgrade is not the only way.
- Ruled out: an ERC-1271 or code-size path for admins with code: _verifySignature has none (lines 2786-2806).
- Ruled out: a rated re-check of others' reliance: the signature is checked in the same addRoot call that uses it; claims use a Merkle proof, not a signature.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover builtin (line 2324), which forwards the remaining gas.
- Ruled out: path closed: at the block the owner multisig is live (nonce 64), an admin key is set and live, and the ETH fee for platform 0 is set.
- Ruled out: other admins: addAdmin emits no event and _admins is private, so admins other than 0x330e...7ffa cannot be listed from state; the other Safe owner 0x3c8a...2010 reads isAdmin false.
- Ruled out: copies: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
