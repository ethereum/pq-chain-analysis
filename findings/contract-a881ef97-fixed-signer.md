---
id: contract-a881ef97-fixed-signer
format: 2
title: Plan purchases stop once their fixed signer key takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, subscribers lose the plan and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa881ef97e6a899d544142fead7b353ad00ec908d'
  code: bytecode
  code_url: https://etherscan.io/address/0xa881ef97e6a899d544142fead7b353ad00ec908d#code
  copies: 2
  family: 6a61a75e11da3212963d4bd3c1cf5519
  upgradeable: 'no'
  admin: '0x6f16bc59ccae494b0f2e07ff4f47913016f80f3c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new payment contract with a replaceable signer before the signer's account takes real code.
evidence_level: bytecode
checks:
- id: sel
  selector: '0xa881ef97e6a899d544142fead7b353ad00ec908d'
  fn: subscribe(address,address,uint16,uint8,uint256,bytes)
  says: the signed purchase function is in the dispatcher
  for:
  - what
- id: fixed
  bytecode: '0xa881ef97e6a899d544142fead7b353ad00ec908d'
  has: 736cff9a61050dd4fa574dcca3523d686a024bc755611ca956
  says: the purchase function pushes the constant signer 0x6cff...c755 and jumps to the signature check
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0xa881ef97e6a899d544142fead7b353ad00ec908d'
  has: 5b6001600160a01b0316146109735760405162461bcd60e51b815260206004820152601160248201527f7369676e617475726520696e76616c6964
  says: the recovered address must equal the expected signer, else the call reverts with 'signature invalid'
  for:
  - evidence-1
  - justification
  - what
- id: gas
  bytecode: '0xa881ef97e6a899d544142fead7b353ad00ec908d'
  has: 840390855afa15
  says: the precompile call forwards all gas
  for:
  - notes
- id: sigcall
  call: '0xa881ef97e6a899d544142fead7b353ad00ec908d'
  from: '0x000000000000000000000000000000000000beef'
  data: '0xe27693b1000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179822222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: signature invalid
  says: a purchase signed by another key passes the pause and period checks and is refused at the signer comparison
  for:
  - evidence-1
  - justification
  - notes
  - what
- id: signercode
  code: '0x6cff9a61050dd4fa574dcca3523d686a024bc755'
  is: empty
  says: the fixed signer's account holds no code
  for:
  - evidence-1
  - what
- id: signernonce
  nonce: '0x6cff9a61050dd4fa574dcca3523d686a024bc755'
  is: 0
  says: the fixed signer has sent no transaction
  for:
  - notes
- id: paused
  call: '0xa881ef97e6a899d544142fead7b353ad00ec908d'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - evidence-2
  - what
- id: plans
  call: '0xa881ef97e6a899d544142fead7b353ad00ec908d'
  data: '0xd94a862b'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003c0000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000112a8800000000000000000000000000000000000000000000000000000000002dc6c00000000000000000000000000000000000000000000000000000000000a4083000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000112a8800000000000000000000000000000000000000000000000000000000002dc6c00000000000000000000000000000000000000000000000000000000000a408300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000658855800000000000000000000000000000000000000000000000000000000065b13400000000000000000000000000000000000000000000000000000000000000000b53696c76657220506c616e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001ab3f0000000000000000000000000000000000000000000000000000000000047868c0000000000000000000000000000000000000000000000000000000000ff95b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001ab3f0000000000000000000000000000000000000000000000000000000000047868c0000000000000000000000000000000000000000000000000000000000ff95b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000658855800000000000000000000000000000000000000000000000000000000065b134000000000000000000000000000000000000000000000000000000000000000009476f6c6420506c616e0000000000000000000000000000000000000000000000'
  says: the plan list holds an empty entry, 'Silver Plan' at 18, 48 and 172 USDT and 'Gold Plan' at 28, 75 and 268
    USDT, discount off
  for:
  - evidence-2
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa881ef97e6a899d544142fead7b353ad00ec908d'
  is: '0'
  says: the contract holds no USDT
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa881ef97e6a899d544142fead7b353ad00ec908d'
  is: '0'
  says: the contract holds no ETH
  for:
  - evidence-2
  - what
