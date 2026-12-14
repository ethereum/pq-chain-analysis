---
id: zhartarentingcontract-5a9168bd-rotate-signer-before-migrating
format: 2
title: Zharta rentals stop if an owner's or the admin's account takes real code
status: candidate
severity: INFORMATIONAL
justification: It works until a signer's account takes real code; the admin can rotate its key and owners can move
  rentals first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5a9168bd70d260ef39d9cdd3bc76385ef260c01c'
  name: ZhartaRentingContract
  project: zharta
  code: verified
  code_url: https://etherscan.io/address/0x5a9168bd70d260ef39d9cdd3bc76385ef260c01c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5723759d679662cf931d686f129e3296d9545190'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Rotate the admin key with propose_admin before its account takes real code, and tell owners to move rentals
  to fresh keys before theirs.
evidence_level: source
checks:
- id: is-contract
  code: '0x5a9168bd70d260ef39d9cdd3bc76385ef260c01c'
  is: contract
  bytes: 24481
  says: this address holds the 24,481-byte renting contract the study scanned
  for:
  - notes
- id: no-proxy
  storage: '0x5a9168bd70d260ef39d9cdd3bc76385ef260c01c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the implementation slot is empty: this address is not a proxy, its code and state are its own'
  for:
  - notes
- id: admin-call
  call: '0x5a9168bd70d260ef39d9cdd3bc76385ef260c01c'
  fn: protocol_admin()(address)
  is: '0x5723759d679662cf931d686f129e3296d9545190'
  says: the stored admin whose co-signature every listing needs
  for:
  - action
  - admin
  - evidence-2
- id: admin-key
  code: '0x5723759d679662cf931d686f129e3296d9545190'
  is: empty
  says: the admin key's account holds no code at the block, so it can still take some
  for:
  - evidence-2
- id: admin-key-nonce
  nonce: '0x5723759d679662cf931d686f129e3296d9545190'
  is: 1442
  says: 'the admin key has sent 1,442 transactions by the block: a live key'
  for:
  - evidence-2
  - justification
  - what
- id: paused-call
  call: '0x5a9168bd70d260ef39d9cdd3bc76385ef260c01c'
  fn: paused()(bool)
  is: true
  says: the market is paused at the block
  for:
  - what
- id: fees-call
  call: '0x5a9168bd70d260ef39d9cdd3bc76385ef260c01c'
  fn: protocol_fees_amount()(uint256)
  is: 0
  says: no protocol fees are accrued, so the APE held is not fees
  for:
  - notes
- id: ape-balance
  call: '0x4d224452801aced8b2f0aebe155379bb5d594381'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5a9168bd70d260ef39d9cdd3bc76385ef260c01c'
  is: 6246733333333333333
  says: the 6.25 APE the tool valued stands here
  for:
  - notes
- id: owner-rec
  source: '0x5a9168bd70d260ef39d9cdd3bc76385ef260c01c'
  file: ZhartaRentingContract.vy
  lines:
  - 1241
  - 1255
  has: ) == owner
  says: the listing's owner signature is recovered with ECDSA and compared with the owner passed in
  for:
  - evidence-1
  - what
- id: admin-rec
  source: '0x5a9168bd70d260ef39d9cdd3bc76385ef260c01c'
  file: ZhartaRentingContract.vy
  lines:
  - 1259
  - 1272
  has: ) == self.protocol_admin
  says: the co-signature is recovered with ECDSA and compared with the stored protocol admin
  for:
  - evidence-1
  - what
- id: state-hash
  source: '0x5a9168bd70d260ef39d9cdd3bc76385ef260c01c'
  file: ZhartaRentingContract.vy
  lines:
  - 1132
  - 1134
  has: self.rental_states[context.token_id] == self._state_hash(context.token_id, context.nft_owner, context.active_rental)
  says: the owner a signature must match is bound to the stored rental state, not to an arbitrary argument
  for:
  - evidence-1
  - what
- id: deposit-owner
  source: '0x5a9168bd70d260ef39d9cdd3bc76385ef260c01c'
  file: ZhartaRentingContract.vy
  line: 432
  has: self._store_token_state(token_id, msg.sender, empty(Rental))
  says: the recorded owner is the address that deposited the NFT
  for:
  - notes
