---
id: contract-e1fdfd38-rotate-signer-before-migrating
format: 2
title: Signed buy and openLand calls stop if the trusted party moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the trusted party moves to real code; the contract owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe1fdfd38620c7cbe2779059f61b0e61c74487834'
  code: bytecode
  code_url: https://etherscan.io/address/0xe1fdfd38620c7cbe2779059f61b0e61c74487834#code
  proxy_of: '0x7543ae7d0d0eacc59d36b3a91a4e0ab5fc83df38'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2ef4b7b70dadd90115896e288126d13f84225e97'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the trusted party with setTrustedParty before moving that account to real code.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0xe1fdfd38620c7cbe2779059f61b0e61c74487834'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x7543ae7d0d0eacc59d36b3a91a4e0ab5fc83df38'
  says: the proxy's EIP-1967 implementation slot points to 0x7543ae7d0d0eacc59d36b3a91a4e0ab5fc83df38
  for:
  - what
- id: impl-code
  code: '0x7543ae7d0d0eacc59d36b3a91a4e0ab5fc83df38'
  is: contract
  bytes: 3609
  says: the implementation has 3,609 bytes of runtime code
  for:
  - what
- id: owner
  call: '0xe1fdfd38620c7cbe2779059f61b0e61c74487834'
  fn: owner()(address)
  is: '0xf85468c551b39e2a35f7a227153057a730912790'
  says: owner() returns 0xf85468c551b39e2a35f7a227153057a730912790
  for:
  - action
  - evidence-2
  - what
- id: owner-slot
  storage: '0xe1fdfd38620c7cbe2779059f61b0e61c74487834'
  slot: '0x33'
  is: '0xf85468c551b39e2a35f7a227153057a730912790'
  says: slot 0x33 holds 0xf85468c551b39e2a35f7a227153057a730912790, the owner
  for:
  - what
- id: trusted-party
  call: '0xe1fdfd38620c7cbe2779059f61b0e61c74487834'
  fn: TRUSTED_PARTY()(address)
  is: '0xf85468c551b39e2a35f7a227153057a730912790'
  says: TRUSTED_PARTY() returns 0xf85468c551b39e2a35f7a227153057a730912790
  for:
  - action
  - evidence-2
  - justification
  - what
- id: trusted-slot
  storage: '0xe1fdfd38620c7cbe2779059f61b0e61c74487834'
  slot: '0xc9'
  is: '0xf85468c551b39e2a35f7a227153057a730912790'
  says: slot 0xc9 holds 0xf85468c551b39e2a35f7a227153057a730912790, the trusted party
  for:
  - what
- id: not-paused
  call: '0xe1fdfd38620c7cbe2779059f61b0e61c74487834'
  fn: paused()(bool)
  is: false
  says: paused() is false at the block
  for:
  - evidence-2
  - justification
- id: not-paused-slot
  storage: '0xe1fdfd38620c7cbe2779059f61b0e61c74487834'
  slot: '0x97'
  is: 0
  says: the Pausable slot 0x97 is 0
  for:
  - notes
- id: initialized
  storage: '0xe1fdfd38620c7cbe2779059f61b0e61c74487834'
  slot: '0x0'
  is: 1
  says: slot 0 holds 1, so the contract is set up
  for:
  - notes
- id: setter-selector
  selector: '0x7543ae7d0d0eacc59d36b3a91a4e0ab5fc83df38'
  fn: setTrustedParty(address)
  says: the implementation has a setTrustedParty(address) function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setter-body
  bytecode: '0x7543ae7d0d0eacc59d36b3a91a4e0ab5fc83df38'
  has: 5b6104356108e0565b60c980546001600160a01b0319166001600160a01b039290921691909117905556
  says: setTrustedParty stores its argument in slot 0xc9
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setter-onlyowner
  bytecode: '0x7543ae7d0d0eacc59d36b3a91a4e0ab5fc83df38'
  has: 5b6033546001600160a01b0316331461046957
  says: the owner guard reads slot 0x33 and requires msg.sender to equal it
  for:
  - action
  - what
- id: owner-call-ok
  call: '0xe1fdfd38620c7cbe2779059f61b0e61c74487834'
  fn: setTrustedParty(address)()
  args:
  - '0x0000000000000000000000000000000000001234'
  from: '0xf85468c551b39e2a35f7a227153057a730912790'
  is: []
  says: the owner's call to setTrustedParty succeeds at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: nonowner-call-reverts
  call: '0xe1fdfd38620c7cbe2779059f61b0e61c74487834'
  fn: setTrustedParty(address)()
  args:
  - '0x0000000000000000000000000000000000001234'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a call to setTrustedParty from another account reverts as owner-only
  for:
  - action
  - evidence-3
  - what
