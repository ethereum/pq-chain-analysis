---
id: sp1helios-8f9e1624-sp1-helios-proof
format: 2
title: LUKSO light client on Ethereum trusts BN254 proofs classical computing forges
status: confirmed
severity: MEDIUM
justification: "A forged proof stores a false LUKSO header; the verifier is fixed, so a fix is a new client and adapter."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x8f9e162480ccc831ee2b038a14ef6b1b4f12d5be"
  name: "SP1Helios"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8f9e162480ccc831ee2b038a14ef6b1b4f12d5be#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xda7cbaf8ba296fed36344f3102b4394cc75d295c"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a LUKSO light client with a post-quantum proof check, and move the Hashi adapter and its readers to it."
evidence_level: source
checks:
- id: update-open
  source: "0x8f9e162480ccc831ee2b038a14ef6b1b4f12d5be"
  file: src/SP1Helios.sol
  line: 95
  has: "function update(bytes calldata proof, bytes calldata publicValues) external {"
  says: anyone may submit an update; there is no caller check
  for: [what, evidence-1]
- id: verify
  source: "0x8f9e162480ccc831ee2b038a14ef6b1b4f12d5be"
  file: src/SP1Helios.sol
  line: 103
  has: "ISP1Verifier(verifier).verifyProof(heliosProgramVkey, publicValues, proof);"
  says: an update needs an SP1 proof to pass the stored verifier
  for: [what, evidence-1]
- id: store
  source: "0x8f9e162480ccc831ee2b038a14ef6b1b4f12d5be"
  file: src/SP1Helios.sol
  line: 109
  has: "headers[po.newHead] = po.newHeader;"
  says: a verified update stores a new header from the proof's public values
  for: [what, evidence-1]
- id: verifier
  call: "0x8f9e162480ccc831ee2b038a14ef6b1b4f12d5be"
  fn: "verifier()(address)"
  is: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  says: the verifier stored in the client
  for: [what, evidence-1, justification]
- id: verifier-set-once
  source: "0x8f9e162480ccc831ee2b038a14ef6b1b4f12d5be"
  file: src/SP1Helios.sol
  line: 88
  has: "verifier = params.verifier;"
  says: only the constructor writes the verifier
  for: [justification, notes]
- id: vkey-setter
  source: "0x8f9e162480ccc831ee2b038a14ef6b1b4f12d5be"
  file: src/SP1Helios.sol
  line: 153
  has: "function updateHeliosProgramVkey(bytes32 newVkey) external onlyGuardian {"
  says: the guardian can replace the program key, not the verifier
  for: [justification, notes, action]
- id: guardian
  call: "0x8f9e162480ccc831ee2b038a14ef6b1b4f12d5be"
  fn: "guardian()(address)"
  is: "0xda7cbaf8ba296fed36344f3102b4394cc75d295c"
  says: the guardian
  for: [notes, admin]
- id: guardian-eoa
  code: "0xda7cbaf8ba296fed36344f3102b4394cc75d295c"
  is: empty
  says: the guardian is an account without code
  for: [notes]
- id: source-chain
  call: "0x8f9e162480ccc831ee2b038a14ef6b1b4f12d5be"
  fn: "SOURCE_CHAIN_ID()(uint256)"
  is: 42
  says: the client follows LUKSO (chain 42)
  for: [what, evidence-1]
- id: head
  call: "0x8f9e162480ccc831ee2b038a14ef6b1b4f12d5be"
  fn: "head()(uint256)"
  is: 4937568
  says: the latest LUKSO slot the client holds
  for: [notes]
- id: last-update
  logs: "0x8f9e162480ccc831ee2b038a14ef6b1b4f12d5be"
  topic: "0xfefccbcf6acd2cac524c1cb2d70450cabbec5bc95873e927c121d2d9b7924a02"
  from: 22223828
  to: 22223828
  has: "0x4b5760"
  says: the last update set the head to slot 4,937,568
  for: [notes]
