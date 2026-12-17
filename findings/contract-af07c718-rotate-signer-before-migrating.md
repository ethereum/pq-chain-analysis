---
id: contract-af07c718-rotate-signer-before-migrating
format: 2
title: Marketplace stops minting and matching if its service signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the service signer moves to real code, and the admin can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaf07c718057c6dbeaee7907396615b4616331e67'
  code: bytecode
  code_url: https://etherscan.io/address/0xaf07c718057c6dbeaee7907396615b4616331e67#code
  proxy_of: '0x20051c667548894db48d953c27c297c02cfffb3e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4f7fe967656242171b4e0a11be85c48c040c819b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the service signer with updateServiceAddress, using an account without code, before moving its account
  to real code.
evidence_level: bytecode
checks:
- id: svc
  call: '0xaf07c718057c6dbeaee7907396615b4616331e67'
  fn: serviceAddress()(address)
  is: '0xa6f74e4c196ddc73f4813f6951d2dace3ac0091c'
  says: the stored service signer at the block
  for:
  - what
- id: svc-eoa
  code: '0xa6f74e4c196ddc73f4813f6951d2dace3ac0091c'
  is: empty
  says: the service signer is an account without code at the block
  for:
  - notes
- id: ecdsa
  bytecode: '0x20051c667548894db48d953c27c297c02cfffb3e'
  has: '0x45434453413a20696e76616c6964207369676e6174757265'
  says: the code carries the ECDSA recovery library and its error text
  for:
  - evidence-1
  - what
- id: mint-cmp
  bytecode: '0x20051c667548894db48d953c27c297c02cfffb3e'
  has: '0x6101f85491935091506001600160a01b038083169116148015610852575061083d6040850160208601613cc4565b6001600160a01b0316826001600160a01b0316145b61089e5760405162461bcd60e51b815260206004820152601d60248201527f536169746146616e673a20696e76616c6964207369676e617475726573000000'
  says: the voucher check loads the stored service signer and reverts with invalid signatures on a mismatch
  for:
  - evidence-1
  - justification
  - what
- id: ord-cmp
  bytecode: '0x20051c667548894db48d953c27c297c02cfffb3e'
  has: '0x6101f8546001600160a01b0316610d28876125e5565b6001600160a01b0316148015610d6257506101f8546001600160a01b0316610d57610100890160e08a01613cc4565b6001600160a01b0316145b610db85760405162461bcd60e51b815260206004820152602160248201527f536169746146616e673a20756e6b6e6f776e2073657276696365207369676e65'
  says: the order check compares a recovered signer with the stored service signer and reverts as unknown service
    signer
  for:
  - evidence-1
  - justification
  - what
- id: mint-rev
  call: '0xaf07c718057c6dbeaee7907396615b4616331e67'
  data: '0x5436fbd60000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000014791697260e4c9a71f18484c9f997b308e593250000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000041e1a48a34de894de3d77ec2fd09f2f6d338be9df3d642b1deec1f3640e93aa1662f68a4b5e192c45b920e2dffc569365bdc082b9a8dc3ce8572829445453153c51b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e1a48a34de894de3d77ec2fd09f2f6d338be9df3d642b1deec1f3640e93aa1662f68a4b5e192c45b920e2dffc569365bdc082b9a8dc3ce8572829445453153c51b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x14791697260e4c9a71f18484c9f997b308e59325'
  reverts_with: 'SaitaFang: invalid signatures'
  says: mintByVoucher with signatures from a stranger key is refused
  for:
  - what
- id: no1271
  selector: '0x20051c667548894db48d953c27c297c02cfffb3e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no final ERC-1271 selector in the code
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0x20051c667548894db48d953c27c297c02cfffb3e'
  has: '0x20c13b0b'
  absent: true
  says: no legacy ERC-1271 selector in the code
  for:
  - evidence-1
  - what
- id: rotate-code
  bytecode: '0x20051c667548894db48d953c27c297c02cfffb3e'
  has: '0x3b156106c55760405162461bcd60e51b8152602060048201526024808201527f536169746146616e673a20636f6e74726163742063616e6e6f7420626520736960448201526333b732b960e11b6064820152608401610540565b6101f880546001600160a01b0319166001600160a01b038316908117909155'
  says: updateServiceAddress refuses an address with code and writes the new signer to the stored slot
  for:
  - action
