---
id: contract-a70cdb69-rotate-signer-before-migrating
format: 2
title: Withdrawal signer keys must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an executor key's account takes real code, and the key list can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa70cdb69842c32dcc61357b61b7d0c7270a78689'
  code: bytecode
  code_url: https://etherscan.io/address/0xa70cdb69842c32dcc61357b61b7d0c7270a78689#code
  proxy_of: '0xcfc87f6579bac55cefd180165777abaa1847ffbd'
  copies: 1
  upgradeable: 'yes'
  admin: '0xde2ae72a89008acf0f0919d0df40bb080af64b5f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Install a new key list through the credential manager, or have the owner name one that can, before any key
  moves to code.
evidence_level: bytecode
checks:
- id: recov
  bytecode: '0xcfc87f6579bac55cefd180165777abaa1847ffbd'
  has: 6020604060805f60015afa
  says: the logic staticcalls the ecrecover precompile at 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: match
  bytecode: '0xcfc87f6579bac55cefd180165777abaa1847ffbd'
  has: 5b6001600160a01b0381169081156116765761160290612ee5565b1561167657
  says: in withdraw, a zero recovered address or one not in the key list reverts
  for:
  - evidence-1
  - justification
  - what
- id: list
  bytecode: '0xcfc87f6579bac55cefd180165777abaa1847ffbd'
  has: 5b50600101546001600160a01b031614612f2d
  says: the list lookup compares the recovered address with the second slot of each slot-12 entry
  for:
  - evidence-1
  - justification
  - what
- id: len
  storage: '0xa70cdb69842c32dcc61357b61b7d0c7270a78689'
  slot: '0xc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: the key list holds two entries
  for:
  - what
- id: k1
  storage: '0xa70cdb69842c32dcc61357b61b7d0c7270a78689'
  slot: '0xdf6966c971051c3d54ec59162606531493a51404a002842f56009d7e5cf4a8c8'
  is: '0x0000000000000000000000004b58c43807404c8ec56279e4c75bb08327511448'
  says: the first executor key
  for:
  - what
- id: k2
  storage: '0xa70cdb69842c32dcc61357b61b7d0c7270a78689'
  slot: '0xdf6966c971051c3d54ec59162606531493a51404a002842f56009d7e5cf4a8ca'
  is: '0x0000000000000000000000007a06f8014715542b40d248a6b4f0617d25c4bee9'
  says: the second executor key
  for:
  - what
- id: k1-code
  code: '0x4b58c43807404c8ec56279e4c75bb08327511448'
  is: empty
  says: the first executor key holds no code
  for:
  - notes
- id: k2-code
  code: '0x7a06f8014715542b40d248a6b4f0617d25c4bee9'
  is: empty
  says: the second executor key holds no code
  for:
  - notes
- id: k1-nonce
  nonce: '0x4b58c43807404c8ec56279e4c75bb08327511448'
  is: 0
  says: the first executor key has never sent a transaction
  for:
  - notes
- id: k2-nonce
  nonce: '0x7a06f8014715542b40d248a6b4f0617d25c4bee9'
  is: 0
  says: the second executor key has never sent a transaction
  for:
  - notes
- id: quorum
  call: '0xa70cdb69842c32dcc61357b61b7d0c7270a78689'
  fn: withdrawalQuorum()(uint256)
  is: 2
  says: a withdrawal needs two valid signatures
  for:
  - what
- id: quorum-read
  bytecode: '0xcfc87f6579bac55cefd180165777abaa1847ffbd'
  has: 61ffff600b5460601c169081156116d6
  says: withdraw reads the quorum field of slot 11 that withdrawalQuorum returns
  for:
  - what
- id: no1271
  bytecode: '0xcfc87f6579bac55cefd180165777abaa1847ffbd'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 magic value in the logic
  for:
  - notes
- id: no1271s
  bytecode: '0xcfc87f6579bac55cefd180165777abaa1847ffbd'
  has: 0b135d3f
  absent: true
  says: no shifted ERC-1271 magic value in the logic
  for:
  - notes
- id: gate
  bytecode: '0xcfc87f6579bac55cefd180165777abaa1847ffbd'
  has: 6002546001600160a01b031633036120b857
  says: setGovernanceSnapshot reverts unless the caller is the address in slot 2
  for:
  - action
  - evidence-2
  - justification
  - what
- id: writes
  bytecode: '0xcfc87f6579bac55cefd180165777abaa1847ffbd'
  has: 611f7582613308565b600c5f5260205f20
  says: setGovernanceSnapshot resizes and rewrites the slot-12 key list
  for:
  - action
  - evidence-2
  - what
- id: snap-sel
  selector: '0xcfc87f6579bac55cefd180165777abaa1847ffbd'
  fn: setGovernanceSnapshot((uint64,uint16,uint16,uint16,(address,address)[],address[]))
  says: the logic has setGovernanceSnapshot
  for:
  - notes
- id: cm
  call: '0xa70cdb69842c32dcc61357b61b7d0c7270a78689'
  fn: credentialManager()(address)
  is: '0xbdf5e32c9b525e7dceaada11da50037274125f16'
  says: the credential manager that can install a new key list
  for:
  - action
  - evidence-2
- id: cm-code
  code: '0xbdf5e32c9b525e7dceaada11da50037274125f16'
  is: contract
  says: the credential manager is a contract
  for:
  - notes
- id: setcm
  bytecode: '0xcfc87f6579bac55cefd180165777abaa1847ffbd'
  has: 6001546001600160a01b031633036108bb
  says: setCredentialManager reverts unless the caller is the owner in slot 1
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xa70cdb69842c32dcc61357b61b7d0c7270a78689'
  fn: owner()(address)
  is: '0xde2ae72a89008acf0f0919d0df40bb080af64b5f'
  says: the owner
  for:
  - action
  - evidence-2
  - justification
