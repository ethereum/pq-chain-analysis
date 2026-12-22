---
id: contract-c89c2e6f-rotate-signer-before-migrating
format: 2
title: This exchange's indexer and wrapper key must be replaced before taking real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if 0x818d4b7e takes real code; the owner can replace indexer and wrapper, or 0x818d4b7e
  hand the wrapper on.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc89c2e6fe008592d6a787efd02db7fdb8ea64020'
  code: bytecode
  code_url: https://etherscan.io/address/0xc89c2e6fe008592d6a787efd02db7fdb8ea64020#code
  proxy_of: '0x9630a602ae8b47cc18ee373763c68d84a0e60024'
  copies: 1
  upgradeable: 'yes'
  admin: '0xddac7e8b536e6c1f4acfe7d64488fcb47a6560b0'
value:
  usd: 121
  basis: held
activity: {}
impact: liveness
action: Before 0x818d4b7e takes real code, add an indexer via setIndexer from 0x92545caf; have 0x818d4b7e transferOwnership
  of wrapper 0x77c62e8f.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xc89c2e6fe008592d6a787efd02db7fdb8ea64020'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009630a602ae8b47cc18ee373763c68d84a0e60024'
  says: the proxy runs implementation 0x9630a602
  for:
  - what
- id: sel-a
  bytecode: '0x9630a602ae8b47cc18ee373763c68d84a0e60024'
  has: 633fa327f1
  says: the implementation dispatches fill function 0x3fa327f1
  for:
  - what
- id: sel-b
  bytecode: '0x9630a602ae8b47cc18ee373763c68d84a0e60024'
  has: 63fd187de1
  says: the implementation dispatches fill function 0xfd187de1
  for:
  - what
- id: sel-set
  selector: '0x9630a602ae8b47cc18ee373763c68d84a0e60024'
  fn: setIndexer(address,bool)
  says: the implementation has setIndexer
  for:
  - action
  - evidence-1
- id: idx
  bytecode: '0x9630a602ae8b47cc18ee373763c68d84a0e60024'
  has: 5b813542106106225760405162461bcd60e51b81526004016104229061598a565b60008235610634610160860186615d9c565b33604051602001610648949392919061564f565b
  says: the fill checks the expiry, then hashes the expiry, the order signature and the caller
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  bytecode: '0x9630a602ae8b47cc18ee373763c68d84a0e60024'
  has: 50610193600060018386602001602081019061067b91906155e1565b604080516000815260200180825261069e9392918a01359060608b0135906157c6565b6020604051602081039080840390855afa
  says: the hash and (v, r, s) go to the ecrecover precompile (address 1) with all gas
  for:
  - evidence-1
  - what
- id: idx-sload
  bytecode: '0x9630a602ae8b47cc18ee373763c68d84a0e60024'
  has: 2083019390935250016000205460ff166107035760405162461bcd60e51b815260040161042290615c8c565b
  says: the recovered address must be set in the indexer mapping, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: set-code
  bytecode: '0x9630a602ae8b47cc18ee373763c68d84a0e60024'
  has: 16600090815261019360205260409020805460ff191691151591909117905556
  says: setIndexer writes the same indexer mapping (slot 0x193)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: wrap-a
  call: '0xc89c2e6fe008592d6a787efd02db7fdb8ea64020'
  data: '0x111eff4000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'EX: caller != wrapper'
  says: match entry 0x111eff40 is for the wrapper contract only
  for:
  - notes
- id: wrap-b
  call: '0xc89c2e6fe008592d6a787efd02db7fdb8ea64020'
  data: '0x51bc211700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'EX: caller != wrapper'
  says: match entry 0x51bc2117 is for the wrapper contract only
  for:
  - notes
- id: idx-reg
  call: '0xc89c2e6fe008592d6a787efd02db7fdb8ea64020'
  fn: indexers(address)(bool)
  args:
  - '0x818d4b7efdf9fe70e2ed69084b4a0ddedb8818a2'
  is: 'true'
  says: 0x818d4b7e is a registered indexer at the block
  for:
  - action
  - evidence-2
  - what