- id: adapter-pointer
  call: "0xc039e9a0668250c79692db06889ceaf380578c6e"
  fn: "SP1_HELIOS_ADDRESS()(address)"
  is: "0x8f9e162480ccc831ee2b038a14ef6b1b4f12d5be"
  says: Hashi's SP1 Helios adapter reads this client, fixed at deployment
  for: [what, evidence-2]
- id: adapter-reads
  source: "0xc039e9a0668250c79692db06889ceaf380578c6e"
  file: contracts/adapters/SP1Helios/SP1HeliosAdapter.sol
  line: 90
  has: "bytes32 header = ISP1LightClient(SP1_HELIOS_ADDRESS).headers(slot);"
  says: the adapter proves LUKSO block hashes and messages against this client's headers
  for: [what, evidence-2]
- id: adapter-stores
  source: "0xc039e9a0668250c79692db06889ceaf380578c6e"
  file: contracts/adapters/SP1Helios/SP1HeliosAdapter.sol
  line: 86
  has: "_storeHash(SOURCE_CHAIN_ID, messageId, messageHash);"
  says: the adapter stores LUKSO message hashes for Hashi's readers
  for: [what, evidence-2]
- id: adapter-message
  logs: "0xc039e9a0668250c79692db06889ceaf380578c6e"
  topic: "0x7c57815e36323391c63e53a2fe2969599eb6dbcf52484a3bd8909aef4a6704d7"
  from: 22223835
  to: 22223835
  has: "0xc4b3c9a7e283cdc137fa6c36d74f74a5f4d4fac3c37af6ab988e551208196405"
  says: the adapter stored message 0xc4b3…6405
  for: [notes]
- id: gateway-route
  call: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  fn: "routes(bytes4)(address,bool)"
  args: ["0x4388a21c"]
  is: ["0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2", false]
  says: the gateway's v6.1.0 route is open
  for: [evidence-1, justification]
- id: gateway-pairing
  source: "0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2"
  file: Groth16Verifier.sol
  line: 557
  has: "success := staticcall(gas(), PRECOMPILE_VERIFY, f, 0x300, f, 0x20)"
  says: that route's verifier ends in the BN254 pairing precompile
  for: [evidence-1, justification]
- id: gateway-owner
  call: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  fn: "owner()(address)"
  is: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  says: the gateway owner
  for: [justification, notes]
- id: gateway-freeze
  source: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  file: SP1VerifierGateway.sol
  line: 54
  has: "function freezeRoute(bytes4 selector) external onlyOwner {"
  says: the gateway owner can freeze a route
  for: [justification, action, notes]
- id: safe-threshold
  call: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  fn: "getThreshold()(uint256)"
  is: 2
  says: the owner Safe needs two signatures
  for: [notes]
- id: yaru-hashi
  call: "0x5e499f1845dee19fd1efdd4a9bf17c21446f613e"
  fn: "HASHI()(address)"
  is: "0xa86bc62ac53dc86687ab6c15fdebc71ad51fb615"
  says: the executor's Hashi core
  for: [evidence-3, notes]
- id: yaru-source
  call: "0x5e499f1845dee19fd1efdd4a9bf17c21446f613e"
  fn: "SOURCE_CHAIN_ID()(uint256)"
  is: 42
  says: the executor follows LUKSO (chain 42)
  for: [evidence-3, notes]
- id: yaru-checks
  source: "0x5e499f1845dee19fd1efdd4a9bf17c21446f613e"
  file: Yaru.sol
  line: 40
  has: "!IHashi(HASHI).checkHashWithThresholdFromAdapters("
  says: the executor checks the message hash against its adapters
  for: [evidence-3, justification]
- id: manager-yaru
  call: "0xa1836695013ce41c487a6dbdd0ab137db603f036"
  fn: "getYaru()(address)"
  is: "0x5e499f1845dee19fd1efdd4a9bf17c21446f613e"
  says: the ISM's manager names this executor
  for: [evidence-3, notes]
- id: manager-chain
  call: "0xa1836695013ce41c487a6dbdd0ab137db603f036"
  fn: "getTargetChainID()(uint256)"
  is: 42
  says: the manager expects chain 42
  for: [evidence-3, notes]
