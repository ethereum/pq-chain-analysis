---
id: contract-47fd36fc-signed-shortcut-lost
format: 2
title: FENIX360 holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: 'Only a signed shortcut is lost: a holder whose account takes real code still approves by a direct
  call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x47fd36fc66e796eb69fcfea77f1b92ca2883ca10'
  code: bytecode
  code_url: https://etherscan.io/address/0x47fd36fc66e796eb69fcfea77f1b92ca2883ca10#code
  proxy_of: '0x9215dcdcd0590b7607e49b0626b858be0a796e3d'
  copies: 2
  family: c3f26ef7e4ba6a4fc5db3cb0a1db5d15
  upgradeable: 'yes'
  admin: '0xa962ba6d68d7555692bfdcc82b00090f1694d950'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 43
impact: liveness
action: Use approve instead of permit for any holder account that takes real code, or upgrade permit to ask such
  accounts via ERC-1271.
evidence_level: bytecode
checks:
- id: name
  call: '0x47fd36fc66e796eb69fcfea77f1b92ca2883ca10'
  fn: name()(string)
  args: []
  is: FENIX360
  says: the token is called FENIX360
  for:
  - what
- id: typehash
  bytecode: '0x9215dcdcd0590b7607e49b0626b858be0a796e3d'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the implementation holds the EIP-2612 Permit type hash
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x9215dcdcd0590b7607e49b0626b858be0a796e3d'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0x9215dcdcd0590b7607e49b0626b858be0a796e3d'
  has: 20c13b0b
  absent: true
  says: the implementation has no legacy isValidSignature selector
  for:
  - evidence-1
- id: permit-ok
  call: '0x47fd36fc66e796eb69fcfea77f1b92ca2883ca10'
  data: '0xd505accf000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b4047192a946244cca6b8ab378d9227f6eefdbd36cec2af2e3d9b739269b6a3513b1fd491fe0042d3a6c3c99fa0a1c44912d63c3177cda7d5b6b674e9f62ad2c4'
  is: 0x
  says: a permit signed with ECDSA by a fresh key for its own address passes at the block
  for:
  - evidence-2
  - justification
  - what
- id: permit-wrong
  call: '0x47fd36fc66e796eb69fcfea77f1b92ca2883ca10'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b4047192a946244cca6b8ab378d9227f6eefdbd36cec2af2e3d9b739269b6a3513b1fd491fe0042d3a6c3c99fa0a1c44912d63c3177cda7d5b6b674e9f62ad2c4'
  reverts_with: '0x4b800e460000000000000000000000007ad8b49af4806aca0c8648b34f3d9b22d1b5d72d000000000000000000000000000000000000000000000000000000000000dead'
  says: a permit whose recovered signer differs from the holder reverts with ERC2612InvalidSigner
  for:
  - evidence-2
  - what
- id: approve-ok
  call: '0x47fd36fc66e796eb69fcfea77f1b92ca2883ca10'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x879dda74722382f5b93c92a1279959d99db23903'
  is: 'true'
  says: a holder can approve a spender by a direct call
  for:
  - action
  - justification
  - what
- id: paused
  call: '0x47fd36fc66e796eb69fcfea77f1b92ca2883ca10'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the token is not paused
  for:
  - what
- id: owner
  call: '0x47fd36fc66e796eb69fcfea77f1b92ca2883ca10'
  fn: owner()(address)
  args: []
  is: '0xa962ba6d68d7555692bfdcc82b00090f1694d950'
  says: the owner is 0xa962ba6d
  for:
  - what
- id: owner-live
  nonce: '0xa962ba6d68d7555692bfdcc82b00090f1694d950'
  is: 464
  says: the owner key has sent 464 transactions
  for:
  - notes
- id: upgrade-owner
  call: '0x47fd36fc66e796eb69fcfea77f1b92ca2883ca10'
  data: '0x4f1ef2860000000000000000000000009215dcdcd0590b7607e49b0626b858be0a796e3d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa962ba6d68d7555692bfdcc82b00090f1694d950'
  is: 0x
  says: upgradeToAndCall succeeds from the owner
  for:
  - action
  - what
