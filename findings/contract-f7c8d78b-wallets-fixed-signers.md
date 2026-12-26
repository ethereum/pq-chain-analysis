---
id: contract-f7c8d78b-wallets-fixed-signers
format: 2
title: Smart account stops accepting its owner if the owner key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner moves its own account to real code; that code can then vouch for its signature.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf7c8d78bcd11304fd4d4a03bcb0bf7789e2f4ab5'
  code: bytecode
  code_url: https://etherscan.io/address/0xf7c8d78bcd11304fd4d4a03bcb0bf7789e2f4ab5#code
  proxy_of: '0xf24b4a404536be04a8cab602de64a1d5ec122f13'
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before moving owner key 0xcf41...9574 to real code, have the account upgrade to a new owner, or move its
  assets out.
evidence_level: bytecode
checks:
- id: proxy
  storage: '0xf7c8d78bcd11304fd4d4a03bcb0bf7789e2f4ab5'
  slot: '0x0'
  is: '0x000000000000000000000000f24b4a404536be04a8cab602de64a1d5ec122f13'
  says: slot 0 of the account holds the implementation address, which the proxy code delegates to
  for:
  - evidence-2
  - proxy_of
- id: owner
  call: '0xf7c8d78bcd11304fd4d4a03bcb0bf7789e2f4ab5'
  fn: getOwner()(address)
  is: '0xcF41758eD1Bb511300a6E38F4A752f2939F39574'
  says: the account's single stored owner is 0xcf41...9574
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerslot
  call: '0xf7c8d78bcd11304fd4d4a03bcb0bf7789e2f4ab5'
  data: '0x893d20e8'
  is: '0x000000000000000000000000e1befe336b3116dab70cd452845703056ce48533'
  override:
    '0xf7c8d78bcd11304fd4d4a03bcb0bf7789e2f4ab5':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000e1befe336b3116dab70cd452845703056ce48533'
  says: 'the owner the code reads is the word in slot 2 of the account: with slot 2 set to another key, getOwner
    returns that key'
  for:
  - notes
- id: ownercode
  code: '0xcf41758ed1bb511300a6e38f4a752f2939f39574'
  is: empty
  says: the owner key's account has no code at the block
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0xcf41758ed1bb511300a6e38f4a752f2939f39574'
  is: 0
  says: the owner key has sent no transaction itself
  for:
  - evidence-2
- id: ecrec
  bytecode: '0xf24b4a404536be04a8cab602de64a1d5ec122f13'
  has: 60019060a0016020604051602081039080840390855afa
  says: the implementation calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - what
- id: sel
  selector: '0xf24b4a404536be04a8cab602de64a1d5ec122f13'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  says: the implementation has the ERC-4337 validateUserOp selector
  for:
  - what
- id: valid
  call: '0xf7c8d78bcd11304fd4d4a03bcb0bf7789e2f4ab5'
  data: '0x3a871cdd000000000000000000000000000000000000000000000000000000000000006011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f7c8d78bcd11304fd4d4a03bcb0bf7789e2f4ab50000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000062000000000000000000000000000000000000000000000000000000000000000000b09e2ad30103b570409f8aeeef31b3b190e11f6b61974321971e98cd29b78e62238189f1c568bdf037707233b6a0abdb3dcf0074f65f6ea2eb6339a3b88842261b000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  is: '0x000000000000ffffffffffff0000000000000000000000000000000000000000'
  override:
    '0xf7c8d78bcd11304fd4d4a03bcb0bf7789e2f4ab5':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000e1befe336b3116dab70cd452845703056ce48533'
  says: called as the EntryPoint, validateUserOp accepts an ECDSA signature by the key stored as owner (aggregator
    0, no failure flag)
  for:
  - evidence-1
  - justification
  - what
- id: validbad
  call: '0xf7c8d78bcd11304fd4d4a03bcb0bf7789e2f4ab5'
  data: '0x3a871cdd000000000000000000000000000000000000000000000000000000000000006011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f7c8d78bcd11304fd4d4a03bcb0bf7789e2f4ab50000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000062000000000000000000000000000000000000000000000000000000000000000000b09e2ad30103b570409f8aeeef31b3b190e11f6b61974321971e98cd29b78e62238189f1c568bdf037707233b6a0abdb3dcf0074f65f6ea2eb6339a3b88842261b000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the same operation signed by any other key fails (result 1)
  for:
  - notes
- id: s1271
  call: '0xf7c8d78bcd11304fd4d4a03bcb0bf7789e2f4ab5'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e21871c80694c6f8e98198c7c052b59236de01e9e5ef5d3c8616aebe7958ea7c4492c5c85e4e15d984ab4fd9734eeda1cee1b1cfaa3aa57724f39efdbee7c5d91c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  override:
    '0xf7c8d78bcd11304fd4d4a03bcb0bf7789e2f4ab5':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000e1befe336b3116dab70cd452845703056ce48533'
  says: isValidSignature also accepts an ECDSA signature by the stored owner key
  for:
  - evidence-1
- id: nocode
  call: '0xf7c8d78bcd11304fd4d4a03bcb0bf7789e2f4ab5'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e21871c80694c6f8e98198c7c052b59236de01e9e5ef5d3c8616aebe7958ea7c4492c5c85e4e15d984ab4fd9734eeda1cee1b1cfaa3aa57724f39efdbee7c5d91c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  override:
    '0xf7c8d78bcd11304fd4d4a03bcb0bf7789e2f4ab5':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x00000000000000000000000000000000000000000000000000000000000c0de1'
    '0x00000000000000000000000000000000000c0de1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: 'an owner address with code that answers any call with the ERC-1271 magic value is still refused: no ERC-1271
    path'
  for:
  - justification
  - what
