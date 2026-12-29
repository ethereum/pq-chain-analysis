---
id: contract-5302fa39-fixed-signer
format: 2
title: Adapter stops accepting updates if its fixed signer key takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, readers of the feed lose the fresh price and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5302fa390a0af7c9a85938e71a7fe8cf9ce9bf35'
  code: decompiled
  code_url: code/0xf26267157f2cb9206d291c78769d1f1d4ee2e872128b5eb7669675b7f594fcdd.sol
  copies: 3
  family: 40e3a787ff0664b7804765714d133e28
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1334
impact: liveness
unfixed: third-party
action: Keep key 0x35c55561 without real code (an EIP-7702 delegation keeps working).
evidence_level: bytecode
checks:
- id: withdraw-broken-adapter
  call: "0xef47e905451c17d03ac04dbcae0b7a3a393ff345"
  from: "0xf29a5b639bcbcf5beeee6156baa44595c1648919"
  data: "0xa400c58e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dc67fff7f91d5042efa449769472d2994667f76c000000000000000000000000dc67fff7f91d5042efa449769472d2994667f76c000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000005efed900cdb56d25caf4a9d88a05f58e3b8abb0203c3ade0b37de0ee2db3397f4d41997000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  at: 26643746
  override:
    '0x5302fa390a0af7c9a85938e71a7fe8cf9ce9bf35':
      code: '0xfe'
    '0x0d716ca9fc2bfd8c66d2af2fb38b56d08809a8cc':
      stateDiff:
        '0xeb1f1b60e16579ebdde9a2c178b84952f9c0b0169ba3259a0f1eff5c36148100': '0x61920a33d1a03faac57d3ba96770e54a707e2213c0893ac6d5e7244dbb7c4317'
        '0xeb1f1b60e16579ebdde9a2c178b84952f9c0b0169ba3259a0f1eff5c36148102': '0x00000000000000000000000000000000000000006b22abfb000000006b22ac67'
        '0xeb1f1b60e16579ebdde9a2c178b84952f9c0b0169ba3259a0f1eff5c36148103': '0xe380356b58ce8c7b30fb025662fc288fcef145a1782a6d4cc0f13a4b5861bcc9'
        '0xeb1f1b60e16579ebdde9a2c178b84952f9c0b0169ba3259a0f1eff5c36148104': '0x9786da4fe93e40bbeb6a8760074d665a05d352f6c71428da72922a90f83ae447'
        '0xeb1f1b60e16579ebdde9a2c178b84952f9c0b0169ba3259a0f1eff5c36148105': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xeb1f1b60e16579ebdde9a2c178b84952f9c0b0169ba3259a0f1eff5c3614810a': '0x00000000000009d400000000000009d400000000000000900000000000000090'
        '0xeb1f1b60e16579ebdde9a2c178b84952f9c0b0169ba3259a0f1eff5c3614812a': '0x5fd31864663fd7d3f694fbfef5a6033b4f1779896a16657075b283919a70a8a6'
        '0xeb1f1b60e16579ebdde9a2c178b84952f9c0b0169ba3259a0f1eff5c3614812b': '0x0000000000000000000000000000000000000000000000000000000000000634'
        '0xeb1f1b60e16579ebdde9a2c178b84952f9c0b0169ba3259a0f1eff5c36148131': '0x0000000000000000000000000000000000000000000000000000000121128aef'
  is: "0x"
  says: "a real user withdrawal of 99.6 USDC goes through with this adapter's code broken, on the state root posted just before it in the same block"
  for:
  - notes
- id: request-broken-adapter
  call: "0x0d716ca9fc2bfd8c66d2af2fb38b56d08809a8cc"
  from: "0x0ea18a26004596c6d77bcb4b972689438188a3e2"
  data: "0x71cfd7940000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000080000000000000000000000000dc67fff7f91d5042efa449769472d2994667f76c0000000000000000000000000000000000000000000000000000000005efed900000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006b23e14a00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041f0dc5d8b61d5de1f78a03b63c19bf3acff518a9259df50ae45d72d6963159ced51c8cb50102d606023edb7fbe642cc4cbc8eb29abe83f1ee903c2a4efd70b1c31b00000000000000000000000000000000000000000000000000000000000000"
  at: 26643736
  override:
    '0x5302fa390a0af7c9a85938e71a7fe8cf9ce9bf35':
      code: '0xfe'
  is: "0x"
  says: "a user's withdrawal request goes through with the adapter broken too"
  for:
  - notes
- id: core-owner
  call: "0x0d716ca9fc2bfd8c66d2af2fb38b56d08809a8cc"
  fn: "owner()(address)"
  is: "0x919bf7ba0795bb7e69d6920864ecb3861a2359dd"
  says: "the core has an owner, who can upgrade it and set another price registry"
  for:
  - notes
