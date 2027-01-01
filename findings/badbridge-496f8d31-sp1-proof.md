---
id: badbridge-496f8d31-sp1-proof
format: 2
title: "BadBridge mints wrapped Cosmos NFTs on SP1 proofs classical computing forges"
status: confirmed
severity: HIGH
justification: "A forged proof mints wrapped NFTs of the forger's choosing; client, verifier and route are fixed and no admin exists."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x496f8d31ef5576a3f7057572829a74a90cf39e9a"
  name: "BadBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x496f8d31ef5576a3f7057572829a74a90cf39e9a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Stop bridging into it; only a new deployment with a post-quantum verifier fixes it, and no admin can change this one."
evidence_level: source
checks:
- id: verify-132
  source: "0x496f8d31ef5576a3f7057572829a74a90cf39e9a"
  file: BadBridge.sol
  line: 132
  has: client.VERIFIER().verifyProof(sp1Proof.vKey, sp1Proof.publicValues, sp1Proof.proof);
  says: the contract checks an SP1 proof with verifyProof
  for: [what, evidence-1]
- id: records
  source: "0x496f8d31ef5576a3f7057572829a74a90cf39e9a"
  file: BadBridge.sol
  line: 141
  has: "proven[tokenId] = recipient;"
  says: a passing proof records the recipient of each token id its public values carry
  for: [what, evidence-1, justification, whose]
- id: mint
  source: "0x496f8d31ef5576a3f7057572829a74a90cf39e9a"
  file: BadBridge.sol
  line: 154
  has: "_mint(_recipient(tokenId), tokenId);"
  says: claim mints the token id to the recipient the proof recorded
  for: [what, evidence-1, justification, whose]
- id: no-admin-source
  source: "0x496f8d31ef5576a3f7057572829a74a90cf39e9a"
  file: BadBridge.sol
  line: 48
  has: "No owner or admin. Every setting, contractURI included, is fixed at deploy."
  says: the source states no owner or admin exists and every setting is fixed at deploy
  for: [justification, action, notes]
- id: client-immutable
  source: "0x496f8d31ef5576a3f7057572829a74a90cf39e9a"
  file: BadBridge.sol
  line: 74
  has: "ISP1ICS07Tendermint public immutable CLIENT;"
  says: the client is immutable and resolved once at deploy
  for: [justification, evidence-2, action]
- id: client
  call: "0x496f8d31ef5576a3f7057572829a74a90cf39e9a"
  fn: "CLIENT()(address)"
  is: "0x4bb8a05d5b40df7a3b97770e1943461b681b62e9"
  says: the immutable client is the SP1 ICS-07 cosmoshub-0 client
  for: [what, evidence-2, justification]
- id: verifier
  call: "0x4bb8a05d5b40df7a3b97770e1943461b681b62e9"
  fn: "VERIFIER()(address)"
  is: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  says: the client checks proofs with Succinct's SP1 verifier gateway
  for: [what, evidence-2, justification]
- id: route
  call: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  fn: "routes(bytes4)(address,bool)"
  args: ["0x4388a21c"]
  is: ["0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2", false]
  says: the gateway routes the v6.1.0 selector to the v6.1.0 Groth16 verifier, unfrozen
  for: [what, evidence-2, justification]
- id: route-fixed
  source: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  file: src/SP1VerifierGateway.sol
  line: 45
  has: "revert RouteAlreadyExists(route.verifier);"
  says: addRoute refuses a selector that already has a verifier, so a route cannot be replaced
  for: [justification, evidence-2, action]
- id: no-unfreeze
  source: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  file: src/SP1VerifierGateway.sol
  line: 63
  has: "route.frozen = true;"
  says: the gateway owner can only freeze a route, never repoint or unfreeze it
  for: [justification, action]
- id: bn254
  bytecode: "0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2"
  has: 30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47
  says: the v6.1.0 verifier's code embeds BN254's base field modulus
  for: [what, evidence-2]
- id: no-proxy
  storage: "0x496f8d31ef5576a3f7057572829a74a90cf39e9a"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [justification, evidence-2]
