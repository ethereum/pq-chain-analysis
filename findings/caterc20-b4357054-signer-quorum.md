---
id: caterc20-b4357054-signer-quorum
format: 2
title: "PORT3 token mints on forgeable Wormhole guardian signatures"
status: confirmed
severity: HIGH
justification: "Forged guardian keys mint PORT3 that dilutes every holder; the token has no owner and no way to change its check."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xb4357054c3da8d46ed642383f03139ac7f090343"
  name: "CATERC20"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb4357054c3da8d46ed642383f03139ac7f090343#code
  proxy_of:
  copies: 5
  family: 52cb6e8f74a33018cf6226ef0f45f8aa
  upgradeable: "no"
  admin:
value:
  usd: 951
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move holders to a new token that checks post-quantum signatures: nobody can change this one."
evidence_level: source
checks:
- id: "wormhole"
  call: "0xb4357054c3da8d46ed642383f03139ac7f090343"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the token verifies messages with Wormhole core"
  for:
  - what
  - evidence-1
- id: "verify"
  source: "0xb4357054c3da8d46ed642383f03139ac7f090343"
  file: "CATERC20.sol"
  line: 2261
  has: "(IWormhole.VM memory vm, bool valid, string memory reason) = wormhole().parseAndVerifyVM("
  says: "bridgeIn requires a valid Wormhole message"
  for:
  - what
  - evidence-1
  - justification
- id: "owner"
  call: "0xb4357054c3da8d46ed642383f03139ac7f090343"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the token has no owner"
  for: [evidence-3, justification, action]
- id: "no-setter"
  selector: "0xb4357054c3da8d46ed642383f03139ac7f090343"
  fn: "setWormhole(address)"
  absent: true
  says: "there is no external Wormhole setter"
  for: [evidence-3, justification, action]
- id: "no-upgrade"
  selector: "0xb4357054c3da8d46ed642383f03139ac7f090343"
  fn: "upgradeTo(address)"
  absent: true
  says: "there is no upgrade function"
  for: [notes, justification, evidence-3, action]
- id: "no-upgrade2"
  selector: "0xb4357054c3da8d46ed642383f03139ac7f090343"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "there is no upgrade-and-call function"
  for: [notes, justification, evidence-3, action]
- id: "ecdsa"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "/contracts/Messages.sol"
  line: 93
  has: "if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){"
  says: "the Wormhole core recovers each guardian signature with ecrecover"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: "quorum"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "quorum(uint256)(uint256)"
  args: ["19"]
  is: "13"
  says: "19 guardians need 13 signatures"
  for:
  - what
  - evidence-2
- id: "open"
  source: "0xb4357054c3da8d46ed642383f03139ac7f090343"
  file: "CATERC20.sol"
  line: 2257
  has: "function bridgeIn(bytes memory encodedVm) external returns (bytes memory) {"
  says: "bridgeIn is the external entry that takes the Wormhole message"
  for:
  - evidence-1
- id: "mint-in"
  source: "0xb4357054c3da8d46ed642383f03139ac7f090343"
  file: "CATERC20.sol"
  line: 2285
  has: "_mint(transferRecipient, nativeAmount);"
  says: "a verified message mints to the recipient it names"
  for:
  - what
  - evidence-1
- id: "initialized"
  call: "0xb4357054c3da8d46ed642383f03139ac7f090343"
  fn: "isInitialized()(bool)"
  is: true
  says: "the token is initialized at the block, so that function is closed and bridgeIn is open"
  for:
  - notes
- id: "name"
  call: "0xb4357054c3da8d46ed642383f03139ac7f090343"
  fn: "name()(string)"
  is: "Port3 Network"
  says: "the token's on-chain name"
  for:
  - notes
- id: "used"
  tx: "0x0e49cbec8f3ab085f966b226b80d4e24fce5bf7cf0bfa1310d744f245ab8cfeb"
  to: "0xb4357054c3da8d46ed642383f03139ac7f090343"
  ok: true
  says: "a bridgeIn transaction of June 2025 minted a transfer from another chain"
  for:
  - notes
