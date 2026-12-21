---
id: contract-ac12a532-rotate-signer-before-migrating
format: 2
title: Fills co-signed by one allocator revert if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an allocator moves to real code; two other allocators are set and the default admin
  can unset it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xac12a5324cd7514b72cb10b95b3877bd570a75c0'
  code: decompiled
  code_url: code/0x73c0c40467d124294c61d1b812a3e9625c02035b6033bdebaff4c50a6284d59f.sol
  proxy_of: '0x96209d3267267ad9982c3ba1fcc5dec4cc76eb6c'
  copies: 2
  family: a223192ad4ba42225ed72de3623c6829
  upgradeable: 'yes'
  admin: '0x0847a91f2f0da27e5d1acccfbc08501c75e30414'
value:
  usd: 115
  basis: held
activity:
  txs_90d: 1216
impact: liveness
action: Unset allocator 0x08e8…756e with the default admin's setter, and co-sign with another allocator, before
  that account moves to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xac12a5324cd7514b72cb10b95b3877bd570a75c0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000096209d3267267ad9982c3ba1fcc5dec4cc76eb6c'
  says: the proxy runs implementation 0x9620…eb6c
  for:
  - evidence-1
- id: rec
  bytecode: '0x96209d3267267ad9982c3ba1fcc5dec4cc76eb6c'
  has: 60015afa1561094857
  says: the code's one ecrecover call (STATICCALL to address 1), reverting on failure
  for:
  - evidence-1
  - what
- id: user
  bytecode: '0x96209d3267267ad9982c3ba1fcc5dec4cc76eb6c'
  has: 5b91826125cb565b92602085019361055761054b86611bc7565b6001600160a01b031690565b6001600160a01b039091160361096857
  says: the first recovered signer must equal the user named in the order
  for:
  - what
- id: alloc
  bytecode: '0x96209d3267267ad9982c3ba1fcc5dec4cc76eb6c'
  has: 61057190826125cb565b6001600160a01b0381165f90815260026020526040902061059590610516906104c9565b61094d57
  says: the second recovered signer must be marked as an allocator (mapping slot 2), else the fill reverts
  for:
  - evidence-1
  - justification
  - what
- id: acct
  bytecode: '0x96209d3267267ad9982c3ba1fcc5dec4cc76eb6c'
  has: 604051636b1d17a960e01b81526060830135600482018190526001600160a01b03861660248301529491602090829060449082905afa
  says: the third recovered signer is checked by the registry for the order's account
  for:
  - what
- id: setter
  bytecode: '0x96209d3267267ad9982c3ba1fcc5dec4cc76eb6c'
  has: 60207f967f8409be6c7b9a8e4d93256583966b39c10d7c474ca73f287536f639346fa291835f52600282526116a88160405f209060ff80198354169115151617905556
  says: the allocator setter writes the allocator flag in mapping slot 2 and emits AllocatorUpdated
  for:
  - action
  - justification
  - what
- id: is-alloc
  call: '0xac12a5324cd7514b72cb10b95b3877bd570a75c0'
  data: '0x4dedf20e00000000000000000000000008e8992c9145d018d741a496af878030dce1756e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x08e8…756e is an allocator at the block
  for:
  - action
  - justification
  - what
- id: alloc-code
  code: '0x08e8992c9145d018d741a496af878030dce1756e'
  is: empty
  says: the allocator's account has no code at the block
  for:
  - notes
- id: setter-admin
  call: '0xac12a5324cd7514b72cb10b95b3877bd570a75c0'
  data: '0x96c15d0900000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  is: 0x
  says: the default admin 0xa07a…70bb can set a new allocator
  for:
  - action
  - justification
  - what
- id: setter-off
  call: '0xac12a5324cd7514b72cb10b95b3877bd570a75c0'
  data: '0x96c15d0900000000000000000000000008e8992c9145d018d741a496af878030dce1756e0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  is: 0x
  says: the default admin can unset allocator 0x08e8…756e
  for:
  - action