- id: settle-tx
  tx: "0x1f39a9b8df31d6963c4832146365666768d43dd698d38b959573fa8243abc809"
  to: "0x9a9b06a185e170034db45437ef18e6cbdb181594"
  ok: true
  says: "the operator settled an expired market; its calls never touch this adapter"
  for:
  - notes
- id: payout-tx
  tx: "0xf7be4d13a99583086be4a614a4237b40ecfb97bbcafe15938a51de10b1cd3e38"
  to: "0xef47e905451c17d03ac04dbcae0b7a3a393ff345"
  ok: true
  says: "a user was paid out; the calls never touch this adapter"
  for:
  - notes
- id: caller
  bytecode: '0x5302fa390a0af7c9a85938e71a7fe8cf9ce9bf35'
  has: 7f0000000000000000000000000d716ca9fc2bfd8c66d2af2fb38b56d08809a8cc6001600160a01b03163303610e8757
  says: the signed entry point reverts unless the caller is the constant core 0x0d716ca9
  for:
  - what
- id: ecrec
  bytecode: '0x5302fa390a0af7c9a85938e71a7fe8cf9ce9bf35'
  has: 60809260ff5f9560405194855216868401526040830152606082015282805260015afa15610266575f516001600160a01b03811615
  says: the code calls the ecrecover precompile with all remaining gas and rejects a zero result
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x5302fa390a0af7c9a85938e71a7fe8cf9ce9bf35'
  has: 5b7f00000000000000000000000035c55561f08c4a3549817ab6e1a6a9093c2c955c6001600160a01b0390811691161415905085610506
  says: the recovered address is compared with the constant 0x35c55561
  for:
  - evidence-1
  - justification
  - what
- id: revert
  bytecode: '0x5302fa390a0af7c9a85938e71a7fe8cf9ce9bf35'
  has: 5b5060048110156109c2571590811591610d52575b50610d40575f
  says: a recovery error or a mismatch jumps to the revert branch
  for:
  - evidence-1
  - what
- id: revertsel
  bytecode: '0x5302fa390a0af7c9a85938e71a7fe8cf9ce9bf35'
  has: 5b604051634510bc7d60e01b8152600490fd
  says: the revert branch reverts with error 0x4510bc7d
  for:
  - notes
- id: const
  call: '0x5302fa390a0af7c9a85938e71a7fe8cf9ce9bf35'
  fn: publisher()(address)
  args: []
  is: '0x35C55561f08C4A3549817AB6E1A6a9093C2C955c'
  says: the adapter's publisher constant is 0x35c55561
  for:
  - justification
  - what
- id: noproxy
  storage: '0x5302fa390a0af7c9a85938e71a7fe8cf9ce9bf35'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the adapter has no EIP-1967 implementation slot
  for:
  - justification
  - upgradeable
  - what
- id: lib
  bytecode: '0x5302fa390a0af7c9a85938e71a7fe8cf9ce9bf35'
  has: 735ba314fc360e5fa3ea598ce9fe1332462c8259355af4
  says: delegatecalls go to the constant library 0x5ba314fc, not to a stored address
  for:
  - justification
  - upgradeable
  - what
- id: signer
  code: '0x35c55561f08c4a3549817ab6e1a6a9093c2c955c'
  is: empty
  says: the signer key has no code at the block
  for:
  - action
  - justification
- id: signernonce
  nonce: '0x35c55561f08c4a3549817ab6e1a6a9093c2c955c'
  is: 0
  says: the signer key has never sent a transaction
  for:
  - notes
- id: today
  replay: '0x2079d7e55de2458278b05dfd1b4ed38ae559917816bdb5e7604075617bad68e8'
  run: today
  ok: true
  says: the real update succeeds today
  for:
  - evidence-2
  - justification
  - notes
  - what
- id: codeonsigner
  replay: '0x2079d7e55de2458278b05dfd1b4ed38ae559917816bdb5e7604075617bad68e8'
  run: eip8151_signer_code
  ok: false
  says: under EIP-8151 with real code at 0x35c55561 the update reverts
  for:
  - evidence-2
  - what
- id: delegated
  replay: '0x2079d7e55de2458278b05dfd1b4ed38ae559917816bdb5e7604075617bad68e8'
  run: eip8151_signer_delegated
  ok: true
  says: under EIP-8151 with an EIP-7702 delegation at 0x35c55561 the update still succeeds
  for:
  - action
  - what
- id: notsafeowner
  call: '0x9a9b06a185e170034db45437ef18e6cbdb181594'
  fn: isOwner(address)(bool)
  args:
  - '0x35c55561f08c4a3549817ab6e1a6a9093c2c955c'
  is: false
  at: 26414530
  says: the key is not an owner of the Safe that sent the replayed transaction
  for:
  - evidence-2
  - justification
  - notes
  - what
