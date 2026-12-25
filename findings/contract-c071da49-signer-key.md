---
id: contract-c071da49-signer-key
format: 2
title: "Bridge mints EIDOO tokens on one of two forgeable validator signatures"
status: confirmed
severity: MEDIUM
justification: "One forged key mints without limit; the upgradeability owner can upgrade the bridge."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc071da49b664fb8353d9554e09d8a2e010447a8c"
  name: "EternalStorageProxy"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc071da49b664fb8353d9554e09d8a2e010447a8c#code
  proxy_of: "0x24e97c7b653dddf46ea09b44c433fa4197519cb5"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x4b21a5b1db5943c0df2ea875668ab72aadb3d974"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum validator signatures."
evidence_level: source
checks:
- id: "name"
  source: "0xc071da49b664fb8353d9554e09d8a2e010447a8c"
  file: "contracts/upgradeability/EternalStorageProxy.sol"
  line: 13
  has: "contract EternalStorageProxy is"
  says: "the contract declaration"
  for: [name]
- id: "execsig"
  selector: "0x24e97c7b653dddf46ea09b44c433fa4197519cb5"
  fn: "executeSignatures(uint8[],bytes32[],bytes32[],bytes)"
  says: "the implementation has the signed entry point executeSignatures"
  for: [evidence-1, what]
- id: "ecrecover"
  bytecode: "0x24e97c7b653dddf46ea09b44c433fa4197519cb5"
  has: "8101516040805160008082528185018084529790975260ff9095168582015260608501939093526080840152905160a0808401949293601f19830193908390039091019190865af1"
  says: "the implementation calls the ecrecover precompile with v, r, s and forwards all gas"
  for: [evidence-1, what, justification, action]
- id: "isvalidator"
  selector: "0x24e97c7b653dddf46ea09b44c433fa4197519cb5"
  fn: "isValidator(address)"
  says: "the implementation asks the validator list about a recovered address"
  for: [evidence-1, what]
- id: "valcontract"
  call: "0xc071da49b664fb8353d9554e09d8a2e010447a8c"
  fn: "validatorContract()(address)"
  is: "0xbe5bb78a015ac2feb9cd48193b6bafdc021c79dd"
  says: "the bridge trusts validator list 0xbe5bb78a"
  for: [what]
- id: "validators"
  call: "0xbe5bb78a015ac2feb9cd48193b6bafdc021c79dd"
  fn: "validatorList()(address[])"
  is: ["0x80ace9a14cdc7be9145d39018129d5149300ec35", "0x326e2e14926f0f415fc7ff338559c1e05b312b8d"]
  says: "the list holds two validators"
  for: [evidence-2, what]
- id: "required"
  call: "0xbe5bb78a015ac2feb9cd48193b6bafdc021c79dd"
  fn: "requiredSignatures()(uint256)"
  is: "1"
  says: "one validator signature is enough"
  for: [evidence-2, what, justification, action]
- id: "token-bridge"
  call: "0xace4586ee8ff5eabefc07056ed41ec30a4964f94"
  fn: "bridgeContract()(address)"
  is: "0xc071da49b664fb8353d9554e09d8a2e010447a8c"
  says: "the EDO token names this address its bridge"
  for: [what]
- id: "supply"
  call: "0xace4586ee8ff5eabefc07056ed41ec30a4964f94"
  fn: "totalSupply()(uint256)"
  is: "0"
  says: "the token has no supply"
  for: [what]
- id: "eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xc071da49b664fb8353d9554e09d8a2e010447a8c"]
  is: "0"
  says: "the bridge holds no ETH"
  for: [what]
- id: "mint"
  selector: "0x24e97c7b653dddf46ea09b44c433fa4197519cb5"
  fn: "mint(address,uint256)"
  says: "the implementation's code holds the token's mint selector"
  for: [what]
- id: "do-upgrade"
  call: "0xc071da49b664fb8353d9554e09d8a2e010447a8c"
  data: "0x3ad06d1600000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0xe3ab583c069c9207e1bb5dfb9a3c3cf01fef18cd"
  is: "0x"
  says: "an upgrade passes when 0xe3ab…18cd calls it"
  for: [evidence-3, justification, action, notes, upgradeable]
- id: "do-upgrade-other"
  call: "0xc071da49b664fb8353d9554e09d8a2e010447a8c"
  data: "0x3ad06d1600000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [evidence-3, justification, action, notes]
- id: "impl"
  call: "0xc071da49b664fb8353d9554e09d8a2e010447a8c"
  fn: "implementation()(address)"
  is: "0x24e97c7b653dddf46ea09b44c433fa4197519cb5"
  says: "the proxy runs implementation 0x24e97c7b"
  for: [proxy_of]
- id: "impl-slot"
  storage: "0xc071da49b664fb8353d9554e09d8a2e010447a8c"
  slot: "0x8"
  is: "0x00000000000000000000000024e97c7b653dddf46ea09b44c433fa4197519cb5"
  says: "slot 8 stores the implementation address"
  for: [proxy_of]
