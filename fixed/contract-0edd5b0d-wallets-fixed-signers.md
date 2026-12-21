---
id: contract-0edd5b0d-wallets-fixed-signers
format: 2
title: Multisig wallet locks once four of its five fixed signers take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until signers move their own accounts to real code; funds lock once four of the five
  have.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0edd5b0de0fe748be331186bf0aa878f47f601db'
  code: bytecode
  code_url: https://etherscan.io/address/0x0edd5b0de0fe748be331186bf0aa878f47f601db#code
  proxy_of: '0x0d424072d658e6abd92c36f8fc16fd6479ae15a0'
  copies: 1
  upgradeable: 'no'
value:
  usd: 978
  basis: held
activity: {}
impact: funds-locked
action: Keep two signers on plain or EIP-7702 accounts, or move the funds to a new wallet first; the signer set
  cannot change.
evidence_level: bytecode
checks:
- id: clone
  code: '0x0edd5b0de0fe748be331186bf0aa878f47f601db'
  is: contract
  bytes: 45
  says: the address is a 45-byte clone that runs the wallet code at 0x0d424072
  for:
  - evidence-2
- id: recover
  bytecode: '0x0d424072d658e6abd92c36f8fc16fd6479ae15a0'
  has: 60018682858560405160008152602001604052604051610e519493929190611e83565b6020604051602081039080840390855afa
  says: the wallet code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: need2
  bytecode: '0x0d424072d658e6abd92c36f8fc16fd6479ae15a0'
  has: 7369676e6174757265206e6565642032
  says: 'the code carries the revert text ''signature need 2'': a transfer takes exactly two signatures'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: distinct
  bytecode: '0x0d424072d658e6abd92c36f8fc16fd6479ae15a0'
  has: 7365636f6e645369676e65722073686f756c64206e6f7420626520657175616c
  says: the code checks that the second recovered signer differs from the first and from the sender (revert text
    'secondSigner should not be equal')
  for:
  - evidence-1
  - justification
  - what
- id: invalid-signer
  bytecode: '0x0d424072d658e6abd92c36f8fc16fd6479ae15a0'
  has: 496e76616c6964207369676e6572
  says: the code reverts with 'Invalid signer' when an address is not in the signer list
  for:
  - notes
- id: send-eth
  call: '0x0edd5b0de0fe748be331186bf0aa878f47f601db'
  data: '0xca34837b0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Non-signer in onlySigner method
  says: the transfer function with a call (selector 0xca34837b) refuses a sender that is not a signer
  for:
  - evidence-2
  - justification
  - what
- id: five
  bytecode: '0x0d424072d658e6abd92c36f8fc16fd6479ae15a0'
  has: '60058282905014610445'
  says: init compares the number of signers given with 5 (PUSH1 5, EQ) and reverts otherwise
  for:
  - action
  - justification
  - what
- id: initialized
  call: '0x0edd5b0de0fe748be331186bf0aa878f47f601db'
  fn: initialized()(bool)
  is: true
  says: this wallet was initialized
  for:
  - what
- id: init-closed
  call: '0x0edd5b0de0fe748be331186bf0aa878f47f601db'
  fn: init(address[])
  args:
  - - '0x1111111111111111111111111111111111111111'
    - '0x1111111111111111111111111111111111111111'
    - '0x1111111111111111111111111111111111111111'
    - '0x1111111111111111111111111111111111111111'
    - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Contract already initialized
  says: init cannot be run again, so the signer list cannot be set anew
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x0d424072d658e6abd92c36f8fc16fd6479ae15a0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector (0x1626ba7e)
  for:
  - evidence-1
  - what
- id: safe-mode-off
  call: '0x0edd5b0de0fe748be331186bf0aa878f47f601db'
  fn: safeMode()(bool)
  is: false
  says: 'safe mode is off: transfers to any address are open'
  for:
  - notes
- id: not-sender
  bytecode: '0x0d424072d658e6abd92c36f8fc16fd6479ae15a0'
  has: 746f206d73672e73656e646572
  says: a revert text requires the signers to differ from msg.sender
  for:
  - evidence-1
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0edd5b0de0fe748be331186bf0aa878f47f601db'
  is: '542000000000000000'
  says: the wallet's ETH balance at the block
  for:
  - what
- id: s1
  call: '0x0edd5b0de0fe748be331186bf0aa878f47f601db'
  fn: isSigner(address)(bool)
  args:
  - '0x3b85353aed81135474ae3d280fa8dddfa5d0069f'
  is: true
  says: 0x3b85353a is a signer of this wallet
  for:
  - what
