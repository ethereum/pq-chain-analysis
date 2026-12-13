---
id: contract-5bdfda33-hyperlane-multisig-ism-validators
format: 2
title: Retired Hyperlane Base ISM trusts 3-of-5 ECDSA validators a Safe controls
status: candidate
severity: LOW
justification: Out of the default route now; only the owner Safe, or an app choosing it, routes Base to it again.
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5bdfda33f5a1f81b6a526aeb2fc413a6523a116d'
  project: hyperlane
  code: bytecode
  code_url: https://etherscan.io/address/0x5bdfda33f5a1f81b6a526aeb2fc413a6523a116d#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2381
impact: funds-loss
action: Keep this clone out of every route, and move Base validators to post-quantum keys before any reroute to
  a new ISM.
evidence_level: source
checks:
- id: vt
  call: '0x5bdfda33f5a1f81b6a526aeb2fc413a6523a116d'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  is:
  - - '0x34a14934d7c18a21440b59dfe9bf132ce601457d'
    - '0x5450447aee7b544c462c9352bef7cad049b0c2dc'
    - '0xb8cf45d7bab79c965843206d5f4d83bb866d6e86'
    - '0xb9453d675e0fa3c178a17b4ce1ad5b1a279b3af9'
    - '0xe957310e17730f29862e896709cce62d24e4b773'
  - 3
  says: the clone's fixed set is 5 validators with a threshold of 3
  for:
  - what
- id: mt
  call: '0x5bdfda33f5a1f81b6a526aeb2fc413a6523a116d'
  fn: moduleType()(uint8)
  is: '5'
  says: the clone reports the multisig ISM type of its implementation
  for:
  - notes
- id: clone
  bytecode: '0x5bdfda33f5a1f81b6a526aeb2fc413a6523a116d'
  has: 735371942d3ed75b10d77f0f4184ddc85cc35a14205af4
  says: the runtime is a meta-proxy that delegatecalls this fixed implementation
  for:
  - evidence-1
  - what
- id: noowner
  call: '0x5bdfda33f5a1f81b6a526aeb2fc413a6523a116d'
  fn: owner()(address)
  reverts: true
  says: the clone has no owner function
  for:
  - notes
- id: args
  source: '0x5371942d3ed75b10d77f0f4184ddc85cc35a1420'
  file: contracts/isms/multisig/StaticMultisigIsm.sol
  line: 25
  has: return abi.decode(MetaProxy.metadata(), (address[], uint8));
  says: validators and threshold come from the clone's own code, so they cannot be changed
  for:
  - evidence-1
  - what
- id: recover
  source: '0x5371942d3ed75b10d77f0f4184ddc85cc35a1420'
  file: contracts/isms/multisig/AbstractMultisigIsm.sol
  lines:
  - 86
  - 96
  has: address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));
  says: verify recovers threshold ECDSA signatures and matches them to validators in order
  for:
  - evidence-1
  - what
