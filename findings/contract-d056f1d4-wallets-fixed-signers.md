---
id: contract-d056f1d4-wallets-fixed-signers
format: 2
title: User's wallet locks if its fixed enclave co-signer key takes real code
status: confirmed
severity: CRITICAL
justification: Spends carry the enclave's co-signature; its code cannot vouch in a client's transaction, and nothing
  replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd056f1d470ba5ddc9d2c1a14a4c2e7bb2bd5e45f'
  code: bytecode
  code_url: https://etherscan.io/address/0xd056f1d470ba5ddc9d2c1a14a4c2e7bb2bd5e45f#code
  copies: 90
  family: 'ec3d3092516d904a0866847c925cdc71'
  upgradeable: 'no'
value:
  usd: 135
  whose: users
  basis: held
activity:
  txs_90d: 70
impact: funds-locked
unfixed: third-party
action: Move the funds to a new wallet, with client and enclave signatures, before the enclave key's account takes
  real code.
evidence_level: bytecode
checks:
- id: codesize
  code: '0xd056f1d470ba5ddc9d2c1a14a4c2e7bb2bd5e45f'
  is: contract
  bytes: 52
  says: the wallet is a 52-byte forwarder
  for:
  - upgradeable
- id: proxy
  bytecode: '0xd056f1d470ba5ddc9d2c1a14a4c2e7bb2bd5e45f'
  has: 73ae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac5af4
  says: the wallet delegates every call to code at 0xae1b7dc3, an address fixed in its code
  for:
  - evidence-1
  - upgradeable
  - what
- id: ec
  bytecode: '0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered with the precompile at address 1, given all remaining gas
  for:
  - what
- id: execute
  bytecode: '0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac'
  has: 5b600154600160e01b900460ff16156108bf57604051631beea92160e21b815260040160405180910390fd5b5f6108ce5f8b8b8b8b8b611005565b6003545f549192506108f6918391889188916001600160a01b039081169189918991166111b156
  says: execute requires the client-only flag off and checks the signatures against the client (slot 3) and the
    enclave (slot 0)
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: pair
  bytecode: '0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac'
  has: 5b836001600160a01b03166111c6888888611043565b6001600160a01b031614
  says: the first recovered signer must equal the first key passed (the client or the heir)
  for:
  - evidence-1
  - what
- id: heir
  bytecode: '0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac'
  has: 5b6001546001600160a01b0316610a5257604051633a20942760e21b815260040160405180910390fd5b5f610a6260018b8b8b8b8b611005565b6001545f54919250610a8a918391889188916001600160a01b039081169189918991166111b156
  says: the heir path checks the signatures against the heir (slot 1) and the enclave (slot 0)
  for:
  - justification
  - what
- id: rotate
  bytecode: '0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac'
  has: 5b6004545f610e32878361067c565b6003545f54919250610e5a918391899189916001600160a01b03908116918a918a91166111b156
  says: replacing the client key checks signatures of the client (slot 3) and the enclave (slot 0)
  for:
  - justification
  - what
- id: initwrite
  bytecode: '0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac'
  has: 5b600380546001600160a01b038088166001600160a01b0319928316179092555f80548784169216919091179055
  says: the initializer writes the client (slot 3) and the enclave (slot 0)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: initguard
  bytecode: '0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac'
  has: 5b6003546001600160a01b031615610b0a5760405162dc149f60e41b815260040160405180910390fd
  says: the initializer reverts with AlreadyInitialized once a client is set
  for:
  - evidence-1
  - what
- id: reinit
  call: '0xd056f1d470ba5ddc9d2c1a14a4c2e7bb2bd5e45f'
  data: '0xc8c149c300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x0dc149f0'
  says: 'the initializer of this wallet is closed: a new call reverts with AlreadyInitialized'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: enclave
  call: '0xd056f1d470ba5ddc9d2c1a14a4c2e7bb2bd5e45f'
  fn: enclave()(address)
  is: '0x58d07d5d27d517487e80fc4019550d8671ed30e0'
  says: the enclave key of this wallet
  for:
  - notes
- id: enclave-code
  code: '0x58d07d5d27d517487e80fc4019550d8671ed30e0'
  is: empty
  says: the enclave key's account has no code at the block
  for:
  - notes
