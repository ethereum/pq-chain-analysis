---
id: contract-a43f9da6-rotate-signer-before-migrating
format: 2
title: Signer roles must move before a signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: A signer whose account takes real code stops counting; the owner can give the role to another key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa43f9da6d516c79ffcc793119283ca7bf682022a'
  code: bytecode
  code_url: https://etherscan.io/address/0xa43f9da6d516c79ffcc793119283ca7bf682022a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9fc169d43c596c1af198242409c3c31c6c480e54'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Give the replacement signer its role with the owner's role function before the current signer's account
  takes real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xa43f9da6d516c79ffcc793119283ca7bf682022a'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery calls precompile 1 with all gas (GAS before STATICCALL)
  for:
  - evidence-1
  - justification
  - what
- id: gate1
  bytecode: '0xa43f9da6d516c79ffcc793119283ca7bf682022a'
  has: 610fcf92505050565b6001600160a01b03811660009081526004602052604090205490915060ff1661051b5760405162461bcd60e51b81526004016105129061228f56
  says: the first signed function takes the recovered address through the signature routine and reverts unless its
    flag in the slot-4 mapping is set
  for:
  - evidence-1
  - justification
  - what
- id: gate2
  bytecode: '0xa43f9da6d516c79ffcc793119283ca7bf682022a'
  has: 610fcf92505050565b6001600160a01b03811660009081526004602052604090205490915060ff16610b9b5760405162461bcd60e51b81526004016105129061228f56
  says: the second signed function does the same
  for:
  - evidence-1
  - justification
  - what
- id: sel1
  bytecode: '0xa43f9da6d516c79ffcc793119283ca7bf682022a'
  has: 6333efb80f
  says: selector 0x33efb80f is in the dispatcher
  for:
  - what
- id: sel2
  bytecode: '0xa43f9da6d516c79ffcc793119283ca7bf682022a'
  has: 635209bf84
  says: selector 0x5209bf84 is in the dispatcher
  for:
  - what
- id: setgate
  bytecode: '0xa43f9da6d516c79ffcc793119283ca7bf682022a'
  has: 5b6000546001600160a01b031633146106f95760405162461bcd60e51b81526004016105129061225a56
  says: selector 0x35beca47's function reverts unless the caller is the address in slot 0
  for:
  - action
  - justification
  - what
- id: setwrite
  bytecode: '0xa43f9da6d516c79ffcc793119283ca7bf682022a'
  has: 5b6001600160a01b038616600081815260046020908152604091829020805463ffff00001916630100000086151590810262ff0000191691909117620100008915159081029190911764ff0000ff001916600160201b89151590810261ff001916919091176101008c15159081029190911760ff19168d15159081178655
  says: the same function writes five flags for an address into the slot-4 mapping
  for:
  - action
  - justification
  - what
- id: ownslot
  storage: '0xa43f9da6d516c79ffcc793119283ca7bf682022a'
  slot: 0
  is: '0x9fc169d43c596c1af198242409c3c31c6c480e54'
  says: slot 0 holds the owner address
  for:
  - action
  - justification
  - what
- id: owncall
  call: '0xa43f9da6d516c79ffcc793119283ca7bf682022a'
  fn: owner()(address)
  is: '0x9fc169d43c596c1af198242409c3c31c6c480e54'
  says: owner() returns the same address
  for:
  - action
  - what
- id: ownnocode
  code: '0x9fc169d43c596c1af198242409c3c31c6c480e54'
  is: empty
  says: the owner is a plain account with no code
  for:
  - action
  - what
- id: ownnonce
  nonce: '0x9fc169d43c596c1af198242409c3c31c6c480e54'
  is: 659
  says: the owner account has sent 659 transactions
  for:
  - action
- id: sigrole
  call: '0xa43f9da6d516c79ffcc793119283ca7bf682022a'
  fn: roles(address)(bool,bool,bool,bool,bool)
  args:
  - '0x3fa1bd55ef2deb466ed4b55cf7ddbf97dd3a4280'
  is:
  - true
  - false
  - true
  - false
  - false
  says: the address recovered in its past calls has the first flag set
  for:
  - evidence-2