- id: notpyth
  call: '0xacea761c27a909d4d3895128ebe6370fde2df481'
  fn: isValidSigner(address)(bool)
  args:
  - '0x35c55561f08c4a3549817ab6e1a6a9093c2c955c'
  is: false
  says: the verifier the adapter calls does not trust this key itself
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-5302fa39, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified adapter: the signed update is reachable only from core 0x0d716ca9 and reverts (0x4510bc7d)
    unless ECDSA recovers the constant key 0x35c55561; no ERC-1271, no proxy slot, no setter. Replays: succeeds
    under EIP-8151 alone and with a 7702 delegation, reverts with real code at the key. Re-rated LOW to INFORMATIONAL,
    PQ-17 (a key holder migrating). Candidate on bytecode with two open questions: who holds the key (no code, nonce
    0), and whether the core (upgradeable, owner 0x919bf7ba) can switch to a new adapter. Refuter agrees.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode: recovery must equal constant key 0x35c55561, no setter, no proxy, no 1271; signed update called only by core 0x0d716ca9; live (real update replayed)"
  claims: "3d580f924c10f915c3f386d3fb14b91dcb4ee5d77a5bd7afa2c90caa9ee33e9d"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: readers of the feed hold the key's signature and lose the fresh price; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "204e3c4bdd39541a6f4dddef408583429d8bc1abdae959681d59cf441ec04b9c"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only the core 0x0d716ca9 calls the adapter; with its code set to 0xfe a withdrawal and a request still run, and a settlement I replayed does too. A halt locks no funds: INFORMATIONAL, unfixed."
  claims: "4b9a2794f3f8f33765afe9979cb56a76d26c8e054b7b8a1a0dfff112d0482551"
related: []
---

## What happens

This adapter accepts an update from core contract 0x0d716ca9 only with an ECDSA signature from key 0x35c55561, a constant in its code. If that account takes real code, each update reverts and nothing here can replace the key. Readers of the feed cannot make it vouch; a 7702 delegation still works.

## Evidence

- [The adapter's code](https://etherscan.io/address/0x5302fa390a0af7c9a85938e71a7fe8cf9ce9bf35#code) recovers the signer with ecrecover and reverts unless it equals the constant 0x35c55561.
- [A real update](https://etherscan.io/tx/0x2079d7e55de2458278b05dfd1b4ed38ae559917816bdb5e7604075617bad68e8) succeeds today and reverts when replayed with real code at 0x35c55561.

## Reviewer notes

### Mechanism

Unverified code. Selector 0xac22bd8c (entry 0x2cc) requires CALLER to equal the immutable core 0x0d716ca9 (0x330-0x35f, else revert at 0xe87), requires a configured feed (mapping slot 0), decodes the payload, hashes it, and calls an OpenZeppelin-style tryRecover (0x14d8: s bound check, ecrecover with all gas at 0x151b, zero check). At 0x4f2-0x50b it reverts with 0x4510bc7d (0xd40) unless the error is none and the recovered address equals the immutable 0x35c55561 (0xd53). Only then does it delegatecall the constant library 0x5ba314fc and call the verifier 0xacea761c. The signer is an immutable pushed in code, there is no setter, the EIP-1967 slot is empty and every delegatecall goes to a constant address, so only a new deployment changes the key. Amended text: readers of the feed send the key's signature and lose the fresh price when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

Who reads it. Search: every contract's code and storage changes to block 26,700,000, and the calls it received. One contract depends on it: the trading core 0x0d716ca9. With this adapter's code broken at the block of each transaction, a trading batch is refused, while the settlement of an expired market, a claim on it, a withdrawal request and a new state root go through as before. A real withdrawal pays out too, run on the state root of its block. Who holds key 0x35c55561 isn't known; it has never sent a transaction, and the rating doesn't rest on it. So trading stops, positions still settle at expiry on a price the operator posts, and users withdraw: no reader's funds lock for good (the census on #6070).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b appears in the code.
- Ruled out: a fixed gas amount: the ecrecover call forwards GAS (0x151b), and the eip8151 replay alone succeeds.
- Ruled out: the replay's revert coming from another signed step: 0x35c55561 is not an owner of the Safe that sent it (at block 26,414,530) and the verifier 0xacea761c answers false to isValidSigner for it.
- Ruled out: a key that is already a contract: 0x35c55561 has no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
- 2026-12-28: #6070: its one reader was found and run with the adapter broken; users still settle and withdraw. The question on the core's switch is answered: its owner can.
- 2026-12-28: #6108: a user's withdrawal was run with the adapter broken and pays out; the question on the key's holder is dropped, since nothing rests on it.
