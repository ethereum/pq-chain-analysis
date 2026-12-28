---
id: primarydemoexample-dc498aea-fixed-signer
format: 2
title: Demo price reader stops if either of its two fixed signers takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Once either of its two signers has real code, reads fail and readers can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdc498aea83e33ac2df6cd95b2ffdd2d7b6326130'
  name: PrimaryDemoExample
  code: verified
  code_url: https://etherscan.io/address/0xdc498aea83e33ac2df6cd95b2ffdd2d7b6326130#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a new reader with new signer addresses before either demo signer key moves its account to real code.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: recover
  source: '0xdc498aea83e33ac2df6cd95b2ffdd2d7b6326130'
  file: '@redstone-finance/evm-connector/contracts/libs/SignatureLib.sol'
  line: 27
  has: signerAddress = ecrecover(signedHash, v, r, s);
  says: each data package signature is recovered with ecrecover
  for:
  - justification
  - what
- id: signers
  source: '0xdc498aea83e33ac2df6cd95b2ffdd2d7b6326130'
  file: '@redstone-finance/evm-connector/contracts/data-services/PrimaryDemoDataServiceConsumerBase.sol'
  lines:
  - 16
  - 26
  has: revert SignerNotAuthorised(signerAddress);
  says: the recovered address must equal one of two constant addresses, else the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: threshold-src
  source: '0xdc498aea83e33ac2df6cd95b2ffdd2d7b6326130'
  file: contracts/PrimaryDemoExample.sol
  lines:
  - 9
  - 11
  has: return 2;
  says: the contract requires two distinct authorised signers
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  call: '0xdc498aea83e33ac2df6cd95b2ffdd2d7b6326130'
  fn: getUniqueSignersThreshold()(uint8)
  args: []
  is: '2'
  says: the unique signer threshold at the block is 2
  for:
  - evidence-1
  - justification
  - what
- id: sig0
  call: '0xdc498aea83e33ac2df6cd95b2ffdd2d7b6326130'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0xdE13FdEE7a9B483129a81794d02FCB4021069f0C'
  is: '0'
  says: the first fixed signer is accepted as index 0
  for:
  - action
- id: sig1
  call: '0xdc498aea83e33ac2df6cd95b2ffdd2d7b6326130'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0xad05Ce43E0bCD11345f08a28995951DEc30D5226'
  is: '1'
  says: the second fixed signer is accepted as index 1
  for:
  - action
- id: unknown
  call: '0xdc498aea83e33ac2df6cd95b2ffdd2d7b6326130'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0x0000000000000000000000000000000000000001'
  reverts_with: '0xec459bc00000000000000000000000000000000000000000000000000000000000000001'
  says: any other recovered address is refused
  for:
  - what
- id: service
  call: '0xdc498aea83e33ac2df6cd95b2ffdd2d7b6326130'
  fn: getDataServiceId()(string)
  args: []
  is: redstone-primary-demo
  says: the contract consumes RedStone's primary demo data service
  for:
  - what
- id: code0
  code: '0xde13fdee7a9b483129a81794d02fcb4021069f0c'
  is: empty
  says: the first signer has no code at the block
  for:
  - action
- id: code1
  code: '0xad05ce43e0bcd11345f08a28995951dec30d5226'
  is: empty
  says: the second signer has no code at the block
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdc498aea83e33ac2df6cd95b2ffdd2d7b6326130'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: who-sends
  source: '0xdc498aea83e33ac2df6cd95b2ffdd2d7b6326130'
  file: 'contracts/PrimaryDemoExample.sol'
  line: 14
  has: 'function getLatestPrice(bytes32 dataFeedId) public override view returns (uint256) {'
  says: 'any reader calls it with the signed data in the call'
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
- who: r-dc498aea, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RedStone demo price reader (PrimaryDemoExample): getAuthorisedSignerIndex accepts only two signer
    addresses fixed in the code and the threshold is 2, so both must sign every price. Migration notice (PQ-17),
    re-rated from MEDIUM to INFORMATIONAL: a read breaks only if a signer moves its account to real code. Fix: deploy
    a new reader with other signers. Holds no ETH, only view functions, whose left empty. Refuter agreed with no
    objections; no corrections.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: Source and node settle it: threshold 2 over two code-fixed signers, ecrecover-only recovery (SignatureLib.sol:27), no setter, proxy or ERC-1271 path, both signers code-less at the block"
  claims: "7664ccb4ae161bf1c464a27a3a9f20605f2e5c80e2ba76b674c2d538e2ab020d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: readers of the feed need the key's signature and lose the fresh price; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "0fdc7c77c8845d02426c1486d1d031b89bd8dfa11d43d4aed472883a0a73262a"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: View-only RedStone demo with two constant signers, holds 0 ETH; the named search (calls, code, storage to block 26,730,000) found no reader. All checks ok, name and code match the tool."
  claims: "b785bfa45650af033d2dc89cd41a6d7b55fe6afd283c493a566c25a335369ff7"
related: []
---

## What happens

This RedStone demo contract returns prices only when both of two signer addresses written into its code sign them. If either signer moves its account to real code, every price read reverts. Readers of the feed can't make the key vouch; an EIP-7702 delegation still works. It holds no ETH.

## Evidence

- [getAuthorisedSignerIndex](https://etherscan.io/address/0xdc498aea83e33ac2df6cd95b2ffdd2d7b6326130#code) accepts only two addresses fixed in the code, and the threshold is 2.

## Reviewer notes

### Mechanism

getLatestPrice and getLatestPricesForManyAssets (view functions) call the RedStone connector, which reads signed data packages from the calldata. For each package, SignatureLib.recoverSignerAddress calls ecrecover (SignatureLib.sol line 27) and reverts on address zero; getAuthorisedSignerIndex (PrimaryDemoDataServiceConsumerBase.sol lines 16-26) maps the recovered address to index 0 or 1 when it equals one of two constants and reverts otherwise. PrimaryDemoExample overrides getUniqueSignersThreshold to 2 (line 10), so both signers must sign each feed or _getAggregatedValues reverts with InsufficientNumberOfUniqueSigners. Under EIP-8151 a signer whose account has real code recovers nothing, the threshold of 2 cannot be met, and every price read reverts. The signers are constants in the code and the contract is not a proxy, so only a new deployment changes them. Under the amended EIP-8151 only the key's own code could vouch for its signature. Readers of the feed lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): none found. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path for signers with code: the connector only recovers with ecrecover and looks up the constant list (SignatureLib.sol line 27, PrimaryDemoDataServiceConsumerBase.sol lines 16-26).
- Ruled out: a signer already holding code: both signer addresses have no code and nonce 0 at the block, so they sign off chain and are presumed live.
- Ruled out: a setter or upgrade: the signers are constants in getAuthorisedSignerIndex and the scaffold read no proxy or admin.
- Ruled out: a rated issue: the functions are view-only, forward all gas to the recovery and change no state, so nothing fails with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: its readers named from a search; the rating stays (#6070).
