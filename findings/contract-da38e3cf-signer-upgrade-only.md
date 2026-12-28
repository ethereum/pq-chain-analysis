---
id: contract-da38e3cf-signer-upgrade-only
format: 2
title: CRYPTO-GIRLS mint stops if its whitelist signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the mint and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda38e3cf623793fa46277773bbc5def9ad435c06'
  code: bytecode
  code_url: https://etherscan.io/address/0xda38e3cf623793fa46277773bbc5def9ad435c06#code
  proxy_of: '0xb6450c438d7e68be1f1c4534a8a354bf3d85c72e'
  copies: 1
  upgradeable: 'yes'
  admin: '0xfd3c396dd23c52b8b06aa5a641be9113f93c3bca'
value:
  usd: 217
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Upgrade to a new whitelist signer before the signer key's account moves to real code.
evidence_level: bytecode
checks:
- id: signer
  bytecode: '0xb6450c438d7e68be1f1c4534a8a354bf3d85c72e'
  has: a2f2a3d534aaf5fddcd9f23af0f4a594cce376ce
  says: the whitelist signer is a constant in the implementation's code
  for:
  - evidence-1
  - justification
  - what
- id: wl
  bytecode: '0xb6450c438d7e68be1f1c4534a8a354bf3d85c72e'
  has: 57686974656c69737420636865636b206661696c656420696e76616c6964
  says: the code reverts 'Whitelist check failed invalid' when the recovered signer differs
  for:
  - evidence-1
  - justification
  - what
- id: gasall
  bytecode: '0xb6450c438d7e68be1f1c4534a8a354bf3d85c72e'
  has: 6020604051602081039080840390855afa
  says: the precompile call forwards all gas (GAS STATICCALL)
  for:
  - notes
- id: mintsel
  bytecode: '0xb6450c438d7e68be1f1c4534a8a354bf3d85c72e'
  has: 6308dc9f42
  says: the dispatcher has the signed mint's selector 0x08dc9f42
  for:
  - justification
  - what
- id: mintx
  tx: '0x741ac53c633456918e297723cc300828faadf0dd3bf2d2cc9904259a5888c69d'
  to: '0xda38e3cf623793fa46277773bbc5def9ad435c06'
  ok: true
  says: a user minted through the signed mint (selector 0x08dc9f42)
  for:
  - evidence-2
- id: paused
  call: '0xda38e3cf623793fa46277773bbc5def9ad435c06'
  fn: paused()(bool)
  is: false
  says: the sale is not paused
  for:
  - what
- id: supply
  call: '0xda38e3cf623793fa46277773bbc5def9ad435c06'
  fn: totalSupply()(uint256)
  is: 862
  says: 862 tokens are minted
  for:
  - what
- id: max
  call: '0xda38e3cf623793fa46277773bbc5def9ad435c06'
  fn: maxSupply()(uint256)
  is: 10000
  says: the cap is 10,000
  for:
  - what
- id: impl
  storage: '0xda38e3cf623793fa46277773bbc5def9ad435c06'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xb6450c438d7e68be1f1c4534a8a354bf3d85c72e'
  says: the proxy runs this implementation
  for:
  - action
  - what
- id: admin
  storage: '0xda38e3cf623793fa46277773bbc5def9ad435c06'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0xfd3c396dd23c52b8b06aa5a641be9113f93c3bca'
  says: the proxy's admin is the ProxyAdmin 0xfd3c
  for:
  - action
  - what
- id: paowner
  call: '0xfd3c396dd23c52b8b06aa5a641be9113f93c3bca'
  fn: owner()(address)
  is: '0x2e3afad5fc47f686ccf2a46443fafa8ab4730b48'
  says: the ProxyAdmin's owner can upgrade the proxy
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x2e3afad5fc47f686ccf2a46443fafa8ab4730b48'
  is: 238
  says: the upgrade owner is a live account that has sent transactions
  for:
  - action
- id: c-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xda38e3cf623793fa46277773bbc5def9ad435c06'
  is: '120000000000000000'
  says: the proxy holds 0.12 ETH
  for:
  - whose