- id: owner-live
  nonce: '0xde2ae72a89008acf0f0919d0df40bb080af64b5f'
  min: 161
  says: the owner is an account that has sent transactions
  for:
  - action
  - evidence-2
  - justification
- id: wd-tx
  tx: '0x5973738af28e1f583df849067b380af3343f2fa5fa75c4fc69dc324f10a17a94'
  to: '0xa70cdb69842c32dcc61357b61b7d0c7270a78689'
  ok: true
  says: a withdraw call to the proxy succeeded at block 26,431,541
  for:
  - evidence-3
- id: wd-sel
  selector: '0xcfc87f6579bac55cefd180165777abaa1847ffbd'
  fn: withdraw((address,uint256,uint64),bytes32,address,uint256,bytes32,bytes[])
  says: the logic has the signed withdraw function
  for:
  - evidence-3
- id: cm-impl
  storage: '0xbdf5e32c9b525e7dceaada11da50037274125f16'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000fdfc25e2986d7f246fddfdd641b51238c44c4658'
  says: the credential manager is an EIP-1967 proxy running 0xfdfc25e2
  for:
  - evidence-2
- id: setcm-writes
  bytecode: '0xcfc87f6579bac55cefd180165777abaa1847ffbd'
  has: 6001546001600160a01b031633036108bb576001600160a01b031680156111785760028054
  says: setCredentialManager requires the slot-1 owner as caller, rejects zero and writes slot 2, the address setGovernanceSnapshot
    trusts
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a70cdb69, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: the current credential manager (0xbdf5e32c -> 0xfdfc25e2) has one CALL, which sends
    ETH with no calldata, so it cannot call setGovernanceSnapshot; the card should say the owner can name a new
    credential manager that installs the list.; action: should read e.g. ''Have the owner name a credential manager
    able to install a new key list, and replace the list before any executor key''s account moves to real code.''
    (the card was edited after this answer)'
- who: reader-73, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Proxy running the unverified UUPS logic 0xcfc87f65: withdrawals need ECDSA signatures from two stored
    executor keys (quorum two, all gas forwarded, no ERC-1271). Only the credential manager can install a new list,
    and the owner, a live account, can name a new manager. PQ-17, INFORMATIONAL, a candidate on bytecode evidence
    with the open question whether the current manager (an upgradeable proxy to unverified code) can install a list
    as deployed. The refuter''s objection led to a rewording, and the pre-filing check found that rewording overstated;
    the card now states only what its checks show. Corrected after its refuter answered.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: getGovernanceSnapshot lists executors 0x4b58c438, 0x7a06f801 with quorum 2; withdraw recovers via ecrecover against slot 12; setGovernanceSnapshot gated by slot-2 manager; wd tx succeeded"
  claims: "953ab75b114e268b1adb955d3bb18f6525b22796295885c75069e1bae8cf56ab"
related: []
---

## What happens

Withdrawals need ECDSA signatures from executor keys in a stored list; the list holds two keys and the quorum is two. A key whose account takes real code stops counting, so withdrawals stop until the list is replaced; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0xcfc87f6579bac55cefd180165777abaa1847ffbd#code) recovers each signature with ecrecover and accepts it only if it matches a key in the stored list.
- Only the [credential manager](https://etherscan.io/address/0xbdf5e32c9b525e7dceaada11da50037274125f16) can install a new list; the [owner](https://etherscan.io/address/0xde2ae72a89008acf0f0919d0df40bb080af64b5f) can name a new manager.
- A recent [signed withdrawal](https://etherscan.io/tx/0x5973738af28e1f583df849067b380af3343f2fa5fa75c4fc69dc324f10a17a94) to this address went through.

## Reviewer notes

### Mechanism

The proxy delegates to UUPS logic 0xcfc87f65 (unverified; read from bytecode). withdraw (0x51c84123, entry 0x1347) reads the quorum from slot 11 (bits 96-111, the same field withdrawalQuorum() returns), then for each signature calls a Solady-style calldata recovery (0x3737) that staticcalls the precompile at 0x01 with all gas; a zero result or an address that 0x2ee5 does not find reverts with 0x8baa579f. 0x2ee5 loops over the array at slot 12, two slots per entry, and compares the recovered address with the second slot of each entry (the executor). Too few valid distinct signers revert with 0x26a15da7. executeAtomicSettlement reaches the same recovery and the same 0x2ee5 check (0x36c3-0x36e5). setGovernanceSnapshot (0x34c414ba) requires msg.sender == slot 2 (the credential manager) and rewrites the slot-12 array (0x1f6d, 0x3314). setCredentialManager (0x21e6652c) requires msg.sender == slot 1 (the owner, an EOA with nonce 161).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for keys with code: neither 1626ba7e nor its shifted form 0b135d3f is in the logic's bytecode.
- Ruled out: a fixed gas amount: the recovery passes GAS to the precompile call (0x3771), so the higher price under EIP-8151 does not break it by itself.
- Ruled out: an unset or migrated key: both executor keys hold no code at the block and have never sent a transaction; the owner is an EOA that has sent 161.

### Questions

- Which tokens does the contract hold at the block, and whose are they? No token list was read, so the card says nothing about holdings beyond the priced value.
- How does the credential manager 0xbdf5e32c (a proxy to unverified code 0xfdfc25e2) decide to push a new snapshot, and who controls it?
- Can the current credential manager (an upgradeable proxy to unverified code at 0xfdfc25e2) install a new key list as deployed, and who can upgrade it?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
