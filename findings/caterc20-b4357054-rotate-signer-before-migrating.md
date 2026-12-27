---
id: caterc20-b4357054-rotate-signer-before-migrating
format: 2
title: PORT3 token mints from other chains stop if Wormhole guardians take real code
status: confirmed
severity: HIGH
justification: "If seven guardians' accounts take real code, tokens sent here never arrive; only guardians can upgrade the core."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xb4357054c3da8d46ed642383f03139ac7f090343'
  name: CATERC20
  project: port3
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xb4357054c3da8d46ed642383f03139ac7f090343#code
  proxy_of: null
  copies: 5
  family: 52cb6e8f74a33018cf6226ef0f45f8aa
  upgradeable: 'no'
  admin: null
value:
  usd: 951
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: "Have Wormhole's guardians upgrade the core's signature check, or install a new set, before seven guardians' accounts take real code."
evidence_level: source
sources:
- who: "skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42, Ergo"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bridgeIn has no caller check and a real guardian message passes from an unrelated sender; the verifier was set once and owner is zero; six transfers make up the 952.35 USDT"
  claims: "e669ffd1633ea3d21ca53c071ab3dd21c4127e3b657f241ff2d773c842423ebf"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH on reading: another party loses, nothing but the guardians' 13-of-19 vote (rotate, current-only) prevents it, and no single key is needed (19 keys at the block). Card corrected to say who loses. Checks re-ran."
  claims: "c0d583596de94a94bcf985f0297030c1bad3ca880f80fba4dce68416aadca61a"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 28 checks and the header facts re-ran ok at the card's block (ref checks are written records). The contract's Wormhole verifier is fixed (no setter or upgrade, or an owner that is dead, zero or cannot replace it, as its checks show), so only the guardians' own guardian-set upgrade could prevent the loss. By the owner's answer of 2026-12-25 the signers' own vote is no update by a live admin or owner, so the CRITICAL row applies: no update path, and people who did nothing lose funds or have them locked for good."
  claims: "e72053a081f6dadd827717fb2ca31dd0333160802d4b7978abbea82d73126218"
related: []
unfixed: third-party
checks:
- id: core-upgrade
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: contracts/Governance.sol
  line: 27
  has: 'function submitContractUpgrade(bytes memory _vm) public {'
  says: a governance message that the guardians sign installs new code in the core
  for:
  - justification
  - action
  - notes
- id: core-upgrade-run
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/19c080520c3f6cfc33b52b5ad0fc9ce9712fb84f/verifier-upgrades/README.md'
  says: on a fork, 13 of 19 stand-in guardians upgrade the core and its answers then come from the new code; 12 are refused
  for:
  - justification
  - action
  - notes