- id: client
  call: '0xd056f1d470ba5ddc9d2c1a14a4c2e7bb2bd5e45f'
  fn: client()(address)
  is: '0xfa3ef58f87ff792e08467efd8f4c27da5aeede29'
  says: the client key of this wallet, the signer of the replayed transfer
  for:
  - whose
- id: heir-key
  call: '0xd056f1d470ba5ddc9d2c1a14a4c2e7bb2bd5e45f'
  fn: heir()(address)
  is: '0x334e1037867630ffdcde836cdfcd18bb480c1690'
  says: an heir is set
  for:
  - notes
- id: delayoff
  call: '0xd056f1d470ba5ddc9d2c1a14a4c2e7bb2bd5e45f'
  data: '0x9ae5be5a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the delay of the delayed client-only path is 0
  for:
  - evidence-3
  - justification
  - what
- id: delayguard
  bytecode: '0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac'
  has: 5b600154600160a01b90046001600160401b03165f036107a05760405163736d06c360e11b815260040160405180910390fd
  says: the delayed client-only path reverts when the delay is 0
  for:
  - what
- id: modeoff
  call: '0xd056f1d470ba5ddc9d2c1a14a4c2e7bb2bd5e45f'
  data: '0x9d414b87'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the client-only flag is off
  for:
  - evidence-3
  - justification
  - what
- id: modeguard
  bytecode: '0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac'
  has: 5b600154600160e01b900460ff16610982576040516339f79a0160e11b815260040160405180910390fd
  says: the client-only path reverts when the flag is off
  for:
  - what
- id: anyone
  call: '0xd056f1d470ba5ddc9d2c1a14a4c2e7bb2bd5e45f'
  data: '0x865cc004000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000006af8d93a000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb0000000000000000000000004d9aa9946effb4df675318e67e4937e20593f6cb00000000000000000000000000000000000000000000000000000000001e8480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041c7ad09b926f43cfda7562e156851d1b5d559b7cfdb3cc360b1ff0f311dcbe3b8277dacacc5f90cb6e8087c3dd539ffcf80cfcbd0b21e139d6dfca79067ceaeff1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ee4f9f3bb225b2890b56067dd8f07cce26bd6acdb6229501307f8c737cee149d3150883decc240a258e1bd2516a91562522af2ab3bb05dec63267c154a10d3551b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  at: 26415757
  is: '0x'
  says: the replayed transaction's first execute also succeeds when an unrelated account sends it, so execute checks
    no caller
  for:
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd056f1d470ba5ddc9d2c1a14a4c2e7bb2bd5e45f'
  is: '53147331432826905'
  says: the wallet holds 0.053 ETH
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd056f1d470ba5ddc9d2c1a14a4c2e7bb2bd5e45f'
  is: '29945053'
  says: the wallet holds 29.9 USDC
  for:
  - evidence-3
- id: tx
  tx: '0x10753bbeae60f05b6779961aba28daccc680c7b31bc83d71a1ec5e62cd23e7ac'
  to: '0xca11bde05977b3631167028862be2a173976ca11'
  ok: true
  says: a real Multicall3 transaction whose two calls are this wallet's execute
  for:
  - evidence-2
- id: rp-8151
  replay: '0x10753bbeae60f05b6779961aba28daccc680c7b31bc83d71a1ec5e62cd23e7ac'
  run: eip8151
  ok: true
  says: under EIP-8151 alone the transfer succeeds
  for:
  - evidence-2
- id: rp-code
  replay: '0x10753bbeae60f05b6779961aba28daccc680c7b31bc83d71a1ec5e62cd23e7ac'
  run: eip8151_signer_code
  ok: false
  says: with real code at the client key the transfer reverts
  for:
  - evidence-2
  - what
- id: rp-deleg
  replay: '0x10753bbeae60f05b6779961aba28daccc680c7b31bc83d71a1ec5e62cd23e7ac'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the client key the transfer succeeds
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d056f1d4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Spends, client-key changes and heir claims all need the enclave key''s ECDSA signature (slot
    0), which only the closed initializer writes; the wallet holds 0.053 ETH and 29.9 USDC, so funds lock if the
    enclave key''s account takes real code. INFORMATIONAL PQ-17; candidate because judged from bytecode.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run checks show execute, heir and rotate need the enclave (slot 0) signature, only a closed initializer writes it (reinit reverts 0x0dc149f0), and the client-only and delay paths are off."
  claims: "41d962678e683c5742894687ac9925f351736ce9fd778a63c5f7311c81f7f370"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Enclave key (slot 0) is written only by the closed initializer (11 SSTOREs read) and co-signs every spend; execute checks no caller, so the client cannot make it vouch: third-party."
  claims: "82767112dfd386f5e35241eace0b782eaa6ae905e106e1540319a54e6d60e4b1"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 25 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "da3d42024a485279293ae6539d668a7f17ee61142faef59891b811b8c96cf132"