- id: manager-target
  call: "0xa1836695013ce41c487a6dbdd0ab137db603f036"
  fn: "getTargetAddress()(address)"
  is: "0xd270f259198340da5987a350b04b88139d304562"
  says: the manager expects the LUKSO Hashi Hook as sender
  for: [evidence-3, notes]
- id: manager-threshold
  call: "0xa1836695013ce41c487a6dbdd0ab137db603f036"
  fn: "getExpectedThreshold()(uint8)"
  is: 1
  says: the manager accepts threshold 1
  for: [evidence-3, notes]
- id: manager-adapters
  call: "0xa1836695013ce41c487a6dbdd0ab137db603f036"
  fn: "getExpectedAdaptersHash()(bytes32)"
  is: "0xe4a1f7390e43b9af3c36a8fffb37e54824a97663af209044846a4b8bd480cb4e"
  says: the manager's expected adapters hash
  for: [evidence-3, notes]
- id: ism-validates
  source: "0x54f42816229f0022c2ecd4d05c9f823a9d7f3093"
  file: HashiISM.sol
  line: 36
  has: "_validateHashiMessage(sourceChainId, threshold, sender, adapters);"
  says: the ISM checks the message's sender, threshold and adapters
  for: [evidence-3, notes]
- id: ism-verify
  source: "0x54f42816229f0022c2ecd4d05c9f823a9d7f3093"
  file: HashiISM.sol
  line: 79
  has: "function verify("
  says: the ISM verifies Hyperlane messages against its approvals
  for: [evidence-3, notes]
- id: ism-3of3
  call: "0x10c82311163218d6ec8cfb42a6441f1794b5b579"
  fn: "modulesAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x54f42816229f0022c2ecd4d05c9f823a9d7f3093", "0x65b9b2ad51e38cdc8e62dd0c3c19995267dc177c", "0xf59f09c08e4ae8b510c8e6b0f56024e583cad0df"], 3]
  says: the route's ISM requires all three modules
  for: [evidence-3, justification]
- id: route-ism
  call: "0xda88228ffe15a4289cf3de0073501dfe25f0dcbf"
  fn: "interchainSecurityModule()(address)"
  is: "0x10c82311163218d6ec8cfb42a6441f1794b5b579"
  says: the DAI route uses the 3-of-3 ISM
  for: [evidence-3, justification]
- id: route-token
  call: "0xda88228ffe15a4289cf3de0073501dfe25f0dcbf"
  fn: "wrappedToken()(address)"
  is: "0x6b175474e89094c44da98b954eedeac495271d0f"
  says: the route's collateral is DAI
  for: [evidence-3, notes]
- id: route-balance
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: "balanceOf(address)(uint256)"
  args: ["0xda88228ffe15a4289cf3de0073501dfe25f0dcbf"]
  is: 14
  says: the route holds 14 wei of DAI
  for: [evidence-3, notes]
- id: executed
  logs: "0x5e499f1845dee19fd1efdd4a9bf17c21446f613e"
  topic: "0xdd1bdfea38460565f157126e887f629eef09468d58dcb316e9b432eaabe1463a"
  from: 22223836
  to: 22223836
  has: "0xc039e9a0668250c79692db06889ceaf380578c6e"
  says: the executor ran the message the adapter stored
  for: [evidence-3, notes]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a26928-cf94-7283-a8c2-4624df05d155, DeepSeek"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold: update stores headers on an SP1 proof through the fixed gateway's open BN254 route, the adapter reads them, and the 3-of-3 DAI route is the reader found."
  claims: "4f56ac5f57514c8f5eab70e2d276887205f2798c7f978d08de8939a166b71ea9"
- who: "skylenet:T-01a26928-cf94-7283-a8c2-4624df05d155, DeepSeek"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold: update stores headers on an SP1 proof through the fixed gateway's open BN254 route, the adapter reads them, and the 3-of-3 DAI route is the reader found."
  claims: "51d97ba2e58345406081c0eb7b1be7b815a4aeeba4a9236a65c22369b364adf1"
related:
- sp1verifiergateway-397a5f7f-sp1-gateway-route
- beaconlightclient-582c6c37-proof-verifier
---

## What happens

