---
id: contract-3307c77f-wallets-fixed-signers
format: 2
title: Wallet with seven fixed owners locks its funds if five move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move to real code; three owners can first sign the funds out to another wallet.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3'
  code: decompiled
  code_url: code/0x2e530edc2730f6403dc2d7ddbaad5fc0bf9120d109e238521449f56ac8ba5865.sol
  copies: 283
  family: 2cc5a26573621c6090693af26117eedd
value:
  usd: 12
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before a fifth owner moves its account to real code, have three owners sign a transfer of the funds to a
  wallet whose owners can change.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3'
  has: 6080604052600436106101095760003560e01c80639babdd4011610095578063affed0e011610064578063affed0e0146105a7578063ba9a91a5146105bc578063cd2cc740146105d1578063d1af6462146105e6578063f698da25146105fb57610109565b80639babdd40146102bb5780639e4e7318146102d0578063a0ab9653146102e5578063a0e67e2b1461054257610109565b80632f54bf6e116100dc5780632f54bf6e1461022057806342cde4e8146102675780635b768ee91461027c578063619c129514610291578063877ba46a146102a657610109565b806304622c2e146101455780630c8bd6701461016c5780631279991b146101f65780631ed23c8c1461020b575b
  says: 'the dispatcher lists eighteen selectors: execute, view functions and constants; none sets owners or threshold'
  for:
  - action
  - what
- id: execsel
  selector: '0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3'
  fn: execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256)
  says: execute is the paying function
  for:
  - what
- id: ecrec
  bytecode: '0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3'
  has: 20604051602081039080840390855afa158015610af1573d6000803e3d6000fd5b5050
  says: each signature is recovered by a static call to the precompile forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: order
  bytecode: '0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3'
  has: 6001600160a01b0316816001600160a01b0316118015610b3657506001600160a01b03811660009081526002602052604090205460ff165b
  says: each recovered address must exceed the previous one and be flagged in the owner mapping (slot 2)
  for:
  - evidence-1
  - justification
  - what
- id: thr
  call: '0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonce
  call: '0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3'
  fn: nonce()(uint256)
  is: 5
  says: five signed executions have run
  for:
  - evidence-2
- id: cnt
  storage: '0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3'
  slot: 3
  is: '0x0000000000000000000000000000000000000000000000000000000000000007'
  says: the owner array holds seven owners
  for:
  - action
  - justification
  - what
- id: no1271a
  selector: '0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3'
  is: '6556695196653000'
  says: the wallet holds 0.0066 ETH
  for:
  - what
- id: payout
  tx: '0x0786b809966f74b8f9e0ce45b9c88dbbf22741bc6d7ccf759f6ae43a46edc7d6'
  to: '0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3'
  ok: true
  says: a signed execute on this wallet succeeded
  for:
  - evidence-2
- id: o0
  call: '0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3'
  fn: isOwner(address)(bool)
  args:
  - '0x04eee06b3ba32a8761bab9eac6c66feafadfdb33'
  is: true
  says: owner 1 of seven
  for:
  - action
  - justification
  - what
- id: c0
  code: '0x04eee06b3ba32a8761bab9eac6c66feafadfdb33'
  is: empty
  says: owner 1 has no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: o1
  call: '0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3'
  fn: isOwner(address)(bool)
  args:
  - '0x1fa33f1dff64c18204aa069b08279c493f8decb7'
  is: true
  says: owner 2 of seven
  for:
  - action
  - justification
  - what
- id: c1
  code: '0x1fa33f1dff64c18204aa069b08279c493f8decb7'
  is: empty
  says: owner 2 has no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: o2
  call: '0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3'
  fn: isOwner(address)(bool)
  args:
  - '0x39405231e8961ad671ad985ac7b6c654516c06c3'
  is: true
  says: owner 3 of seven
  for:
  - action
  - justification
  - what
