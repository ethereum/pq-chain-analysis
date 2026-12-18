---
id: forwarder-9c8f610b-signed-shortcut-lost
format: 2
title: 'Dormant meTokens forwarder: signers with real code lose relayed calls'
status: confirmed
severity: INFORMATIONAL
justification: Dormant until the controller trusts it; a signer moving to real code loses only the relayed path,
  not direct calls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9c8f610bdf303c22bfbe0aa8b25719dd0db02925'
  name: Forwarder
  code: verified
  code_url: https://etherscan.io/address/0x9c8f610bdf303c22bfbe0aa8b25719dd0db02925#code
  copies: 6
  family: 30b4d5943f56aa4db07137b4441fb643
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before trusting this forwarder, tell users that signed requests stop once their account takes real code;
  direct calls still work.
evidence_level: source
checks:
- id: recover
  source: '0x9c8f610bdf303c22bfbe0aa8b25719dd0db02925'
  file: '@openzeppelin/contracts/metatx/MinimalForwarder.sol'
  lines:
  - 35
  - 40
  has: return _nonces[req.from] == req.nonce && signer == req.from;
  says: verify recovers the request's signer with ECDSA and requires it to equal the request's from address
  for:
  - evidence-1
  - what
- id: relay
  source: '0x9c8f610bdf303c22bfbe0aa8b25719dd0db02925'
  file: '@openzeppelin/contracts/metatx/MinimalForwarder.sol'
  lines:
  - 47
  - 52
  has: abi.encodePacked(req.data, req.from)
  says: execute checks the signature, then calls the target with the signer's address appended to the call data
  for:
  - evidence-1
  - what
- id: d1-facet
  call: '0x56e54e7e463d2578d7e28f61c24b2d45799b833a'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x7da0a877'
  is: '0x279a342ff14b6f1f0b9f5e7a4f104dda641c7985'
  says: the diamond 0x56e54e7e answers trustedForwarder() with the OwnershipFacet at 0x279a342f
  for:
  - notes
