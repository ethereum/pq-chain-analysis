---
id: contract-d163cc01-fixed-signer
format: 2
title: Signed functions stop if the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A token holder can't make the owner-signer vouch if its account takes real code, and nothing replaces the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd163cc010f8f8c0c63567c43737f562b21945050'
  code: bytecode
  code_url: https://etherscan.io/address/0xd163cc010f8f8c0c63567c43737f562b21945050#code
  copies: 1
  admin: '0x923a9eae85e8c61083bd984285b72edf4113ba30'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer key as a plain account or EIP-7702 delegation while its signed functions are needed; redeploy
  to change it.
evidence_level: bytecode
checks:
- id: signer-const
  bytecode: '0xd163cc010f8f8c0c63567c43737f562b21945050'
  has: 7f000000000000000000000000923a9eae85e8c61083bd984285b72edf4113ba306001600160a01b0316816001600160a01b031614
  says: the recovered address is compared with a signer constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xd163cc010f8f8c0c63567c43737f562b21945050'
  has: 604051602081039080840390855afa
  says: the recovery call forwards all remaining gas
  for:
  - justification
  - what
- id: owner
  call: '0xd163cc010f8f8c0c63567c43737f562b21945050'
  fn: owner()(address)
  is: '0x923A9eaE85E8C61083bD984285B72edf4113ba30'
  says: the owner is the same address as the signer
  for:
  - action
  - what
- id: signer-eoa
  code: '0x923a9eae85e8c61083bd984285b72edf4113ba30'
  is: empty
  says: the signer has no code at the block
  for:
  - action
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd163cc010f8f8c0c63567c43737f562b21945050'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: 'reach-37127fed'
  call: '0xd163cc010f8f8c0c63567c43737f562b21945050'
  data: '0x37127fed00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'ECDSA: invalid signature'
  says: 'a call from any account to 0x37127fed with the minted token reaches the signature check and is refused there'
  for:
  - evidence-2
  - justification
  - notes
- id: 'reach-4e58ef6c'
  call: '0xd163cc010f8f8c0c63567c43737f562b21945050'
  data: '0x4e58ef6c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'ECDSA: invalid signature'
  says: 'a call from any account to 0x4e58ef6c with the minted token reaches the signature check and is refused there'
  for:
  - evidence-2
  - justification
  - notes
- id: 'reach-7138f55b'
  call: '0xd163cc010f8f8c0c63567c43737f562b21945050'
  data: '0x7138f55b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'ECDSA: invalid signature'
  says: 'a call from any account to 0x7138f55b with the minted token reaches the signature check and is refused there'
  for:
  - evidence-2
  - justification
  - notes
- id: 'reach-824d9fe1'
  call: '0xd163cc010f8f8c0c63567c43737f562b21945050'
  data: '0x824d9fe1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'ECDSA: invalid signature'
  says: 'a call from any account to 0x824d9fe1 with the minted token reaches the signature check and is refused there'
  for:
  - evidence-2
  - justification
  - notes
- id: 'reach-82bd57a0'
  call: '0xd163cc010f8f8c0c63567c43737f562b21945050'
  data: '0x82bd57a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'ECDSA: invalid signature'
  says: 'a call from any account to 0x82bd57a0 with the minted token reaches the signature check and is refused there'
  for:
  - evidence-2
  - justification
  - notes
- id: 'reach-c465d084'
  call: '0xd163cc010f8f8c0c63567c43737f562b21945050'
  data: '0xc465d08400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'ECDSA: invalid signature'
  says: 'a call from any account to 0xc465d084 with the minted token reaches the signature check and is refused there'
  for:
  - evidence-2
  - justification
  - notes
- id: 'minted'
  call: '0xd163cc010f8f8c0c63567c43737f562b21945050'
  fn: 'totalMinted()(uint256)'
  is: '1'
  says: 'one token is minted (id 0); the next id does not exist'
  for:
  - notes
- id: 'no-token-1'
  call: '0xd163cc010f8f8c0c63567c43737f562b21945050'
  data: '0x37127fed00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0xc1ab6dc1'
  says: 'a signed function refuses a token id that is not minted before it reaches the signature'
  for:
  - notes