- id: listing-checks
  source: '0x5a9168bd70d260ef39d9cdd3bc76385ef260c01c'
  file: ZhartaRentingContract.vy
  lines:
  - 1227
  - 1231
  has: assert self._is_listing_signed_by_admin(signed_listing, signature_timestamp), "invalid admin signature"
  says: both signatures and the timestamp window are asserted every time a listing is used
  for:
  - evidence-1
  - what
- id: window
  source: '0x5a9168bd70d260ef39d9cdd3bc76385ef260c01c'
  file: ZhartaRentingContract.vy
  line: 257
  has: 'LISTINGS_SIGNATURE_VALID_PERIOD: constant(uint256) = 120'
  says: the admin co-signature is accepted only within 120 seconds of its timestamp
  for:
  - evidence-3
- id: pause-guard
  source: '0x5a9168bd70d260ef39d9cdd3bc76385ef260c01c'
  file: ZhartaRentingContract.vy
  line: 493
  has: self._check_not_paused()
  says: starting a rental is refused while paused
  for:
  - what
- id: unpause
  source: '0x5a9168bd70d260ef39d9cdd3bc76385ef260c01c'
  file: ZhartaRentingContract.vy
  lines:
  - 997
  - 1001
  has: self.paused = paused
  says: the admin can lift the pause by direct call
  for:
  - what
- id: rental-attempt
  call: '0x5a9168bd70d260ef39d9cdd3bc76385ef260c01c'
  data: '0x023c67b1000000000000000000000000000000000000000000000000000000000000006000000000000000000000000067b3cd01f71fed63016b996f0276ec5f17ea1170000000000000000000000000000000000000000000000000000000006ae7771500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000014e2000000000000000000000000050a129f43fd816f678047717f7d94e98ed86c3b400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014e2000000000000000000000000000000000000000000000000000038d7ea4c680000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000270f0000000000000000000000000000000000000000000000000000000067323ac0000000000000000000000000000000000000000000000000000000000000001b279c26f8ac6a7940d0ec3ba68d20d9276efa3646f2952e601f329bf186eb9f9638f8fc1813c5344a376f5ebd9f45ac008357e2274a89e5a0e8b2db92816b05e8000000000000000000000000000000000000000000000000000000000000001c118fdbf10767aed49e5a0d9df6dfc72e45b6f6e81e2b95f25eb56130377fd8610ee30e60317491d6785f269fb4b8109326763c8402d958ac73841f6575ec02550000000000000000000000000000000000000000000000000000000000000018'
  from: '0x67b3cd01f71fed63016b996f0276ec5f17ea1170'
  reverts_with: paused
  says: 'replaying a renter''s real rental attempt at the block reverts with ''paused'': attempts still arrive and
    the pause refuses them'
  for:
  - notes
- id: tx-pause
  tx: '0x50e5936e410f25d32dc74ace23c9f721110603df0682c624cacd5bf676e7a757'
  to: '0x5a9168bd70d260ef39d9cdd3bc76385ef260c01c'
  ok: true
  says: the admin's set_paused call that paused the market succeeded
  for:
  - notes
- id: tx-withdraw
  tx: '0xa0562d21cb19eedd40d45877d6d34e3c449e25596fd3535e07c73a81c274d7e0'
  to: '0x5a9168bd70d260ef39d9cdd3bc76385ef260c01c'
  ok: true
  says: 'an owner withdrew NFTs here by direct call after the pause: owners'' paths still work'
  for:
  - notes
- id: claim-direct
  source: '0x5a9168bd70d260ef39d9cdd3bc76385ef260c01c'
  file: ZhartaRentingContract.vy
  lines:
  - 890
  - 895
  has: assert payment_token.transfer(msg.sender, rewards_to_claim), "transfer failed"
  says: rewards are paid to the caller's own address by direct call, with no signature
  for:
  - notes
- id: withdraw-direct
  source: '0x5a9168bd70d260ef39d9cdd3bc76385ef260c01c'
  file: ZhartaRentingContract.vy
  line: 733
  has: vault.withdraw(token_context.token_id, msg.sender)
  says: a direct call returns the NFT from its vault to its owner
  for:
  - notes
