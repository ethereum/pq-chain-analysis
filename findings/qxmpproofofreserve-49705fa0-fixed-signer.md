---
id: qxmpproofofreserve-49705fa0-fixed-signer
format: 2
title: Reserve proofs stop if the one oracle signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, the owner and readers lose each new proof and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x49705fa01a7952dd1b7c2ddfe432c650520c74f9'
  name: QXMPProofOfReserve
  project: qxmp-labs
  code: verified
  code_url: https://etherscan.io/address/0x49705fa01a7952dd1b7c2ddfe432c650520c74f9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xad00eb5dc02e56d628d68abd144b8c223a6cf1ef'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep signer 0x0C39…d7eb free of real code while proofs are needed, or deploy a new proof contract whose
  oracle signer can be replaced.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: recover
  source: '0x49705fa01a7952dd1b7c2ddfe432c650520c74f9'
  file: '@redstone-finance/evm-connector/contracts/libs/SignatureLib.sol'
  line: 25
  has: return ecrecover(signedHash, v, r, s);
  says: the oracle package signer is recovered with plain ecrecover
  for:
  - what
- id: signer
  source: '0x49705fa01a7952dd1b7c2ddfe432c650520c74f9'
  file: '@redstone-finance/evm-connector/contracts/data-services/MainDemoConsumerBase.sol'
  line: 23
  has: if (signerAddress == 0x0C39486f770B26F5527BBBf942726537986Cd7eb) {
  says: only this constant signer is authorised; any other recovered address reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0x49705fa01a7952dd1b7c2ddfe432c650520c74f9'
  file: '@redstone-finance/evm-connector/contracts/data-services/MainDemoConsumerBase.sol'
  line: 13
  has: return 1;
  says: one unique signer is enough
  for:
  - evidence-1
  - what
- id: service
  source: '0x49705fa01a7952dd1b7c2ddfe432c650520c74f9'
  file: '@redstone-finance/evm-connector/contracts/data-services/MainDemoConsumerBase.sol'
  line: 9
  has: return "redstone-main-demo";
  says: the data service is RedStone's main demo service
  for:
  - what
- id: submit
  source: '0x49705fa01a7952dd1b7c2ddfe432c650520c74f9'
  file: contracts/QXMPProofOfReserve.sol
  line: 57
  has: uint256 oracleValue = getOracleNumericValueFromTxMsg(dataFeedId);
  says: submitProof reads the signed oracle value from the transaction
  for:
  - evidence-2
  - what
- id: onlyowner
  source: '0x49705fa01a7952dd1b7c2ddfe432c650520c74f9'
  file: contracts/QXMPProofOfReserve.sol
  line: 55
  has: function submitProof(bytes32 assetCode, bytes32 dataFeedId) external onlyOwner {
  says: only the owner can submit a proof
  for:
  - evidence-2
  - what
- id: regupdate
  source: '0x49705fa01a7952dd1b7c2ddfe432c650520c74f9'
  file: contracts/QXMPProofOfReserve.sol
  line: 69
  has: registry.updateAssetValue(assetCode, oracleValue);
  says: the signed value is written into the registry
  for:
  - evidence-2
- id: team
  source: '0x49705fa01a7952dd1b7c2ddfe432c650520c74f9'
  file: contracts/QXMPProofOfReserve.sol
  line: 9
  has: Proof-of-Reserve contract using RedStone Oracle for QXMP Labs assets
  says: the verified source names QXMP Labs as the team whose assets it serves
  for:
  - project
- id: fixedbytes
  bytecode: '0x49705fa01a7952dd1b7c2ddfe432c650520c74f9'
  has: 0c39486f770b26f5527bbbf942726537986cd7eb
  says: the signer address is a constant in the runtime code
  for:
  - action
  - justification
  - what
- id: signercode
  code: '0x0c39486f770b26f5527bbbf942726537986cd7eb'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - justification
  - what
- id: registry
  call: '0x49705fa01a7952dd1b7c2ddfe432c650520c74f9'
  fn: registry()(address)
  is: '0x9df7f7ba353ef7405714248e8116c6f5f68eb78a'
  says: the registry this contract updates
  for:
  - evidence-2
- id: regowner
  call: '0x9df7f7ba353ef7405714248e8116c6f5f68eb78a'
  fn: owner()(address)
  is: '0x49705fa01a7952dd1b7c2ddfe432c650520c74f9'
  says: the registry is owned by this contract, so submitProof can update it
  for:
  - evidence-2
- id: owner
  call: '0x49705fa01a7952dd1b7c2ddfe432c650520c74f9'
  fn: owner()(address)
  is: '0xad00eb5dc02e56d628d68abd144b8c223a6cf1ef'
  says: the owner at the block
  for:
  - what
  - whose
- id: ownernonce
  nonce: '0xad00eb5dc02e56d628d68abd144b8c223a6cf1ef'
  min: 649
  says: the owner is an active account
  for:
  - what
- id: ownercode
  code: '0xad00eb5dc02e56d628d68abd144b8c223a6cf1ef'
  is: empty
  says: the owner is an EOA
  for:
  - what
- id: count
  call: '0x9df7f7ba353ef7405714248e8116c6f5f68eb78a'
  fn: getAssetCount()(uint256)
  is: 2
  says: two assets are registered
  for:
  - what
- id: proof1
  call: '0x49705fa01a7952dd1b7c2ddfe432c650520c74f9'
  fn: latestProofs(bytes32)(uint256,uint256,bytes32)
  args:
  - '0x137d17cd6d1691803e21a7030292936ddf6c9ba9939d5dbe0125776789767d12'
  is:
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no proof is stored for the first asset
  for:
  - what
- id: proof2
  call: '0x49705fa01a7952dd1b7c2ddfe432c650520c74f9'
  fn: latestProofs(bytes32)(uint256,uint256,bytes32)
  args:
  - '0xd283f3979d00cb5493f2da07819695bc299fba34aa6e0bacb484fe07a2fc0ae0'
  is:
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no proof is stored for the second asset
  for:
  - what
- id: holder1
  call: '0x9df7f7ba353ef7405714248e8116c6f5f68eb78a'
  fn: assets(bytes32)(bytes32,string,string,string,uint256,uint256,uint256,bytes32,uint256,address,bool)
  args:
  - '0x137d17cd6d1691803e21a7030292936ddf6c9ba9939d5dbe0125776789767d12'
  is:
  - '0x137d17cd6d1691803e21a7030292936ddf6c9ba9939d5dbe0125776789767d12'
  - AEM Gold Project
  - NI 43-101
  - ZA
  - 6800000000000000000000000000
  - 25000000
  - 1562825
  - '0x96e2e35d0f3740c9941eabc471eaa4442dd7b0aed5a257bf53e4b5e9d8105a51'
  - 1764173879
  - '0xad00eb5dc02e56d628d68abd144b8c223a6cf1ef'
  - true
  says: the registered asset's holder is the owner itself
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x49705fa01a7952dd1b7c2ddfe432c650520c74f9'
  is: 0
  says: the contract holds no ETH
  for:
  - justification
  - whose
- id: who-sends
  source: '0x49705fa01a7952dd1b7c2ddfe432c650520c74f9'
  file: 'contracts/QXMPProofOfReserve.sol'
  line: 55
  has: 'function submitProof(bytes32 assetCode, bytes32 dataFeedId) external onlyOwner {'
  says: 'only the owner submits a proof; the oracle''s key is not asked'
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-49705fa0, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: QXMPProofOfReserve (verified; project qxmp-labs backed by source line 9): owner-only submitProof
    accepts a value only when signed by the RedStone demo signer 0x0C39...d7eb, fixed in the code with no setter,
    no ERC-1271, not upgradeable; recovery forwards all gas. Dormant (no proof stored for either asset); the live
    owner can submit. Re-rated MEDIUM to INFORMATIONAL, PQ-17 (a migration notice). Refuter agreed; no correction
    by the reader.'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: QXMPProofOfReserve (verified; project qxmp-labs backed by source line 9): owner-only submitProof accepts a value only when signed by the RedStone demo signer 0x0C39...d7eb, fixed in the code with n..."
  claims: "1a9b1d55a8108ce5ef6be1372b1df234aac7881bc80c9a64dafbd55ff8442895"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the owner and readers need the key's signature and lose each new proof; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "b6ed5523c61ac890588829d19b85e399eea929b7991988310714e098f0e4365e"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Owner-submitted proofs, one constant demo signer; the only holder of its address, registry 0x9df7f7ba, has never called it. whose (operator) has checks, name and code match the tool; nothing locks."
  claims: "d138e1d180852c6e4db9d1dea10baa905a88a01c5259fcb2ff60179747268493"
related: []
---

## What happens

Owner-submitted reserve proofs count only if signed by one RedStone demo oracle key fixed in the code, which nothing can replace. If that account takes real code, every proof fails, and neither the owner nor readers can make it vouch. No proof is stored yet for its two assets.

## Evidence

- [getAuthorisedSignerIndex](https://etherscan.io/address/0x49705fa01a7952dd1b7c2ddfe432c650520c74f9#code) accepts only the fixed address 0x0C39486f…6Cd7eb, and one signature suffices.
- [submitProof](https://etherscan.io/address/0x49705fa01a7952dd1b7c2ddfe432c650520c74f9#code) is owner-only and writes the signed value into the asset registry.

## Reviewer notes

### Mechanism

submitProof (QXMPProofOfReserve, lines 55-72) is onlyOwner. It calls getOracleNumericValueFromTxMsg, which extracts RedStone data packages from calldata; RedstoneConsumerBase recovers each package signer with SignatureLib.recoverSignerAddress (a plain ecrecover, line 25) and calls getAuthorisedSignerIndex, which in MainDemoConsumerBase (lines 15-27) accepts only the constant 0x0C39486f770B26F5527BBBf942726537986Cd7eb and reverts otherwise; the threshold is 1 signer. The value is stored in latestProofs and passed to registry.updateAssetValue; the registry at 0x9df7f7ba is owned by this contract, so its asset values change only through submitProof. The signer constant is in the runtime code and no function changes it; the contract is not a proxy. At the block the signer account has no code and has never sent a transaction; the owner 0xad00eb5d is an EOA with nonce 649. Both registered assets have an empty latestProofs entry, so no proof has been stored for them yet. Under the amended EIP-8151 only the key's own code could vouch for its signature. The owner and readers lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): 0x9df7f7ba stores the address; it has never called it. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the signer: getAuthorisedSignerIndex compares the recovered address with the constant only (MainDemoConsumerBase lines 16-28).
- Ruled out: a fixed gas amount for the recovery: the runtime code has one STATICCALL preceded by GAS (forwards all gas) and no PUSH2 0x0bb8; Solidity's ecrecover is used, so this is not a fixed-gas-recovery case and no such row for this address was found in the queue.
- Ruled out: a direct path to update registry values without a signature: the registry's updateAssetValue is onlyOwner and its owner is this contract, which calls it only from submitProof.
- Ruled out: the path being closed for good: the owner is a live EOA and can call submitProof at any time.
- Ruled out: the old note's presale placement: this code is a proof-of-reserve contract with no deposit or claim function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: its readers named from a search; the rating stays (#6070).
