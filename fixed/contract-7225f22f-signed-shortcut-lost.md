---
id: contract-7225f22f-signed-shortcut-lost
format: 2
title: Relayed transfers and swaps stop for users whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a user's account takes real code; its tokens stay in its account until a relayed call
  pulls them.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7225f22ff58ee241509094a3fbc8781d258e04e1'
  code: decompiled
  code_url: code/0x9c1ca19925d6649cd5c35b5a3defd428b4bda452f17d59d7fc3ae3176de8074f.sol
  proxy_of: '0xb21f74f491c0aa29983fa2c7bbd80d06c5270a50'
  copies: 2
  family: 285564a66983affcab39359ab6d3e374
  upgradeable: 'yes'
  admin: '0x287ecebd1223e235b929217fe596c905a11752ae'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users whose accounts will take real code that relayed transfers and swaps stop; they can move their
  tokens themselves.
evidence_level: bytecode
checks:
- id: ecr
  bytecode: '0xb21f74f491c0aa29983fa2c7bbd80d06c5270a50'
  has: 60015afa
  says: the code the proxy runs calls the ecrecover precompile forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-err
  bytecode: '0xb21f74f491c0aa29983fa2c7bbd80d06c5270a50'
  has: 63f645eedf
  says: the code holds OpenZeppelin's ECDSAInvalidSignature error
  for:
  - evidence-1
- id: cmp
  bytecode: '0xb21f74f491c0aa29983fa2c7bbd80d06c5270a50'
  has: 5b6001600160a01b03161461192656
  says: after recovery the address is compared (EQ) with one from the call and sent to the invalid-signature require
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-str
  bytecode: '0xb21f74f491c0aa29983fa2c7bbd80d06c5270a50'
  has: 3a20696e76616c6964207369676e6174
  says: the code holds the invalid-signature revert message
  for:
  - evidence-1
- id: no-1271
  selector: '0xb21f74f491c0aa29983fa2c7bbd80d06c5270a50'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code does not ask ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-bytes
  bytecode: '0xb21f74f491c0aa29983fa2c7bbd80d06c5270a50'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector 1626ba7e is absent
  for:
  - evidence-1
  - what
- id: sel-transfer
  selector: '0xb21f74f491c0aa29983fa2c7bbd80d06c5270a50'
  fn: transfer(address,address,address,uint256,uint8,bytes32,bytes32)
  says: the code has the signed transfer
  for:
  - what
- id: sel-swap
  selector: '0xb21f74f491c0aa29983fa2c7bbd80d06c5270a50'
  fn: swap(address,address,address,uint256,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the signed swap
  for:
  - what
- id: gate
  bytecode: '0xb21f74f491c0aa29983fa2c7bbd80d06c5270a50'
  has: '33845260076020'
  says: the signed functions read the paymaster mapping (slot 7) at msg.sender
  for:
  - evidence-2
  - what
- id: addpm
  bytecode: '0xb21f74f491c0aa29983fa2c7bbd80d06c5270a50'
  has: 5b611363611ab5565b6001600160a01b03168152600760205260408120805460ff19166001179055
  says: addPaymaster runs the owner check, then sets the paymaster flag in slot 7
  for:
  - evidence-2
  - what
- id: pull
  bytecode: '0xb21f74f491c0aa29983fa2c7bbd80d06c5270a50'
  has: 6323b872dd
  says: the code pulls tokens with transferFrom
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x7225f22ff58ee241509094a3fbc8781d258e04e1'
  fn: owner()(address)
  args: []
  is: '0x287ecebd1223e235b929217fe596c905a11752ae'
  says: the owner, who adds paymasters and upgrades, at the block
  for:
  - evidence-2
- id: paymaster
  call: '0x7225f22ff58ee241509094a3fbc8781d258e04e1'
  fn: paymaster()(address)
  args: []
  is: '0x6d0d7547cd6dd38503beef76544c3130e7d04409'
  says: the stored paymaster address at the block
  for:
  - evidence-2
- id: used
  call: '0x7225f22ff58ee241509094a3fbc8781d258e04e1'
  fn: nonces(address)(uint32)
  args:
  - '0xfb6adf4b24091b75d032af0bab40a0f179942b8a'
  is: '89'
  says: 'this user''s signed-call nonce is 89: 89 signed calls were accepted for it here'
  for:
  - evidence-2
- id: pm-relayer
  call: '0x7225f22ff58ee241509094a3fbc8781d258e04e1'
  fn: paymasters(address)(bool)
  args:
  - '0xff0859caa7687aa41fc2082ea54ef81ad5c5bc02'
  is: true
  says: 0xff0859ca is a paymaster at the block
  for:
  - evidence-2
  - what
- id: pm-relayer-code
  code: '0xff0859caa7687aa41fc2082ea54ef81ad5c5bc02'
  is: empty
  says: that paymaster is a plain account with no code, so it can still submit
  for:
  - evidence-2
  - what
- id: feed-addr
  call: '0x7225f22ff58ee241509094a3fbc8781d258e04e1'
  fn: dataFeed()(address)
  is: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  says: the stored price feed at the block
  for:
  - what
- id: feed-answer
  call: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - 129127208515966897254
  - 180456000258
  - 1794966675
  - 1794966695
  - 129127208515966897254
  says: the feed answers a positive price at the block, so the fee step does not revert on it
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xb21f74f491c0aa29983fa2c7bbd80d06c5270a50'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent
  for:
  - what
- id: no-1271-shl
  bytecode: '0xb21f74f491c0aa29983fa2c7bbd80d06c5270a50'
  has: 0b135d3f
  absent: true
  says: the shifted ERC-1271 selector is absent
  for:
  - what
- id: sel-stable
  bytecode: '0xb21f74f491c0aa29983fa2c7bbd80d06c5270a50'
  has: 634d885844
  says: the dispatcher has the stable_swap selector 0x4d885844
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7225f22f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/evidence-2: they name only two non-paymasters (owner, stored paymaster). Three relayers
    (0xff0859ca added at block 23255263, 0x967f1ac9, 0xd6bdbb0d) relayed until block ~24.46M and none was removed,
    so the path is very likely live but idle. The card must read them at the block and say live/dormant; path state
    (AGENTS rule 7): the card states neither live, dormant nor closed. Needed: paymasters(addr) at block 26438999
    for 0xff0859caa7687aa41fc2082ea54ef81ad5c5bc02, 0x967f1ac9ff6c60501f0a3a (the card was edited after this answer)'
- who: reader-103, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate, bytecode): Relayed transfers and swaps stop
    for users whose accounts take real code. The refuter disagreed on the path state; after its answer (kept as
    refute-before-edit.json) the card read a past relayer''s paymaster flag (true, no code) and, after a card check,
    the stored price feed (positive answer), so the path is live; a second card check asked for the legacy and shifted
    ERC-1271 absences and the stable_swap selector, now checked; the third card check accepted.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ECDSA recovery (all gas), EQ to invalid-signature require, no 1271 selector, paymaster gate; node shows codeless paymaster 0xff0859ca and a fresh positive feed"
  claims: "266e4517cbcc5375e7745572cd0ca83fd0f5d41b634605205fe803abaa6f9710"
