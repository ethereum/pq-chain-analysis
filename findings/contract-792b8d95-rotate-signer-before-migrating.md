---
id: contract-792b8d95-rotate-signer-before-migrating
format: 2
title: Egg NFT sale stops if its signer key moves to real code unrotated
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x792b8d953ffa5e098011df2f22f35c571e611c76'
  code: bytecode
  code_url: https://etherscan.io/address/0x792b8d953ffa5e098011df2f22f35c571e611c76#code
  copies: 2
  family: 6cfa753a8292950345a150fa1962755d
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x792b8d953ffa5e098011df2f22f35c571e611c76'
  has: 600160009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16610ed7610ed18888888888610f35565b83610f71565b73ffffffffffffffffffffffffffffffffffffffff1614610f2d
  says: the signed mint reads slot 1 and requires the recovered address to equal it
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x792b8d953ffa5e098011df2f22f35c571e611c76'
  has: 60018684848460405160008152602001604052604051610faf9493929190611bd7565b6020604051602081039080840390855afa
  says: the recovery is a staticcall to precompile 1 with all remaining gas
  for:
  - evidence-1
- id: slot1
  storage: '0x792b8d953ffa5e098011df2f22f35c571e611c76'
  slot: '0x1'
  is: '0x000000000000000000000000f1ec035a9fb2beaa1be2ccfffe09cc18cf76c733'
  says: the stored signer
  for:
  - evidence-1
- id: slot0
  storage: '0x792b8d953ffa5e098011df2f22f35c571e611c76'
  slot: '0x0'
  is: '0x000000000000000000000000f256281825d7a1c301d3961a1329456ba31edcc6'
  says: the stored owner
  for:
  - evidence-2
- id: sim-ok
  call: '0x792b8d953ffa5e098011df2f22f35c571e611c76'
  data: '0xd71f8eae000000000000000000000000792b8d953ffa5e098011df2f22f35c571e611c760000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004125f63222938688b98241d9708991c8933f43d305967b7bfeb0b582af3a9694025dafee7a41a964f4affc7249d3cfe9dbfb8fb91b0f51b61d4f949e8d30638d6c1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  override:
    '0x792b8d953ffa5e098011df2f22f35c571e611c76':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  says: with the signer slot set to a test key, a mint signed by that key over (caller, token, price, deadline)
    succeeds
  for:
  - evidence-1
  - what
- id: sim-bad
  call: '0x792b8d953ffa5e098011df2f22f35c571e611c76'
  data: '0xd71f8eae000000000000000000000000792b8d953ffa5e098011df2f22f35c571e611c760000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004125f63222938688b98241d9708991c8933f43d305967b7bfeb0b582af3a9694025dafee7a41a964f4affc7249d3cfe9dbfb8fb91b0f51b61d4f949e8d30638d6c1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: sign is error
  says: the same call against the real signer is refused, so the stored key decides
  for:
  - evidence-1
  - what
- id: setsigner-store
  bytecode: '0x792b8d953ffa5e098011df2f22f35c571e611c76'
  has: 80600160006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: setSigner writes its argument into slot 1, the signer slot
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsigner-owner
  call: '0x792b8d953ffa5e098011df2f22f35c571e611c76'
  data: '0x6c19e7830000000000000000000000001111111111111111111111111111111111111111'
  from: '0xf256281825d7a1c301d3961a1329456ba31edcc6'
  is: 0x
  says: the owner can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsigner-other
  call: '0x792b8d953ffa5e098011df2f22f35c571e611c76'
  data: '0x6c19e7830000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: must call by owner
  says: anyone else cannot
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0xf256281825d7a1c301d3961a1329456ba31edcc6'
  is: 67
  says: the owner account has sent 67 transactions
  for:
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xf256281825d7a1c301d3961a1329456ba31edcc6'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: egg-proxy
  call: '0x5d18bc8a31fede868ce94f39813c8d0c3b2f4acc'
  fn: proxy()(address)
  is: '0x792b8d953ffa5e098011df2f22f35c571e611c76'
  says: the NFT names this contract its minter
  for:
  - evidence-3
  - what
- id: egg-supply
  call: '0x5d18bc8a31fede868ce94f39813c8d0c3b2f4acc'
  fn: totalSupply()(uint256)
  is: 0
  says: no egg has been minted
  for:
  - what