- id: "used-anyone"
  call: "0xb4357054c3da8d46ed642383f03139ac7f090343"
  data: "0x2d1fdb46000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000003f801000000040d0028e5ffc7fd63b2384ebc5da75a56ba632741bc86f690dd398cd218eb79435b9c13cea4fec6b53130a2ded81aad8319b589eb205398f58d3386b2374cefb8e8470001fb92708304ba80aec7496969db5ef8bbd73ea9e02614b558a35c60c1f17faf77419edc3b47f951d6fbc98b166a0ea7343e4ece4220634e17573b923169bb1629000466e9c6dbb45a91a883164a4ffee30c93081fc17482118f3ee090bada16c049376aa2d21dea858e1055ef6d2d290e2c6696699cbdf0d0a910939a02464e22c7640006e1a045dfa70bc3f85a9bc1420c551802f5078612ac81725bbe8a7bb4374cadef43242ed2a907c858739e1ac21483a8b6d64656ed9cb164284a0da0ab94b0710801077f1b21343576d12cf13d7d8c9377127be893199755b0af9f1013e4ccc2bf9c9613b9940d5c3cdb1130e6d2809b494230fc12939cc355afd47bd234c0a4b43f140009fc4b00935ddd8ac34e316977662481e5619a1b020641401bfee884fc8e89a54a0a1484239d3fe743bcd93f2e45c9ea44d33eb2dba62d7b375000a96a94f67825010a2c4497693d77ee2ae2f37c5d666fcba90eae919ccdc72921c8a1c58d885da48744bc85932a950d63c8eb3008073918532ab55c1a10898be960b5d6894102e5c4000b48137d72a98cd3f0460d03df98676ab235664c87fd88ae89be1ab49af45030e06961095fd7d27c7b670880a71e412383115704cda838c8dfa3977bf5e8d9acd6010c83556b49491603be81d5d1bb1ac7f183f8192492b130e68a6737d15fd6da12673817e2f8107b8df8940122757d2b370dfd047c4a64da53447dd5f8139d8ecb49010d7121a3e12db22e3289bc063066a85d9934703265720fa44db7ade361e079f00e07a9c073d44a75dd51742858c5af236b108ee31c742a17c4cb496d66baaef603010e62bff2e5f9f3439688ebd9da18868df5fc65737eac234e9f52fd7da39351cc0e0c4625af7f81efeaad837e2d6bbcd3e01de1d4f7240aa80e06affa63d5efc780010fbf6fdb6db8025b9ac799c6bfe86ab8bff48981adbdec73c65f793f422c061de8715914e4d3808b2b6bd9751235e973b19de027739cdbf082600149c3e6d59a7700106c3ebeecde148adba40153171c0386a494d7122ffd0c229b03857b1f184e819c4354138d9f75562cf05bd11ef2c5db025f45b1f54588ac633dd35635d251aad500683fed8aff5901000005000000000000000000000000b4357054c3da8d46ed642383f03139ac7f0903430000000000000158c80000000000000000000000000000000000000000000003e493b32f8346f97b80000000000000000000000000b4357054c3da8d46ed642383f03139ac7f09034300050000000000000000000000006dbecd978c534105348920e35eeea28a9dccce5e0002120000000000000000"
  from: "0x000000000000000000000000000000000000d00d"
  at: 22629642
  is: "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000650000000000000000000000000000000000000000000003e493b32f8346f97b80000000000000000000000000b4357054c3da8d46ed642383f03139ac7f09034300050000000000000000000000006dbecd978c534105348920e35eeea28a9dccce5e000212000000000000000000000000000000000000000000000000000000"
  says: "one block earlier, the same guardian-signed message passes when an unrelated account sends it"
  for:
  - evidence-1
- id: "usdt-now"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb4357054c3da8d46ed642383f03139ac7f090343"]
  is: 952350000
  says: "the contract holds 952.35 USDT at the block"
  for: [whose, notes]
- id: "usdt-before"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb4357054c3da8d46ed642383f03139ac7f090343"]
  at: 18954400
  is: 0
  says: "it held no USDT before the first of six transfers"
  for: [whose, notes]
- id: "usdt-after"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb4357054c3da8d46ed642383f03139ac7f090343"]
  at: 18958355
  is: 952350000
  says: "after the sixth it held what it holds now"
  for: [whose, notes]
- id: "usdt-1"
  tx: "0xeb31c3b1fef9c986a60992fb5b13ceb47efaa3e2f0f14681ee82355eda4f0b9f"
  to: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  ok: true
  says: "an account sent the contract 100 USDT by a direct transfer"
  for: [whose, notes]
- id: "usdt-2"
  tx: "0xa57d69c036ea63610ed48ee39bff958c5c91f4d5a86669932a58316a926e651d"
  to: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  ok: true
  says: "an account sent the contract 500 USDT by a direct transfer"
  for: [whose, notes]
