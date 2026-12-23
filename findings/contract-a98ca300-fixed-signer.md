---
id: contract-a98ca300-fixed-signer
format: 2
title: Signed actions stop if the one signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, traders lose the deposit or purchase and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa98ca300b4db75a701d49bdeb340fbdf4bd25d39'
  code: bytecode
  code_url: https://etherscan.io/address/0xa98ca300b4db75a701d49bdeb340fbdf4bd25d39#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5756326dea5b548ba92a483169d88681a521a245'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer key's account free of real code while this contract should accept its signatures.
evidence_level: bytecode
checks:
- id: signer-const
  bytecode: '0xa98ca300b4db75a701d49bdeb340fbdf4bd25d39'
  has: 7f00000000000000000000000032da57e736e05f75aa4fae2e9be60fd90449272673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16
  says: the recovered address is compared with a signer constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0xa98ca300b4db75a701d49bdeb340fbdf4bd25d39'
  has: 6020604051602081039080840390855afa158015
  says: the precompile call gets all remaining gas
  for:
  - what
- id: not-proxy
  code: '0xa98ca300b4db75a701d49bdeb340fbdf4bd25d39'
  is: contract
  bytes: 10791
  says: the address holds its own code, which fixes the signer
  for:
  - justification
- id: signer-code
  code: '0x32da57e736e05f75aa4fae2e9be60fd904492726'
  is: delegation
  target: '0x096965cceb716c99256a0fe5994873c184a8b1a6'
  says: the signer account is an EIP-7702 delegated account
  for:
  - action
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa98ca300b4db75a701d49bdeb340fbdf4bd25d39'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: nft
  call: '0x57f1887a8bf19b14fc0df6fd9b2acc9af147ea85'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa98ca300b4db75a701d49bdeb340fbdf4bd25d39'
  is: '0'
  says: the contract holds none of the NFTs it handles
  for:
  - what
- id: updated
  call: '0xa98ca300b4db75a701d49bdeb340fbdf4bd25d39'
  fn: lastUpdatedAt()(uint256)
  is: '1663739651'
  says: the price was last updated on 2022-09-21
  for:
  - what
- id: "who-sends"
  tx: "0xf522027c9a244de48671f11f2cc1a65c9f7947cce3eff9b405731e7f50c230c2"
  to: "0xa98ca300b4db75a701d49bdeb340fbdf4bd25d39"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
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
- who: r-a98ca300, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified contract: the price update (0x292ce582) and the NFT deposit (0xbe8e132f) need a signature
    from a key constant in the code (0x32da...2726, the Reservoir oracle signer of this lane''s PriceOracle 0x822b4c47;
    an EIP-7702 delegation today), recovered with all gas, no setter; withdrawAll needs no signature and no direct
    call sets the price (PQ-17). Re-rated from MEDIUM to INFORMATIONAL PQ-17; dormant (price last set 2022-09-21,
    holds nothing). Stays a candidate (bytecode only). The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares the recovered address with constant 0x32da57e7\u2026; contract is not a proxy; signer holds only an EIP-7702 delegation; balances and lastUpdatedAt match"
  claims: "d5046ef8c5f4d4093902601614a891c4a1209ca8d6a9f4de9149ea44e0177198"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: traders hold the key's signature and lose the deposit or purchase; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "5a7a8199b94d3ef6277a97c98879612b532007fb9f5d4504a96ae16499afaaa6"
related: []
---

## What happens

This contract accepts signed messages only when ECDSA recovers one signer address written into its code. If that account takes real code, every signed call fails. Traders cannot make it vouch; an EIP-7702 delegation keeps working. It holds nothing and its price was last updated in September 2022.

## Evidence

- The [contract code](https://etherscan.io/address/0xa98ca300b4db75a701d49bdeb340fbdf4bd25d39#code) compares the recovered address with the constant 0x32da57e736e05f75aa4fae2e9be60fd904492726.
- The [signer account](https://etherscan.io/address/0x32da57e736e05f75aa4fae2e9be60fd904492726) holds an EIP-7702 delegation, not real code.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. The verifier prefixes the hash with the Ethereum signed message header, calls the ecrecover precompile with all remaining gas (GAS then STATICCALL at 0x1ca4), and compares the result with the immutable 0x32da57e736e05f75aa4fae2e9be60fd904492726 (PUSH32 at 0x1cc3, EQ). The verifier is reached from three call sites (signed deposit and price paths per the decompiler). No storage slot holds the signer and the contract is no proxy, so nothing can replace the key. Amended text: traders send the key's signature and lose the deposit or purchase when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS before the only STATICCALL).
- Ruled out: a setter or upgrade for the signer: the signer is a code constant; the contract has no DELEGATECALL and no proxy slot.
- Ruled out: locked value: the contract holds no ETH and no tokens of the NFT collection it handles at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
