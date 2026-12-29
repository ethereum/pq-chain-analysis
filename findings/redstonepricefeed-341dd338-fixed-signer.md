---
id: redstonepricefeed-341dd338-fixed-signer
format: 2
title: Price feed stops updating if a signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Once one of its five signers has real code, updates fail and readers can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x341dd338611e5ad3f15d35cb803636851a0022e4'
  name: RedstonePriceFeed
  code: verified
  code_url: https://etherscan.io/address/0x341dd338611e5ad3f15d35cb803636851a0022e4#code
  copies: 20
  family: 06d3aa853971c2bfb7ba9102195a5b7b
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new feed with new signer addresses if a signer's account is to take real code.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: name
  source: '0x341dd338611e5ad3f15d35cb803636851a0022e4'
  file: node_modules/@gearbox-protocol/oracles-v3/contracts/oracles/updatable/RedstonePriceFeed.sol
  line: 49
  has: contract RedstonePriceFeed is
  says: the contract declaration
  for:
  - name
- id: imm
  source: '0x341dd338611e5ad3f15d35cb803636851a0022e4'
  file: node_modules/@gearbox-protocol/oracles-v3/contracts/oracles/updatable/RedstonePriceFeed.sol
  lines:
  - 69
  - 78
  has: address public immutable signerAddress9;
  says: the signer addresses are immutables
  for:
  - action
  - justification
  - what
- id: ctor
  source: '0x341dd338611e5ad3f15d35cb803636851a0022e4'
  file: node_modules/@gearbox-protocol/oracles-v3/contracts/oracles/updatable/RedstonePriceFeed.sol
  lines:
  - 106
  - 115
  has: signerAddress9 = _signers[9];
  says: the constructor sets the signer immutables
  for:
  - action
  - justification
  - what
- id: idx
  source: '0x341dd338611e5ad3f15d35cb803636851a0022e4'
  file: node_modules/@gearbox-protocol/oracles-v3/contracts/oracles/updatable/RedstonePriceFeed.sol
  lines:
  - 164
  - 179
  has: function getAuthorisedSignerIndex(address signerAddress)
  says: a recovered address is looked up among the signer immutables and the call reverts for any other, the zero
    address included
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x341dd338611e5ad3f15d35cb803636851a0022e4'
  file: node_modules/@gearbox-protocol/oracles-v3/contracts/oracles/updatable/RedstonePriceFeed.sol
  line: 165
  has: if (signerAddress == address(0)) revert SignerNotAuthorised(signerAddress);
  says: the zero address is refused
  for:
  - justification
  - what
- id: rec
  source: '0x341dd338611e5ad3f15d35cb803636851a0022e4'
  file: node_modules/@redstone-finance/evm-connector/contracts/libs/SignatureLib.sol
  lines:
  - 9
  - 26
  has: return ecrecover(signedHash, v, r, s);
  says: the recovery function body ends in ecrecover
  for:
  - what
- id: use
  source: '0x341dd338611e5ad3f15d35cb803636851a0022e4'
  file: node_modules/@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol
  lines:
  - 220
  - 224
  has: signerIndex = getAuthorisedSignerIndex(signerAddress);
  says: the recovered address goes to the signer lookup
  for:
  - what