- id: setter-other
  call: '0xac12a5324cd7514b72cb10b95b3877bd570a75c0'
  data: '0x96c15d0900000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xe2517d3f00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000'
  says: any other caller is refused for lacking the default admin role
  for:
  - notes
- id: admin-role
  call: '0xac12a5324cd7514b72cb10b95b3877bd570a75c0'
  data: '0x91d148540000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0xa07a…70bb holds the default admin role
  for:
  - action
  - justification
  - what
- id: admin-code
  code: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  is: empty
  says: the default admin is an account without code
  for:
  - what
- id: admin-nonce
  nonce: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  is: 60
  says: the default admin has sent 60 transactions
  for:
  - notes
- id: fill-tx
  tx: '0x46298288316d9ed317a3de5a424e216a11fffaa95a8bec001c6c11091c06711f'
  to: '0xac12a5324cd7514b72cb10b95b3877bd570a75c0'
  ok: true
  says: a real fill sent to this proxy succeeded
  for:
  - evidence-2
  - what
- id: debit-before
  call: '0xac12a5324cd7514b72cb10b95b3877bd570a75c0'
  data: '0x9dedff1fdbfe1f608463b16ea09894123484606ea7ee1898a5e52222b1f450fc1de01f19'
  is: '0x0000000000000000000000000000000000000000000000000168c00af5b0ffbe'
  at: 26397568
  says: the filler account's deposit before the fill
  for:
  - evidence-2
  - what
- id: debit-after
  call: '0xac12a5324cd7514b72cb10b95b3877bd570a75c0'
  data: '0x9dedff1fdbfe1f608463b16ea09894123484606ea7ee1898a5e52222b1f450fc1de01f19'
  is: '0x0000000000000000000000000000000000000000000000000163732a2120d86e'
  at: 26397569
  says: after the fill the deposit is 0.0015 ETH lower, the order's amount
  for:
  - evidence-2
  - what
- id: fill-logs
  logs: '0xac12a5324cd7514b72cb10b95b3877bd570a75c0'
  topic: '0x94ec18109d96490b5078145e1fd3093a1a70f7bc23dd12bb85f156e18e447a4f'
  from: 26437000
  to: 26438999
  min: 1
  says: fills were made in the 2,000 blocks before the block
  for:
  - what
- id: last-tx
  tx: '0x5e7e83aa64736616221c6bba5424756933bfff69e3a9e912799fa5a1af17c4bb'
  to: '0xac12a5324cd7514b72cb10b95b3877bd570a75c0'
  ok: true
  says: the last fill found before the block, at block 26,438,839
  for:
  - what
- id: paused
  call: '0xac12a5324cd7514b72cb10b95b3877bd570a75c0'
  data: '0x5c975abb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the contract is not paused
  for:
  - notes
- id: is-alloc-862c
  call: '0xac12a5324cd7514b72cb10b95b3877bd570a75c0'
  data: '0x4dedf20e000000000000000000000000862c1a8b866f11e0d19a47660f3f1dff734e8238'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x862c...8238 is also an allocator at the block
  for:
  - what
- id: is-alloc-9af8
  call: '0xac12a5324cd7514b72cb10b95b3877bd570a75c0'
  data: '0x4dedf20e0000000000000000000000009af8efd0f942bc8c1f3e38157faf34ef665fb433'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x9af8...b433 is also an allocator at the block
  for:
  - what
- id: code-862c
  code: '0x862c1a8b866f11e0d19a47660f3f1dff734e8238'
  is: empty
  says: allocator 0x862c has no code
  for:
  - what
- id: code-9af8
  code: '0x9af8efd0f942bc8c1f3e38157faf34ef665fb433'
  is: empty
  says: allocator 0x9af8 has no code
  for:
  - what