- id: "upowner"
  call: "0xc071da49b664fb8353d9554e09d8a2e010447a8c"
  fn: "upgradeabilityOwner()(address)"
  is: "0xe3ab583c069c9207e1bb5dfb9a3c3cf01fef18cd"
  says: "the upgradeability owner is 0xe3ab…18cd"
  for: [upgradeable, evidence-3, justification]
- id: "val-owner"
  call: "0xbe5bb78a015ac2feb9cd48193b6bafdc021c79dd"
  fn: "owner()(address)"
  is: "0xc08304afd4b4cc86992dff1d135a44128a123376"
  says: "the validator contract's owner is 0xc083…3376"
  for: [evidence-3, notes]
- id: "val-add-ok"
  call: "0xbe5bb78a015ac2feb9cd48193b6bafdc021c79dd"
  fn: "addValidator(address)()"
  args: ["0x000000000000000000000000000000000000dead"]
  from: "0xc08304afd4b4cc86992dff1d135a44128a123376"
  is: ""
  says: "the validator contract's owner can add a validator"
  for: [evidence-3, notes]
- id: "val-add-stranger"
  call: "0xbe5bb78a015ac2feb9cd48193b6bafdc021c79dd"
  fn: "addValidator(address)()"
  args: ["0x000000000000000000000000000000000000dead"]
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "a different account cannot add a validator"
  for: [evidence-3, notes]
- id: "val1-code"
  code: "0x80ace9a14cdc7be9145d39018129d5149300ec35"
  is: "empty"
  says: "the first validator holds no code"
  for: [evidence-2, what]
- id: "val2-code"
  code: "0x326e2e14926f0f415fc7ff338559c1e05b312b8d"
  is: "empty"
  says: "the second validator holds no code"
  for: [evidence-2, what]
- id: "edo-cap"
  selector: "0xace4586ee8ff5eabefc07056ed41ec30a4964f94"
  fn: "cap()"
  absent: true
  says: "the token has no cap function"
  for: [what, justification]
- id: "edo-owner"
  call: "0xace4586ee8ff5eabefc07056ed41ec30a4964f94"
  fn: "owner()(address)"
  is: "0xc071da49b664fb8353d9554e09d8a2e010447a8c"
  says: "the token's owner is the bridge"
  for: [what]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2acae-3a79-762a-89dd-e53a1a6b38d8, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeSignatures mints on one validator's ecrecover; the validator owner swaps ECDSA keys; the upgradeability owner can upgrade; MEDIUM."
  claims: "d2db3d1a6cca67fd40441f2cbaacac2503783798ba17dd7967a6dc81d1ba8da6"
- who: "skylenet:T-01a2acae-3a79-762a-89dd-e53a1a6b38d8, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeSignatures mints on one validator's ecrecover; the validator owner swaps ECDSA keys; the upgradeability owner can upgrade; MEDIUM."
  claims: "940a8714a023b38c5c879483befa5e9c71ff4318007b3a52f8dbd310a3cc5b07"
related:
- eternalstorageproxy-c071da49-rotate-signer-before-migrating
---

## What happens

This bridge mints its token when one of two listed validators signs with ECDSA. A quantum attacker who derives either key can mint any amount and dilute every later holder. The token has no supply at this block.

## Evidence

- The [bridge's code](https://etherscan.io/address/0x24e97c7b653dddf46ea09b44c433fa4197519cb5#code) recovers each signer with ecrecover and asks the validator list whether it is a validator.
- The [validator list](https://etherscan.io/address/0xbe5bb78a015ac2feb9cd48193b6bafdc021c79dd#readProxyContract) holds two validators without code and requires one signature.
- The [upgradeability owner](https://etherscan.io/address/0xe3ab583c069c9207e1bb5dfb9a3c3cf01fef18cd) can upgrade the bridge; the [validator contract's owner](https://etherscan.io/address/0xc08304afd4b4cc86992dff1d135a44128a123376) can replace validators, who still sign with ECDSA.

## Reviewer notes

### Mechanism

Unverified implementation. executeSignatures(uint8[],bytes32[],bytes32[],bytes) recovers each signature with ecrecover and asks the validator contract isValidator; one signature is required. Then it mints; the token has no cap. The validator contract's owner (0xc083…3376) adds and removes validators, all ECDSA; the proxy's upgradeability owner (0xe3ab…18cd) can upgrade the bridge, which is the fix. Rated MEDIUM (exposure rubric, step 3).

### Checks

- eth_getCode at block 26,700,000: 992 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x4b21a5b1db5943c0df2ea875668ab72aadb3d974
- Routescan for 0xc071da49b664fb8353d9554e09d8a2e010447a8c: verified, name EternalStorageProxy; its implementation 0x24e97c7b653dddf46ea09b44c433fa4197519cb5 is not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a second validator being needed: one signature is required.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: the entry was held because only Blockscout shows this source, and it refuses our requests; the simulated upgrade now backs the one fact that rested on the source.
- 2026-12-25: confirmed; validator replacement keeps ECDSA, the fix is the upgrade.
- 2026-12-25: named EternalStorageProxy from the Routescan verified source.