- id: process
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  lines:
  - 13115
  - 13159
  has: 'require( ism.verify(_metadata, _message), "Mailbox: ISM verification failed" ); // Deliver the message to
    the recipient. IMessageRecipient(recipient).handle{value: msg.value}('
  says: process is open to anyone; after version, destination and replay checks, the recipient's ISM verify decides
    delivery
  for:
  - notes
- id: mb-owner
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  fn: owner()(address)
  is: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  says: the Mailbox owner is a Safe
  for:
  - justification
- id: safe-thr
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: getThreshold()(uint256)
  is: '6'
  says: the owner Safe needs 6 owner signatures
  for:
  - notes
- id: safe-ver
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe 1.3.0
  for:
  - notes
- id: setdef
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  line: 13274
  has: function setDefaultIsm(address _module) public onlyOwner {
  says: the Mailbox owner replaces the default ISM by a call
  for:
  - action
  - justification
- id: default
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  fn: defaultIsm()(address)
  is: '0xb05bbc4793d8db2b87115bb7e6304f0216a8c6eb'
  says: the Mailbox default ISM at the block
  for:
  - evidence-2
  - justification
  - what
- id: top
  call: '0xb05bbc4793d8db2b87115bb7e6304f0216a8c6eb'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000021050000000000000000000000000000000000000000000000000000000000000001000000010000000000000000000000000000000000000000000000000000000000000001'
  is:
  - - '0xb9343ec5ca3e46cd47a0fb7122d733a15e88c72a'
    - '0xcb6e681c00ef4829311b8247193e0b9f4b4918b9'
  - 2
  says: the default ISM requires both the routing ISM and the pausable ISM
  for:
  - evidence-2
  - justification
  - what
- id: route-owner
  call: '0xb9343ec5ca3e46cd47a0fb7122d733a15e88c72a'
  fn: owner()(address)
  is: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  says: the routing ISM is owned by the same Safe
  for:
  - action
  - justification
- id: route-set
  source: '0xbbadb49b1fd1a0574c8d2b0589cd9b8a79452e67'
  file: contracts/isms/routing/DomainRoutingIsm.sol
  lines:
  - 65
  - 69
  has: function set(uint32 _domain, IInterchainSecurityModule _module) external onlyOwner { _set(_domain, address(_module));
  says: the routing ISM owner points an origin at another ISM by a call
  for:
  - action
- id: pause-src
  source: '0xcb6e681c00ef4829311b8247193e0b9f4b4918b9'
  file: contracts/isms/PausableIsm.sol
  lines:
  - 28
  - 36
  has: function pause() external onlyOwner {
  says: the pausable ISM rejects every message while paused; its owner pauses it
  for:
  - notes
- id: paused
  call: '0xcb6e681c00ef4829311b8247193e0b9f4b4918b9'
  fn: paused()(bool)
  is: false
  says: the pausable ISM is not paused at the block
  for:
  - notes
- id: pauser
  call: '0xcb6e681c00ef4829311b8247193e0b9f4b4918b9'
  fn: owner()(address)
  is: '0x60cc386c85717cb51c2827a75e14826883df5da4'
  says: the pausable ISM's owner
  for:
  - notes
- id: pauser-eoa
  code: '0x60cc386c85717cb51c2827a75e14826883df5da4'
  is: empty
  says: that owner is a plain key account
  for:
  - notes
- id: pause-gate
  call: '0xcb6e681c00ef4829311b8247193e0b9f4b4918b9'
  fn: pause()()
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: a plain address cannot pause
  for:
  - notes
- id: old-default
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  fn: defaultIsm()(address)
  at: 25991000
  is: '0x7e1cdfb6a12284fa41a2ae8dab8e6379e4f0faf1'
  says: at block 25,991,000 the Mailbox used an earlier default ISM
  for:
  - what
- id: old-route
  call: '0x86ac485511d326d246876a68274cd934a76c8e4b'
  fn: module(uint32)(address)
  args:
  - '8453'
  at: 25991000
  is: '0xe4e5b614046ea85ed04015756ef9cab876f4a0ef'
  says: that tree's routing ISM sent this origin to an aggregation ISM
  for:
  - what
- id: old-agg
  call: '0xe4e5b614046ea85ed04015756ef9cab876f4a0ef'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000021050000000000000000000000000000000000000000000000000000000000000001000000010000000000000000000000000000000000000000000000000000000000000001'
  at: 25991000
  is:
  - - '0x5bdfda33f5a1f81b6a526aeb2fc413a6523a116d'
    - '0x97c8e7f68a49960e0de50d4e6e808b95417a0715'
  - 1
  says: which accepted the origin's messages when either clone, this one included, verified
  for:
  - what
- id: old-top
  call: '0x7e1cdfb6a12284fa41a2ae8dab8e6379e4f0faf1'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000021050000000000000000000000000000000000000000000000000000000000000001000000010000000000000000000000000000000000000000000000000000000000000001'
  at: 25991000
  is:
  - - '0x07088f42391a4129b01b39e0f55bc093fd9437e0'
    - '0x86ac485511d326d246876a68274cd934a76c8e4b'
  - 2
  says: the earlier default ISM required its routing ISM
  for:
  - what
- id: old-route-owner
  call: '0x86ac485511d326d246876a68274cd934a76c8e4b'
  fn: owner()(address)
  is: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  says: the earlier routing ISM is still owned by the Mailbox owner Safe
  for:
  - justification
  - what
- id: now
  call: '0x53718f08187a75325fa5383cc1cef135510e48a0'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000021050000000000000000000000000000000000000000000000000000000000000001000000010000000000000000000000000000000000000000000000000000000000000001'
  is:
  - - '0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5'
    - '0xeb2a48ddc7d660ffb79a71b201cb6fd8daba850f'
  - 1
  says: the current default ISM's Base route uses two newer clones, not this one
  for:
  - action
  - evidence-2
  - justification
  - what
- id: base-route
  call: '0xb9343ec5ca3e46cd47a0fb7122d733a15e88c72a'
  fn: module(uint32)(address)
  args:
  - '8453'
  is: '0x53718f08187a75325fa5383cc1cef135510e48a0'
  says: the routing ISM sends Base to this aggregation ISM
  for:
  - evidence-2
  - what
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review18 (implementation sources from Sourcify, full read of the live default-ISM tree, historical default
    ISM reads, Mailbox Process events)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: r-5bdfda33-r, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Re-settled after a requeue: the reader had briefly read a retired ISM as a retired copy (not
    affected), but AUTHOR.md lines 163-166 keep a dormant finding when a live key could restart the path. An immutable
    Hyperlane multisig ISM clone that no current route reaches; the 6-of-10 owner Safe could route to it again by
    one call: dormant LOW PQ-5 (candidate). Re-rated MEDIUM to LOW. A refuter agreed again.'
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: fixed 3-of-5 ECDSA set (StaticMultisigIsm.sol:25), default ISM no longer routes Base here (base-route, now); dormant state stated; PQ-17 sibling covers migration, not forgery."
  claims: "2100f9cccc43de3b156928a25270b1d1f02302f8fd570aaef22986b72b2bb065"
related: []
---

## What happens

This clone passes a Base message when 3 of its 5 fixed validators sign it with ECDSA. It served the Mailbox's default route until recently; the current default ISM no longer reaches it, so it is dormant unless the owner Safe routes Base back to it.

## Evidence

- [verify](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code) recovers threshold ECDSA signatures and matches them to the clone's fixed validators in order.
- The [Mailbox](https://etherscan.io/address/0xc005dc82818d67af737725bd4bf75435d065d239#code) default ISM is a newer tree whose Base route does not include this clone.

## Reviewer notes

### Mechanism

The clone is a meta-proxy of StaticMessageIdMultisigIsm 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420; its 5 validators and threshold 3 are appended to its code and cannot change, and it has no owner. AbstractMultisigIsm.verify recovers threshold signatures over the checkpoint digest of the message id and requires them in validator order. At block 25,991,000 the Mailbox default ISM 0x7e1cdfb6a12284fa41a2ae8dab8e6379e4f0faf1 (2-of-2 of a PausableIsm and routing ISM 0x86ac485511d326d246876a68274cd934a76c8e4b) routed Base (8453) to 0xe4e5b614046ea85ed04015756ef9cab876f4a0ef, a 1-of-2 aggregation that included this clone. At block 26,438,999 the default ISM is 0xb05bbc4793d8db2b87115bb7e6304f0216a8c6eb, whose routing ISM 0xb9343ec5ca3e46cd47a0fb7122d733a15e88c72a sends Base to newer clones 0x5eb42b1b and 0xeb2a48dd; a scan of all its 68 origin routes found no route to this clone. Gates before the signature check, if a route reached it again: Mailbox.process is open to anyone and checks version, destination and that the message is new; the PausableIsm must be unpaused. Who could reopen it: the Mailbox owner, a 6-of-10 Safe 1.3.0, which can set the default ISM back to 0x7e1cdfb6a12284fa41a2ae8dab8e6379e4f0faf1 or point a route at this clone; it still owns the earlier routing ISM. Any app may also name this clone as its own ISM. The Safe's owners sign with ECDSA keys, so a forger of those keys could reopen the path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Funds in the clone: it holds no ETH at the block (read), and the explorer lists no token it holds now; its implementation has only moduleType, validatorsAndThreshold and verify (Sourcify ABI), so no function moves funds out; nothing routes to it from the Mailbox default ISM at the block.
- Ruled out: Closed for good: no, the owner Safe can route to it again and any app can choose it as its ISM, so the card stays as a dormant LOW.

### Questions

- Does any recipient name this clone (or an ISM tree containing it) as its own interchainSecurityModule at block 26,438,999? The reader's call list ends its use at block 25,991,011; a trace or recipient scan would confirm.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