- id: idx-slot
  storage: '0xc89c2e6fe008592d6a787efd02db7fdb8ea64020'
  slot: '0x87266754a939794bb8645a3018cef0901faf5e3e0fd3f2c6eca382b83f215ff4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the indexer mapping entry (slot 0x193) for 0x818d4b7e is set
  for:
  - evidence-2
- id: idx-code
  code: '0x818d4b7efdf9fe70e2ed69084b4a0ddedb8818a2'
  is: empty
  says: the indexer 0x818d4b7e has no code
  for:
  - what
- id: recover
  call: '0x0000000000000000000000000000000000000001'
  data: '0x456be047e15ab1b3938851bb238116e1a5728a7ff622c8578aafc9a43bd775e0000000000000000000000000000000000000000000000000000000000000001c61d711e1a3aa9fa919c1531bbe065c705c18fce46628b266334d5bff2a86cdd77d493d6a352b47d035950affe0a0cbc187ec8cf1f61d1610abcbbd1f38941b4d'
  is: '0x000000000000000000000000818d4b7efdf9fe70e2ed69084b4a0ddedb8818a2'
  says: the last fill's indexer signature over keccak(expiry, order signature, caller) recovers 0x818d4b7e
  for:
  - evidence-2
  - what
- id: last-tx
  tx: '0x2bd0452df58076a55d0b669937234c5ac4b95c6e775bf36d01f22fc12c4311dd'
  to: '0xc89c2e6fe008592d6a787efd02db7fdb8ea64020'
  ok: true
  says: a user's call of fill function 0x3fa327f1 at block 22,442,087 succeeded
  for:
  - evidence-2
  - what
- id: match-log
  logs: '0xc89c2e6fe008592d6a787efd02db7fdb8ea64020'
  topic: '0x956cd63ee4cdcd81fda5f0ec7c6c36dceda99e1b412f4a650a5d26055dc3c450'
  from: 22441000
  to: 22442999
  count: 1
  says: the proxy emitted a Match event at block 22,442,087 (2025-05-08)
  for:
  - evidence-2
  - what
- id: quiet
  logs: '0xc89c2e6fe008592d6a787efd02db7fdb8ea64020'
  topic: '0x956cd63ee4cdcd81fda5f0ec7c6c36dceda99e1b412f4a650a5d26055dc3c450'
  from: 26437000
  to: 26438999
  count: 0
  says: no Match event in the last 2,000 blocks before the block
  for:
  - what
- id: owner
  call: '0xc89c2e6fe008592d6a787efd02db7fdb8ea64020'
  fn: owner()(address)
  is: '0x92545caf654109b354ff5bcc7b5a4343f77bf269'
  says: the exchange's owner is 0x92545caf
  for:
  - action
  - justification
- id: owner-code
  code: '0x92545caf654109b354ff5bcc7b5a4343f77bf269'
  is: empty
  says: the owner is an account with no code
  for:
  - justification
- id: owner-nonce
  nonce: '0x92545caf654109b354ff5bcc7b5a4343f77bf269'
  min: 390
  says: 'the owner''s nonce is at least 390: the key has been used'
  for:
  - justification
- id: owner-set
  call: '0xc89c2e6fe008592d6a787efd02db7fdb8ea64020'
  data: '0xb34784d6000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x92545caf654109b354ff5bcc7b5a4343f77bf269'
  is: 0x
  says: the owner's setIndexer call succeeds
  for:
  - action
  - justification
  - what
- id: dead-set
  call: '0xc89c2e6fe008592d6a787efd02db7fdb8ea64020'
  data: '0xb34784d6000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: setIndexer from any other caller is refused
  for:
  - action
  - justification