- who: "skylenet:T-01a2beb5-2054-7614-ad3f-c6f76f2acea5, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks re-read at its block: enclave key 0x58d0\u202630e0 has no code, client-only/delay off, initializer closed, EIP-8151 replay fails with code at signer and passes with delegation; unfixed third-party CRITICAL"
  claims: "097bfa4c27103779693207750b4e654fcccdd3ff19a8e3ad685e77f0e14d46c9"
related: []
---

## What happens

Each spend, client key change and heir claim of this wallet needs an ECDSA signature of its enclave key beside the client's or heir's; anyone may send a spend. No function replaces that key. If its account takes real code, it vouches only where its code runs first, which the client cannot cause.

## Evidence

- The [wallet code](https://etherscan.io/address/0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac#code) checks the client and enclave signatures of each spend and writes the enclave key only at setup.
- With real code at the client key, this [real transfer](https://etherscan.io/tx/0x10753bbeae60f05b6779961aba28daccc680c7b31bc83d71a1ec5e62cd23e7ac) reverts under EIP-8151; with an EIP-7702 delegation it goes through.
- [This wallet](https://etherscan.io/address/0xd056f1d470ba5ddc9d2c1a14a4c2e7bb2bd5e45f) holds 0.053 ETH and 29.9 USDC; its client-only and time-delay paths are off.

## Reviewer notes

### Mechanism

The 52-byte wallet delegates every call to fixed code at 0xae1b7dc3, so it cannot be upgraded. Storage: slot 0 enclave, slot 1 heir with a 64-bit delay and a client-only flag, slot 3 client, slot 4 nonce, slot 5 last spend. execute (0x865cc004) requires the flag off and recovers two signatures over one EIP-712 hash (kind, target, value, data, deadline, nonce): the first must be the client, the second the enclave (bytecode 0x11b1-0x1227). 0xc0c3a6b4 (heir) needs heir and enclave; 0xfd189e10 replaces the client with client and enclave signatures. 0xb2d12675 (client alone) needs the flag on and 0x5706a032 (client alone after the delay) needs a non-zero delay; both are off here. Of the code's 11 storage writes, slots 0 and 1 are written only by the initializer 0xc8c149c3, which reverts once a client is set. The recovery gives the precompile all remaining gas. isValidSignature also needs client and enclave signatures and has no ERC-1271 path for either key.

### Checks

- Header facts: this address alone, at block 26,438,999; 69 addresses run this code.
- Ruled out: a fixed gas amount to the precompile: the recovery passes all remaining gas (GAS before STATICCALL at 0xfe0).
- Ruled out: an ERC-1271 or code-size branch for a key with code: the code has one STATICCALL (the precompile) and no EXTCODESIZE.
- Ruled out: a way out without the enclave: the client-only and delayed client-only functions revert at their first guard here (flag off, delay 0), and only the initializer, closed since setup, writes the flag and the delay.
- Ruled out: a client migrating: the client key can be replaced with client and enclave signatures, and heir plus enclave can still spend, so it does not lock the funds.
- Ruled out: a failure with nobody migrating: the replayed transaction succeeds under EIP-8151 alone.
- Amended text: execute checks no caller (the replayed request succeeds by eth_call from 0x...dead; the real one came through Multicall3 from 0x8e98...b0d4, neither key). The money is the client's; only the enclave's own code can vouch, and the client's or a relayer's transaction does not run it. The recovery gets all gas, so a warm (3,000) or cold (5,900) price changes nothing.
- Ruled out: the replay bundling another signer: both calls of the Multicall3 transaction are this wallet's execute (a 2 USDC transfer and a 1.3 USDC transfer to the sender), and no other step checks a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: sorted for the amended EIP-8151 (#3439): unfixed third-party.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