- id: ecrecover-call
  bytecode: '0x7543ae7d0d0eacc59d36b3a91a4e0ab5fc83df38'
  has: 6020604051602081039080840390855afa
  says: the signature check calls precompile 0x01 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-s-check
  bytecode: '0x7543ae7d0d0eacc59d36b3a91a4e0ab5fc83df38'
  has: 7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the signature check uses the ECDSA library's lower-half s bound
  for:
  - evidence-1
  - what
- id: zero-revert
  bytecode: '0x7543ae7d0d0eacc59d36b3a91a4e0ab5fc83df38'
  has: 6001600160a01b038116610bb95760405162461bcd60e51b815260206004820152601860248201527f45434453413a20696e76616c6964207369676e6174757265
  says: 'a zero recovered address reverts with ECDSA: invalid signature'
  for:
  - evidence-1
  - justification
  - what
- id: signer-cmp-buy
  bytecode: '0x7543ae7d0d0eacc59d36b3a91a4e0ab5fc83df38'
  has: 60c9549091506001600160a01b03808316911614610327576040
  says: the buy function compares the recovered signer with slot 0xc9
  for:
  - evidence-1
  - what
- id: signer-cmp-open
  bytecode: '0x7543ae7d0d0eacc59d36b3a91a4e0ab5fc83df38'
  has: 60c9549091506001600160a01b038083169116146105605760
  says: the openLand function compares the recovered signer with slot 0xc9
  for:
  - evidence-1
  - what
- id: buy-selector
  bytecode: '0x7543ae7d0d0eacc59d36b3a91a4e0ab5fc83df38'
  has: 631fb59098
  says: the dispatcher has selector 0x1fb59098, the buy function
  for:
  - what
- id: open-selector
  bytecode: '0x7543ae7d0d0eacc59d36b3a91a4e0ab5fc83df38'
  has: 637aa51d24
  says: the dispatcher has selector 0x7aa51d24, the openLand function
  for:
  - what
- id: nonce-write
  bytecode: '0x7543ae7d0d0eacc59d36b3a91a4e0ab5fc83df38'
  has: 5b600088815260ca602052604090819020805460ff19166001179055
  says: each signed function sets a slot 0xca nonce entry to 1 after the check
  for:
  - what
- id: buy-event
  bytecode: '0x7543ae7d0d0eacc59d36b3a91a4e0ab5fc83df38'
  has: 6262757960e81b
  says: the buy function's event data carries the string buy
  for:
  - what
- id: open-event
  bytecode: '0x7543ae7d0d0eacc59d36b3a91a4e0ab5fc83df38'
  has: 671bdc195b93185b9960c21b
  says: the openLand function's event data carries the string openLand
  for:
  - what
- id: owner-eoa
  code: '0xf85468c551b39e2a35f7a227153057a730912790'
  is: empty
  says: the owner account has no code
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0xf85468c551b39e2a35f7a227153057a730912790'
  is: 10
  says: the owner account has sent 10 transactions by the block
  for:
  - evidence-3
- id: admin-slot
  storage: '0xe1fdfd38620c7cbe2779059f61b0e61c74487834'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x2ef4b7b70dadd90115896e288126d13f84225e97'
  says: the EIP-1967 admin slot holds the ProxyAdmin 0x2ef4b7b70dadd90115896e288126d13f84225e97
  for:
  - notes
- id: admin-owner
  call: '0x2ef4b7b70dadd90115896e288126d13f84225e97'
  fn: owner()(address)
  is: '0xf85468c551b39e2a35f7a227153057a730912790'
  says: the proxy admin's owner is the same account
  for:
  - notes
- id: nonce-getter
  bytecode: '0x7543ae7d0d0eacc59d36b3a91a4e0ab5fc83df38'
  has: 5b60ca6020526000908152604090205460ff168156
  says: nonceUsed(bytes32) reads the mapping at slot 0xca
  for:
  - what
- id: nonce-revert
  bytecode: '0x7543ae7d0d0eacc59d36b3a91a4e0ab5fc83df38'
  has: 6f139bdb98d94818995a5b99c81d5cd959
  says: the code reverts with Nonce being used when a nonce entry is set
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
- who: r-e1fdfd38, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: the proxy 0xe1fdfd38620c7cbe2779059f61b0e61c74487834''s buy and openLand
    recover the signer with ECDSA and require slot 0xc9 (trusted party) and revert on a zero recovery; setTrustedParty
    is onlyOwner, the owner and trusted party are the same live EOA 0xf854…2790 (nonce 10), and the implementation
    0x7543…df38 is unverified so the card rests on bytecode and stays a candidate. Refuter agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 fits: buy/openLand recover with ecrecover and compare slot 0xc9 (TRUSTED_PARTY); setTrustedParty is onlyOwner and writes it; paused() false, path live at the block."
  claims: "75cf7b3c2be66514daa4bc5487498a5e0477a646272e344ce27e071499e49281"
