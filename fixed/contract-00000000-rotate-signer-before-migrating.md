---
id: contract-00000000-rotate-signer-before-migrating
format: 2
title: Guardian keys must be rotated before their accounts move to real code
status: candidate
severity: INFORMATIONAL
justification: A guardian key stops counting once its account takes real code; the owner can replace the set first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00000000f7e60051a19fa7de385bbb13101b2939'
  code: bytecode
  code_url: https://etherscan.io/address/0x00000000f7e60051a19fa7de385bbb13101b2939#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ec4719c42a81196be5055a5594a125f6b22a947'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have the owner replace the guardian set with updateGuardianSet before any guardian account moves to real
  code.
evidence_level: bytecode
checks:
- id: sel-verify
  selector: '0x00000000f7e60051a19fa7de385bbb13101b2939'
  fn: parseAndVerifyVAA(bytes)
  says: the contract has a function that verifies signed messages
  for:
  - what
- id: sel-update
  selector: '0x00000000f7e60051a19fa7de385bbb13101b2939'
  fn: updateGuardianSet(address[])
  says: the contract has a function that installs a new guardian set
  for:
  - action
- id: ecrec
  bytecode: '0x00000000f7e60051a19fa7de385bbb13101b2939'
  has: 6001888360400151845f015185602001516040515f815260200160405260405161067d9493929190611d61565b6020604051602081039080840390855afa15
  says: the signature check calls precompile 1 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - what
- id: zero-init
  bytecode: '0x00000000f7e60051a19fa7de385bbb13101b2939'
  has: 6040515f8152602001604052
  says: the recovery's output buffer is set to zero before the call, so an empty answer reads as the zero address
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x00000000f7e60051a19fa7de385bbb13101b2939'
  has: 5050506020604051035190505f73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614806107525750865f01826060015160ff16815481106106fa576106f9611d25565b5b
  says: the recovered address must be non-zero and equal the stored guardian at the signature's index, otherwise
    the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: quorum-check
  bytecode: '0x00000000f7e60051a19fa7de385bbb13101b2939'
  has: 905080856020015151101561056d57846020015151816040517f2694e19e000000000000000000000000000000000000000000000000000000008152600401610564929190611cfe565b60405180910390fd5b
  says: the number of signatures must reach quorum(guardian count), otherwise the call reverts
  for:
  - what
- id: quorum
  call: '0x00000000f7e60051a19fa7de385bbb13101b2939'
  data: '0xf8ce560a0000000000000000000000000000000000000000000000000000000000000005'
  is: '0x0000000000000000000000000000000000000000000000000000000000000004'
  says: quorum for five guardians is four
  for:
  - what
- id: set
  call: '0x00000000f7e60051a19fa7de385bbb13101b2939'
  data: '0xfb3ac7a10000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000050000000000000000000000008db547a839181a80a273678f7a5e0778adefdb50000000000000000000000000e9dd5fc36e611eeb089aa7984d09183b64133121000000000000000000000000aa0dd7155cf107d6cb90fe7b27b9e39e8133170000000000000000000000000058e39035071c1abc5da13ebc3f168e32f8c12bf400000000000000000000000030399b02734f99d57b4f52e43c0891b48d8a2e03'
  says: guardian set 0 holds five addresses and never expires
  for:
  - evidence-2
  - what
- id: owner-only
  bytecode: '0x00000000f7e60051a19fa7de385bbb13101b2939'
  has: 610d81610f26565b73ffffffffffffffffffffffffffffffffffffffff16610d9f610959565b73ffffffffffffffffffffffffffffffffffffffff1614610dfe57610dc2610f26565b6040517f118cdaa7000000000000000000000000000000000000000000000000000000008152600401610df591906115de565b60405180910390fd5b
  says: the owner-only check (Ownable) compares the caller with owner() and reverts with OwnableUnauthorizedAccount;
    updateGuardianSet runs it first
  for:
  - action
  - justification
- id: owner
  call: '0x00000000f7e60051a19fa7de385bbb13101b2939'
  fn: owner()(address)
  is: '0x2eC4719C42A81196be5055a5594a125F6b22a947'
  says: the owner is an account
  for:
  - action
  - justification