- id: c-withdraw
  bytecode: '0xb6450c438d7e68be1f1c4534a8a354bf3d85c72e'
  has: 633ccfd60b
  says: withdraw() (0x3ccfd60b) is in the dispatcher
  for:
  - whose
- id: c-payee
  bytecode: '0xb6450c438d7e68be1f1c4534a8a354bf3d85c72e'
  has: 739136223d804e379054370b9e44def2b36452a388
  says: withdraw pays the balance to the fixed team payee 0x9136...a388
  for:
  - whose
- id: "who-sends"
  tx: "0x0b7b8a356a719c06c01e960ce934a1aaf53fda31a735c8c45b89e3b5297fe31f"
  to: "0xda38e3cf623793fa46277773bbc5def9ad435c06"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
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
reviews:
- who: r-da38e3cf, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the 0.12 ETH is mint proceeds the owner''s withdraw() sends to the team payee 0x9136...a388;
    should be operator, not users (the card was edited after this answer)'
- who: reader-24, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: CRYPTO-GIRLS proxy (implementation 0xb6450c43, unverified): its only mint needs a signature from
    0xa2f2a3d5, a constant in the implementation''s code (plain, nonce 0), recovered with all gas, no ERC-1271;
    the ProxyAdmin 0xfd3c''s owner, a live EOA, can upgrade to a new signer: moved from fixed-signer LOW to signer-upgrade-only,
    INFORMATIONAL PQ-17. Sale open (862 of 10,000). The refuter''s objection is corrected: the 0.12 ETH is mint
    revenue that withdraw() sends to a fixed team payee, so whose = operator. Stays a candidate (bytecode only).'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mint 0x08dc9f42 requires the ECDSA-recovered signer to equal the code constant 0xa2f2\u202676ce (decompiled, bytecode checks); the sale is open; only a ProxyAdmin upgrade changes it"
  claims: "c9fcb82588a2b8dd13f666f661a9bf52a3d354437f846fd901e52c14a6d3df82"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed mint is a refused act; the signer is a constant, only the admin's upgrade replaces it, and that admin is a live account; the 0.12 ETH leaves by an unsigned withdraw; 16 checks pass."
  claims: "d5a49255e36fc4c3b7a1b7ab38336af4b5af7d307b55b40d50b6e1e38922f6ee"
related: []
---

## What happens

CRYPTO-GIRLS mints a token only with a whitelist signature from one key fixed in its code; its sale is open (862 of 10,000 minted, not paused). If that key's account takes real code, every mint fails. Buyers cannot make it vouch. Only an upgrade by the admin replaces the key.

## Evidence

- The [contract's code](https://etherscan.io/address/0xb6450c438d7e68be1f1c4534a8a354bf3d85c72e#code) holds the signer 0xa2f2…76ce and the error "Whitelist check failed invalid".
- A [signed mint](https://etherscan.io/tx/0x741ac53c633456918e297723cc300828faadf0dd3bf2d2cc9904259a5888c69d) went through this whitelist check.

## Reviewer notes

### Mechanism

Unverified implementation 0xb6450c43, read decompiled. The only mint, selector 0x08dc9f42 (amount, nonce, signature), recovers the signer with OpenZeppelin ECDSA (one STATICCALL to the precompile forwarding all gas), requires it equal the constant 0xa2f2a3d534aaf5fddcd9f23af0f4a594cce376ce ('Whitelist check failed invalid'), marks the nonce redeemed, then checks amount, price and pause and mints. No function stores or sets a signer. The proxy is EIP-1967, admin ProxyAdmin 0xfd3c396d owned by EOA 0x2e3afad5 (nonce 238), which can upgrade to code with another signer. The signer has no code and nonce 0 at the block. Last signed mints in 2022 (145 recoveries, all of 0xa2f2). Amended text: buyers need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a mint without signature: the ABI has no other mint or owner mint; setters change price, limits, pause, URI only.
- Ruled out: fixed gas: the single STATICCALL to the precompile passes GAS.
- Ruled out: a stored signer setter: none in the code; the signer is a PUSH20 constant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