- id: ep
  call: '0xf7c8d78bcd11304fd4d4a03bcb0bf7789e2f4ab5'
  fn: entryPoint()(address)
  is: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  says: the account's EntryPoint is v0.6 at 0x5ff1...2789
  for:
  - notes
- id: epnonce
  call: '0xf7c8d78bcd11304fd4d4a03bcb0bf7789e2f4ab5'
  fn: nonce()(uint256)
  is: '4'
  says: the account has run 4 operations through that EntryPoint
  for:
  - notes
- id: gate1
  call: '0xf7c8d78bcd11304fd4d4a03bcb0bf7789e2f4ab5'
  fn: updateImplement(address)
  args:
  - '0x00000000000000000000000000000000000000aa'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: GS031
  says: an outside caller cannot change the implementation
  for:
  - action
  - what
- id: gate2
  call: '0xf7c8d78bcd11304fd4d4a03bcb0bf7789e2f4ab5'
  fn: updateImplementAndCall(address,bytes)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 0x
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: GS031
  says: an outside caller cannot upgrade and call either
  for:
  - what
- id: gateself
  call: '0xf7c8d78bcd11304fd4d4a03bcb0bf7789e2f4ab5'
  fn: updateImplement(address)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  from: '0xf7c8d78bcd11304fd4d4a03bcb0bf7789e2f4ab5'
  is: 0x
  says: the same call passes when the account itself makes it (the account orders its own upgrade)
  for:
  - action
  - what
- id: gate3
  call: '0xf7c8d78bcd11304fd4d4a03bcb0bf7789e2f4ab5'
  fn: enableModule(address)
  args:
  - '0x00000000000000000000000000000000000000aa'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: GS031
  says: an outside caller cannot enable a module
  for:
  - what
- id: init
  call: '0xf7c8d78bcd11304fd4d4a03bcb0bf7789e2f4ab5'
  fn: initialize(address,bytes)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 0x
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: Initialized already
  says: the account's setup function refuses to run again
  for:
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf7c8d78bcd11304fd4d4a03bcb0bf7789e2f4ab5'
  is: '0'
  says: the account holds no ETH
  for:
  - notes
- id: deposit
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf7c8d78bcd11304fd4d4a03bcb0bf7789e2f4ab5'
  is: '0'
  says: the account has no deposit at the EntryPoint
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f7c8d78b, the row's refuter
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-180, the reader who settled the row
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The smart account (unverified) trusts one stored owner key 0xcf41…9574: state-override calls show
    validateUserOp and isValidSignature accept an ECDSA signature by that owner and refuse an owner with code that
    answers ERC-1271. If the owner''s account takes real code its signature stops validating: INFORMATIONAL PQ-17
    migration notice, a candidate on bytecode. No unfixed: its EntryPoint is v0.6, so the owner can bundle its own
    operation and vouch first (the owner''s 2026-12-23 ruling), against the queue''s older no-vouch note. whose
    stays empty (no ETH or deposit; tokens not listed). The refuter agreed.'
- who: "reader-180"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp ecrecovers against the one owner in slot 2, no 1271 path, no owner setter (gates revert GS031); EntryPoint v0.6 is open, so the owner's code can vouch: no unfixed is right."
  claims: "ca9d4b0530f85a3fff6226d6c5054cb1a4cbc9148e83305c8eb4c1cfed57fc70"
related: []
---

## What happens

This smart account checks each user operation's ECDSA signature against one stored owner key. The owner is set once and no function replaces it; only an upgrade the account orders itself can. If the owner's account takes real code, its signature stops validating.

## Evidence

- [The implementation](https://etherscan.io/address/0xf24b4a404536be04a8cab602de64a1d5ec122f13#code) recovers the signature with ECDSA, forwarding all gas, and matches it to the stored owner.
- [The account](https://etherscan.io/address/0xf7c8d78bcd11304fd4d4a03bcb0bf7789e2f4ab5#code) is a proxy to it; its owner 0xcf41...9574 has no code and has sent no transaction.

## Reviewer notes

### Mechanism

Unverified runtime, read from its bytecode and a decompiler. The account is a minimal proxy (slot 0 = implementation, like a Safe). validateUserOp (0x3a871cdd) requires EntryPoint v0.6 as caller, takes the signer from the signature, recovers it with the ecrecover precompile (all gas forwarded) and succeeds only when the recovered address is the single owner read from slot 2 (getOwner, isOwner). isValidSignature (0x1626ba7e) does the same. The proxy's own setup function refuses to run again ('Initialized already'), and the implementation's initialize sets the owner only while none is set. The selectors have no owner setter; updateImplement, updateImplementAndCall, enableModule, setGuard and setFallbackHandler require msg.sender == the account itself, so the owner can be replaced only by an operation the owner signs that upgrades the implementation. Under EIP-8151 an owner whose account takes real code recovers nothing. Under the amended text the owner's code can vouch when the owner bundles its own operation (EntryPoint v0.6 takes handleOps from a caller with code), so the pattern is covered.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for an owner with code: a stub owner that answers every call with the magic value is still refused (check nocode); the selectors show no second signature path.
- Ruled out: A direct path for the owner: there is no function gated on the owner as caller; operations run only through the EntryPoint (execTransactionFromEntrypoint*) or an enabled module; the module list is not read here.
- Ruled out: A fixed gas amount for ecrecover: the recovery forwards all gas, so no PQ-14 card; no replay or trace was read, so nothing breaks by itself at activation.
- Ruled out: Holdings: the account holds no ETH and no EntryPoint deposit at the block; tokens it may hold were not enumerated, so the card does not say it holds nothing.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.