- id: revoke-direct
  source: '0x5a9168bd70d260ef39d9cdd3bc76385ef260c01c'
  file: ZhartaRentingContract.vy
  lines:
  - 473
  - 477
  has: self.listing_revocations[token_context.token_id] = block.timestamp
  says: the owner can revoke a listing by direct call at any time, without migrating
  for:
  - notes
- id: rotate-owner
  source: '0x5a9168bd70d260ef39d9cdd3bc76385ef260c01c'
  file: ZhartaRentingContract.vy
  lines:
  - 932
  - 935
  has: self._store_token_state(token_context.token_id, msg.sender, token_context.active_rental)
  says: the holder of a rental's receipt token re-records the rental under its own address, replacing the stored
    owner
  for:
  - action
  - justification
- id: propose-admin
  source: '0x5a9168bd70d260ef39d9cdd3bc76385ef260c01c'
  file: ZhartaRentingContract.vy
  lines:
  - 1027
  - 1031
  has: self.proposed_admin = _address
  says: the current admin names a replacement by direct call
  for:
  - action
  - evidence-2
  - justification
- id: claim-admin
  source: '0x5a9168bd70d260ef39d9cdd3bc76385ef260c01c'
  file: ZhartaRentingContract.vy
  lines:
  - 1042
  - 1045
  has: self.protocol_admin = self.proposed_admin
  says: the proposed admin takes over by direct call
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0x5a9168bd70d260ef39d9cdd3bc76385ef260c01c'
  has: '0x1626ba7e'
  absent: true
  says: 'the final ERC-1271 selector is absent: a signer with code is never asked another way'
  for:
  - evidence-1
  - what
- id: listing-passed
  call: '0x5a9168bd70d260ef39d9cdd3bc76385ef260c01c'
  data: '0x023c67b100000000000000000000000000000000000000000000000000000000000000600000000000000000000000008e38d3d90738199d353c3ed5995fffb95f198b1c00000000000000000000000000000000000000000000000000000000661e3eb600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000016e1d000000000000000000000000758acb41ccca6d8ddc31aeb737951c2026fa1bdb00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016e1d000000000000000000000000000000000000000000000000011c37937e080000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000f000000000000000000000000000000000000000000000000000000000661da00a000000000000000000000000000000000000000000000000000000000000001c625d9be7f3a4e967d7452f87eafdef548ebf1111a7fc0b417ec482191900e54c465ef701187e71cb82cd9bd87feff88f98431aa2afba5657860011ec50ece06f000000000000000000000000000000000000000000000000000000000000001c6a9e1111b28b88d60d3d4306941e24dafe7756b25e13cbfb4e35dd19391de89f61e9ece5f35cb1475ed90e7d11f53ba4a0c057f68cfdf3ab1f2aff4526aacc6e00000000000000000000000000000000000000000000000000000000000000f0'
  from: '0x8e38d3d90738199d353c3ed5995fffb95f198b1c'
  reverts_with: listing expired
  at: 19667036
  says: a real rental attempt passed both signature checks and failed only on the 120-second window
  for:
  - evidence-3
- id: team
  source: '0x5a9168bd70d260ef39d9cdd3bc76385ef260c01c'
  file: ZhartaRentingContract.vy
  line: 5
  has: '@author [Zharta](https://zharta.io/)'
  says: the verified source names its team
  for:
  - project
- id: vault-iface
  source: '0x5a9168bd70d260ef39d9cdd3bc76385ef260c01c'
  file: ZhartaRentingContract.vy
  lines:
  - 17
  - 27
  has: 'def deposit(token_id: uint256, nft_owner: address, delegate: address): nonpayable'
  says: the vaults hold the NFTs and take addresses, never signatures
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5a9168bd, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Zharta''s renting contract (verified Vyper source): every rental start and extension needs the
    recorded NFT owner''s ECDSA signature plus a protocol-admin co-signature, each matched by raw ecrecover against
    state (no ERC-1271 selector in the runtime code). Re-rated LOW to INFORMATIONAL: PQ-17 migration notice — a
    signer whose account takes real code stops verifying and its rentals stop, while nothing locks: owners keep
    deposit, withdraw, claim and revoke, the admin (a live EOA, 1,442 transactions) can rotate its key, and a rental
    can move to a fresh key through the transferable rental receipt. Dormancy stated: the market is paused at the
    block (a replayed rental reverts ''paused'') and a live admin can reopen it. Card stays a candidate on one open
    question: whose the 6.25 APE held at the block is (accrued fees are 0; unclaimed rewards are only readable from
    rental logs, which this review could not scan). Author and refuter agree; the refuter re-ran both cited replays
    and 8 held attempts; no correction to the draft.'