related: []
---

## What happens

This relayer moves or swaps a user's approved tokens when a paymaster the owner added submits the user's ECDSA signature; no ERC-1271 check. Users whose accounts take real code lose it; EIP-7702 delegations still work. It is live: a codeless paymaster is set and the fee feed answers.

## Evidence

- [The code](https://etherscan.io/address/0xb21f74f491c0aa29983fa2c7bbd80d06c5270a50#code) recovers the signer with ECDSA and reverts unless it is the owner named in the call; it has no ERC-1271 check.
- Only paymasters the [owner](https://etherscan.io/address/0x7225f22ff58ee241509094a3fbc8781d258e04e1#code) adds may relay; [0xff0859ca](https://etherscan.io/address/0xff0859caa7687aa41fc2082ea54ef81ad5c5bc02) is one, with no code.

## Reviewer notes

### Mechanism

The proxy runs unverified code (read from bytecode). transfer (0x5e6781c9), swap (0x1079b16e) and stable_swap (0x4d885844) first require msg.sender to be in the paymaster mapping (slot 7), which only the owner sets (addPaymaster, onlyOwner). Each hashes an EIP-712 struct (transfer: Transfer(address owner,address to,address token,uint256 amount,uint256 nonce), nonce = nonces[owner], incremented), recovers it with OpenZeppelin ECDSA (the only call to the precompile, all gas forwarded) and requires the result to equal the owner argument, else it reverts with an invalid-signature message. It then checks the owner's allowance to the relayer, pulls the tokens with transferFrom, and charges a fee in the stored fee token, priced by the stored feed's latestRoundData (answer must be positive) plus a flat fee, paid to the paymaster. The per-owner nonce (slot 3, nonces) is read and incremented only inside the signed transfer and swap paths. addPaymaster sets the flag and emits no event. Upgrades go through upgradeToAndCall, onlyOwner.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor its shifted form 0x0b135d3f nor legacy 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount to the precompile: the recovery forwards all gas (PUSH1 0x01 GAS STATICCALL).
- Ruled out: a stored signer (PQ-17): the recovered address is compared with the call's owner argument, the user's own key.
- Ruled out: funds locked by migrating (PQ-16): the relayer pulls tokens from the user's account only when a relayed call runs; until then they stay with the user.
- Ruled out: the relayer's permit (0xd505accf): it forwards to a token; this code recovers nothing on that path (the recovery is reached only from transfer and the two swaps).
- Ruled out: a token: the earlier note called this a token with permit; it is a relayer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