- id: alloc-added
  logs: '0xac12a5324cd7514b72cb10b95b3877bd570a75c0'
  topic: '0x967f8409be6c7b9a8e4d93256583966b39c10d7c474ca73f287536f639346fa2'
  from: 26304385
  to: 26304391
  count: 2
  says: AllocatorUpdated was emitted twice, setting 0x862c and 0x9af8 as allocators
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ac12a532, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: three allocators are set at the block (0x08e8...756e, 0x862c...8238 and 0x9af8...b433,
    all without code), so a migrated 0x08e8 does not stop fills until the admin acts. Say instead: ''If allocator
    0x08e8...756e takes real code, fills it co-signs revert; allocators 0x862c...8238 and 0x9af8...b433 can still
    co-sign, and the default admin, an account without code, can unset it.''; title: fills do not stop. Use e.g.
    ''Fills co-signed by one allocator revert if its account takes real code''.; jus (the card was edited after
    this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified fill contract: each fill moves a filler''s ETH deposit and needs three ECDSA signatures
    (user, a stored allocator, the filler key); no unsigned recorded fill, so not the automation ruling. Allocator
    0x08e8 co-signed 472 of 474 fills; two more allocators 0x862c and 0x9af8 are set and plain; the default admin
    can unset. LOW -> INFORMATIONAL PQ-17, liveness, candidate. Refuter''s other-allocators fixes (title, justification,
    what-2, action) applied by the reader with its checks; resubmitted ACCEPTED.'
related: []
---

## What happens

Each order fill moves ETH out of a filler's deposit and needs three ECDSA signatures, one from a stored allocator; the last fill found came minutes before the block. If allocator 0x08e8…756e takes real code, fills it co-signs revert; allocators 0x862c…8238 and 0x9af8…b433 can still co-sign.

## Evidence

- [The implementation](https://etherscan.io/address/0x96209d3267267ad9982c3ba1fcc5dec4cc76eb6c#code) recovers a fill's second signature and reverts unless the signer is marked as an allocator.
- [A fill](https://etherscan.io/tx/0x46298288316d9ed317a3de5a424e216a11fffaa95a8bec001c6c11091c06711f) took about 0.0015 ETH, the order's amount, from a filler's deposit.

## Reviewer notes

### Mechanism

Unverified EIP-1967 proxy over 0x96209d32 (ProxyAdmin 0x0847a91f); read from a disassembly, decompile as a lead. Fill 0x04cf862f takes an order (id, user, recipient, bytes32 account, amount, token, amount out, deadline, domain) and three 64-byte (r,vs) signatures. Recovery wrapper 0x25cb (OpenZeppelin tryRecover at 0x36e6, ecrecover at 0x3736) is called three times: at 0x535 the signer must equal the order's user (else 0x0968); at 0x56d it must be marked in mapping slot 2, isAllocator (else 0x094d); at 0x5a0 registry 0x4e3ee0c7 (slot 1) is asked 0x6b1d17a9(account, signer) (else 0x08f9). The fill then debits the account's deposit (mapping slot 4) by the amount and sends the ETH out. 0x96c15d09 (AllocatorUpdated) writes mapping slot 2 and is gated to DEFAULT_ADMIN_ROLE (revert 0xe2517d3f with role 0); 0xa07ae4bd holds it (no code, nonce 60). Allocator 0x08e8 has no code and nonce 0; isAllocator is false for the other recovered keys e162 and 228b. In the two weeks before the block 474 fills from 20 senders all recovered three signatures; last at block 26,438,839.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path: the allocator check reads only the recovered address against the mapping.
- Ruled out: A gas row: all 474 fills in the two weeks before the block set limits at least 184,720 above the gas they used (three recoveries each); the replay under EIP-8151 passes.
- Ruled out: Other signatures in the same fill: the order's user (compared with the user named in the call) and the filler account's key (asked of registry 0x4e3ee0c7) are separate checks, not this notice; the family's replay fails when the user's account has code.
- Ruled out: whose: the contract's 0.0636 ETH is one bytes32 account's deposit; who holds that account is not established (no deposit in the two weeks before the block).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-05: reviewed again and rewritten from checks that were re-run.
