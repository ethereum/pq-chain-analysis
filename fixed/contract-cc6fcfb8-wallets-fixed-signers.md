---
id: contract-cc6fcfb8-wallets-fixed-signers
format: 2
title: Wallet with five fixed owners locks its funds if three move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move to real code; three owners can first sign the funds out to another wallet.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc6fcfb8b3988043e382a481d6bf482d68897024'
  code: decompiled
  code_url: code/0xae0d00dce9cf9c183d2482d07ddf5d2753fcdc2b2369faf73bc48912e9ab81dc.sol
  copies: 40
  family: f1d850331dd2cfb9108f6add7bd708e4
  upgradeable: 'no'
value:
  usd: 1827
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
action: Before a third owner moves its account to real code, have three owners sign a transfer of the funds to a
  wallet whose owners can change.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xcc6fcfb8b3988043e382a481d6bf482d68897024'
  has: 6080604052600436106100615763ffffffff7c010000000000000000000000000000000000000000000000000000000060003504166342cde4e88114610063578063a0ab96531461008a578063aa5df9e2146101b6578063affed0e0146101ea575b005b
  says: the dispatcher lists exactly four functions (threshold, execute, ownersArr, nonce); none sets owners
  for:
  - what
- id: execsel
  selector: '0xcc6fcfb8b3988043e382a481d6bf482d68897024'
  fn: execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256)
  says: execute is the only paying function
  for:
  - notes
- id: executor
  bytecode: '0xcc6fcfb8b3988043e382a481d6bf482d68897024'
  has: 600160a060020a03881633148061025a5750600160a060020a038816155b151561026557600080fd5b
  says: execute compares msg.sender only with the executor argument (or accepts a zero executor)
  for:
  - what
- id: ecrec
  bytecode: '0xcc6fcfb8b3988043e382a481d6bf482d68897024'
  has: 9190865af11580156104f2573d
  says: each signature is recovered by a call forwarding all remaining gas
  for:
  - evidence-1
  - what
- id: order
  bytecode: '0xcc6fcfb8b3988043e382a481d6bf482d68897024'
  has: 83600160a060020a031682600160a060020a03161180156105375750600160a060020a03821660009081526002602052604090205460ff165b151561054257600080fd5b
  says: each recovered address must exceed the previous one and be flagged in the isOwner mapping (slot 2)
  for:
  - evidence-1
  - justification
  - what
- id: thr
  call: '0xcc6fcfb8b3988043e382a481d6bf482d68897024'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonce
  call: '0xcc6fcfb8b3988043e382a481d6bf482d68897024'
  fn: nonce()(uint256)
  is: 8874
  says: 8,874 signed payouts have run
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcc6fcfb8b3988043e382a481d6bf482d68897024'
  is: '1012500922093991099'
  says: the wallet holds 1.01 ETH
  for:
  - what
- id: no1271a
  selector: '0xcc6fcfb8b3988043e382a481d6bf482d68897024'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0xcc6fcfb8b3988043e382a481d6bf482d68897024'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: s0
  call: '0xcc6fcfb8b3988043e382a481d6bf482d68897024'
  fn: ownersArr(uint256)(address)
  args:
  - 0
  is: '0x055e33181cfbba8a2c90cb04bd19f20a1859d806'
  says: owner 0 at the block
  for:
  - action
- id: s1
  call: '0xcc6fcfb8b3988043e382a481d6bf482d68897024'
  fn: ownersArr(uint256)(address)
  args:
  - 1
  is: '0x0ec2a3488b76b382f31b54b9da0d21d46bd458b0'
  says: owner 1 at the block
  for:
  - action
- id: s2
  call: '0xcc6fcfb8b3988043e382a481d6bf482d68897024'
  fn: ownersArr(uint256)(address)
  args:
  - 2
  is: '0xbaaef19477bc7ff55bd3a0d83d19af6769e8c624'
  says: owner 2 at the block
  for:
  - action
- id: s3
  call: '0xcc6fcfb8b3988043e382a481d6bf482d68897024'
  fn: ownersArr(uint256)(address)
  args:
  - 3
  is: '0xbb10758ad3e6ec23c48ba43297d08786a4553c0e'
  says: owner 3 at the block
  for:
  - action
- id: s4
  call: '0xcc6fcfb8b3988043e382a481d6bf482d68897024'
  fn: ownersArr(uint256)(address)
  args:
  - 4
  is: '0xce8739792e032d106d25c73f56b696d5d706093d'
  says: owner 4 at the block
  for:
  - action
  - what
- id: s5
  call: '0xcc6fcfb8b3988043e382a481d6bf482d68897024'
  fn: ownersArr(uint256)(address)
  args:
  - 5
  reverts: true
  says: 'there is no sixth owner: the wallet has five'
  for:
  - what