- who: "reader-88"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both signature paths are plain ecrecover against stored keys (owner 1255, admin 1272), no ERC-1271 branch, the pause is reopenable by the live admin, and the rotation and re-record paths verify; every node check returned as claimed."
  claims: "6721140d74a7e78c477822fdddeac67ee41547ea2f0081c1c1e37c17cbfc59d5"
related: []
---

## What happens

Rentals start or extend only against a listing signed by the recorded owner and co-signed by the stored admin. New starts are paused at the block; the admin can unpause them. A signer whose account takes real code stops verifying and its rentals stop; an EIP-7702 delegation still works.

## Evidence

- Each [listing](https://etherscan.io/address/0x5a9168bd70d260ef39d9cdd3bc76385ef260c01c#code) carries the owner's signature matched against the owner recorded on chain and the admin's co-signature.
- The [stored admin](https://etherscan.io/address/0x5723759d679662cf931d686f129e3296d9545190) is a live account with 1,442 transactions sent and no code; propose_admin then claim_ownership replaces it.
- A real [rental attempt](https://etherscan.io/tx/0xc9c2998069ff9dd16c23b845cda7810a51214a5c12042c6af2fe12ac4be1ff59) passed both signature checks and failed only on its 120-second window.

## Reviewer notes

### Mechanism

start_rentals (493) and extend_rentals (636) take each listing as a signed argument; no function stores a listing. The context's hash must match the stored rental state (1134), which records the owner at deposit (432), so the owner the signature is compared with (1255) is that recorded address. The co-signature is recovered (1260) and compared with self.protocol_admin (1272), replaceable only by propose_admin (1027) then claim_ownership (1045); its timestamp must be within 120 seconds (1231). Both are plain ecrecover calls with no gas limit and no ERC-1271 branch. Under the change an account with real code recovers as nothing, so a signature from such an account fails both comparisons and the whole call reverts, the renter's payment with it; an EIP-7702 delegation still recovers. These still work by direct call: deposit (424), withdraw returns the NFT and pays rewards (733, 746-748), claim (894), close_rentals, revoke_listing (477) and every admin function (997, 1027). A rental's recorded owner can be replaced: the rental receipt token is transferable and its holder re-records the rental under a new address (933-935). The admin key is an account with no code and 1,442 transactions sent; it sent the pause call (1001), which blocks start_rentals, deposit and staking but not extend, close, withdraw or claim.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: the final selector is absent from the runtime code and the source has no signature-type branch.
- Ruled out: A signature another party holds and this contract checks later: the listing is verified in the same call that acts on it, and the owner can revoke it by direct call at any time, so a migrating signer strands nobody.
- Ruled out: A fixed gas amount to the precompile: both recoveries are plain calls with no gas limit and the scan records no constant for this code; no replay of this address is in the study's record.
- Ruled out: The pause closing the path for good: set_paused is a direct call from the live admin, so the signed path can reopen.
- Ruled out: A direct call replacing the signature for the same act: none exists, no function stores a listing; that is why this is a rotation notice, not a lost-shortcut one.
- Ruled out: An unused implementation: the implementation slot is empty and transactions called this address in the days before the block.
- Ruled out: The vaults doing the signature checks: their interface takes addresses only; the recoveries are in this contract's own source.
- Ruled out: The held APE being the operator's: accrued fees are 0, so whose it is is left as a question.

### Questions

- Whose the 6.25 APE held here is: accrued fees are 0 and unclaimed rewards can only be read from the rental logs, which this review cannot read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