- id: c2
  code: '0x39405231e8961ad671ad985ac7b6c654516c06c3'
  is: empty
  says: owner 3 has no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: o3
  call: '0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3'
  fn: isOwner(address)(bool)
  args:
  - '0x739e28732768f0a0eadb92e20f684581c8c89b80'
  is: true
  says: owner 4 of seven
  for:
  - action
  - justification
  - what
- id: c3
  code: '0x739e28732768f0a0eadb92e20f684581c8c89b80'
  is: empty
  says: owner 4 has no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: o4
  call: '0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3'
  fn: isOwner(address)(bool)
  args:
  - '0x95454b0ab530f7a3590f414f3f0429d48835af2f'
  is: true
  says: owner 5 of seven
  for:
  - action
  - justification
  - what
- id: c4
  code: '0x95454b0ab530f7a3590f414f3f0429d48835af2f'
  is: empty
  says: owner 5 has no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: o5
  call: '0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3'
  fn: isOwner(address)(bool)
  args:
  - '0xafb58c125454ef980c110a2cd5979a71684db601'
  is: true
  says: owner 6 of seven
  for:
  - action
  - justification
  - what
- id: c5
  code: '0xafb58c125454ef980c110a2cd5979a71684db601'
  is: empty
  says: owner 6 has no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: o6
  call: '0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3'
  fn: isOwner(address)(bool)
  args:
  - '0xdfbda4e1e357e332880407adf8cd463abfab69b2'
  is: true
  says: owner 7 of seven
  for:
  - action
  - justification
  - what
- id: c6
  code: '0xdfbda4e1e357e332880407adf8cd463abfab69b2'
  is: empty
  says: owner 7 has no code
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-3307c77f, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified wallet (0.0066 ETH): 3 of 7 fixed owners (getOwners) sign with ECDSA; the only in-code
    SSTORE is the nonce, no setter among 18 selectors, no ERC-1271. Locks once five owners take real code. Re-rated
    HIGH to INFORMATIONAL, PQ-17. Refuter agreed with no objection (disassembly).'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever holds the owners'' signatures submits the spend after calling each signing owner''s wallet first in the same transaction, whose code vouches for that signature; the payout is a general call with no fixed gas, so nothing else locks'
related: []
---

## What happens

This wallet pays out only when three of its seven fixed owners sign with ECDSA, in increasing address order. An owner whose account takes real code can no longer sign; a delegation still works. Once five owners take real code, the 0.0066 ETH is locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x3307c77fcef08bbac57e324e44ac0d7aa53bb9d3#code) recovers each signature with ecrecover and requires owners in increasing order, three in all.
- [A signed payout](https://etherscan.io/tx/0x0786b809966f74b8f9e0ce45b9c88dbbf22741bc6d7ccf759f6ae43a46edc7d6) succeeded; the wallet has made five, and its seven owners hold no code.

## Reviewer notes

### Mechanism

Unverified code with the SimpleMultiSig layout, read from the disassembly: nonce slot 0, threshold slot 1, owner mapping slot 2, owner array slot 3 (length 7), domain separator slot 4. execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256) hashes the typed request, and for each of threshold signatures calls precompile 1 with all remaining gas (offset 0xae1) and requires the recovered address to exceed the previous one and be flagged in the owner mapping (offsets 0xaff-0xb37). It then increments the nonce (the only SSTORE, offset 0xbc0) and makes one CALL to the destination with a gas amount taken from the arguments. The dispatcher's other selectors are views and public constants (strings and type hashes); none writes owners or threshold, and the code has no DELEGATECALL. With threshold 3 of 7, payouts stop once five owners' accounts have real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 283 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code.
- Ruled out: a direct path for an owner: msg.sender is not counted as an owner; every execute needs three recovered signatures.
- Ruled out: a way to replace owners or upgrade: the only SSTORE is the nonce increment and there is no DELEGATECALL.
- Ruled out: a 2,300-gas payout: the payout CALL takes its gas from an argument, not a constant.
- Ruled out: owners already with code: all seven owners are empty accounts at the block.
- Ruled out: the dossier's replay 0xe19a04d4…: not cited; the card rests on the code.
- Ruled out: other addresses running this code: this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