- id: upd
  source: '0x341dd338611e5ad3f15d35cb803636851a0022e4'
  file: node_modules/@gearbox-protocol/oracles-v3/contracts/oracles/updatable/RedstonePriceFeed.sol
  line: 134
  has: function updatePrice(bytes calldata data) external override {
  says: updatePrice
  for:
  - what
- id: thr
  call: '0x341dd338611e5ad3f15d35cb803636851a0022e4'
  fn: getUniqueSignersThreshold()(uint8)
  is: '5'
  says: five distinct signers are required
  for:
  - justification
  - what
- id: ts
  call: '0x341dd338611e5ad3f15d35cb803636851a0022e4'
  fn: lastPayloadTimestamp()(uint40)
  is: '1736434360'
  says: the timestamp of the last stored update
  for:
  - what
- id: s5
  call: '0x341dd338611e5ad3f15d35cb803636851a0022e4'
  fn: signerAddress5()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the sixth signer slot reads zero
  for:
  - what
- id: s0
  call: '0x341dd338611e5ad3f15d35cb803636851a0022e4'
  fn: signerAddress0()(address)
  is: '0x8BB8F32Df04c8b654987DAaeD53D6B6091e3B774'
  says: signer 0
  for:
  - what
- id: c0
  code: '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  is: empty
  says: signer 0 has no code
  for:
  - what
- id: n0
  nonce: '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  is: 0
  says: signer 0 has sent no transaction
  for:
  - what
- id: s1
  call: '0x341dd338611e5ad3f15d35cb803636851a0022e4'
  fn: signerAddress1()(address)
  is: '0xdEB22f54738d54976C4c0fe5ce6d408E40d88499'
  says: signer 1
  for:
  - what
- id: c1
  code: '0xdeb22f54738d54976c4c0fe5ce6d408e40d88499'
  is: empty
  says: signer 1 has no code
  for:
  - what
- id: n1
  nonce: '0xdeb22f54738d54976c4c0fe5ce6d408e40d88499'
  is: 0
  says: signer 1 has sent no transaction
  for:
  - what
- id: s2
  call: '0x341dd338611e5ad3f15d35cb803636851a0022e4'
  fn: signerAddress2()(address)
  is: '0x51Ce04Be4b3E32572C4Ec9135221d0691Ba7d202'
  says: signer 2
  for:
  - what
- id: c2
  code: '0x51ce04be4b3e32572c4ec9135221d0691ba7d202'
  is: empty
  says: signer 2 has no code
  for:
  - what
- id: n2
  nonce: '0x51ce04be4b3e32572c4ec9135221d0691ba7d202'
  is: 0
  says: signer 2 has sent no transaction
  for:
  - what
- id: s3
  call: '0x341dd338611e5ad3f15d35cb803636851a0022e4'
  fn: signerAddress3()(address)
  is: '0xDD682daEC5A90dD295d14DA4b0bec9281017b5bE'
  says: signer 3
  for:
  - what
- id: c3
  code: '0xdd682daec5a90dd295d14da4b0bec9281017b5be'
  is: empty
  says: signer 3 has no code
  for:
  - what
- id: n3
  nonce: '0xdd682daec5a90dd295d14da4b0bec9281017b5be'
  is: 0
  says: signer 3 has sent no transaction
  for:
  - what
- id: s4
  call: '0x341dd338611e5ad3f15d35cb803636851a0022e4'
  fn: signerAddress4()(address)
  is: '0x9c5AE89C4Af6aA32cE58588DBaF90d18a855B6de'
  says: signer 4
  for:
  - what
- id: c4
  code: '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  is: empty
  says: signer 4 has no code
  for:
  - what
- id: n4
  nonce: '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  is: 0
  says: signer 4 has sent no transaction
  for:
  - what
- id: s6
  call: '0x341dd338611e5ad3f15d35cb803636851a0022e4'
  fn: signerAddress6()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: signer slot 6 reads zero
  for:
  - what
- id: s7
  call: '0x341dd338611e5ad3f15d35cb803636851a0022e4'
  fn: signerAddress7()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: signer slot 7 reads zero
  for:
  - what
- id: s8
  call: '0x341dd338611e5ad3f15d35cb803636851a0022e4'
  fn: signerAddress8()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: signer slot 8 reads zero
  for:
  - what
- id: s9
  call: '0x341dd338611e5ad3f15d35cb803636851a0022e4'
  fn: signerAddress9()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: signer slot 9 reads zero
  for:
  - what
- id: who-sends
  source: '0x341dd338611e5ad3f15d35cb803636851a0022e4'
  file: 'node_modules/@gearbox-protocol/oracles-v3/contracts/oracles/updatable/RedstonePriceFeed.sol'
  line: 134
  has: 'function updatePrice(bytes calldata data) external override {'
  says: 'updatePrice is open to any caller, who brings the signed data'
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
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x341dd338, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signer addresses are fixed in the code; one that takes real code stops price
    updates.; the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Five fixed immutable signers (RedstonePriceFeed.sol 69-115), threshold 5 (call), slots 5-9 zero, lookup reverts for non-signers (164-179); each sentence backed."
  claims: "fa48d4fe3004f070ca07c402a5c7196ac78f815e993eb409288e1764ed32b0df"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: readers of the feed need the key's signature and lose the fresh price; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "3037b47d9e1e8ffcec2cac6262c75acae4e0488762095d70c323331296d1ddc1"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the five signers are constructor immutables (imm, ctor) and idx reverts for any other recovered address; no setter exists, updatePrice has no pause, readers record sets the rating"
  claims: "607cc3d957eefccec838320cc97e47294c29e31d4c1223d57e25902f2b72c996"
related: []
---

## What happens

Updates need five distinct signers; slots 0-4 hold addresses, slots 5-9 read zero. The keys are fixed in the code: once one signer's account takes real code, updates revert, and readers of the feed can't make it vouch. The last stored update has timestamp 1736434360.

## Evidence

- [Signer lookup](https://etherscan.io/address/0x341dd338611e5ad3f15d35cb803636851a0022e4#code) matches the recovered address to the fixed signers and reverts otherwise.

## Reviewer notes

### Mechanism

imm and ctor: signers are immutables set in the constructor. rec and use: the signature is recovered with ecrecover and passed to idx, which reverts for an address that is not a signer or is zero (zero). thr: five are required, ts: last stored timestamp. Under the amended EIP-8151 only the key's own code could vouch for its signature. Readers of the feed lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): a few direct callers until January 2025, such as 0x599f585d. The feed keeps its last price, and its updates had already stopped, so a key's move changes nothing for a reader. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Header facts: this address alone, at block 26,438,999; 20 addresses run this code.
- Ruled out: ts: the timestamp of the last stored update reads as shown; the card says nothing about whether updates still arrive.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: its readers named from a search; the rating stays (#6070).