- id: signocode
  code: '0x3fa1bd55ef2deb466ed4b55cf7ddbf97dd3a4280'
  is: empty
  says: that signer is a plain account with no code
  for:
  - evidence-2
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa43f9da6d516c79ffcc793119283ca7bf682022a'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: stethbal
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa43f9da6d516c79ffcc793119283ca7bf682022a'
  is: 348361356126493
  says: it holds about 0.00035 stETH
  for:
  - notes
- id: tx
  tx: '0xdc46933fc1199a34a6714fb505d63f36a744ef790a2a16cacbeeb7e522739dfa'
  to: '0xa43f9da6d516c79ffcc793119283ca7bf682022a'
  ok: true
  says: a call to the contract in September 2022 succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a43f9da6, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: card does not state that the contract is dormant (last recovery Jan 2023, 0 calls in 90 days);
    whose funds not established; dust only'
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified role-gated signing contract (entry points 0x33efb80f and 0x5209bf84 recover with ecrecover,
    all gas forwarded, and require the recovered key to hold a signer role in the mapping at slot 4; the listed
    signer has no code; owner a plain account can set roles; no ERC-1271 path; holds about 0.00035 stETH): INFORMATIONAL
    PQ-17 notice, candidate (unverified, disassembled; the old row''s ''owners confirm a transaction'' text did
    not match this code). Refuter disagreed on dormancy not being stated (header shows 0 transactions in 90 days;
    the evidence dates a September 2022 call; last recovery Jan 2023) and on whose funds not established (card says
    whose empty) and could not check path-closed/direct-path/breaks-by-itself without source; no sentence was found
    false. Open on the card: what the signed functions release through the contract in slot 5.'
related: []
---

## What happens

Two functions of this contract take a signature and require the recovered key to hold a signer role stored in the contract. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The owner, an ordinary account, can set roles.

## Evidence

- [Bytecode](https://etherscan.io/address/0xa43f9da6d516c79ffcc793119283ca7bf682022a#code) recovers the signer with ecrecover and requires a stored signer role; the code is not verified.
- [The signer address](https://etherscan.io/address/0x3fa1bd55ef2deb466ed4b55cf7ddbf97dd3a4280) holds the signer role and its account has no code.
- [A call in September 2022](https://etherscan.io/tx/0xdc46933fc1199a34a6714fb505d63f36a744ef790a2a16cacbeeb7e522739dfa) to the contract succeeded.

## Reviewer notes

### Mechanism

Two entry points (selectors 0x33efb80f and 0x5209bf84) hash their arguments and recover the signer from the trailing 65-byte or 64-byte signature through a standard ECDSA routine whose one staticcall to precompile 1 forwards all gas (no fixed gas). The recovered address is looked up in the mapping at storage slot 4 and its first flag must be set, else the call reverts; the caller's own flags are then checked too (the caller is msg.sender, not a recovered key). Selector 0x35beca47 sets those flags for an address: it reverts unless msg.sender equals the address in slot 0, which is a plain account (nonce 659, no code). So a signer whose account takes real code recovers nothing under EIP-8151 and cannot pass; the owner can set the flag for a new key first. The signer 0x3fa1.. (a plain account) holds the first flag at the block. The code is unverified; this is read from bytecode.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: the only staticcall the recovery reaches is to precompile 1, and the recovered address goes straight to the role mapping.
- Ruled out: a fixed gas amount: the recovery's staticcall is preceded by GAS (all gas), so this is not a gas finding.
- Ruled out: other functions reaching the recovery: by a reachability walk of the dispatcher, only 0x33efb80f and 0x5209bf84 reach it; the rest are owner or role-gated calls without a signature.
- Ruled out: the owner's key being the signer: the owner acts through msg.sender, which EIP-8151 does not change.

### Questions

- Is the contract still called? The dossier shows no call in the last 90 days and its last recovery in December 2022 (block 16,270,985); calls between blocks 24.7M and 26.34M and the logs cannot be read here.
- What the signed functions release (they call the contract in slot 5, 0xe77e2df26152ce5179b6597ade1cd8c7fe7b0253) and for whom was not read: the code is unverified, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