- id: no-proxy-admin
  storage: "0x496f8d31ef5576a3f7057572829a74a90cf39e9a"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: the EIP-1967 admin slot is empty
  for: [justification, evidence-2]
- id: no-beacon
  storage: "0x496f8d31ef5576a3f7057572829a74a90cf39e9a"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: 0
  says: the beacon slot is empty
  for: [justification, evidence-2]
- id: no-eip1822
  storage: "0x496f8d31ef5576a3f7057572829a74a90cf39e9a"
  slot: "0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7"
  is: 0
  says: the EIP-1822 proxiable slot is empty
  for: [justification, evidence-2]
- id: no-zos
  storage: "0x496f8d31ef5576a3f7057572829a74a90cf39e9a"
  slot: "0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3"
  is: 0
  says: the ZeppelinOS implementation slot is empty
  for: [justification, evidence-2]
- id: no-zos-admin
  storage: "0x496f8d31ef5576a3f7057572829a74a90cf39e9a"
  slot: "0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b"
  is: 0
  says: the ZeppelinOS admin slot is empty
  for: [justification, evidence-2]
- id: no-owner
  selector: "0x496f8d31ef5576a3f7057572829a74a90cf39e9a"
  fn: owner()
  absent: true
  says: the contract has no owner function
  for: [justification, action]
- id: no-admin
  selector: "0x496f8d31ef5576a3f7057572829a74a90cf39e9a"
  fn: admin()
  absent: true
  says: the contract has no admin function
  for: [justification, action]
- id: no-upgrade
  selector: "0x496f8d31ef5576a3f7057572829a74a90cf39e9a"
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgrade function
  for: [justification, action]
- id: no-upgrade-call
  selector: "0x496f8d31ef5576a3f7057572829a74a90cf39e9a"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the contract has no upgrading proxy entry point
  for: [justification, action]
- id: no-transfer-owner
  selector: "0x496f8d31ef5576a3f7057572829a74a90cf39e9a"
  fn: transferOwnership(address)
  absent: true
  says: the contract has no ownership function to hand control to another party
  for: [justification, action]
- id: minted
  call: "0x496f8d31ef5576a3f7057572829a74a90cf39e9a"
  fn: "totalSupply()(uint256)"
  is: 20
  says: 20 wrapped tokens exist at the block, sparse across the bridged ids
  for: [notes, evidence-3]
- id: gateway-still
  call: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  fn: "owner()(address)"
  is: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  says: the gateway owner can add routes and freeze them, and its route for this verifier stays
  for: [justification, notes]
- id: first-claim
  source: "0x496f8d31ef5576a3f7057572829a74a90cf39e9a"
  file: src/BadBridge.sol
  line: 140
  has: "if (proven[tokenId] == address(0)) {"
  says: the first recipient proven for a token id keeps it, so a later proof for the same id changes nothing
  for: [what, notes]
- id: no-burn
  selector: "0x496f8d31ef5576a3f7057572829a74a90cf39e9a"
  fn: burn(uint256)
  absent: true
  says: the contract has no function that burns a wrapped token, so none goes back to the Hub
  for: [notes]
- id: escrow-open
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/4afbc912112176370ee286a69566de427cd0b168/bad-bridge-escrows/README.md"
  says: the Hub escrow is empty and still takes tokens; a simulated send by a real owner was accepted
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify at BadBridge.sol:132, proven[tokenId]=recipient at :141, _mint at :154; CLIENT() 0x4bb8a05d, VERIFIER() 0x397a5f7f, route 0x4388a21c to 0xb69f2584, no owner or upgrade selector at the block."
  claims: "1ff03ce7baef13fdef93dae380baa6cc5fbf4d1a7542be5ba671b8b62684de0a"
- who: "skylenet:T-01a2d23f-2fac-728c-8fff-a25eff8e436d, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,588,000: a forged SP1 proof records and mints the first claim; no burn exists, the Hub escrow is empty but open, and client, verifier and route are fixed."
  claims: "9582a09538dabe5bcff9e80362fc66fafb4feed7591300b91e2591b2151d6f09"