- id: 'price'
  call: '0xd163cc010f8f8c0c63567c43737f562b21945050'
  fn: 'publicMintPrice()(uint256)'
  is: '0'
  says: 'the public mint costs nothing, so the contract takes no payment'
  for:
  - notes
  - what
- id: 'signer-nonce'
  nonce: '0x923a9eae85e8c61083bd984285b72edf4113ba30'
  min: 1
  says: 'the signer and owner account has sent transactions: a live key'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-d163cc01, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified contract: its signature checks compare the recovered address with a signer constant
    in the code (0x923a...ba30, also owner(), plain), recovered with all gas, no setter. Re-rated from MEDIUM to
    INFORMATIONAL PQ-17; holds 0 ETH, no calls in 90 days. Stays a candidate with its question; the refuter agreed
    and read five functions reaching the check (0x37127fed, 0x4e58ef6c, 0x7138f55b, 0x82bd57a0, 0xc465d084), each
    with a per-token nonce, still callable.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The code compares the recovered address with the constant 0x923a\u2026ba30, used only once, after its single all-gas STATICCALL; the signer has no code at the block and is owner()."
  claims: "e13ea24417ed0a31000fba2f806c3250b116b419215870517fc1aecd6ba2b423"
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode compares the recovery with the PUSH32 constant 0x923a..ba30, also owner(); all six selectors reach that check from an unrelated sender for minted token 0"
  claims: "6f55f6cf1e553d6864539a9e960d56a789501aff8a63cd4b34b1b65929befed4"
related: []
---

## What happens

Six functions of this unverified contract change one minted token's data only with a signature from one address fixed in its code, also its owner. Any account can send them; a token holder can't make it vouch. If its account takes real code they revert; an EIP-7702 delegation works. It holds no ETH.

## Evidence

- The [runtime code](https://etherscan.io/address/0xd163cc010f8f8c0c63567c43737f562b21945050#code) compares the recovered address with the constant 0x923a9eae85e8c61083bd984285b72edf4113ba30.
- Six [functions](https://etherscan.io/address/0xd163cc010f8f8c0c63567c43737f562b21945050#code) reach that check, and a call from any account to each reaches it today.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly (not decompiled). One STATICCALL in the runtime forwards all remaining gas (GAS before STATICCALL) in the usual ecrecover shape. A shared routine (entry 0x2862) hashes the chain id, this contract's address and the change under the Ethereum signed-message prefix, recovers the signer, compares it with the 32-byte immutable 0x923a…ba30 (offset 0x28e4; a mismatch reverts 0x8baa579f), and then requires the token's stored nonce (getTokenNonce) to match the one signed. Six external functions call it: 0x37127fed, 0x4e58ef6c, 0x7138f55b, 0x824d9fe1, 0x82bd57a0 and 0xc465d084. Each takes a token id, a nonce and a signature, refuses a token that is not minted (0xc1ab6dc1), accepts no ETH, and compares nothing with the token's holder or the sender before the check, so any account can send it (the reach checks: a call from an arbitrary account reaches the recovery with token 0, the only token). The signer account has no code at the block (nonce 76) and is also owner(). The signer is the owner, so the owner's own call would pass its own signature, but a token holder who sends one is someone else and can't make that key vouch. The public mint is free (price 0), so the contract takes no payment and nothing waits behind a signature: a refused signature stops a change to a token and nothing else.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the only STATICCALL takes its gas from GAS, so no constant below the new price (PQ-14) applies.
- Ruled out: a stored, replaceable signer: the signer is a PUSH32 immutable, not a storage read.
- Not shown: who sends the six functions in practice; Etherscan lists 20 transactions to the contract, 19 by the owner (deployment and setup) and one by another account (publicMint), none of the six (not re-checkable here). Use does not set the rating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate: who sends the signed call, and so who loses when it is refused, isn't established (the census on #6011).
- 2026-12-28: #6112: answered who sends the signed call (any account) and which functions reach the check (six, each still runs at the block: the reach checks). A token holder can't make the owner-signer vouch, so it says `unfixed: third-party`; nothing is held, so INFORMATIONAL stands. Left in triage/ as a candidate.
