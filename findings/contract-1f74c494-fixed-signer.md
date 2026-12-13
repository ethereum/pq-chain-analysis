---
id: contract-1f74c494-fixed-signer
format: 2
title: LUNA round contract cannot replace its price key if that key takes real code
status: candidate
severity: INFORMATIONAL
justification: Signed closing stops if the fixed key's account takes real code; the owner can still close rounds
  without it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f74c4945c5d94e41cf4583003de687c861d826b'
  code: bytecode
  code_url: https://etherscan.io/address/0x1f74c4945c5d94e41cf4583003de687c861d826b#code
  copies: 7
  family: 162e3c1e676f471937983d8514f7d8e7
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the price key's account free of real code (a 7702 delegation still works), or close rounds through
  the owner's settleStrike_MM.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x1f74c4945c5d94e41cf4583003de687c861d826b'
  has: 6006546000855291840180845281905260ff86169284019290925260608301879052608083018690529092506001600160a01b03169060019060a0016020604051602081039080840390855afa158015611306573d6000803e3d6000fd5b505050602060405103516001600160a01b031614
  says: the code loads slot 6, calls the ecrecover precompile (address 1) with all remaining gas and compares the
    recovered address with slot 6
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nowrite
  bytecode: '0x1f74c4945c5d94e41cf4583003de687c861d826b'
  has: '60068054'
  absent: true
  says: the read-modify-write of slot 6 that an address setter compiles to is absent
  for:
  - action
  - justification
  - what
- id: signedfn
  bytecode: '0x1f74c4945c5d94e41cf4583003de687c861d826b'
  has: 63759947c9
  says: the signed function 0x759947c9 is in the dispatcher
  for:
  - what
- id: prices
  bytecode: '0x1f74c4945c5d94e41cf4583003de687c861d826b'
  has: 6570726963657360d01b8152
  says: the signed data must be of kind 'prices'
  for:
  - what
- id: asset
  storage: '0x1f74c4945c5d94e41cf4583003de687c861d826b'
  slot: 5
  is: '0x4c554e4100000000000000000000000000000000000000000000000000000008'
  says: the stored asset symbol the signed price must match is LUNA
  for:
  - what
- id: signer
  storage: '0x1f74c4945c5d94e41cf4583003de687c861d826b'
  slot: 6
  is: '0x000000000000000000000000fceadafab14d46e20144f48824d0c09b1a03f2bc'
  says: the stored price key is 0xfceadafab14d46e20144f48824d0c09b1a03f2bc
  for:
  - evidence-1
  - evidence-2
  - what
- id: getter
  call: '0x1f74c4945c5d94e41cf4583003de687c861d826b'
  data: '0xe4e06008'
  is: '0x000000000000000000000000fceadafab14d46e20144f48824d0c09b1a03f2bc'
  says: the getter of slot 6 returns the price key
  for:
  - what
- id: signercode
  code: '0xfceadafab14d46e20144f48824d0c09b1a03f2bc'
  is: empty
  says: the price key's account has no code
  for:
  - evidence-2
- id: signernonce
  nonce: '0xfceadafab14d46e20144f48824d0c09b1a03f2bc'
  is: 0
  says: the price key's account has never sent a transaction
  for:
  - evidence-2
- id: ownersettle
  bytecode: '0x1f74c4945c5d94e41cf4583003de687c861d826b'
  has: 5b6008546001600160a01b031633146106c55760405162461bcd60e51b81526004016106bc90612b61565b60405180910390fd5b6106d1816001546121d6565b5056
  says: a function open only to the owner in slot 8 calls the round-closing routine with its argument, without a
    signature
  for:
  - action
  - justification
  - what
- id: dispatch
  bytecode: '0x1f74c4945c5d94e41cf4583003de687c861d826b'
  has: 63011832031461028f57
  says: selector 0x01183203 is dispatched to that owner-only closing function
  for:
  - action
  - what
- id: settlesel
  selector: '0x1f74c4945c5d94e41cf4583003de687c861d826b'
  fn: settleStrike_MM(uint256)
  says: the owner-only closing function's selector 0x01183203 is settleStrike_MM(uint256)
  for:
  - action
- id: ownerslot
  storage: '0x1f74c4945c5d94e41cf4583003de687c861d826b'
  slot: 8
  is: '0x0000000000000000000000004a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7'
  says: the owner is 0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7
  for:
  - notes