- id: s1-code
  code: '0x3b85353aed81135474ae3d280fa8dddfa5d0069f'
  is: empty
  says: signer 0x3b85353a has no code at the block
  for:
  - what
- id: s2
  call: '0x0edd5b0de0fe748be331186bf0aa878f47f601db'
  fn: isSigner(address)(bool)
  args:
  - '0x520ba4843d56fa5b6692bcf44f3db50c319e0643'
  is: true
  says: 0x520ba484 is a signer of this wallet
  for:
  - what
- id: s2-code
  code: '0x520ba4843d56fa5b6692bcf44f3db50c319e0643'
  is: empty
  says: signer 0x520ba484 has no code at the block
  for:
  - what
- id: s3
  call: '0x0edd5b0de0fe748be331186bf0aa878f47f601db'
  fn: isSigner(address)(bool)
  args:
  - '0xad032fc20b9aa93ba92d2513197a7014cc9a118e'
  is: true
  says: 0xad032fc2 is a signer of this wallet
  for:
  - what
- id: s3-code
  code: '0xad032fc20b9aa93ba92d2513197a7014cc9a118e'
  is: empty
  says: signer 0xad032fc2 has no code at the block
  for:
  - what
- id: s4
  call: '0x0edd5b0de0fe748be331186bf0aa878f47f601db'
  fn: isSigner(address)(bool)
  args:
  - '0xda224f2ebc40c96340b26d0368844e8921d62c94'
  is: true
  says: 0xda224f2e is a signer of this wallet
  for:
  - what
- id: s4-code
  code: '0xda224f2ebc40c96340b26d0368844e8921d62c94'
  is: empty
  says: signer 0xda224f2e has no code at the block
  for:
  - what
- id: s5
  call: '0x0edd5b0de0fe748be331186bf0aa878f47f601db'
  fn: isSigner(address)(bool)
  args:
  - '0xecec161d6794312cc39ddac8fbdb9610a043b6e6'
  is: true
  says: 0xecec161d is a signer of this wallet
  for:
  - what
- id: s5-code
  code: '0xecec161d6794312cc39ddac8fbdb9610a043b6e6'
  is: empty
  says: signer 0xecec161d has no code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0edd5b0d, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: mandatory field left ''not established''; state whose money the wallet holds'
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Custodian wallet clone of 0x0d424072 with five fixed signers (one sends, two others sign); funds
    lock only once four signers have real code; nobody can change the signers. INFORMATIONAL PQ-17 notice, candidate,
    moved from fixed-signer to wallets-fixed-signers (superseding the ''kept'' line just above: the issue changed).
    The refuter''s only objection was that whose money it is stays not established, which a candidate card may leave
    open.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the five signers lose; a signer sends the transfer itself (check send-eth: a non-signer sender is refused) after calling the two co-signers' wallets, which vouch for the two signatures recovered with all gas (checks recover, need2, distinct, invalid-signer); safe mode is off, so the destination is any address the signers choose (check safe-mode-off)."
related: []
---

## What happens

It pays out when one of its five signers sends a transfer with ECDSA signatures of two others; it holds 0.542 ETH. A signer with real code can still send but no longer sign (an EIP-7702 delegation still signs); once four of the five have real code, the funds lock.

## Evidence

- [The wallet code](https://etherscan.io/address/0x0d424072d658e6abd92c36f8fc16fd6479ae15a0#code) recovers two ECDSA signatures, distinct from each other and the sender, and has no ERC-1271 path.
- [This wallet](https://etherscan.io/address/0x0edd5b0de0fe748be331186bf0aa878f47f601db#code) refuses a sender that is not a signer and refuses a second init.

## Reviewer notes

### Mechanism

EIP-1167 clone of unverified 0x0d424072 (judged from bytecode). The transfer function 0xca34837b (and the token transfer 0x72276991) requires isSigner(msg.sender), a plain storage lookup with no recovery, then a verifier that requires exactly two signatures ('signature need 2'), recovers each with the ecrecover precompile (all gas), requires each to be a listed signer and distinct from each other and from msg.sender. init(address[]) requires exactly five signers and refuses once initialized; no other function writes the signer mapping, and no ERC-1271 selector is present. Under EIP-8151 a signer with real code can still be the sender (its code makes the call), but cannot supply one of the two signatures. So the wallet works while at least two signers stay recoverable; once four of the five have real code it can no longer pay out.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a signer replacement: init is the only writer of the signer list and reverts 'Contract already initialized'.
- Ruled out: an ERC-1271 path for a signer with code: no isValidSignature selector in the code.
- Ruled out: a direct path without co-signatures: both transfer functions run the two-signature verifier.
- Ruled out: quantum forgery of the ECDSA signer keys: a separate first-study card on this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