related: []
---

## What happens

This proxy's two signed functions recover the signer with ECDSA and require the stored trusted party; they mark a nonce used and emit a buy or openLand event. The owner can replace it with setTrustedParty; if the trusted party moves to real code first, both revert; EIP-7702 delegations still work.

## Evidence

- [Implementation code](https://etherscan.io/address/0x7543ae7d0d0eacc59d36b3a91a4e0ab5fc83df38#code) recovers the signer with ECDSA, requires it to equal the trusted party, and reverts when recovery yields zero; setTrustedParty replaces it.
- [Proxy state](https://etherscan.io/address/0xe1fdfd38620c7cbe2779059f61b0e61c74487834#code): TRUSTED_PARTY() and owner() return the same account, and paused() is false.
- [Owner account](https://etherscan.io/address/0xf85468c551B39E2a35F7A227153057A730912790): no code and 10 transactions; its call to setTrustedParty succeeds, while a call from another account reverts as owner-only.

## Reviewer notes

### Mechanism

The address is a TransparentUpgradeableProxy; its EIP-1967 implementation slot points to 0x7543ae7d0d0eacc59d36b3a91a4e0ab5fc83df38, unverified (read from 3,609 bytes of bytecode). Two signed functions (selectors 0x1fb59098, 0x7aa51d24) take (uint256,address,uint256,uint256,bytes): each checks the nonce mapping at slot 0xca, the reentrancy guard (slot 0x65) and Pausable (slot 0x97), hashes abi.encode(arg0,arg1,arg2,arg3) with the Ethereum Signed Message prefix, recovers the signer with an OpenZeppelin ECDSA routine (65-byte signature, s <= n/2, v 27/28, STATICCALL to 0x01 with all gas), and reverts 'Invalid request' unless it equals TRUSTED_PARTY() (slot 0xc9). It then writes the nonce mapping and emits an event tagged 'buy' or 'openLand'. The ECDSA routine reverts 'ECDSA: invalid signature' on a zero recovery, so an empty recovery under EIP-8151 reverts both functions. setTrustedParty(address) (0x67b151e6) is onlyOwner (slot 0x33) and writes slot 0xc9. At block 26,438,999 slot 0 is 1, paused() is false, owner() and TRUSTED_PARTY() are both 0xf85468c551B39E2a35F7A227153057A730912790 (no code, nonce 10), which also owns ProxyAdmin 0x2ef4b7b70dadd90115896e288126d13f84225e97. Implementation 0x7543ae7d0d0eacc59d36b3a91a4e0ab5fc83df38 is not used on its own; its proxy runs it: 0xe1fdfd38620c7cbe2779059f61b0e61c74487834.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the only STATICCALL in the code is the call to precompile 0x01 at 0xb45; the code never calls the signer.
- Ruled out: key state: TRUSTED_PARTY() is 0xf85468c551B39E2a35F7A227153057A730912790 (no code, nonce 10) and paused() is false; the signed path is active at the block.
- Ruled out: setter: setTrustedParty(address) writes slot 0xc9 after the owner guard; the owner's eth_call succeeds and a call from another account reverts 'Ownable: caller is not the owner'.
- Ruled out: path closed: no pause or unpause selector exists; paused() is false, slot 0x97 is 0, and slot 0xc9 holds an address.
- Ruled out: direct path: both signed functions require the recovered signer to equal slot 0xc9; setUsedNonce only marks a nonce used and requires the operator slot 0xcb.
- Ruled out: rechecked-later: the signature is presented in the same call; no other party checks it later, so this is a migration notice.
- Ruled out: fixed gas: the precompile call forwards all remaining gas, so the failure is the empty recovery, not a fixed gas amount; the dossier has no replay.
- Ruled out: value: the dossier reads 0 ETH, 0 priced tokens and no copies; the code has no CALL opcode and rejects a nonzero CALLVALUE.
- Ruled out: upgrade path: the EIP-1967 admin is ProxyAdmin 0x2ef4b7b70dadd90115896e288126d13f84225e97, owned by the same 0xf85468c551B39E2a35F7A227153057A730912790 account; an upgrade could also change the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
