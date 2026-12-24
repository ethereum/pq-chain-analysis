---
id: contract-dd181391-fixed-signer
format: 2
title: Kitaro World NFT pool stops trading if its oracle key takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, traders lose the trade and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdd18139134b1182b66ba1e7c70048f1d65682c4a'
  code: bytecode
  code_url: https://etherscan.io/address/0xdd18139134b1182b66ba1e7c70048f1d65682c4a#code
  copies: 3
  family: b1f66398bf744db681705f21fa1c8640
  upgradeable: 'no'
  admin: '0x5756326dea5b548ba92a483169d88681a521a245'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
evidence_level: bytecode
checks:
- id: signer-const
  bytecode: '0xdd18139134b1182b66ba1e7c70048f1d65682c4a'
  has: 7f00000000000000000000000032da57e736e05f75aa4fae2e9be60fd90449272673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address is compared (EQ) with the constant 0x32da57e736e05f75aa4fae2e9be60fd904492726 written
    in the code
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xdd18139134b1182b66ba1e7c70048f1d65682c4a'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the message hash takes the eth_sign prefix before the single precompile call that recovers the signer
  for:
  - evidence-1
  - justification
  - what
- id: typehash
  bytecode: '0xdd18139134b1182b66ba1e7c70048f1d65682c4a'
  has: 7f395537e76dcb230984fc10f328a95df716a3205146e2e10a6b1405dc0a670593
  says: the signed message is hashed with the typehash of Message(bytes32 id,bytes payload,uint256 timestamp)
  for:
  - what
- id: window
  bytecode: '0xdd18139134b1182b66ba1e7c70048f1d65682c4a'
  has: 7fb7ffd43e3e7bfd398301f47102613a4f859af968e8084933ae549dc1b4ca001161012c
  says: the message is checked against a fixed id with a validity of 300 seconds
  for:
  - what
- id: invalid
  bytecode: '0xdd18139134b1182b66ba1e7c70048f1d65682c4a'
  has: 7f6eca2e4b
  says: a message that does not verify reverts with the custom error 0x6eca2e4b
  for:
  - evidence-1
  - what
- id: nft-const
  bytecode: '0xdd18139134b1182b66ba1e7c70048f1d65682c4a'
  has: 7f0000000000000000000000007df64f69544c5bf71171dc5ab69b8602c2ff1e27
  says: the NFT collection address is a constant in the code
  for:
  - what
- id: nft-name
  call: '0x7df64f69544c5bf71171dc5ab69b8602c2ff1e27'
  fn: name()(string)
  args: []
  is: Kitaro World
  says: the collection is Kitaro World
  for:
  - what
- id: nft-bal
  call: '0x7df64f69544c5bf71171dc5ab69b8602c2ff1e27'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdd18139134b1182b66ba1e7c70048f1d65682c4a'
  is: '0'
  says: the pool holds no Kitaro World NFTs
  for:
  - what
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdd18139134b1182b66ba1e7c70048f1d65682c4a'
  is: '0'
  says: the pool holds no ETH
  for:
  - what
- id: signer-code
  code: '0x32da57e736e05f75aa4fae2e9be60fd904492726'
  is: delegation
  target: '0x096965cceb716c99256a0fe5994873c184a8b1a6'
  says: the oracle key's account holds an EIP-7702 delegation, which EIP-8151 still recovers
  for:
  - evidence-2
