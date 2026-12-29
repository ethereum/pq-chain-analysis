---
id: contract-e978d95b-custody-wallets-fixed-signers
format: 2
title: Wallet with fixed owners locks its funds if they move accounts to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if every owner moves to real code; the owners can first move the funds to a wallet with
  changeable owners.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe978d95b437d75826aba2ed1a0bdb534f173e28c'
  code: bytecode
  code_url: https://etherscan.io/address/0xe978d95b437d75826aba2ed1a0bdb534f173e28c#code
  copies: 139
  family: 9ede059a8a2cfbc9e4772a1267c1fdc6
  upgradeable: 'no'
value:
  usd: 246540
  basis: held
activity: {}
impact: funds-locked
action: Before every owner moves its account to real code, have one owner sign a transfer of the funds to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: any-sender
  call: '0xe978d95b437d75826aba2ed1a0bdb534f173e28c'
  data: '0x0adcf46400000000000000000000000073dd6ec4c56e017d02614aef7c7d5f3d43122da9000000000000000000000000000000000000000000000001158e460913d00000000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000198382620b7468f287ee8f2d4260fa1087fbfe28bc920ea3a1d276a794f517143000000000000000000000000000000000000000000000000000000000000000111dccefdfd80e1602674851f16e6a4f2fd77bcd7d43dca8b6ec818f67581d710'
  from: '0x2222222222222222222222222222222222222222'
  at: 26726031
  is: '0x'
  says: "the wallet's latest payment also passes when another account sends it, one block before it was made"
  for: [notes]
- id: recover
  bytecode: '0xe978d95b437d75826aba2ed1a0bdb534f173e28c'
  has: 8281526020019450505050506020604051602081039080840390855afa1580156111ed573d6000803e3d6000fd5b505050602060405103518282815181106112
  says: each signature goes to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: ownerstr
  bytecode: '0xe978d95b437d75826aba2ed1a0bdb534f173e28c'
  has: 5369676e6572206d75737420626520746865206f776e65722e
  says: a recovered address that is not an owner reverts with 'Signer must be the owner.'
  for:
  - evidence-1
  - justification
  - what
- id: sigcount
  bytecode: '0xe978d95b437d75826aba2ed1a0bdb534f173e28c'
  has: 4d65737361676520776173206e6f74207369676e656420627920656e6f756768206e756d626572206f66207369676e6572732e
  says: the spend function requires the number of signatures to equal signerNum
  for:
  - what
- id: initstr
  bytecode: '0xe978d95b437d75826aba2ed1a0bdb534f173e28c'
  has: 5468697320636f6e74726163742068617320616c7265616479206265656e20696e697469616c697a65642e
  says: initialize reverts once the wallet is initialized
  for:
  - action
  - justification
  - what
- id: initwrite
  bytecode: '0xe978d95b437d75826aba2ed1a0bdb534f173e28c'
  has: 0020805460ff191691151591909117905560
  says: initialize writes the owner flags
  for:
  - what
- id: initialized
  call: '0xe978d95b437d75826aba2ed1a0bdb534f173e28c'
  data: '0x158ef93e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the wallet is initialized, so initialize can no longer run
  for:
  - action
  - what
- id: signernum
  call: '0xe978d95b437d75826aba2ed1a0bdb534f173e28c'
  fn: signerNum()(uint256)
  is: 1
  says: one owner signature is needed
  for:
  - action
  - justification
  - what
- id: no1271a
  selector: '0xe978d95b437d75826aba2ed1a0bdb534f173e28c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0xe978d95b437d75826aba2ed1a0bdb534f173e28c'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: nonce-25m
  storage: '0xe978d95b437d75826aba2ed1a0bdb534f173e28c'
  slot: '0x3'
  at: 25000000
  is: '0x000000000000000000000000000000000000000000000000000000000000008b'
  says: the payout counter was 139 at block 25,000,000
  for:
  - what
- id: nonce-26m
  storage: '0xe978d95b437d75826aba2ed1a0bdb534f173e28c'
  slot: '0x3'
  at: 26000000
  is: '0x00000000000000000000000000000000000000000000000000000000000000b8'
  says: the payout counter was 184 at block 26,000,000
  for:
  - evidence-2
  - what
- id: nonce-now
  storage: '0xe978d95b437d75826aba2ed1a0bdb534f173e28c'
  slot: '0x3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000c5'
  says: the payout counter is 197 at the block
  for:
  - evidence-2
  - what
- id: own1
  storage: '0xe978d95b437d75826aba2ed1a0bdb534f173e28c'
  slot: '0xa62f84f1e07639babfb706e5e79312efa9ca84fd88a8b51df7e4fef41c2d0402'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0xc563...9dbb is an owner
  for:
  - evidence-2