- id: noupg1
  selector: '0xa881ef97e6a899d544142fead7b353ad00ec908d'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - action
  - justification
- id: noupg2
  selector: '0xa881ef97e6a899d544142fead7b353ad00ec908d'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-a881ef97, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-16, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A subscription contract (unverified) whose subscribe accepts a plan purchase only when the signature
    recovers to 0x6cff9a61, a constant in the code with no setter and no upgrade path, and no ERC-1271 path. PQ-17
    migration notice, INFORMATIONAL: if that account takes real code, purchases stop. At block 26,438,999 the contract
    is not paused, holds no ETH or USDT, and the signer has no code. The old note''s ''no comparison against a fixed
    address'' is wrong (the constant is pushed before the check). The refuter agreed with every part. Stays a candidate:
    bytecode evidence only; activity not established.'
- who: "reader-16"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: subscribe (0xe27693b1) passes PUSH20 0x6cff\u2026c755 (0x1434, sole copy) to 0x1ca9, which reverts 'signature invalid' unless recovered == it; no setter, proxy or unsigned path writes slot 5"
  claims: "a9c7e7aabaf1825b6a6b9a4210453a14ae86e03b2048063ba21309cc07c34500"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: subscribers hold the key's signature and lose the plan; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "5903d5c6b17e95522257f08be9637bc9392a67ffb93aeaba447ac65052777927"
related: []
---

## What happens

Users buy Silver and Gold plans in USDT; each purchase needs an approval signed with ECDSA by one address fixed in the code. If that account takes real code, purchases stop. Subscribers cannot make it vouch; an EIP-7702 delegation keeps working. It is not paused and holds no USDT or ETH.

## Evidence

- [The purchase code](https://etherscan.io/address/0xa881ef97e6a899d544142fead7b353ad00ec908d#code) reverts unless the recovered address equals a fixed signer, which holds no code.
- [The contract](https://etherscan.io/address/0xa881ef97e6a899d544142fead7b353ad00ec908d) is not paused, lists Silver and Gold plans priced in USDT, and holds no USDT or ETH.

## Reviewer notes

### Mechanism

Unverified code. Selector 0xe27693b1 matches subscribe(address,address,uint16,uint8,uint256,bytes). It requires not paused, a period of 1, 2 or 3 (30, 90 or 365 days) and a sender that is neither zero nor the contract. It packs the two addresses, the caller, the plan id, the period and the number, hashes them as an Ethereum signed message and recovers the signature with an OpenZeppelin-style routine that forwards all gas (0x2150). At 0x1434 it pushes the constant 0x6cff9a61050dd4fa574dcca3523d686a024bc755 and jumps to 0x1ca9, which reverts with 'signature invalid' unless the recovered address equals it (0x1d76-0x1d84). It then reads the plan price, checks the USDT allowance, credits referral shares, pulls the USDT with transferFrom and records the subscription. The constant appears once in the code, not in storage; no upgrade selector and no proxy, so nothing replaces it. The signer has no code and has sent no transaction (presumed live). At the block the contract is not paused, and a call signed by another key reverts with 'signature invalid'. The plans are an empty entry, Silver (18, 48, 172 USDT) and Gold (28, 75, 268 USDT), discount off. Amended text: subscribers send the key's signature and lose the plan when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the precompile call is preceded by GAS (bytecode 0x2150-0x2156), so all gas is forwarded.
- Ruled out: an ERC-1271 path for a signer with code: the check compares only the recovered address with the constant (0x1d76-0x1d84).
- Ruled out: a replaceable signer: the constant is compiled into the code once, there is no upgradeTo or upgradeToAndCall selector, and the tool reads no proxy.
- Ruled out: a path closed for good: paused() is false and a purchase call with a foreign signature reaches the signature comparison at the block.
- Ruled out: a rated rechecked-signature finding: the approval is consumed in the buyer's own purchase transaction; no other party holds it and acts on it before the check.
- Ruled out: a direct path: in the bytecode, the subscription records (mapping at slot 5) are written only inside the signed purchase function (0x19a4 and 0x1a5d); no owner function records a purchase without the signature.
- Ruled out: locked funds: the contract holds no USDT and no ETH at the block, so a signer that migrates locks nothing here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