- id: "who-sends"
  call: "0xdd18139134b1182b66ba1e7c70048f1d65682c4a"
  data: "0xca4ab5600000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000018000000000000000000000000057f1887a8bf19b14fc0df6fd9b2acc9af147ea85000000000000000000000000000000000000000000000000000000000000000113e815e45b305e35af667feb1dc8776bd8640275c7d125bb5e9f3f464ea604220000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000021e19e0c9bab2400000000000000000000000000000000000000000000000000000000009184e72a000000000000000000000000000bce1ec3d9e5bd5960f55ca7f48673ef8f486cb6900000000000000000000000000000000000000000000000000000000000000007c1ecbe490eb193c45cc72391205f204c683ef40d48a962d051208ca01709ff60000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000006336349c00000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009184e72a0000000000000000000000000000000000000000000000000000000000000000041518ad8c4f4d9d6605fa485ca1b5eb04b120cba21f6f4b65cf45f75cb44c7362c4bcd52470d92fe5c61278d2b339731ad1e1b0791b5ec4879d80b72c5253638b51c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000aa"
  reverts_with: "0x6eca2e4b"
  says: "any account can send the signed purchase: a plain one is stopped by the signature check, not by who it is"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-dd181391, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified Kitaro World NFT pool (not a presale, as the old note said): buying and selling
    need a floor price signed by one oracle key fixed in the code (0x32da…2726), valid for 300 seconds; no function
    changes the key, and withdrawals need no signature. Re-rated from HIGH to INFORMATIONAL (PQ-17, migration notice):
    trading stops only if the key''s account takes real code; its current EIP-7702 delegation still recovers, and
    the recovery gets all remaining gas. It holds no NFTs or ETH and was last updated in October 2022. Action left
    empty: who holds the key is not established. The refuter agrees; no correction to the author''s draft.'
- who: "reader-18"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds on the node; the unmatched header lines are the card's open questions, which keep it a candidate. The bytecode checks show the signed price is verified against one oracle key constant in the code, with no setter or ERC-1271 path; that key holds an EIP-7702 delegation, which still recovers, so nothing breaks until its account takes real code: a migration notice (INFORMATIONAL, PQ-17)."
  claims: "499969893c8c9dcc1fabfb73b40b11fca0d38d0ef4e02c6cb976b14d7d9f5fe1"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: traders hold the key's signature and lose the trade; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "48a6be6556e3bd76078c57d967f377970eb56ef2b38e0d3b33d0c859872e41ed"
related: []
---

## What happens

This pool trades Kitaro World NFTs at a floor price that an oracle signs; a signed price counts for five minutes. The oracle key is fixed in the code. If its account takes real code, prices stop verifying and trading stops. Traders cannot make it vouch. The pool holds no NFTs and no ETH.

## Evidence

- The [contract's code](https://etherscan.io/address/0xdd18139134b1182b66ba1e7c70048f1d65682c4a#code) compares the recovered signer with one constant address and reverts on a mismatch.
- The [oracle key's account](https://etherscan.io/address/0x32da57e736e05f75aa4fae2e9be60fd904492726) holds an EIP-7702 delegation, not real code.

## Reviewer notes

### Mechanism

Not verified; read from the runtime bytecode. Selectors 0xca4ab560 and 0xe33b6d68 (the two trading functions) each make a call to this contract's own 0xa007a3f6 with the oracle message (uint256 id, bytes payload, uint256 timestamp, bytes signature). 0xa007a3f6 checks the message against a fixed id and a 300-second window, hashes it with the typehash of Message(bytes32 id,bytes payload,uint256 timestamp) and the eth_sign prefix, calls the ecrecover precompile with all gas, and compares the result with the constant 0x32da57e736e05f75aa4fae2e9be60fd904492726 (a PUSH32 in the code, an immutable). On a mismatch it reverts with error 0x6eca2e4b; on a match it checks the currency and a non-zero price and stores it in slot 4. The contract is not a proxy and has no function that sets the signer, so only a new deployment replaces the key. Amended text: traders send the key's signature and lose the trade when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a fixed gas amount: the precompile call forwards all gas (GAS then STATICCALL), so nothing breaks at activation by itself.
- Ruled out: an ERC-1271 or code-size branch for the oracle: the recovered address is only compared with the constant.
- Ruled out: the key already having real code: the oracle account holds an EIP-7702 delegation, which EIP-8151 still recovers.
- Ruled out: a signature held and checked later: a price message is valid for 300 seconds only, so no other party relies on an old one.
- Ruled out: a closed path: the pool is empty and was last updated on 2022-10-05 (lastUpdatedAt 1665012515), but its owner is an account with 150 transactions and anyone can call the trading functions again.

### Questions

- Who holds the oracle key 0x32da57e736e05f75aa4fae2e9be60fd904492726? Its message format matches the Reservoir oracle, but no check here shows it; the action stays empty until it is known.
- Which team runs this pool? The owner is 0x5756326dea5b548ba92a483169d88681a521a245; no verified source names a project.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