- id: rotate-ok
  call: '0xaf07c718057c6dbeaee7907396615b4616331e67'
  data: '0x3760911b0000000000000000000000001111111111111111111111111111111111111111'
  from: '0xf6802bad8060218748e65d6214d0106b11ffeb1c'
  is: 0x
  says: the admin can set a new service signer without code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-code-rev
  call: '0xaf07c718057c6dbeaee7907396615b4616331e67'
  data: '0x3760911b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11'
  from: '0xf6802bad8060218748e65d6214d0106b11ffeb1c'
  reverts_with: 'SaitaFang: contract cannot be signer'
  says: a new service signer with code is refused
  for:
  - action
  - evidence-2
- id: rotate-other
  call: '0xaf07c718057c6dbeaee7907396615b4616331e67'
  data: '0x3760911b0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x245329c6000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  says: a caller without the admin role is refused
  for:
  - evidence-2
- id: admin
  call: '0xaf07c718057c6dbeaee7907396615b4616331e67'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xf6802bad8060218748e65d6214d0106b11ffeb1c'
  says: the holder of the default admin role
  for:
  - evidence-2
  - what
- id: admin-count
  call: '0xaf07c718057c6dbeaee7907396615b4616331e67'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: one account holds the default admin role
  for:
  - notes
- id: paused
  call: '0xaf07c718057c6dbeaee7907396615b4616331e67'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-af07c718, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SaitaFang marketplace proxy (unverified implementation 0x20051c66, added): mintByVoucher and order
    matching need an ECDSA signature of the stored service signer (no code), no ERC-1271; the one default admin
    (no code) can replace it with updateServiceAddress (simulated call succeeds). Migration notice, PQ-17, INFORMATIONAL,
    candidate on bytecode evidence. Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint-cmp/ord-cmp bytecode compare slot 0x1f8 signer with no ERC-1271 selector; rotate-ok/-code-rev/-other show the sole admin's setter works; paused() false, so path is live"
  claims: "927953b47967f808c3e473f67bc5e81809054b69bd5f4e8b3b927452fa156ca8"
related: []
---

## What happens

This marketplace mints by voucher and matches orders when an ECDSA signature recovers to its stored service signer. If that signer's account takes real code, both stop until the admin sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x20051c667548894db48d953c27c297c02cfffb3e#code) checks voucher and order signatures by ECDSA against the stored service signer, with no ERC-1271 path.
- The [admin](https://etherscan.io/address/0xf6802bad8060218748e65d6214d0106b11ffeb1c) can replace the service signer with updateServiceAddress, by an account without code.

## Reviewer notes

### Mechanism

The proxy runs unverified code whose revert texts name SaitaFang. mintByVoucher recovers two ECDSA signatures over an EIP-712 voucher (type name SAITAFANG_VOUCHER) and requires the first to equal the service signer in storage slot 0x1f8 and the second to equal the address named in the voucher; otherwise it reverts with invalid signatures. The two order-matching functions recover the maker's signature (invalid maker order signature) and require a recovered service signature to equal slot 0x1f8 and the signer named in the order (unknown service signer). updateServiceAddress (selector 0x3760911b) is gated by the default admin role, refuses a new signer with code (EXTCODESIZE check, contract cannot be signer) and writes slot 0x1f8. A signer that later gets an EIP-7702 delegation still recovers under EIP-8151, but the setter would refuse such an account as a new key, so the replacement must be a plain account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither the final (0x1626ba7e) nor the legacy (0x20c13b0b) selector is in the code.
- Ruled out: a closed path: paused() is false at the block, and the admin (one member of the default admin role, nonce 0, presumed live) can call the setter, as a simulated call shows.
- Ruled out: a rated issue under EIP-8151 alone: the recovery goes through the ECDSA library with all gas forwarded (STATICCALL with GAS), not a fixed amount.
- Ruled out: maker orders: the maker's own ECDSA signature is also recovered; a maker whose account takes real code loses that signed path, which is a separate user notice, not folded into this one.
- Ruled out: copies: the runs table lists this proxy as the only runner of implementation 0x20051c66; the implementation's own row is separate.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
