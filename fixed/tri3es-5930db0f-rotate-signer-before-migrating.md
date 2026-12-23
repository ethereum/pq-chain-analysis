---
id: tri3es-5930db0f-rotate-signer-before-migrating
format: 2
title: 'Tri3es: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5930db0f73b9bcf40f42d72dabbfdd16249ec5be'
  name: Tri3es
  code: verified
  code_url: https://etherscan.io/address/0x5930db0f73b9bcf40f42d72dabbfdd16249ec5be#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaee4bdcf9d164d9adbbcbfd846623fbe133a6018'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 84
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5930db0f73b9bcf40f42d72dabbfdd16249ec5be'
  file: contracts/Tri3es.sol
  line: 167
  has: require(signerAddress == keccak256(abi.encode("Tri3es_mintPresale_", _msgSender())).toEthSignedMessageHash().r
  says: mintPresale recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5930db0f73b9bcf40f42d72dabbfdd16249ec5be'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5930db0f73b9bcf40f42d72dabbfdd16249ec5be'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x5930db0f73b9bcf40f42d72dabbfdd16249ec5be'
  file: contracts/Tri3es.sol
  line: 87
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x7e5d3cc1d9887188552cff2590eb6bb986a65979'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: presale-window
  source: '0x5930db0f73b9bcf40f42d72dabbfdd16249ec5be'
  file: contracts/Tri3es.sol
  line: 165
  has: 'require(block.timestamp >= ts[1] && ts[1] != 0, "Presale is paused / not started");'
  says: mintPresale reverts while its start time ts[1] is zero
  for:
  - what
  - evidence-2
  - notes
- id: ts-1-now
  call: '0x5930db0f73b9bcf40f42d72dabbfdd16249ec5be'
  fn: ts(uint256)(uint256)
  args:
  - 1
  is: 0
  says: the presale start time is zero at the block
  for:
  - what
  - evidence-2
  - notes
- id: free-window
  source: '0x5930db0f73b9bcf40f42d72dabbfdd16249ec5be'
  file: contracts/Tri3es.sol
  line: 184
  has: 'require(block.timestamp >= ts[3] && ts[3] != 0, "Free mint is paused / not started");'
  says: mintForFree, the other signed mint, reverts while ts[3] is zero
  for:
  - what
  - evidence-2
  - notes
- id: ts-3-now
  call: '0x5930db0f73b9bcf40f42d72dabbfdd16249ec5be'
  fn: ts(uint256)(uint256)
  args:
  - 3
  is: 0
  says: the free mint start time is zero at the block
  for:
  - what
  - evidence-2
  - notes
- id: genesis-window
  source: '0x5930db0f73b9bcf40f42d72dabbfdd16249ec5be'
  file: contracts/Tri3es.sol
  line: 201
  has: 'require(block.timestamp >= ts[0] && ts[0] != 0, "Genesis mint is paused / not started");'
  says: mintGenesis, the third signed mint, reverts while ts[0] is zero
  for:
  - what
  - evidence-2
  - notes
- id: ts-0-now
  call: '0x5930db0f73b9bcf40f42d72dabbfdd16249ec5be'
  fn: ts(uint256)(uint256)
  args:
  - 0
  is: 0
  says: the genesis mint start time is zero at the block
  for:
  - what
  - evidence-2
  - notes
- id: free-recover
  source: '0x5930db0f73b9bcf40f42d72dabbfdd16249ec5be'
  file: contracts/Tri3es.sol
  line: 185
  has: 'require(signerAddress == keccak256(abi.encode("Tri3es_mintForFree_", _msgSender(), quantity)).toEthSignedMessageHash().recover(_signature)'
  says: mintForFree also recovers the stored signer with ECDSA
  for:
  - what
  - notes
- id: genesis-recover
  source: '0x5930db0f73b9bcf40f42d72dabbfdd16249ec5be'
  file: contracts/Tri3es.sol
  line: 202
  has: 'require(signerAddress == keccak256(abi.encode("Tri3es_mintGenesis_", _msgSender(), quantity)).toEthSignedMessageHash().recover(_signature)'
  says: mintGenesis also recovers the stored signer with ECDSA
  for:
  - what
  - notes
- id: ts-setter
  source: '0x5930db0f73b9bcf40f42d72dabbfdd16249ec5be'
  file: contracts/Tri3es.sol
  lines:
  - 115
  - 116
  has: function setTs(uint256[] memory _ts) public onlyOwner { ts = _ts;
  says: the owner can set the start times again
  for:
  - what
  - evidence-3
  - notes
- id: owner
  call: '0x5930db0f73b9bcf40f42d72dabbfdd16249ec5be'
  fn: owner()(address)
  is: '0xaee4bdcf9d164d9adbbcbfd846623fbe133a6018'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xaee4bdcf9d164d9adbbcbfd846623fbe133a6018'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0xaee4bdcf9d164d9adbbcbfd846623fbe133a6018'
  min: 1
  says: the owner's account has sent transactions, so it can reopen the mints
  for:
  - what
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Tri3es.sol lines 165-202 gate three ECDSA-signed mints on ts and the stored signer, ts[0,1,3] read 0, live code-free owner can setTs/setSignerAddress, no 1271"
  claims: "43dd935615c669c5ca199291c17069ce830fbd48a3b4bd4602dd5cc5d14ab00c"
related: []
---

## What happens

Tri3es checks the stored signer's ECDSA signature for its three signed mints, but all are shut at the block: their start times are zero. The owner can set them again; then a signer that takes real code breaks those mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mintPresale](https://etherscan.io/address/0x5930db0f73b9bcf40f42d72dabbfdd16249ec5be#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- Each signed mint requires its [start time](https://etherscan.io/address/0x5930db0f73b9bcf40f42d72dabbfdd16249ec5be#code) to be set and passed; every start time is zero at the block.
- The owner [0xaee4…6018](https://etherscan.io/address/0xaee4bdcf9d164d9adbbcbfd846623fbe133a6018), an account without code, can set the start times (setTs) and replace the signer (setSignerAddress).

## Reviewer notes

### Mechanism

mintPresale (contracts/Tri3es.sol, line 163) recovers a signer on line 167 and tests it on line 167 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/Tri3es.sol, line 87) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintPresale, mintForFree and mintGenesis require their start times ts[1], ts[3] and ts[0] to be non-zero and passed (lines 165, 184, 201), and all are zero at the block. The owner, an account without code that has sent transactions, can set them again with setTs (line 115); the path is not closed for good.
- Ruled out: It last recovered a signature on record on 2022-04-15, recovering 0x7e5d…5979; 84 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#517) states the zero start times that shut the signed mints and the owner's way to set them; migration notice and rating stand.