- id: ownerlive
  nonce: '0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7'
  min: 9435
  says: the owner's account has sent thousands of transactions, so it is live
  for:
  - action
  - justification
  - what
- id: slot1
  bytecode: '0x1f74c4945c5d94e41cf4583003de687c861d826b'
  has: 5b6008546001600160a01b031633146106fe5760405162461bcd60e51b81526004016106bc90612b61565b60015556
  says: an owner-only function sets slot 1, the round time the closing routine requires
  for:
  - what
- id: noround
  call: '0x1f74c4945c5d94e41cf4583003de687c861d826b'
  data: '0x011832030000000000000000000000000000000000000000000000000000000000000001'
  from: '0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7'
  reverts_with: Round not init
  says: closing a round, even by the owner, reverts because no round is open
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1f74c4945c5d94e41cf4583003de687c861d826b'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: ust
  call: '0xa693b19d2931d498c5b318df961919bb4aee87a5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1f74c4945c5d94e41cf4583003de687c861d826b'
  is: 0
  says: the contract holds none of the token in slot 4 (UST)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-1f74c494, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: it is empty, but a notice must say what to do first. It should say: keep the price key''s
    account without real code (a 7702 delegation still works), or close rounds through the owner''s settleStrike_MM.
    (the card was edited after this answer)'
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified LUNA price-round contract: rounds close on a price signed by the key in slot 6, and nothing
    writes slot 6 (setPriceFeed, which the old row named, writes slot 11). Moved to fixed-signer, PQ-17 INFORMATIONAL;
    the owner can still close rounds without a signature through settleStrike_MM. Refuter objected that the action
    was empty: reader had the author add it, backed by the owner-path checks. Dormant at the block (round not initialised).'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode compares the ecrecover result with slot 6 (codeless key, nonce 0); slot 6 is read but never stored; the owner's settleStrike_MM closes rounds unsigned"
  claims: "8e3ef1c6d884d6222aca416ec2225bd5c77fdecad16b04f508b773ab09f72545"
related: []
---

## What happens

This contract closes rounds with a LUNA price signed by one key it stored at deployment, and no function replaces that key. If that key's account takes real code, signed closing fails; the owner can still close a round itself. No round is open and it holds nothing.

## Evidence

- The [contract's code](https://etherscan.io/address/0x1f74c4945c5d94e41cf4583003de687c861d826b#code) compares the recovered signer with the stored key; an EIP-7702 delegation keeps working.
- Its [stored price key](https://etherscan.io/address/0xfceadafab14d46e20144f48824d0c09b1a03f2bc) is an account without code that has never sent a transaction.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. Selector 0x759947c9 (bytes data, bytes signature) requires the decoded kind to be 'prices' and the asset to equal the stored symbol in slot 5 (LUNA), hashes the data with the Ethereum signed-message prefix, calls the ecrecover precompile with all remaining gas (0x12f4-0x12f5) and requires the result to equal slot 6, else 'ValidationError'. It then checks the message timestamp against slot 1 within 600 seconds and calls the round-closing routine (0x21d6), which requires slot 1 > 0 ('Round not init') and writes the round's results. Slot 6 is read only by its getter (0xe4e06008) and by the recovery: the byte pair 0x6006 occurs three times in the code (the getter, a length offset for 'prices', the recovery read) and no write to slot 6 exists; the address setters write slot 7 (0xbc19a9e2) and slot 11 (setPriceFeed). The contract is not a proxy. Owner-only 0x01183203(uint256) (owner in slot 8, a live EOA) calls the same closing routine with a price it passes, without a signature; owner-only 0x01cceb38 sets slot 1. At the block slot 0 and slot 1 are 0, so closing reverts 'Round not init' until the owner or a new round sets slot 1.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: the old note's setter: setPriceFeed (0x724e78da) writes slot 11 (the price feed contract), not the signing key in slot 6; no function writes slot 6.
- Ruled out: an ERC-1271 path for a signer with code: the code has no isValidSignature selector (0x1626ba7e).
- Ruled out: a fixed gas amount: the recovery call forwards all remaining gas (GAS STATICCALL), so the higher price alone breaks nothing.
- Ruled out: a proxy or upgrade path: the scaffold read no proxy slot and no upgrade selector; the key cannot be changed by an upgrade either.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