- id: rotate
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  line: 79
  has: function submitNewGuardianSet(bytes memory _vm) public {
  says: the Wormhole core installs a new guardian set from a governance message
  for: [justification, action, notes]
- id: current-only
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  lines:
  - 197
  - 199
  has: if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {
  says: a governance message must be signed by the current guardian set
  for: [justification, action, notes]
- id: wormhole
  call: '0xb4357054c3da8d46ed642383f03139ac7f090343'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the token verifies messages with Wormhole core
  for:
  - what
  - evidence-1
- id: verify
  source: '0xb4357054c3da8d46ed642383f03139ac7f090343'
  file: CATERC20.sol
  line: 2261
  has: (IWormhole.VM memory vm, bool valid, string memory reason) = wormhole().parseAndVerifyVM(
  says: bridgeIn requires a valid Wormhole message
  for:
  - what
  - evidence-1
  - action
- id: mint
  source: '0xb4357054c3da8d46ed642383f03139ac7f090343'
  file: CATERC20.sol
  line: 2292
  has: function mint(address recipient, uint256 amount) public onlyOwner {
  says: mint is for the owner only, and the owner is the zero address
  for:
  - notes
- id: owner
  call: '0xb4357054c3da8d46ed642383f03139ac7f090343'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the token has no owner
  for:
  - what
  - evidence-2
  - justification
- id: no-setter
  selector: '0xb4357054c3da8d46ed642383f03139ac7f090343'
  fn: setWormhole(address)
  absent: true
  says: there is no external Wormhole setter
  for:
  - what
  - justification
  - evidence-2
  - action
- id: no-upgrade
  selector: '0xb4357054c3da8d46ed642383f03139ac7f090343'
  fn: upgradeTo(address)
  absent: true
  says: there is no upgrade function
  for:
  - justification
  - evidence-2
  - action
- id: no-upgrade2
  selector: '0xb4357054c3da8d46ed642383f03139ac7f090343'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: there is no upgrade-and-call function
  for:
  - justification
  - evidence-2
  - action
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: the Wormhole core recovers each guardian signature with ecrecover
  for:
  - what
  - justification
  - evidence-3
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: '13'
  says: 19 guardians need 13 signatures
  for:
  - what
  - justification
  - evidence-3
- id: open
  source: '0xb4357054c3da8d46ed642383f03139ac7f090343'
  file: CATERC20.sol
  line: 2257
  has: function bridgeIn(bytes memory encodedVm) external returns (bytes memory) {
  says: bridgeIn has no caller check
  for:
  - what
  - justification
  - evidence-1
- id: mint-in
  source: '0xb4357054c3da8d46ed642383f03139ac7f090343'
  file: CATERC20.sol
  line: 2285
  has: _mint(transferRecipient, nativeAmount);
  says: a verified message mints to the recipient it names
  for: [what, evidence-1, justification]
- id: burn-out
  source: '0xb4357054c3da8d46ed642383f03139ac7f090343'
  file: CATERC20.sol
  line: 2231
  has: _burn(_msgSender(), amount);
  says: bridging out burns the sender's tokens, and the other chain mints
  for:
  - notes
- id: set-once
  source: '0xb4357054c3da8d46ed642383f03139ac7f090343'
  file: CATERC20.sol
  lines:
  - 2193
  - 2197
  has: require(isInitialized() == false, "Already Initialized");
  says: initialize sets the verifier, once
  for:
  - what
  - justification
  - evidence-2
- id: initialized
  call: '0xb4357054c3da8d46ed642383f03139ac7f090343'
  fn: isInitialized()(bool)
  is: true
  says: the token is initialized at the block, so that function is closed and bridgeIn is open
  for:
  - what
  - justification
  - evidence-2
- id: name
  call: '0xb4357054c3da8d46ed642383f03139ac7f090343'
  fn: name()(string)
  is: Port3 Network
  says: the token's on-chain name
  for:
  - project
- id: used
  tx: '0x0e49cbec8f3ab085f966b226b80d4e24fce5bf7cf0bfa1310d744f245ab8cfeb'
  to: '0xb4357054c3da8d46ed642383f03139ac7f090343'
  ok: true
  says: a bridgeIn transaction of June 2025 minted a transfer from another chain
  for:
  - evidence-1
- id: used-anyone
  call: '0xb4357054c3da8d46ed642383f03139ac7f090343'
  data: '0x2d1fdb46000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000003f801000000040d0028e5ffc7fd63b2384ebc5da75a56ba632741bc86f690dd398cd218eb79435b9c13cea4fec6b53130a2ded81aad8319b589eb205398f58d3386b2374cefb8e8470001fb92708304ba80aec7496969db5ef8bbd73ea9e02614b558a35c60c1f17faf77419edc3b47f951d6fbc98b166a0ea7343e4ece4220634e17573b923169bb1629000466e9c6dbb45a91a883164a4ffee30c93081fc17482118f3ee090bada16c049376aa2d21dea858e1055ef6d2d290e2c6696699cbdf0d0a910939a02464e22c7640006e1a045dfa70bc3f85a9bc1420c551802f5078612ac81725bbe8a7bb4374cadef43242ed2a907c858739e1ac21483a8b6d64656ed9cb164284a0da0ab94b0710801077f1b21343576d12cf13d7d8c9377127be893199755b0af9f1013e4ccc2bf9c9613b9940d5c3cdb1130e6d2809b494230fc12939cc355afd47bd234c0a4b43f140009fc4b00935ddd8ac34e316977662481e5619a1b020641401bfee884fc8e89a54a0a1484239d3fe743bcd93f2e45c9ea44d33eb2dba62d7b375000a96a94f67825010a2c4497693d77ee2ae2f37c5d666fcba90eae919ccdc72921c8a1c58d885da48744bc85932a950d63c8eb3008073918532ab55c1a10898be960b5d6894102e5c4000b48137d72a98cd3f0460d03df98676ab235664c87fd88ae89be1ab49af45030e06961095fd7d27c7b670880a71e412383115704cda838c8dfa3977bf5e8d9acd6010c83556b49491603be81d5d1bb1ac7f183f8192492b130e68a6737d15fd6da12673817e2f8107b8df8940122757d2b370dfd047c4a64da53447dd5f8139d8ecb49010d7121a3e12db22e3289bc063066a85d9934703265720fa44db7ade361e079f00e07a9c073d44a75dd51742858c5af236b108ee31c742a17c4cb496d66baaef603010e62bff2e5f9f3439688ebd9da18868df5fc65737eac234e9f52fd7da39351cc0e0c4625af7f81efeaad837e2d6bbcd3e01de1d4f7240aa80e06affa63d5efc780010fbf6fdb6db8025b9ac799c6bfe86ab8bff48981adbdec73c65f793f422c061de8715914e4d3808b2b6bd9751235e973b19de027739cdbf082600149c3e6d59a7700106c3ebeecde148adba40153171c0386a494d7122ffd0c229b03857b1f184e819c4354138d9f75562cf05bd11ef2c5db025f45b1f54588ac633dd35635d251aad500683fed8aff5901000005000000000000000000000000b4357054c3da8d46ed642383f03139ac7f0903430000000000000158c80000000000000000000000000000000000000000000003e493b32f8346f97b80000000000000000000000000b4357054c3da8d46ed642383f03139ac7f09034300050000000000000000000000006dbecd978c534105348920e35eeea28a9dccce5e0002120000000000000000'
  from: '0x000000000000000000000000000000000000d00d'
  at: 22629642
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000650000000000000000000000000000000000000000000003e493b32f8346f97b80000000000000000000000000b4357054c3da8d46ed642383f03139ac7f09034300050000000000000000000000006dbecd978c534105348920e35eeea28a9dccce5e000212000000000000000000000000000000000000000000000000000000'
  says: one block earlier, the same guardian-signed message passes when an unrelated account sends it
  for:
  - what
  - justification
  - evidence-1
- id: usdt-now
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb4357054c3da8d46ed642383f03139ac7f090343'
  is: 952350000
  says: the contract holds 952.35 USDT at the block
  for:
  - whose
  - notes
- id: usdt-before
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb4357054c3da8d46ed642383f03139ac7f090343'
  at: 18954400
  is: 0
  says: it held no USDT before the first of six transfers
  for:
  - whose
  - notes
- id: usdt-after
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb4357054c3da8d46ed642383f03139ac7f090343'
  at: 18958355
  is: 952350000
  says: after the sixth it held what it holds now
  for:
  - whose
  - notes
- id: usdt-1
  tx: '0xeb31c3b1fef9c986a60992fb5b13ceb47efaa3e2f0f14681ee82355eda4f0b9f'
  to: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  ok: true
  says: an account sent the contract 100 USDT by a direct transfer
  for:
  - whose
  - notes
- id: usdt-2
  tx: '0xa57d69c036ea63610ed48ee39bff958c5c91f4d5a86669932a58316a926e651d'
  to: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  ok: true
  says: an account sent the contract 500 USDT by a direct transfer
  for:
  - whose
  - notes
- id: usdt-3
  tx: '0xdb715259773ca63c47b664b759dad7b5f8d5eb732717c961449e7dcbe29e190f'
  to: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  ok: true
  says: an account sent the contract 100 USDT by a direct transfer
  for:
  - whose
  - notes
- id: usdt-4
  tx: '0xc145bbd8be3fdc876619b3d745c66f387e1ea1432c82c1740ab705b36346523e'
  to: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  ok: true
  says: an account sent the contract 100 USDT by a direct transfer
  for:
  - whose
  - notes
- id: usdt-5
  tx: '0x3311fa16df27b371bba4b9ea8476b198855b8daf8e2bf9f51d48db019a90839c'
  to: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  ok: true
  says: an account sent the contract 52.35 USDT by a direct transfer
  for:
  - whose
  - notes
- id: usdt-6
  tx: '0xab0a5dc2f20d6183f8c1da59ac6361b4a1967a8f6930160d9790bf5d4e4cee68'
  to: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  ok: true
  says: an account sent the contract 100 USDT by a direct transfer
  for:
  - whose
  - notes
---

## What happens

This token mints PORT3 when a Wormhole message says it was sent from another chain. Whoever submits it can't make a guardian vouch, so once seven of the 19 guardians' accounts take real code, no message passes, and holders whose tokens left the other chain get nothing here.

## Evidence

- [bridgeIn](https://etherscan.io/address/0xb4357054c3da8d46ed642383f03139ac7f090343#code) mints once the Wormhole core verifies a message, whoever sends it, as [in June 2025](https://etherscan.io/tx/0x0e49cbec8f3ab085f966b226b80d4e24fce5bf7cf0bfa1310d744f245ab8cfeb).
- The [token](https://etherscan.io/address/0xb4357054c3da8d46ed642383f03139ac7f090343#code) has no owner, no upgrade function and no Wormhole setter; its verifier was set once, at setup.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ecrecover; 13 of 19 guardians form a quorum.

## Reviewer notes

### Mechanism

Holders lose what they burned elsewhere and can't have minted here. The token has no owner, no setter and no upgrade, so only the core's guardians can help.

bridgeIn (line 2257, no caller check) calls wormhole().parseAndVerifyVM (line 2261), checks the emitter against the registered token contracts, and mints to the recipient the message names (line 2285). A guardian with real code stops counting under EIP-8151; once too few guardians are left for 13 signatures, bridgeIn reverts. A transfer burned on another chain (line 2231, in the code here) then cannot be minted on Ethereum. setWormhole is internal and called only in initialize (line 2197), which is onlyOwner and closed once the token is initialized; mint (line 2292) is onlyOwner too, and owner() is the zero address.

The path is open: a guardian-signed message of June 2025 passes one block before it was mined, from an unrelated sender too. The update is a guardian-set upgrade in the Wormhole core (submitNewGuardianSet), signed by the current set's 13-of-19 quorum: one guardian migrating leaves 18 of 19, enough for 13. The core itself can be upgraded by a message that 13 of its 19 guardians sign (submitContractUpgrade), and the new code then answers the check made here (core-upgrade-run).

### Checks

- Header facts: this address alone, at block 26,660,000.
- Whose the balance is: 952.35 USDT came in six direct transfers from six accounts, between blocks 18,954,401 and 18,958,355. The balance was zero before the first, and after the last it was what it is at the block. So the money is its senders', whatever the guardians do.
- Ruled out: guardians or an operator as the only senders: bridgeIn takes any caller.
- Ruled out: another verifier: no setWormhole(address), upgradeTo(address) or upgradeToAndCall(address,bytes) selector in the runtime code.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #3951: confirmed by a second reader: whose the USDT is read from its six transfers, the open caller and a real mint added, and the action no longer asks for a successor bridge.
- 2026-12-25: INFORMATIONAL to HIGH by R4 (the lead's reading, 2026-12-25), not CRITICAL: the guardians replace their keys by a 13-of-19 guardian-set upgrade.
- 2026-12-25: #5360 (second reader): HIGH rests on the lead's reading (#5325, 13:05 UTC), not yet confirmed by the owner. The card now says who loses and why nothing else prevents it.
- 2026-12-26: HIGH to CRITICAL by the owner's answer of 2026-12-25: the signers' own key change is no update by a live admin or owner (R4).
- 2026-12-27: #5701: CRITICAL to HIGH by the census session's reading on #5690 (#5330's Q1) and R4: Wormhole's guardians can upgrade the core's check.