related:
- badbridge-496f8d31-signed-shortcut-lost
---

## What happens

Anyone can submit a batch of Cosmos Hub escrow entries with an SP1 proof; each entry mints its token id as a wrapped NFT, once. The proof is Groth16 over BN254, so an attacker with that classical computing forges one, mints tokens that were never escrowed, and takes a later depositor's claim.

## Evidence

- [BadBridge](https://etherscan.io/address/0x496f8d31ef5576a3f7057572829a74a90cf39e9a#code) checks the proof with the client's verifier (line 132), records each proven recipient (line 141) and mints it to that recipient (line 154); it has no owner or admin.
- Its client is immutable at deploy (line 74) and its [verifier](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code) routes selector 0x4388a21c to a Groth16 verifier over BN254 that nobody can replace or unfreeze.
- The [wrapped collection](https://etherscan.io/address/0x496f8d31ef5576a3f7057572829a74a90cf39e9a#code) holds 20 tokens at block 26,588,000; its escrow is on the Cosmos Hub, so this bridge holds no ETH or priced tokens.

## Reviewer notes

### Mechanism

submitBatch (line 122) asks the client for the consensus-state hash at the proof height, requires the client's membership program key, then calls client.VERIFIER().verifyProof (line 132). The client is an immutable SP1 ICS-07 cosmoshub-0 client, 0x4bb8a05d, and its verifier is Succinct's gateway 0x397a5f7f. The gateway sends selector 0x4388a21c to 0xb69f2584, SP1's v6.1.0 Groth16 verifier over BN254. Its owner can freeze that route, never repoint it. A passing proof records a recipient for each token id it carries (line 141), and claim mints the id to that recipient (line 154). With the setup trapdoor, recovered by classical computing at BN254's estimated 78 to 100 bits, a forger needs no escrow entry.

Rated HIGH: a forged proof creates a new NFT for the forger and releases no pooled value, and nobody can change the check, because the client, its verifier and the route are immutable and the contract has no admin.

What the depositor loses is his claim. The bridge goes one way: no wrapped NFT is ever burned or sent back (no-burn), so none redeems an escrowed one. But each token id can be proven once (first-claim), so a forger who names himself first holds the only wrapped NFT for that token. The escrow on the Cosmos Hub is empty today and still takes tokens (escrow-open). Its admin there can return a token to its sender, or replace the escrow's code; nothing says it will.

### Checks

- code at block 26,588,000: 7,537 bytes, verified on Sourcify and Blockscout (src/BadBridge.sol, solc 0.8.28).
- the EIP-1967 implementation and admin slots, the beacon slot, the EIP-1822 slot and both ZeppelinOS slots are empty at block 26,588,000; owner(), admin(), upgradeTo(address), upgradeToAndCall(address,bytes) and transferOwnership(address) are absent from the runtime code.
- CLIENT() = 0x4bb8a05d, its VERIFIER() = 0x397a5f7f, and routes(0x4388a21c) = (0xb69f2584, false) at block 26,588,000; the gateway's own code is not a proxy and its addRoute/freezeRoute source lines are checked above.
- the v6.1.0 verifier's 6,741-byte runtime embeds BN254's base field modulus ffd47; it is not a proxy.
- totalSupply() = 20 at the block; bridged users hold the wrapped tokens, and this address holds 0 wei and no priced token.
- the source read: no owner, admin, pause, selfdestruct or delegatecall; ROUTER, CLIENT and ESCROW are immutable; clientId is storage with no setter.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: lead ruled on #674 that NFTs count as funds; rated CRITICAL, value.basis set to escrow, and the gateway chain (CLIENT, VERIFIER, route, addRoute/freezeRoute) checked at block 26,588,000; wording moved to classical computing.
- 2027-01-01: CRITICAL to HIGH, step 3: a forged proof mints the claim and releases no escrow (the census on #7302). `value.basis` goes from escrow to held.