- id: c0
  code: '0x055e33181cfbba8a2c90cb04bd19f20a1859d806'
  is: empty
  says: owner 0 has no code
  for:
  - action
  - evidence-2
  - justification
- id: c1
  code: '0x0ec2a3488b76b382f31b54b9da0d21d46bd458b0'
  is: empty
  says: owner 1 has no code
  for:
  - action
  - evidence-2
  - justification
- id: c2
  code: '0xbaaef19477bc7ff55bd3a0d83d19af6769e8c624'
  is: empty
  says: owner 2 has no code
  for:
  - action
  - evidence-2
  - justification
- id: c3
  code: '0xbb10758ad3e6ec23c48ba43297d08786a4553c0e'
  is: empty
  says: owner 3 has no code
  for:
  - action
  - evidence-2
  - justification
- id: c4
  code: '0xce8739792e032d106d25c73f56b696d5d706093d'
  is: empty
  says: owner 4 has no code
  for:
  - action
  - evidence-2
  - justification
- id: n0
  nonce: '0x055e33181cfbba8a2c90cb04bd19f20a1859d806'
  is: 0
  says: owner 0 has never sent a transaction
  for:
  - evidence-2
- id: n1
  nonce: '0x0ec2a3488b76b382f31b54b9da0d21d46bd458b0'
  is: 0
  says: owner 1 has never sent a transaction
  for:
  - evidence-2
- id: n2
  nonce: '0xbaaef19477bc7ff55bd3a0d83d19af6769e8c624'
  is: 0
  says: owner 2 has never sent a transaction
  for:
  - evidence-2
- id: n3
  nonce: '0xbb10758ad3e6ec23c48ba43297d08786a4553c0e'
  is: 0
  says: owner 3 has never sent a transaction
  for:
  - evidence-2
- id: n4
  nonce: '0xce8739792e032d106d25c73f56b696d5d706093d'
  is: 0
  says: owner 4 has never sent a transaction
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
- who: r-cc6fcfb8, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 1,506-byte wallet (1.01 ETH): 3 of 5 fixed owners must sign with ECDSA; the caller
    never counts; the only SSTORE is the nonce; no ERC-1271. Locks once three owners take real code. Re-rated HIGH
    to INFORMATIONAL, PQ-17. Refuter agreed with no objection (own disassembly).'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the five owners lose; an owner, or anyone when the signed executor is zero, sends execute (code/0xae0d00dce9cf9c183d2482d07ddf5d2753fcdc2b2369faf73bc48912e9ab81dc.sol:42, executor check at line 47, check executor) after calling the signing owners' wallets, which vouch for the signatures recovered with all gas and checked against isOwner (lines 56-58, checks ecrec, order); the payout goes to the signed destination (line 51)."
related: []
---

## What happens

This wallet pays out only when three of its five fixed owners sign with ECDSA; the caller never counts as an owner. An owner whose account takes real code can no longer sign; a delegation still works. Once three owners take real code, the 1.01 ETH is locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xcc6fcfb8b3988043e382a481d6bf482d68897024#code) recovers each signature with ecrecover and requires owners in increasing order, three in all.
- [The wallet](https://etherscan.io/address/0xcc6fcfb8b3988043e382a481d6bf482d68897024) has run 8,874 signed payouts; its five owners hold no code and have never sent a transaction.

## Reviewer notes

### Mechanism

Unverified code with the SimpleMultiSig layout (nonce slot 0, threshold slot 1, isOwner mapping slot 2, ownersArr slot 3, EIP-712 domain separator slot 4); read from the disassembly, the decompiler output used as a lead. The dispatcher has four functions: threshold(), execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256), ownersArr(uint256), nonce(); any other call data just accepts ETH. execute requires the signature arrays to match the threshold, requires the executor argument to be msg.sender or zero (a restriction on who sends, not an approval), hashes the typed transaction with the nonce, then for each signature calls the recovery precompile with all remaining gas and requires each recovered address to exceed the previous one and be flagged in isOwner. It then increments the nonce and calls the destination. Under EIP-8151 an owner whose account takes real code recovers to nothing; with five owners and a threshold of three, the wallet locks once three owners have real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 40 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code.
- Ruled out: a direct path for an owner: the only caller check compares msg.sender with the executor argument; it never replaces a signature.
- Ruled out: a way to replace owners or upgrade: the dispatcher has four functions and none sets owners or threshold; no delegatecall.
- Ruled out: owners already with code: all five owners are empty accounts at the block.
- Ruled out: breaks by itself (gas): the recovery forwards all remaining gas, no fixed amount; the dossier lists no replay for this code.
- Ruled out: the other 39 addresses running this code: this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