- id: maker-1271
  bytecode: '0x9630a602ae8b47cc18ee373763c68d84a0e60024'
  has: 61218b565b156126775782517f1626ba7e
  says: the maker check asks a maker with code through ERC-1271 isValidSignature
  for:
  - notes
- id: is-contract
  bytecode: '0x9630a602ae8b47cc18ee373763c68d84a0e60024'
  has: 5b3b151590565b
  says: the branch helper is an extcodesize test
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc89c2e6fe008592d6a787efd02db7fdb8ea64020'
  is: '67250000000000000'
  says: the proxy holds 0.06725 WETH
  for:
  - notes
- id: owner-wd
  call: '0xc89c2e6fe008592d6a787efd02db7fdb8ea64020'
  data: '0x89476069000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  from: '0x92545caf654109b354ff5bcc7b5a4343f77bf269'
  is: 0x
  says: the owner's withdrawToken for WETH succeeds
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: impl-slot
  storage: '0xc89c2e6fe008592d6a787efd02db7fdb8ea64020'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009630a602ae8b47cc18ee373763c68d84a0e60024'
  says: the proxy runs implementation 0x9630a602
  for:
  - notes
- id: quiet-a
  logs: '0xc89c2e6fe008592d6a787efd02db7fdb8ea64020'
  topic: '0x956cd63ee4cdcd81fda5f0ec7c6c36dceda99e1b412f4a650a5d26055dc3c450'
  from: 24500000
  to: 24501999
  count: 0
  says: no Match event in a spot window after the last fill found
  for:
  - what
- id: quiet-b
  logs: '0xc89c2e6fe008592d6a787efd02db7fdb8ea64020'
  topic: '0x956cd63ee4cdcd81fda5f0ec7c6c36dceda99e1b412f4a650a5d26055dc3c450'
  from: 26000000
  to: 26001999
  count: 0
  says: no Match event in a second spot window
  for:
  - what
- id: wrapper-slot
  storage: '0xc89c2e6fe008592d6a787efd02db7fdb8ea64020'
  slot: '0x194'
  is: '0x00000000000000000000000077c62e8f384d4999ac75706327bcbecc1b9eb048'
  says: the exchange's wrapper slot 0x194 holds 0x77c62e8f
  for:
  - what
- id: wrapper-caller
  bytecode: '0x9630a602ae8b47cc18ee373763c68d84a0e60024'
  has: 610194546001600160a01b0316331461042b5760405162461bcd60e51b81
  says: the wrapper-only entries require msg.sender == slot 0x194 and do not read the indexer mapping
  for:
  - what
- id: wrapper-write
  bytecode: '0x9630a602ae8b47cc18ee373763c68d84a0e60024'
  has: 61019480546001600160a01b0319166001600160a01b0392909216919091
  says: an owner-only function writes the wrapper slot 0x194
  for:
  - justification
  - what
- id: wrapper-set
  call: '0xc89c2e6fe008592d6a787efd02db7fdb8ea64020'
  data: '0x947107e0000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x92545caf654109b354ff5bcc7b5a4343f77bf269'
  is: 0x
  says: the owner can install a new wrapper with 0x947107e0
  for:
  - justification
  - what
- id: wrapper-code
  code: '0x77c62e8f384d4999ac75706327bcbecc1b9eb048'
  is: contract
  says: the wrapper is a contract
  for:
  - what
- id: wrapper-exch
  bytecode: '0x77c62e8f384d4999ac75706327bcbecc1b9eb048'
  has: 7f000000000000000000000000c89c2e6fe008592d6a787efd02db7fdb8ea64020
  says: the wrapper holds this exchange's address as an immutable
  for:
  - what
- id: wrapper-owner
  call: '0x77c62e8f384d4999ac75706327bcbecc1b9eb048'
  fn: owner()(address)
  is: '0x818d4b7efdf9fe70e2ed69084b4a0ddedb8818a2'
  says: the wrapper's owner is the indexer key 0x818d4b7e
  for:
  - action
  - evidence-3
  - justification
  - what
