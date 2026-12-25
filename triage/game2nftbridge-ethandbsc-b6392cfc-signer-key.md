---
id: game2nftbridge-ethandbsc-b6392cfc-signer-key
format: 2
title: "Game bridge takes NFTs in on one stored key's forgeable signature"
status: candidate
severity: LOW
justification: "Forging it only deposits the caller's own NFT; the admin can replace the key by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xb6392cfc65d578122d9fc5054201ad1a6a2fb257"
  name: "Game2NFTBridge_ETHAndBSC"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb6392cfc65d578122d9fc5054201ad1a6a2fb257#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Deploy a bridge that checks its orders with a post-quantum signature."
evidence_level: source
checks:
- id: "recover"
  source: "0xb6392cfc65d578122d9fc5054201ad1a6a2fb257"
  file: "contracts/Game2NFTBridge_ETHAndBSC.sol"
  line: 64
  has: "address signer = ECDSA.recover(ethSignedMessageHash, signature);"
  says: "dock recovers a signer with ECDSA"
  for: [evidence-1, what, justification, action]
- id: "no-1271-legacy"
  bytecode: "0xb6392cfc65d578122d9fc5054201ad1a6a2fb257"
  has: "20c13b0b"
  absent: true
  says: "the code holds no legacy isValidSignature selector"
  for: [evidence-1, what]
- id: "match"
  source: "0xb6392cfc65d578122d9fc5054201ad1a6a2fb257"
  file: "contracts/Game2NFTBridge_ETHAndBSC.sol"
  line: 65
  has: "require(signer == serverSigner, \"Game2NFTBridge: invalid signature\");"
  says: "the recovered address must be the signer it keeps in storage"
  for: [evidence-1, what, justification, action]
- id: "setter"
  source: "0xb6392cfc65d578122d9fc5054201ad1a6a2fb257"
  file: "contracts/Game2NFTBridge_ETHAndBSC.sol"
  line: 78
  has: "function setServerSigner"
  says: "setServerSigner changes the signer"
  for: [evidence-2, what, justification]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- game2nftbridge-ethandbsc-b6392cfc-rotate-signer-before-migrating
---

## What happens

A player hands a game NFT to this bridge with an order that one stored key signed with ECDSA. A quantum attacker who derives that key can sign deposits of its own NFTs. NFTs held here leave only when the game server's account sends them.

## Evidence

- [dock](https://etherscan.io/address/0xb6392cfc65d578122d9fc5054201ad1a6a2fb257#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setServerSigner](https://etherscan.io/address/0xb6392cfc65d578122d9fc5054201ad1a6a2fb257#code) changes the signer; only a role holder can call it.

## Reviewer notes

### Mechanism

dock recovers the signer of the order id, the token, the expiry, this address and the chain id with ECDSA, requires serverSigner() and pulls the NFT from the caller, who must own it. depart sends NFTs out and needs GAME_SERVER_ROLE of the caller, no signature. setServerSigner is the admin's. Not a proxy. Rated LOW (exposure rubric): nothing held can be taken through the check.

### Checks

- eth_getCode at block 26,700,000: 4,867 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xb6392cfc65d578122d9fc5054201ad1a6a2fb257: verified, name Game2NFTBridge_ETHAndBSC
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: an NFT leaving on a signature: depart checks the caller's role.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
