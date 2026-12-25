---
id: game2nftbridge-eth-c54dc271-signer-key
format: 2
title: "Game bridge takes NFTs in on one stored key's forgeable signature"
status: confirmed
severity: LOW
justification: "Forging it only deposits the caller's own NFT; the admin can replace the key by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc54dc2717a9e13cb8c07aa39023e31ce57ee893b"
  name: "Game2NFTBridge_ETH"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc54dc2717a9e13cb8c07aa39023e31ce57ee893b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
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
  source: "0xc54dc2717a9e13cb8c07aa39023e31ce57ee893b"
  file: "contracts/Game2NFTBridge_ETH.sol"
  line: 76
  has: "address signer = ECDSA.recover(ethSignedMessageHash, signature);"
  says: "dock recovers a signer with ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "no-1271-legacy"
  bytecode: "0xc54dc2717a9e13cb8c07aa39023e31ce57ee893b"
  has: "20c13b0b"
  absent: true
  says: "the code holds no legacy isValidSignature selector"
  for: [evidence-1, what, notes]
- id: "match"
  source: "0xc54dc2717a9e13cb8c07aa39023e31ce57ee893b"
  file: "contracts/Game2NFTBridge_ETH.sol"
  line: 77
  has: "require(signer == serverSigner, \"Game2NFTBridge: invalid signature\");"
  says: "the recovered address must be the signer it keeps in storage"
  for: [evidence-1, what, justification, action, notes]
- id: "setter"
  source: "0xc54dc2717a9e13cb8c07aa39023e31ce57ee893b"
  file: "contracts/Game2NFTBridge_ETH.sol"
  line: 100
  has: "function setServerSigner"
  says: "setServerSigner changes the signer"
  for: [evidence-2, what, justification, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: game bridge takes NFTs in on one stored key's forgeable signature."
  claims: "13ff0d3d732a6fbea135a8ee11872893c980b08ca8020e8fb61a4f290adb0fd4"
related:
- game2nftbridge-eth-c54dc271-rotate-signer-before-migrating
---

## What happens

A player hands a game NFT to this bridge with an order that one stored key signed with ECDSA. A quantum attacker who derives that key can sign deposits of its own NFTs. NFTs held here leave only when the game server's account sends them.

## Evidence

- [dock](https://etherscan.io/address/0xc54dc2717a9e13cb8c07aa39023e31ce57ee893b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setServerSigner](https://etherscan.io/address/0xc54dc2717a9e13cb8c07aa39023e31ce57ee893b#code) changes the signer; only a role holder can call it.

## Reviewer notes

### Mechanism

dock recovers the signer of the order id, the token, the expiry, this address and the chain id with ECDSA, requires serverSigner() and pulls the NFT from the caller, who must own it. depart sends NFTs out and needs GAME_SERVER_ROLE of the caller, no signature. setServerSigner is the admin's. Not a proxy. The signed path is live: dock is open to any account's NFT and requires the stored serverSigner. Rated LOW (exposure rubric): nothing held can be taken through the check.

### Checks

- eth_getCode at block 26,700,000: 6,611 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xc54dc2717a9e13cb8c07aa39023e31ce57ee893b: verified, name Game2NFTBridge_ETH
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: an NFT leaving on a signature: depart checks the caller's role.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