- id: wrapper-getter
  bytecode: '0x77c62e8f384d4999ac75706327bcbecc1b9eb048'
  has: 5b6000546001600160a01b03169056
  says: the expected-signer helper reads storage slot 0 (the Ownable owner)
  for:
  - evidence-3
  - what
- id: wrapper-cmp
  bytecode: '0x77c62e8f384d4999ac75706327bcbecc1b9eb048'
  has: 80514210610b395760405162461bcd60e51b81526004016105c490612452565b610b41610aba565b6001600160a01b0316600185836000015133
  says: a purchase function checks an expiry, then hashes with CALLER and calls ecrecover (address 1), expecting
    the slot-0 owner
  for:
  - evidence-3
  - what
- id: wrapper-cmp2
  bytecode: '0x77c62e8f384d4999ac75706327bcbecc1b9eb048'
  has: 610606610aba565b6001600160a01b03166001
  says: the other purchase function compares its recovery with the same slot-0 owner
  for:
  - what
- id: wrapper-wrongsig
  bytecode: '0x77c62e8f384d4999ac75706327bcbecc1b9eb048'
  has: 45573a2077726f6e6720736967
  says: 'a mismatch reverts ''EW: wrong sig'''
  for:
  - what
- id: wrapper-paused
  call: '0x77c62e8f384d4999ac75706327bcbecc1b9eb048'
  fn: paused()(bool)
  is: 'false'
  says: the wrapper is not paused
  for:
  - what
- id: wrapper-tx
  tx: '0x981328a611fa833a600579037a3bd8ea6c0a2e6156e8450dc3cbc903d9572fb4'
  to: '0x77c62e8f384d4999ac75706327bcbecc1b9eb048'
  ok: true
  says: a user's purchase through the wrapper succeeded
  for:
  - evidence-3
  - what
- id: wrapper-match
  logs: '0xc89c2e6fe008592d6a787efd02db7fdb8ea64020'
  topic: '0x956cd63ee4cdcd81fda5f0ec7c6c36dceda99e1b412f4a650a5d26055dc3c450'
  from: 19034909
  to: 19034909
  count: 10
  says: that wrapper transaction's block holds 10 Match events of this exchange
  for:
  - evidence-3
  - what
- id: wrapper-exec
  logs: '0x77c62e8f384d4999ac75706327bcbecc1b9eb048'
  topic: '0xcc54b89ca2d75d5612023b14f0a477212b0e08bc0c5b8ad2804e2f8e2e401fc0'
  from: 19034909
  to: 19034909
  count: 10
  says: the wrapper logged 10 executions in the same block
  for:
  - evidence-3
  - what
- id: wrapper-transfer-sel
  selector: '0x77c62e8f384d4999ac75706327bcbecc1b9eb048'
  fn: transferOwnership(address)
  says: the wrapper has transferOwnership
  for:
  - action
  - justification
- id: wrapper-handover
  call: '0x77c62e8f384d4999ac75706327bcbecc1b9eb048'
  data: '0xf2fde38b000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x818d4b7efdf9fe70e2ed69084b4a0ddedb8818a2'
  is: 0x
  says: 0x818d4b7e can hand the wrapper to another key
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c89c2e6f-b, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Proxy row added in this review (Rarible-style exchange, implementation 0x9630a602 removed): makers
    use an ERC-1271 fallback, but direct fills need a short-lived caller-bound ECDSA signature from a registered
    indexer and wrapper fills need the wrapper owner''s; both keys are 0x818d4b7e (plain); owner 0x92545caf can
    set an indexer or a new wrapper; dormant since 2025-05-08. rotate-signer-before-migrating INFORMATIONAL PQ-17,
    liveness, candidate (was signed-shortcut-lost). Redone with the refuter''s wrapper route; the same refuter agreed.
    Wrapper 0x77c62e8f added as its own row.'
related: []
---

## What happens

