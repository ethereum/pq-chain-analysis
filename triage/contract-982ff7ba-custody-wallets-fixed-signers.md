---
id: contract-982ff7ba-custody-wallets-fixed-signers
format: 2
title: Wallet with fixed owners locks its funds if they move accounts to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move to real code; two owners can first move the funds to a wallet with changeable
  owners.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x982ff7ba2626fad84c5a53ea7abb7cc12d572edd'
  code: bytecode
  code_url: https://etherscan.io/address/0x982ff7ba2626fad84c5a53ea7abb7cc12d572edd#code
  copies: 139
  family: 9ede059a8a2cfbc9e4772a1267c1fdc6
  upgradeable: 'no'
value:
  usd: 604429
  basis: held
activity: {}
impact: funds-locked
action: Before any owner moves its account to real code, have two owners sign a transfer of the funds to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: any-sender
  call: '0x982ff7ba2626fad84c5a53ea7abb7cc12d572edd'
  data: '0x0adcf4640000000000000000000000008ee4e7855a5585f7475c5cafa0c87e2a2671d7f60000000000000000000000000000000000000000000001501a48cefdfde000000000000000000000000000008292bb45bf1ee4d140127049757c2e0ff06317ed00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000296b4f81cad419ce9aaccb5d54535b2a2195f3768ab935d0c97ba0aee6984fc7ce2078ea914987240e37cbcdc23383b4ea8cd1a1135fb764652ce4775d7fc2e810000000000000000000000000000000000000000000000000000000000000002024e527e6e3afc844505cb996d11be2834e72bdb469a02195b6d6038dac78e786cb9b693f37a682df01f31b579ecb830e7eef3852c4d860707762af31071a30e'
  from: '0x2222222222222222222222222222222222222222'
  at: 26489430
  is: '0x'
  says: "the wallet's latest payment also passes when another account sends it, one block before it was made"
  for: [notes]
- id: recover
  bytecode: '0x982ff7ba2626fad84c5a53ea7abb7cc12d572edd'
  has: 8281526020019450505050506020604051602081039080840390855afa1580156111ed573d6000803e3d6000fd5b505050602060405103518282815181106112
  says: each signature goes to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: ownerstr
  bytecode: '0x982ff7ba2626fad84c5a53ea7abb7cc12d572edd'
  has: 5369676e6572206d75737420626520746865206f776e65722e
  says: a recovered address that is not an owner reverts with 'Signer must be the owner.'
  for:
  - evidence-1
  - justification
  - what
- id: sigcountstr
  bytecode: '0x982ff7ba2626fad84c5a53ea7abb7cc12d572edd'
  has: 4d65737361676520776173206e6f74207369676e656420627920656e6f756768206e756d626572206f66207369676e6572732e
  says: the spend function requires the number of signatures to equal signerNum, reverting 'Message was not signed
    by enough number of signers.'
  for:
  - what
- id: initstr
  bytecode: '0x982ff7ba2626fad84c5a53ea7abb7cc12d572edd'
  has: 5468697320636f6e74726163742068617320616c7265616479206265656e20696e697469616c697a65642e
  says: initialize reverts once the wallet is initialized
  for:
  - action
  - what
- id: initwrite
  bytecode: '0x982ff7ba2626fad84c5a53ea7abb7cc12d572edd'
  has: 0020805460ff191691151591909117905560
  says: initialize writes the owner flags; it is the only write to the owner mapping
  for:
  - what
- id: initialized
  call: '0x982ff7ba2626fad84c5a53ea7abb7cc12d572edd'
  data: '0x158ef93e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the wallet is initialized, so initialize can no longer run
  for:
  - action
  - what
- id: signernum
  call: '0x982ff7ba2626fad84c5a53ea7abb7cc12d572edd'
  fn: signerNum()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - justification
  - what
- id: no1271a
  selector: '0x982ff7ba2626fad84c5a53ea7abb7cc12d572edd'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x982ff7ba2626fad84c5a53ea7abb7cc12d572edd'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: nonce-now
  storage: '0x982ff7ba2626fad84c5a53ea7abb7cc12d572edd'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000013'
  says: the wallet has paid out 19 times at the block
  for:
  - evidence-2
- id: nonce-mid
  storage: '0x982ff7ba2626fad84c5a53ea7abb7cc12d572edd'
  slot: '0x3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000d'
  says: it had paid out 13 times 90,000 blocks earlier
  at: 26348999
  for:
  - evidence-2
- id: nonce-old
  storage: '0x982ff7ba2626fad84c5a53ea7abb7cc12d572edd'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000005'
  says: and 5 times at block 26,000,000
  at: 26000000
  for:
  - evidence-2
- id: rlusd
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: balanceOf(address)(uint256)
  args:
  - '0x982ff7ba2626fad84c5a53ea7abb7cc12d572edd'
  is: 604463058393652670699597
  says: the wallet holds about 604,463 RLUSD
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
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ecrecover with an owner-only requirement, signerNum 2, a closed initialize, no ERC-1271 path, and live use (nonce 5 to 19, about 604k RLUSD)."
  claims: "7b2373310a224a342d8f7065637ded8b6d3bf1950ce33223dfcde9f61e2cf900"
related: []
---

## What happens

This wallet pays out only when two owners sign with ECDSA; the owner list was fixed at initialization and no function changes it. An owner whose account takes real code stops counting, so the funds could lock; an EIP-7702 delegation keeps working.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x982ff7ba2626fad84c5a53ea7abb7cc12d572edd#code) recovers each signature with ECDSA and requires it to come from an owner.
- [The wallet](https://etherscan.io/address/0x982ff7ba2626fad84c5a53ea7abb7cc12d572edd) is in use: its payout counter rose from 5 to 19 since block 26,000,000, and it holds about 604,463 RLUSD.

## Reviewer notes

### Mechanism

Unverified code, same hash as the parent card's wallet. The spend function requires the signature count to equal signerNum (slot 4), hashes the payout with the nonce (slot 3), calls ecrecover with all remaining gas, and for each recovered address requires an owner flag in the mapping at slot 1 ('Signer must be the owner.'). The owner mapping is written only by initialize, which reverts once slot 0 is set. This address's owners are not listed: they are visible only in its initialize call.

Who can send: the code does not limit it to the signers or the service. The wallet's latest payment by 2026-12-29 also passes when another account sends it (check `any-sender`). One account has sent all its payments since block 14,000,000, but what past payments did does not decide (the census on #6196).

### Checks

- Header facts: this address alone, at block 26,438,999; 139 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither ERC-1271 selector is in the code.
- Ruled out: a way to replace owners: initialize is locked (slot 0 is 1); no delegatecall.
- Ruled out: breaks by itself: the recovery gets all remaining gas.
- Ruled out: copies: 138 more addresses run this code; this card covers this address only.

### Questions

- Who are the owners and how many are there? The owner mapping (slot 1) can only be listed from the initialize transaction's calldata; a reader with log access can read it.
- Whose money does this wallet hold, the custodian's own or its customers'? Nothing on chain checked so far shows it.
- Does anything other than the signers' choice limit who may send a payment? The code itself accepts any sender.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: moved from fixed/ to triage/ as a candidate: no gate in the code limits a payment to the signers or the custodian, and whose money it is isn't shown. The `fixed:` review note, which rested on the signers vouching in their own transaction, is dropped (the census and the lead on #6196).