- id: libmeta
  source: '0x279a342ff14b6f1f0b9f5e7a4f104dda641c7985'
  file: contracts/libs/LibMeta.sol
  lines:
  - 37
  - 45
  has: if (msg.sender == s.trustedForwarder) {
  says: the diamond takes the appended sender only from the forwarder stored in its trustedForwarder setting
  for:
  - what
- id: d1-fwd
  call: '0x56e54e7e463d2578d7e28f61c24b2d45799b833a'
  fn: trustedForwarder()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the diamond 0x56e54e7e trusts no forwarder at the block
  for:
  - justification
  - what
- id: d2-fwd
  call: '0x0b4ec400e8d10218d0869a5b0036ea4bcf92d905'
  fn: trustedForwarder()(address)
  is: '0x5ffb9edd354f71abe7f8bb26b8d9577d92b3effd'
  says: the diamond 0x0b4ec400 trusts the forwarder 0x5ffb9edd, not this address
  for:
  - justification
  - what
- id: d1-ctl
  call: '0x56e54e7e463d2578d7e28f61c24b2d45799b833a'
  fn: diamondController()(address)
  is: '0x8321926c8aae281ef9d8520a772eb1d94a9ec6dd'
  says: 0x8321926c controls the diamond 0x56e54e7e
  for:
  - evidence-2
  - what
- id: d2-ctl
  call: '0x0b4ec400e8d10218d0869a5b0036ea4bcf92d905'
  fn: diamondController()(address)
  is: '0x8321926c8aae281ef9d8520a772eb1d94a9ec6dd'
  says: 0x8321926c controls the diamond 0x0b4ec400
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9c8f610bdf303c22bfbe0aa8b25719dd0db02925'
  is: '0'
  says: the forwarder holds no ETH
  for:
  - notes
- id: setter
  source: '0x279a342ff14b6f1f0b9f5e7a4f104dda641c7985'
  file: contracts/facets/OwnershipFacet.sol
  lines:
  - 22
  - 28
  has: s.trustedForwarder = forwarder;
  says: setTrustedForwarder, callable only by the diamond controller, replaces the trusted forwarder
  for:
  - action
  - evidence-2
  - justification
- id: set-sim
  call: '0x56e54e7e463d2578d7e28f61c24b2d45799b833a'
  data: '0xda7422280000000000000000000000009c8f610bdf303c22bfbe0aa8b25719dd0db02925'
  from: '0x8321926c8aae281ef9d8520a772eb1d94a9ec6dd'
  is: 0x
  says: the controller could set this address as the diamond's trusted forwarder; the call succeeds in simulation
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ctl-code
  code: '0x8321926c8aae281ef9d8520a772eb1d94a9ec6dd'
  is: empty
  says: the diamonds' controller is an account without code
  for:
  - justification
- id: created-before
  code: '0x9c8f610bdf303c22bfbe0aa8b25719dd0db02925'
  is: empty
  at: 15641991
  says: the forwarder had no code before block 15,641,992
  for:
  - notes
- id: created-at
  code: '0x9c8f610bdf303c22bfbe0aa8b25719dd0db02925'
  is: contract
  bytes: 2880
  at: 15641992
  says: the forwarder was created in block 15,641,992
  for:
  - notes
- id: ctl-nonce-before
  nonce: '0x8321926c8aae281ef9d8520a772eb1d94a9ec6dd'
  is: 5
  at: 15641991
  says: 0x8321926c had sent 5 transactions before block 15,641,992
  for:
  - notes
- id: ctl-nonce-at
  nonce: '0x8321926c8aae281ef9d8520a772eb1d94a9ec6dd'
  is: 6
  at: 15641992
  says: 0x8321926c sent its sixth transaction (nonce 5, the one whose created address is this forwarder) in block
    15,641,992
  for:
  - notes
- id: copy-size
  code: '0x76c04051caabb936975a8f10dbe6649e69ea906c'
  is: contract
  bytes: 2880
  says: 0x76c04051 holds 2,880 bytes of code, the same size as this forwarder
  for:
  - notes
- id: other-fwd
  selector: '0x5ffb9edd354f71abe7f8bb26b8d9577d92b3effd'
  fn: execute((address,address,uint256,uint256,uint256,bytes),bytes)
  says: 0x5ffb9edd is a separate forwarder with its own execute
  for:
  - notes
- id: zero-revert
  source: '0x9c8f610bdf303c22bfbe0aa8b25719dd0db02925'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 169
  - 172
  has: if (signer == address(0)) {
  says: a recovery that returns zero is an invalid signature, so verify and execute revert
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-sim
  call: '0x9c8f610bdf303c22bfbe0aa8b25719dd0db02925'
  data: '0xbf5d3bdb0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000012000000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000056e54e7e463d2578d7e28f61c24b2d45799b833a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041fd36d6aaa6b04be7be993a95f40c3b1cf9cd4e8d879939834ea4e6f9288194d13924ae5341624283ffa107494daa6c55f51f9b79a826f36d395db4ef1ee0fb581b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'a request signed by a fresh key passes verify at the block: the signed path is open'
  for:
  - what
- id: set-other
  call: '0x56e54e7e463d2578d7e28f61c24b2d45799b833a'
  fn: setTrustedForwarder(address)
  args:
  - '0x9c8f610bdf303c22bfbe0aa8b25719dd0db02925'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '!diamondController'
  says: any sender other than the controller is refused
  for:
  - evidence-2
  - what
- id: ctl-guard
  source: '0x279a342ff14b6f1f0b9f5e7a4f104dda641c7985'
  file: contracts/libs/LibAppStorage.sol
  lines:
  - 98
  - 103
  has: '"!diamondController"'
  says: onlyDiamondController admits only the stored diamondController
  for:
  - evidence-2
- id: direct
  source: '0x279a342ff14b6f1f0b9f5e7a4f104dda641c7985'
  file: contracts/libs/LibMeta.sol
  lines:
  - 43
  - 45
  has: return msg.sender;
  says: a direct call to the diamond acts for the caller itself
  for:
  - action
  - justification
  - what
- id: donate-facet
  call: '0x56e54e7e463d2578d7e28f61c24b2d45799b833a'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xe69d849d'
  is: '0x0dc7b80ec38d111f4d7b8aded9034d26e1aaa9ef'
  says: the diamond 0x56e54e7e routes donate to the FoundryFacet at 0x0dc7b80e
  for:
  - what
- id: donate
  source: '0x0dc7b80ec38d111f4d7b8aded9034d26e1aaa9ef'
  file: contracts/facets/FoundryFacet.sol
  lines:
  - 56
  - 68
  has: address sender = LibMeta.msgSender();
  says: donate takes the depositor from LibMeta.msgSender and pulls the assets from that address
  for:
  - what
- id: d1-before
  code: '0x56e54e7e463d2578d7e28f61c24b2d45799b833a'
  is: empty
  at: 15641997
  says: the diamond had no code before block 15,641,998
  for:
  - notes
- id: d1-at
  code: '0x56e54e7e463d2578d7e28f61c24b2d45799b833a'
  is: contract
  bytes: 4841
  at: 15641998
  says: the diamond was created in block 15,641,998
  for:
  - notes
- id: ctl-nonce-9
  nonce: '0x8321926c8aae281ef9d8520a772eb1d94a9ec6dd'
  is: 9
  at: 15641997
  says: 0x8321926c had sent 9 transactions before block 15,641,998
  for:
  - notes
- id: ctl-nonce-10
  nonce: '0x8321926c8aae281ef9d8520a772eb1d94a9ec6dd'
  is: 10
  at: 15641998
  says: 0x8321926c sent its nonce-9 transaction, whose created address is the diamond 0x56e54e7e, in block 15,641,998
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-9c8f610b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Forwarder 0x9c8f610b (OpenZeppelin MinimalForwarder, verified, no owner or pause, holds no ETH):
    execute recovers the request signer with ECDSA (a zero recovery reverts), requires it to equal req.from and
    relays the call with the signer appended. A request signed by a fresh key passes verify at block 26,438,999.
    Dormant, not closed: diamond 0x56e54e7e trusts the zero address and 0x0b4ec400 trusts 0x5ffb9edd. Their controller
    0x8321926c, an account with no code, created this forwarder (nonce 5, block 15,641,992) and 0x56e54e7e (nonce
    9, block 15,641,998). A simulated setTrustedForwarder(this) from it succeeds; other senders revert with !diamondController.
    Once set, LibMeta.msgSender and FoundryFacet.donate would act for the signer. A signer whose account takes real
    code loses only the relayed path; direct calls still work. INFORMATIONAL PQ-19, dormant migration notice. First
    drafted as a removal; a removal refuter showed the owner can start it, so it became a card. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned checks establish ECDSA-only relaying, a dormant trust setting the live controller can enable, and surviving direct calls; no duplicate is listed."
  claims: "e03e5afbf24d7a742606fe44b2aaa096d5e9803530c461b6f939911d6caf79a5"
related: []
---

## What happens

This forwarder relays requests signed with ECDSA, naming the signer as sender. No diamond trusts it now, but controller 0x8321926c can set it on 0x56e54e7e; donate there would then act for the signer. A signer whose account takes real code is refused; it can still call the diamond directly.

## Evidence

- [verify and execute](https://etherscan.io/address/0x9c8f610bdf303c22bfbe0aa8b25719dd0db02925#code) recover the signer with ECDSA, revert on a zero recovery, and append the signer to the call.
- [setTrustedForwarder](https://etherscan.io/address/0x279a342ff14b6f1f0b9f5e7a4f104dda641c7985#code) on 0x56e54e7e succeeds from 0x8321926c and reverts for other senders at block 26,438,999.

## Reviewer notes

### Mechanism

execute (MinimalForwarder, lines 42-52) calls verify, which hashes the request under EIP-712 and recovers the signer with OpenZeppelin ECDSA.recover; a zero recovery reverts with 'ECDSA: invalid signature', and otherwise the signer must equal req.from with a matching nonce. execute then calls req.to with req.from appended to the call data. That suffix counts only in a target whose code trusts this forwarder. The meTokens diamond 0x56e54e7e reads msg.sender through LibMeta.msgSender, which takes the appended address only when msg.sender equals the stored trustedForwarder and otherwise returns msg.sender. At block 26,438,999 that setting is the zero address on 0x56e54e7e. setTrustedForwarder in OwnershipFacet replaces it and is guarded by onlyDiamondController; the controller is 0x8321926c, an account without code, which created this forwarder (nonce 5, block 15,641,992) and the diamond (nonce 9, block 15,641,998). A simulated setTrustedForwarder(this forwarder) from 0x8321926c succeeds; from another sender it reverts '!diamondController'. Once set, functions such as FoundryFacet.donate would take the signer as depositor and pull its assets. Under EIP-8151 a signer whose account has real code recovers zero and execute reverts; an EIP-7702 delegation still recovers. The same signer can call the diamond directly, where LibMeta returns msg.sender. The forwarder has no owner or pause and holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: A closed path: the forwarder has no owner or pause, a request signed by a fresh key passes verify at the block, and the controller 0x8321926c can make 0x56e54e7e trust it.
- Ruled out: A diamond that trusts it now: 0x56e54e7e trusts the zero address and 0x0b4ec400, also controlled by 0x8321926c, trusts another forwarder, 0x5ffb9edd, which is a separate address.
- Ruled out: 0x76c04051caabb936975a8f10dbe6649e69ea906c, created by 0x8321926c at nonce 4, holds code of the same size (2,880 bytes); it is a separate address and not covered by this card.
- Ruled out: A loss with no other path: a signer whose account takes real code can make the same call to the diamond directly, where LibMeta.msgSender returns msg.sender.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