- id: own2
  storage: '0xe978d95b437d75826aba2ed1a0bdb534f173e28c'
  slot: '0xdcfc4000fc5c79139b219f9082bd89a316aa81b023dd9ba1ca36bd017af74c9f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x2700...2cee is an owner
  for:
  - evidence-2
- id: own3
  storage: '0xe978d95b437d75826aba2ed1a0bdb534f173e28c'
  slot: '0x74aa00fe1d6d10638d28ae226307eddb506e429ee7c8c272003794f4984c11a8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0xa133...9919 is an owner
  for:
  - evidence-2
- id: own4
  storage: '0xe978d95b437d75826aba2ed1a0bdb534f173e28c'
  slot: '0x8a9c9b9230ce6a826b22759605406028072ccb224c75c08e7de88907c13a8261'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x1685...f035 is an owner
  for:
  - evidence-2
- id: o1
  code: '0xc5638681b321ddace3b63231d1d877bade269dbb'
  is: empty
  says: owner 0xc563...9dbb has no code
  for:
  - evidence-2
- id: o2
  code: '0x27002177f54fbd637e3798f44a15cb6d0bcc2cee'
  is: empty
  says: owner 0x2700...2cee has no code
  for:
  - evidence-2
- id: o3
  code: '0xa13373bb49a361e5a845bbc80a70f9d6d00e9919'
  is: empty
  says: owner 0xa133...9919 has no code
  for:
  - evidence-2
- id: o4
  code: '0x1685cdbf9636651dd87d54b3b21c6b969ea2f035'
  is: empty
  says: owner 0x1685...f035 has no code
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show ecrecover against a fixed owner mapping (initialize locked, 4 codeless owners, no ERC-1271); fits PQ-17 wallet owners notice."
  claims: "88777eb5c1438b303e4a93d2212a4d185e839f2c5fc0bd012b0a171ae1ba50dc"
related: []
---

## What happens

This wallet pays out when one of its owners signs with ECDSA. Owners are fixed at setup; no function changes them. Owners whose accounts take real code stop counting; if all do, the funds lock. An EIP-7702 delegation still works. It is in use.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xe978d95b437d75826aba2ed1a0bdb534f173e28c#code) recovers each signature with ECDSA and requires it to come from an owner.
- [The wallet](https://etherscan.io/address/0xe978d95b437d75826aba2ed1a0bdb534f173e28c) paid out 13 times between blocks 26,000,000 and 26,438,999; four owners it was set up with have no code.

## Reviewer notes

### Mechanism

Unverified code, same hash as the parent card's wallet (0x523d67...7693). The spend function (0x0adcf464; 0x98ad68a7 for NFTs) requires the number of signatures to equal signerNum (slot 4, 1 at the block), hashes the payout with the nonce (slot 3), calls the ecrecover precompile with all remaining gas and requires each recovered address to be an owner (mapping at slot 1). The mapping is written only by initialize, which reverts once the flag in slot 0 is set. Here the factory 0x606675C9d1B5beb71D456153750ea6a6Ba1A5e0D created the wallet and called initialize in the same transaction 0x6529b5ba8f7f083ad5751307ec0900784071cd9431f25f45ac98c65b4ccf57ff (May 2022) with signerNum 1 and four owners in its calldata; unlike the parent card (2 signatures), one owner suffices here.

Who can send: the code does not limit it to the signers or the service. The wallet's latest payment by 2026-12-29 also passes when another account sends it (check `any-sender`). One account has sent all its payments since block 14,000,000, but what past payments did does not decide (the census on #6196).

### Checks

- Header facts: this address alone, at block 26,438,999; 139 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither selector is in the code.
- Ruled out: a way to replace owners or upgrade: initialize is locked; no delegatecall (read from the parent card's decompilation; same code hash).
- Ruled out: a break by itself: the recovery gets all remaining gas.
- Ruled out: owners already with code: the four owners read have no code and nonce 0 at the block.
- Ruled out: total owner count: only the factory transaction's calldata shows it; not stated on the card.
- Ruled out: copies: 138 more addresses run this code; this card covers this address only.

### Questions

- Whose money does this wallet hold, the custodian's own or its customers'? Nothing on chain checked so far shows it.
- Does anything other than the signers' choice limit who may send a payment? The code itself accepts any sender.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: moved from fixed/ to triage/ as a candidate: no gate in the code limits a payment to the signers or the custodian, and whose money it is isn't shown. The `fixed:` review note, which rested on the signers vouching in their own transaction, is dropped (the census and the lead on #6196).