Users fill directly with a short-lived, caller-bound ECDSA signature from a registered indexer, or via wrapper 0x77c62e8f, signed by its owner; both keys are 0x818d4b7e. If it takes real code, direct fills need a new indexer, wrapper fills a new wrapper owner or wrapper; last fill found 2025-05-08.

## Evidence

- The [implementation](https://etherscan.io/address/0x9630a602ae8b47cc18ee373763c68d84a0e60024#code) recovers the signer with ecrecover and reverts "EX: wrong signer" unless setIndexer registered it.
- The indexer signature in the [last fill found](https://etherscan.io/tx/0x2bd0452df58076a55d0b669937234c5ac4b95c6e775bf36d01f22fc12c4311dd) recovers to 0x818d4b7e, still registered at the block.
- Its wrapper [0x77c62e8f](https://etherscan.io/address/0x77c62e8f384d4999ac75706327bcbecc1b9eb048#code), owned by 0x818d4b7e, made 10 fills in [tx 0x981328a6](https://etherscan.io/tx/0x981328a611fa833a600579037a3bd8ea6c0a2e6156e8450dc3cbc903d9572fb4) after checking its owner's signature.

## Reviewer notes

### Mechanism

Unverified; read from the disassembly. Proxy 0xc89c2e6f (ProxyAdmin 0xddac7e8b, owned by 0x92545caf) runs 0x9630a602. The public fill functions 0x3fa327f1 and 0xfd187de1 take an order, an expiry and (v, r, s): they require block.timestamp below the expiry, hash abi.encodePacked(expiry, the order's signature bytes, msg.sender) (encoder 0x564f), call the ecrecover precompile with all gas (0x06af) and revert "EX: wrong signer" unless indexers[recovered] (mapping at slot 0x193) is set; 0xfd187de1 also marks the hash used. setIndexer(address,bool) (0xb34784d6) is owner-only and writes the same mapping; it emits no event, so only one indexer is known: 0x818d4b7e, recovered from the indexer signature of tx 0x2bd0452d (block 22,442,087, 2025-05-08), registered at the block, no code, nonce 0. The match entry points 0x111eff40 and 0x51bc2117 accept only the wrapper in slot 0x194, 0x77c62e8f (set by owner-only 0x947107e0), and skip the indexer mapping. The wrapper (owner 0x818d4b7e in slot 0) checks an expiry, hashes with CALLER, recovers with ecrecover and reverts 'EW: wrong sig' unless the signer is its owner; tx 0x981328a6 made 10 fills through it (block 19,034,909). setIndexer does not restore wrapper fills: 0x818d4b7e must transferOwnership the wrapper, or the owner must install a new wrapper. Under EIP-8151 an indexer whose account takes real code recovers nothing, so every fill it signs reverts; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: order makers' signatures: the maker check calls extcodesize first (0x218b) and asks a maker with code through ERC-1271 isValidSignature with the full signature, ECDSA only for accounts without code; a maker who sends the fill itself is not asked. Not affected.
- Ruled out: an ERC-1271 route for an indexer with code: the indexer check is a raw ecrecover and a mapping lookup, with no call to the indexer.
- Ruled out: breaks-by-itself: the recovery is a staticcall with all gas, no fixed amount.
- Ruled out: path closed for good: the owner is a live account (nonce 390) and can register indexers; the exchange is dormant (no Match in the last 2,000 blocks before the block; the last found is 2025-05-08) but not closed.
- Ruled out: whose: the proxy holds 0.067 WETH and no ETH; the owner's withdrawToken moves it, which shows control, not ownership; left unset.
- Ruled out: signed-shortcut-lost: every fill route needs a signature from 0x818d4b7e (as indexer or as the wrapper's owner), so the signature gates the user's act; both keys are replaceable (setIndexer, 0x947107e0, the wrapper's transferOwnership).
- Ruled out: wrapper 0x77c62e8f as its own row: its purchases need its owner 0x818d4b7e's ECDSA signature; the reader adds it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