- id: egg-owner
  call: '0x5d18bc8a31fede868ce94f39813c8d0c3b2f4acc'
  fn: owner()(address)
  is: '0xf256281825d7a1c301d3961a1329456ba31edcc6'
  says: the NFT's owner is the same account
  for:
  - evidence-3
- id: mint-other
  call: '0x5d18bc8a31fede868ce94f39813c8d0c3b2f4acc'
  data: '0x755edd170000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: must call by proxy
  says: the NFT refuses mints from other callers
  for:
  - evidence-3
- id: mint-proxy
  call: '0x5d18bc8a31fede868ce94f39813c8d0c3b2f4acc'
  data: '0x755edd170000000000000000000000001111111111111111111111111111111111111111'
  from: '0x792b8d953ffa5e098011df2f22f35c571e611c76'
  is: 0x
  says: the NFT accepts a mint from this contract
  for:
  - evidence-3
- id: setproxy-owner
  call: '0x5d18bc8a31fede868ce94f39813c8d0c3b2f4acc'
  data: '0x97107d6d0000000000000000000000001111111111111111111111111111111111111111'
  from: '0xf256281825d7a1c301d3961a1329456ba31edcc6'
  is: 0x
  says: the NFT's owner can name another minter
  for:
  - evidence-3
- id: setproxy-other
  call: '0x5d18bc8a31fede868ce94f39813c8d0c3b2f4acc'
  data: '0x97107d6d0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-792b8d95, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed from bytecode: candidate INFORMATIONAL PQ-17; signed mint live, owner can replace
    the signer. Read by a reader, so not set aside.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sim-ok/sim-bad show slot 1 decides the mint and the path runs at the block; setSigner owner-only and the NFT's proxy() is this contract, as the card says"
  claims: "deab5c78a04ba6824ed6aa4d6d4e09321a6726cbe1d957dbe7cc827d0dd30c14"
related: []
---

## What happens

The contract mints an NFTEGG to a caller who pays a price a stored signer key approved with ECDSA. The path is open, though no egg has been minted yet. If the signer's account takes real code, minting stops until the owner replaces the key with setSigner; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x792b8d953ffa5e098011df2f22f35c571e611c76#code) checks the ECDSA-recovered address against its stored signer; a simulated mint signed by a stand-in key succeeds.
- setSigner replaces the signer and only the [owner](https://etherscan.io/address/0xf256281825d7a1c301d3961a1329456ba31edcc6), an account with 67 transactions sent, can call it.
- The [NFT](https://etherscan.io/address/0x5d18bc8a31fede868ce94f39813c8d0c3b2f4acc) takes mints only from this contract, and its owner, the same account, can name another minter.

## Reviewer notes

### Mechanism

Unverified code, read from its bytecode. Selector 0xd71f8eae(address token, uint256 price, uint256 deadline, bytes data, bytes sig), payable: requires the NFT at slot 2 (0x5d18…4acc, NFTEGG) to report a zero balance for the caller ('not make egg'), requires block.timestamp < deadline ('sign is expire'), hashes abi.encodePacked(data, msg.sender, token, price, deadline) with keccak256 (no prefix), splits the 65-byte signature and calls the ecrecover precompile with all gas, and requires the result to equal the address in slot 1 ('sign is error'). It then takes the price in ETH (token == this, msg.value == price) or by transferFrom of an ERC-20, and calls NFTEGG.mintTo(msg.sender). setSigner (0x6c19e783) and setEggAddress write slots 1 and 2; both, withdraw() and the two withdrawToken functions require msg.sender == slot 0 ('must call by owner'). NFTEGG.mintTo requires msg.sender == its proxy(), which is this contract; NFTEGG's owner (the same EOA) can change it with setProxy.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the code has no isValidSignature selector and compares the raw recovery with slot 1.
- Ruled out: a fixed gas amount: the ecrecover staticcall forwards GAS, so the rise in its cost breaks nothing by itself.
- Ruled out: a closed path: the signature carries its own deadline, there is no pause flag, the NFT still names this contract its minter, the owner EOA is live (nonce 67) and the signer key (nonce 0, no code) is presumed live.
- Ruled out: a proxy: no DELEGATECALL; the address runs its own code. Its only transactions were deployment and setEggAddress in May 2022 (explorer lead); NFTEGG totalSupply is 0.
- Ruled out: holdings: 0 ETH at the block; the explorer lists no token transfers to it (a lead only), so the card claims nothing about tokens. The owner can sweep ETH and tokens with withdraw and withdrawToken.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
