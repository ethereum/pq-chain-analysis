---
id: contract-6364f21c-wallets-fixed-signers
format: 2
title: Multisig wallet with fixed signers locks once too few can still sign
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until signers move their own accounts to real code; funds lock only once too few still
  sign.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6364f21c14aa790973386aa86af278ccf1f819f2'
  code: bytecode
  code_url: https://etherscan.io/address/0x6364f21c14aa790973386aa86af278ccf1f819f2#code
  proxy_of: '0x0d424072d658e6abd92c36f8fc16fd6479ae15a0'
  copies: 1
  upgradeable: 'no'
value:
  usd: 36
  basis: held
activity: {}
impact: funds-locked
action: Keep two signers on plain or EIP-7702 accounts, or move the funds to a new wallet first; the signer set
  cannot change.
evidence_level: bytecode
checks:
- id: clone
  code: '0x6364f21c14aa790973386aa86af278ccf1f819f2'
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
  call: '0x6364f21c14aa790973386aa86af278ccf1f819f2'
  data: '0xca34837b0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Non-signer in onlySigner method
  says: the transfer function with a call (selector 0xca34837b) refuses a sender that is not a signer
  for:
  - evidence-2
  - justification
  - what
- id: send-call
  bytecode: '0x0d424072d658e6abd92c36f8fc16fd6479ae15a0'
  has: 60008973ffffffffffffffffffffffffffffffffffffffff1689898960405161066892919061173b565b60006040518083038185875af1
  says: 'the ETH send pays the address the call names with all remaining gas (GAS before the CALL), a general call'
  for:
  - what
- id: no-stipend
  bytecode: '0x0d424072d658e6abd92c36f8fc16fd6479ae15a0'
  has: 6108fc
  absent: true
  says: 'the implementation holds no PUSH2 0x08fc, the 2,300-gas transfer stipend'
  for:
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
  call: '0x6364f21c14aa790973386aa86af278ccf1f819f2'
  fn: initialized()(bool)
  is: true
  says: this wallet was initialized
  for:
  - what
- id: init-closed
  call: '0x6364f21c14aa790973386aa86af278ccf1f819f2'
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
  call: '0x6364f21c14aa790973386aa86af278ccf1f819f2'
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
  - '0x6364f21c14aa790973386aa86af278ccf1f819f2'
  is: '20000000000000000'
  says: the wallet's ETH balance at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6364f21c-3, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Multisig wallet with fixed signers locks once too few can still sign. It pays out when one of its
    five signers sends a transfer with ECDSA signatures of two others; it holds 0.02 ETH. A signer with real code
    can still send but no longer sign (an EIP-7702 delegation still signs); once fewer than two signers besides
    the sender can sign, the funds lock. Keep two signers on plain or EIP-7702 accounts, or move the funds to a
    new wallet first; the signer set INFORMATIONAL PQ-17 (candidate), moved from the old unrated entry. Refuter
    agreed.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: a signer still submits the payout (the caller check is a plain storage lookup) and calls the two signing signers'' wallets first in the same transaction, whose code vouches for their signatures; the sends make general calls, so nothing else locks'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: I checked the move's three elements against the re-run checks. Who submits: a signer - the send-eth probe reverts 'Non-signer in onlySigner method' and the caller gate is a plain storage lookup with no recovery, so a migrated signer's account can still send. Whose wallet vouches: the two signing signers' accounts, called first in the same transaction - exactly PQ-17's fixed-by-vouch case ('a wallet with a fixed list of owners stays usable by owners that migrated, once their wallets vouch and whoever sends the transaction calls them first'). Nothing else locks: the ETH send is a general CALL with all remaining gas to a caller-named recipient (send-call) and no 2,300 stipend (no-stipend). The signer set is provably fixed (init-closed), and the other filed card for this address is the PQ-12 forgery issue, not a duplicate."
  claims: "2c1dfd5c9379f221249a78253641ecd02db1cf585676ef2dd5d2901593ebf9fd"
related: []
---

## What happens

It pays out when one of its five signers sends a transfer with ECDSA signatures of two others; it holds 0.02 ETH. A signer with real code can still send but no longer sign (an EIP-7702 delegation still signs); once fewer than two signers besides the sender can sign, the funds lock.

## Evidence

- [The wallet code](https://etherscan.io/address/0x0d424072d658e6abd92c36f8fc16fd6479ae15a0#code) recovers two ECDSA signatures, distinct from each other and the sender, and has no ERC-1271 path.
- [This wallet](https://etherscan.io/address/0x6364f21c14aa790973386aa86af278ccf1f819f2#code) refuses a sender that is not a signer and refuses a second init.

## Reviewer notes

### Mechanism

EIP-1167 clone of unverified 0x0d424072 (judged from bytecode). The transfer function 0xca34837b (and the token transfer 0x72276991) requires isSigner(msg.sender), a plain storage lookup with no recovery, then a verifier that requires exactly two signatures ('signature need 2'), recovers each with the ecrecover precompile (all gas), requires each to be a listed signer and distinct from each other and from msg.sender. init(address[]) requires exactly five signers and refuses once initialized; no other function writes the signer mapping, and no ERC-1271 selector is present. Under EIP-8151 a signer with real code can still be the sender (its code makes the call), but cannot supply one of the two signatures. So the wallet works while at least two signers stay recoverable; once four of the five have real code it can no longer pay out.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a signer replacement: init is the only writer of the signer list and reverts 'Contract already initialized'.
- Ruled out: an ERC-1271 path for a signer with code: no isValidSignature selector in the code.
- Ruled out: a direct path without co-signatures: both transfer functions run the two-signature verifier.
- Ruled out: quantum forgery of the ECDSA signer keys: a separate first-study card on this address.

### Questions

- Which five signers init stored (the setup transaction's arguments), and whether any has real code: the signer list is a mapping that the chain cannot enumerate.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
