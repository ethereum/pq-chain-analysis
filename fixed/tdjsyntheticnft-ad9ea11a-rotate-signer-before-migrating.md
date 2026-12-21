---
id: tdjsyntheticnft-ad9ea11a-rotate-signer-before-migrating
format: 2
title: Signed whitelist mint stops if its executor account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'Informational: the mint signer''s account must be replaced before it takes real code; the owner
  has a setter.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xad9ea11a00a99c192a787e482b4f6b5b6fa06ffc'
  name: TDJSyntheticNft
  code: verified
  code_url: https://etherscan.io/address/0xad9ea11a00a99c192a787e482b4f6b5b6fa06ffc#code
  copies: 1
  admin: '0xb91119e119fb87a3284641ba0f592ebb9172b773'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setExecutorAddress with a new key before the executorAddress account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xad9ea11a00a99c192a787e482b4f6b5b6fa06ffc'
  file: TDJSyntheticNft.sol
  line: 1604
  has: contract TDJSyntheticNft is ERC721Enumerable, Ownable
  says: the contract's name
  for:
  - name
- id: mintsig
  source: '0xad9ea11a00a99c192a787e482b4f6b5b6fa06ffc'
  file: TDJSyntheticNft.sol
  lines:
  - 1661
  - 1672
  has: require(signerOwner == executorAddress
  says: the whole mintByWhitelist body requires the recovered signer to equal executorAddress
  for:
  - evidence-1
  - what
- id: recover
  source: '0xad9ea11a00a99c192a787e482b4f6b5b6fa06ffc'
  file: TDJSyntheticNft.sol
  lines:
  - 1697
  - 1699
  has: ECDSA.recover(
  says: the signer is recovered with ECDSA.recover
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xad9ea11a00a99c192a787e482b4f6b5b6fa06ffc'
  file: TDJSyntheticNft.sol
  lines:
  - 1646
  - 1649
  has: function setExecutorAddress(address _executorAddress) public onlyOwner
  says: setExecutorAddress is onlyOwner and writes executorAddress
  for:
  - action
  - evidence-2
  - justification
- id: pausemod
  source: '0xad9ea11a00a99c192a787e482b4f6b5b6fa06ffc'
  file: TDJSyntheticNft.sol
  lines:
  - 1627
  - 1630
  has: require(!PAUSE
  says: the nftIsOpen modifier reverts when PAUSE is set
  for:
  - what
- id: max
  source: '0xad9ea11a00a99c192a787e482b4f6b5b6fa06ffc'
  file: TDJSyntheticNft.sol
  lines:
  - 1604
  - 1620
  has: MAX_SUPPLY = 8888
  says: MAX_SUPPLY is 8888 in source
  for:
  - what
- id: exec
  call: '0xad9ea11a00a99c192a787e482b4f6b5b6fa06ffc'
  fn: executorAddress()(address)
  is: '0x375aB956c847B7b79bad08B349E59121f3d709C0'
  says: executorAddress reads this account
  for:
  - what
- id: execcode
  code: '0x375ab956c847b7b79bad08b349e59121f3d709c0'
  is: empty
  says: that account has no code
  for:
  - what
- id: execnonce
  nonce: '0x375ab956c847b7b79bad08b349e59121f3d709c0'
  is: 0
  says: that account has sent no transaction
  for:
  - what
- id: owner
  call: '0xad9ea11a00a99c192a787e482b4f6b5b6fa06ffc'
  fn: owner()(address)
  is: '0xB91119e119fB87A3284641BA0f592ebB9172b773'
  says: owner reads this account
  for:
  - action
  - justification
- id: ownercode
  code: '0xb91119e119fb87a3284641ba0f592ebb9172b773'
  is: empty
  says: the owner account has no code
  for:
  - action
  - justification
- id: supply
  call: '0xad9ea11a00a99c192a787e482b4f6b5b6fa06ffc'
  fn: totalSupply()(uint256)
  is: '1'
  says: totalSupply reads 1
  for:
  - what
- id: pause
  call: '0xad9ea11a00a99c192a787e482b4f6b5b6fa06ffc'
  fn: mintByWhitelist(address,uint256,uint256,bytes)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '1'
  - '0x00'
  reverts_with: 'ECDSA: invalid signature length'
  says: a call with a malformed signature reaches the ECDSA check, past the PAUSE modifier
  for:
  - what
- id: twin
  source: '0xad9ea11a00a99c192a787e482b4f6b5b6fa06ffc'
  file: TDJSyntheticNft.sol
  lines:
  - 1674
  - 1676
  has: function mint() payable public nftIsOpen
  says: mint() is payable and takes no signature argument
  for:
  - what
- id: price
  call: '0xad9ea11a00a99c192a787e482b4f6b5b6fa06ffc'
  fn: nftPrice()(uint256)
  is: '50000000000000000'
  says: nftPrice reads 0.05 ETH in wei
  for:
  - what
- id: mintprice
  source: '0xad9ea11a00a99c192a787e482b4f6b5b6fa06ffc'
  file: TDJSyntheticNft.sol
  lines:
  - 1674
  - 1679
  has: require(nftPrice == msg.value
  says: mint() requires the value sent to equal nftPrice
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xad9ea11a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-114, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Informational: the mint signer''s account must be replaced before it takes
    real code; the owner has a setter. (candidate); the refuter was agree, with no objections.'
- who: "reader-114"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: whole-body mintsig, recover, setter, twin/mintprice for the unsigned paid mint(), exec/execcode/execnonce, supply and pause (live past PAUSE); the open question is listed."
  claims: "aa7e87279b8b6c986fea0c811e4dc6336e1491929a869744599502e99ef84d6c"
related: []
---

## What happens

mintByWhitelist requires the recovered signer to equal executorAddress. A paid mint() with nftPrice 0.05 ETH takes no signature. executorAddress has no code and nonce 0; totalSupply reads 1 of 8888; a bad-signature call passes the PAUSE check.

## Evidence

- [mintByWhitelist](https://etherscan.io/address/0xad9ea11a00a99c192a787e482b4f6b5b6fa06ffc#code) requires the recovered signer to equal executorAddress.
- [setExecutorAddress](https://etherscan.io/address/0xad9ea11a00a99c192a787e482b4f6b5b6fa06ffc#code) is onlyOwner.

## Reviewer notes

### Mechanism

mintsig and recover show the signed call and its recovery; twin and price show the paid mint() beside it; setter shows the onlyOwner setter; exec, execcode and execnonce read the signer; owner and ownercode read the setter's caller; pause and pausemod show the sale-open modifier passes.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: max and supply read the supply state; the card states read values only.

### Questions

- The paid mint() takes no signature, so the signed whitelist mint may not be the only way to mint; whether it matters is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
