---
id: mydemo-3a151f06-fixed-signer
format: 2
title: NFT signed mints stop if the fixed signer account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the signed mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a151f0630cd8833e0c2485597c5843e976bc364'
  name: MyDemo
  code: verified
  code_url: https://etherscan.io/address/0x3a151f0630cd8833e0c2485597c5843e976bc364#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa6e236fb3180df394afb3c7a691993f1971e11e4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer account free of real code while signed mints are needed; replacing the key needs a new deployment.
evidence_level: source
checks:
- id: signer-const
  source: '0x3a151f0630cd8833e0c2485597c5843e976bc364'
  file: contracts/csoft-demo-mainnet/EIP712Whitelist.sol
  line: 7
  has: address private constant SIGNER_ADDRESS= 0x6e4d5431b9EE9Be61E73130F51C96c9c017495fE;
  says: the signer is a constant fixed in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec-verify
  source: '0x3a151f0630cd8833e0c2485597c5843e976bc364'
  file: contracts/csoft-demo-mainnet/EIP712Whitelist.sol
  lines:
  - 28
  - 29
  has: bool isSigner = signer == SIGNER_ADDRESS;
  says: the discount ticket is recovered with ECDSA and compared with the constant signer
  for:
  - evidence-1
  - what
- id: rec-simple
  source: '0x3a151f0630cd8833e0c2485597c5843e976bc364'
  file: contracts/csoft-demo-mainnet/EIP712Whitelist.sol
  lines:
  - 45
  - 46
  has: address signer = ECDSA.recover(digest, signature);
  says: the private-sale ticket is recovered with ECDSA and compared with the constant signer
  for:
  - evidence-1
  - justification
  - what
- id: private-gate
  source: '0x3a151f0630cd8833e0c2485597c5843e976bc364'
  file: contracts/csoft-demo-mainnet/CsoftDemo.sol
  line: 89
  has: require(simpleVerify(signature), "Invalid Signature");
  says: privateMint requires the signer's ticket
  for:
  - what
- id: wl-gate
  source: '0x3a151f0630cd8833e0c2485597c5843e976bc364'
  file: contracts/csoft-demo-mainnet/CsoftDemo.sol
  line: 108
  has: require(verify(msg.sender, nonce, price, startAt, endAt, signature), "Invalid signatrue");
  says: whitelistMint requires the signer's ticket
  for:
  - what
- id: public-fn
  source: '0x3a151f0630cd8833e0c2485597c5843e976bc364'
  file: contracts/csoft-demo-mainnet/CsoftDemo.sol
  lines:
  - 119
  - 124
  has: require(publicSale, "Public Sale Not Allowed");
  says: publicMint needs only the public sale flag, no signature
  for:
  - justification
  - what
- id: public-on
  call: '0x3a151f0630cd8833e0c2485597c5843e976bc364'
  fn: publicSale()(bool)
  is: true
  says: the public sale is on
  for:
  - justification
  - what
- id: private-on
  call: '0x3a151f0630cd8833e0c2485597c5843e976bc364'
  fn: privateSale()(bool)
  is: true
  says: the private sale is on
  for:
  - what
- id: supply
  call: '0x3a151f0630cd8833e0c2485597c5843e976bc364'
  fn: tokenIdCurrent()(uint256)
  is: 5
  says: 5 tokens are minted, below the private cap of 10 and the total cap of 30
  for:
  - what
- id: signer-code
  code: '0x6e4d5431b9ee9be61e73130f51c96c9c017495fe'
  is: empty
  says: the signer account has no code
  for:
  - action
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0x6e4d5431b9ee9be61e73130f51c96c9c017495fe'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - evidence-2
- id: "who-sends"
  source: "0x3a151f0630cd8833e0c2485597c5843e976bc364"
  file: "contracts/csoft-demo-mainnet/CsoftDemo.sol"
  line: 92
  has: "_safeMint(msg.sender);"
  says: "privateMint acts for its sender: buyers send it with the signature"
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
- who: r-3a151f06, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MyDemo NFT (verified): private and discount mints (verify, simpleVerify) accept only tickets
    signed by a constant signer via ECDSA.recover, with no ERC-1271 path, setter or proxy. Migration notice (PQ-17),
    re-rated from MEDIUM to INFORMATIONAL: buyers pay in the same call as the mint, so nothing relied on is voided.
    Both sales on, 5 minted, holds 0 ETH, publicMint needs no signature. whose empty. Refuter agreed; no corrections.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: Signed-mint claims settled: both verifies ECDSA.recover and compare to constant SIGNER_ADDRESS (EIP712Whitelist.sol:7,28-29,45-46), no setter or proxy, signer code empty nonce 0, sales on."
  claims: "f694c3f88b59e187c434b9e878e9fa1aa15245cfb187e78f3fafada88b931ca1"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: only the private and discount signed mints stop; public mint needs no signature; 0 ETH held; the signer is a Solidity constant, so third-party holds."
  claims: "7eecc60a36adbe5f29def502d0280ce557e5f83fdbc240b38ea81f547f2ac204"
related: []
---

## What happens

This NFT sells its private and discount mints only with a ticket signed by one key fixed in its code. Both sales are open, and the signer account has no real code. If it takes real code, signed mints stop for good, and the public mint needs no signature. Buyers cannot make it vouch.

## Evidence

- The [verified source](https://etherscan.io/address/0x3a151f0630cd8833e0c2485597c5843e976bc364#code) recovers each ticket with ECDSA and compares it with a constant signer address.
- The [signer account](https://etherscan.io/address/0x6e4d5431b9EE9Be61E73130F51C96c9c017495fE) has no code and has never sent a transaction.

## Reviewer notes

### Mechanism

privateMint (lines 83-94) requires privateSale, supply below 10 and simpleVerify(signature); whitelistMint (lines 100-113) requires an unused nonce, a time window and verify(...). Both verify functions (EIP712Whitelist.sol lines 15-48) build an EIP-712 digest, call OpenZeppelin ECDSA.recover (ecrecover) and compare the result with the constant SIGNER_ADDRESS (line 7). No function sets the signer and the contract is not a proxy. publicMint (lines 119-129) needs only publicSale, which is on. At the block 5 tokens exist, privateSale and publicSale are true, the contract holds 0 ETH, and withdraw sends any ETH to a fixed wallet. Amended text: buyers need the key's signature and lose the signed mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the signer: both verify functions call ECDSA.recover and compare with the constant only (lines 28-29, 45-46).
- Ruled out: a setter or upgrade for the signer: it is a Solidity constant and the contract is not a proxy.
- Ruled out: a closed path: privateSale is true and 5 of 10 private tokens are minted; whitelistMint has no sale flag.
- Ruled out: locked funds: the contract holds 0 ETH, and withdraw is callable by anyone and needs no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