- id: upgrade-other
  call: '0x47fd36fc66e796eb69fcfea77f1b92ca2883ca10'
  data: '0x4f1ef2860000000000000000000000009215dcdcd0590b7607e49b0626b858be0a796e3d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x879dda74722382f5b93c92a1279959d99db23903'
  reverts_with: '0x118cdaa7000000000000000000000000879dda74722382f5b93c92a1279959d99db23903'
  says: upgradeToAndCall reverts with OwnableUnauthorizedAccount for anyone but the owner
  for:
  - what
- id: supply
  call: '0x47fd36fc66e796eb69fcfea77f1b92ca2883ca10'
  fn: totalSupply()(uint256)
  args: []
  is: '2970000000000000000000000000'
  says: the supply is 2.97 billion tokens
  for:
  - whose
- id: owner-balance
  call: '0x47fd36fc66e796eb69fcfea77f1b92ca2883ca10'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa962ba6d68d7555692bfdcc82b00090f1694d950'
  is: '391660200481140660000000000'
  says: the owner holds about 13% of the supply; the rest is other holders'
  for:
  - whose
- id: activity
  logs: '0x47fd36fc66e796eb69fcfea77f1b92ca2883ca10'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26436717
  to: 26436717
  min: 1
  says: the token moved tokens at block 26,436,717, shortly before the pinned block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-47fd36fc, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FENIX360 proxy (unverified implementation): permit ECDSA-only and live; approve works; the owner
    can upgrade. PQ-19 INFORMATIONAL candidate. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: FENIX360 proxy (unverified implementation): permit ECDSA-only and live; approve works; owner can upgrade. Bytecode and call checks back each part; stays candidate. PQ-19 INFORMATIONAL."
  claims: "cf936ecd16250e8e50c4a6dab1b26102ddde00a3839e451e791829c9a398947c"
related: []
---

## What happens

The FENIX360 token lets a holder approve a spender with an ECDSA-signed permit and has no ERC-1271 check. The path is live: the token is not paused and a fresh permit passes. A holder whose account takes real code loses permit but keeps approve; the owner can upgrade the code.

## Evidence

- The [token's code](https://etherscan.io/address/0x9215dcdcd0590b7607e49b0626b858be0a796e3d#code) is unverified; it holds the permit type hash and no ERC-1271 selector.
- On the [token](https://etherscan.io/address/0x47fd36fc66e796eb69fcfea77f1b92ca2883ca10), a permit from a plain key passes and one whose signer differs from the holder reverts.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation 0x9215dcdc is unverified. Its selectors are those of an upgradeable OpenZeppelin 5 ERC-20 with permit (d505accf), nonces, eip712Domain, pause, burn, Ownable and UUPS upgradeToAndCall. permit hashes the EIP-2612 Permit struct (type hash in the code) under the domain FENIX360 version 1, recovers the signer with the ecrecover precompile and reverts with ERC2612InvalidSigner (0x4b800e46) when it differs from the holder. A simulated permit at the block, signed by a fresh key, returns without error; the same signature for another holder reverts with that error. The code has neither ERC-1271 selector, so a holder whose account takes real code gets no recovery under EIP-8151 and cannot use permit; approve stays open to it. upgradeToAndCall succeeds from the owner 0xa962ba6d (a key that has sent 464 transactions) and reverts with OwnableUnauthorizedAccount for anyone else, so the owner can replace the permit logic.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: a closed path: paused() is false and a fresh permit simulated at the block succeeds.
- Ruled out: a gas finding: the ecrecover staticcall forwards all remaining gas (GAS before STATICCALL), and the dossier lists no replay that fails.
- Ruled out: an unused address: the token emitted Transfer logs at block 26,436,717, and the dossier counts 43 calling transactions in 90 days.
- Ruled out: the second address of this code family is not listed in the dossier's copies; it is not reviewed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