This contract keeps LUKSO block headers on Ethereum for Hashi's adapter, which proves LUKSO messages against them. Anyone may add a header with a proof the SP1 gateway checks with Groth16 over BN254. An attacker with classical computing and the setup's trapdoor forges one: a false header.

## Evidence

- [update](https://etherscan.io/address/0x8f9e162480ccc831ee2b038a14ef6b1b4f12d5be#code) stores a header once the proof passes the fixed verifier, the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code).
- [Hashi's adapter](https://etherscan.io/address/0xc039e9a0668250c79692db06889ceaf380578c6e#code) proves LUKSO block hashes and messages against this client's headers.
- [Yaru](https://etherscan.io/address/0x5e499f1845dee19fd1efdd4a9bf17c21446f613e#code) executes those messages into Hashi's ISM, one of the three checks a [DAI route](https://etherscan.io/address/0xda88228ffe15a4289cf3de0073501dfe25f0dcbf#code) requires.

## Reviewer notes

### Mechanism

update (SP1Helios.sol 95-140) is open: it checks the new head is ahead, calls verifyProof on the stored verifier
with the program key (103), then writes head, header, state root and sync committees (105-139). The verifier is the
SP1 gateway 0x397a…da9b, fixed in the constructor (88); the guardian, an EOA, can only change the program key (153).
Its open v6.1.0 route runs Groth16 over BN254 (Groth16Verifier.sol 557): the trapdoor passes any key and values. The
gateway owner, Safe 0xcafe…6878, can freeze a route, not repoint this client.

SP1HeliosAdapter 0xc039…8c6e reads headers(slot) here (90) and stores LUKSO message hashes (86). Yaru 0x5e49…613e
executes them: it checks the message hash against the adapters with Hashi (Yaru.sol 40) and calls onMessage.
HashiISM 0x54f4…3093 requires chain 42, the LUKSO Hashi Hook as sender, threshold 1 and this adapter's hash
(HashiISM.sol 36) before recording the approval its verify answers (79-91). The route here is the DAI route
0xda88…0cbf, whose ISM 0x10c8…b579 requires all three modules: a forged Hashi approval alone delivers nothing. The
headers are public, so a contract that trusts this client alone acts on a false header; the verifier is fixed, so
the fix is a new client and adapter.

### Checks

- Block 26,588,000: code, verifier, guardian, source chain and head; the adapter's pointer; the guardian has no
  code; the gateway's route, owner and Safe threshold.
- The last update (block 22,223,828) set the head to slot 4,937,568; the adapter stored message 0xc4b3…6405
  (22,223,835) and Yaru executed it (22,223,836) with adapters [0xc039…8c6e].
- Yaru's Hashi core 0xA86b…b615; manager 0xa183…f036 (yaru, chain 42, sender 0xd270…4562, threshold 1, adapters hash
  0xe4a1…cb4e); HashiISM 0x54f4…3093 validates and verifies.
- The route 0xda88…0cbf uses the 3-of-3 ISM 0x10c8…b579 ([HashiISM, 0x65b9…177c, 0xF59f…d0df], 3); its collateral
  is DAI and it holds 14 wei.
- Sourcify: the client, adapter, gateway, Yaru and HashiISM verified; the route's calls were read on chain.
- Value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0; the route's 14 wei of DAI.
- Ruled out: the 2-of-3 ISM 0x14db…d783 as the route's ISM (it names 0x10c8…b579); a route change by the gateway
  owner (freeze only; the verifier is fixed).

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-12: judged by parithosh:01a25a43-beea for #2048 (proposed MEDIUM: the verifier is fixed, so a fix is a
  new client and adapter, as for the DendrETH client's card).
- 2026-12-12: confirmed for #2058 by skylenet:T-01a26928-cf94-7283-a8c2-4624df05d155. The open question is
  answered: the reader found is the Hashi adapter, whose messages Yaru executes into HashiISM, one of three checks a
  DAI route requires; that route holds 14 wei and the Hashi check alone releases nothing. The headers are public and
  the verifier is fixed, so MEDIUM stands (a new client and adapter, as the cited cards).