- id: "usdt-3"
  tx: "0xdb715259773ca63c47b664b759dad7b5f8d5eb732717c961449e7dcbe29e190f"
  to: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  ok: true
  says: "an account sent the contract 100 USDT by a direct transfer"
  for: [whose, notes]
- id: "usdt-4"
  tx: "0xc145bbd8be3fdc876619b3d745c66f387e1ea1432c82c1740ab705b36346523e"
  to: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  ok: true
  says: "an account sent the contract 100 USDT by a direct transfer"
  for: [whose, notes]
- id: "usdt-5"
  tx: "0x3311fa16df27b371bba4b9ea8476b198855b8daf8e2bf9f51d48db019a90839c"
  to: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  ok: true
  says: "an account sent the contract 52.35 USDT by a direct transfer"
  for: [whose, notes]
- id: "usdt-6"
  tx: "0xab0a5dc2f20d6183f8c1da59ac6361b4a1967a8f6930160d9790bf5d4e4cee68"
  to: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  ok: true
  says: "an account sent the contract 100 USDT by a direct transfer"
  for: [whose, notes]
- id: "out-burns"
  source: "0xb4357054c3da8d46ed642383f03139ac7f090343"
  file: "CATERC20.sol"
  lines: [2217, 2231]
  has: "_burn(_msgSender(), amount);"
  says: "sending to another chain burns the tokens here; nothing is locked"
  for: [justification, notes]
- id: "peers-burn"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/f59cf82a70f8d3601ae510a8cc17008f479b43dc/peer-chains/README.md"
  says: "the same code runs at this address on BNB Chain, Arbitrum and Polygon, so it burns there too"
  for: [justification, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ae21-638c-76a3-a0b8-560b4ccab351, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bridgeIn verifies a Wormhole message through the immutable core and mints; the token has no owner, upgrade or verifier setter, and its 952.35 USDT came in six direct transfers."
  claims: "eaf1fa623a0c789521665a1da0157e1cb2484361fd7bcc39a7219e28028880d3"
related:
- caterc20-b4357054-rotate-signer-before-migrating
---

## What happens

This token mints PORT3 when a Wormhole message says the tokens were sent from another chain. Wormhole believes ECDSA signatures of 13 of its 19 guardians. A quantum attacker who derives 13 keys can mint PORT3 to itself, at the cost of everyone who holds it.

## Evidence

- [bridgeIn](https://etherscan.io/address/0xb4357054c3da8d46ed642383f03139ac7f090343#code) takes a Wormhole message, asks the Wormhole core to verify it, and mints to the recipient it names.
- [The core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ecrecover; 13 of 19 are enough.
- The token has no owner and no setter for the [Wormhole address](https://etherscan.io/address/0xb4357054c3da8d46ed642383f03139ac7f090343).

## Reviewer notes

### Mechanism

bridgeIn calls parseAndVerifyVM on the core bridge 0x98f3c9e6, checks the registered source contract and mints. initialize set the core once and owner() is zero, so the token can't change. bridgeOut burns, here and on the other chains it was deployed to, so a forged mint releases no locked token; nor does it touch the USDT held here. Rated HIGH (step 3): holders' own tokens lose value through new ones, in a contract that can't change.

### Checks

- eth_getCode at block 26,700,000: 14,302 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xb4357054c3da8d46ed642383f03139ac7f090343: verified, name CATERC20
- value at block 26,700,000: 0.00 ETH + 2 priced tokens = $951
- whose: the 952.35 USDT came in six direct transfers from six accounts, between blocks 18,954,401 and 18,958,355; the 0.0001 TUSD is dust, so the holdings are users'.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Who can fix it: the token has no owner, no upgrade and no setter, so nobody can change its check. Wormhole's guardians can change their keys and upgrade the core bridge by messages they sign, which would end the forgery (see the core bridge's card). They're outside this contract's administration, so under R1/R2 (the owner, 2026-12-25) that doesn't lower the rating.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: #5330: MEDIUM to CRITICAL under R1/R2 (the owner, 2026-12-25): nothing on this contract's own side can change the check, and the Wormhole guardians' keys are no longer counted as its fix.
- 2026-12-25: confirmed for #5399 at CRITICAL by a reader other than its finder: no owner, upgrade or verifier setter; the rating holds under R1/R2.
- 2027-01-01: CRITICAL to HIGH, step 3: a forged mint makes new tokens and releases no pooled value (#7302).