- id: owner-eoa
  code: '0x2ec4719c42a81196be5055a5594a125f6b22a947'
  is: empty
  says: 'the owner holds no code: it is a key, which sent transactions (21 so far)'
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0x2ec4719c42a81196be5055a5594a125f6b22a947'
  is: 21
  says: the owner has sent 21 transactions
  for:
  - notes
- id: init-tx
  tx: '0x1ed118589d6b07341da8385a757aa58b23979cbb1fe17c659e278522e440900a'
  to: '0x00000000f7e60051a19fa7de385bbb13101b2939'
  ok: true
  says: the owner called initialize with the five guardian keys
  for:
  - evidence-2
- id: g1
  code: '0x8db547a839181a80a273678f7a5e0778adefdb50'
  is: empty
  says: guardian 1 holds no code at the block
  for:
  - evidence-2
- id: g2
  code: '0xe9dd5fc36e611eeb089aa7984d09183b64133121'
  is: empty
  says: guardian 2 holds no code at the block
  for:
  - evidence-2
- id: g3
  code: '0xaa0dd7155cf107d6cb90fe7b27b9e39e81331700'
  is: empty
  says: guardian 3 holds no code at the block
  for:
  - evidence-2
- id: g4
  code: '0x58e39035071c1abc5da13ebc3f168e32f8c12bf4'
  is: empty
  says: guardian 4 holds no code at the block
  for:
  - evidence-2
- id: g5
  code: '0x30399b02734f99d57b4f52e43c0891b48d8a2e03'
  is: empty
  says: guardian 5 holds no code at the block
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-00000000, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: 'agree: minor, not a refutation: the card does not say what consumes this verifier or whether anyone uses
    it beyond its initialization; one transaction in 90 days and parseAndVerifyVAA calls from other contracts are
    not visible to me'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Guardian keys must be rotated before their accounts move to real code. This contract accepts a signed
    message when 4 of its 5 guardian keys sign it with ECDSA. A guardian whose account moves to real code stops
    counting: a message carrying its signature is rejected. An EIP-7702 delegation keeps working. Have the owner
    replace the guardian set with updateGuardianSet before any guardian account moves to real INFORMATIONAL PQ-17
    (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

This contract accepts a signed message when 4 of its 5 guardian keys sign it with ECDSA. A guardian whose account moves to real code stops counting: a message carrying its signature is rejected. An EIP-7702 delegation keeps working.

## Evidence

- [Contract code](https://etherscan.io/address/0x00000000f7e60051a19fa7de385bbb13101b2939#code) recovers each signature with ecrecover and reverts unless it matches the guardian stored for that index.
- [Initialization](https://etherscan.io/tx/0x1ed118589d6b07341da8385a757aa58b23979cbb1fe17c659e278522e440900a): the owner set the five guardian keys; none holds code today.

## Reviewer notes

### Mechanism

The code is unverified; read from bytecode. parseAndVerifyVAA parses the message, loads the guardian set named by its index, requires at least quorum(set size) signatures, then for each signature calls precompile 1 (ecrecover) and requires the result to be non-zero and equal to the guardian stored at the signature's index, else it reverts. Under EIP-8151 a guardian with real code recovers nothing, so a message that carries its signature reverts; the other guardians can still reach quorum while 4 of 5 remain. updateGuardianSet(address[]) is onlyOwner, installs the new set and gives the old one a one-day grace period; the owner is a key with 21 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for guardians with code: the only call to another contract in the code is the ecrecover call, so none exists.
- Ruled out: a signature-free path to the same act: the owner's updateGuardianSet changes the set but approves no message.
- Ruled out: the owner's own key: it is checked by caller (Ownable), never recovered, so an owner account with real code can still call.
- Ruled out: value held: the contract holds no ETH (balance 0) and no token was found by the tool; who relies on its messages is not shown.

### Questions

- Which team runs this contract, and who holds the five guardian keys, is not shown by the chain or by verified source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
