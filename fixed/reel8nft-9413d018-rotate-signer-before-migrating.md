---
id: reel8nft-9413d018-rotate-signer-before-migrating
format: 2
title: 'Reel8NFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9413d018a91956cd2f196e70f2579fa58f5c6ea1'
  name: Reel8NFT
  code: verified
  code_url: https://etherscan.io/address/0x9413d018a91956cd2f196e70f2579fa58f5c6ea1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x03109751247a83e02359981143f5b592b0078781'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigningKey before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9413d018a91956cd2f196e70f2579fa58f5c6ea1'
  file: contracts/Reel8NFT.sol
  line: 61
  has: address recovered = ECDSA.recover(keccak256(abi.encodePacked(tokenQuantity, valueSent, mintId, expireAt,
    msg.s
  says: buy recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9413d018a91956cd2f196e70f2579fa58f5c6ea1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9413d018a91956cd2f196e70f2579fa58f5c6ea1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x9413d018a91956cd2f196e70f2579fa58f5c6ea1'
  file: contracts/Reel8NFT.sol
  line: 62
  has: 'require(recovered == signingKey, "Reel8.buy: Verification Failed");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x9413d018a91956cd2f196e70f2579fa58f5c6ea1'
  file: contracts/Reel8NFT.sol
  line: 167
  has: function setSigningKey
  says: setSigningKey changes the signer
  for:
  - action
  - evidence-2
  - justification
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: buy (Reel8NFT.sol:61-62) accepts only an ECDSA signature from the stored signingKey, with no 1271 path; setSigningKey (line 167) is onlyOwner, and the owner is a plain account with nonce 7."
  claims: "a9016e94146edbf360f0f472ed208c273e3d92783ed685e57a9a6948da60e69e"
related: []
---

## What happens

Reel8NFT accepts a call to buy only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigningKey changes the signer.

## Evidence

- [buy](https://etherscan.io/address/0x9413d018a91956cd2f196e70f2579fa58f5c6ea1#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigningKey](https://etherscan.io/address/0x9413d018a91956cd2f196e70f2579fa58f5c6ea1#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

buy (contracts/Reel8NFT.sol, line 56) recovers a signer on line 61 and tests it on line 62 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigningKey (contracts/Reel8NFT.sol, line 167) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
