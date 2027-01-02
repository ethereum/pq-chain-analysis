---
id: contract-5a6c3bcc-wallets-fixed-signers
format: 2
title: "User's wallet locks if its fixed enclave co-signer key takes real code"
status: confirmed
severity: CRITICAL
justification: "The owner's money would lock: every way to move it needs the enclave key, and nothing replaces that key."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-28
block: 26726400
contract:
  address: "0x5a6c3bcc79e1653c91a224b5de7640796592a290"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x5a6c3bcc79e1653c91a224b5de7640796592a290#code
  proxy_of:
  copies: 90
  family: 'ec3d3092516d904a0866847c925cdc71'
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Move the funds to a new wallet, signed by client and enclave, before the enclave key's account takes real code."
evidence_level: bytecode
checks:
- id: ec
  bytecode: '0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered with the precompile at address 1, given all remaining gas
  for:
  - what
- id: execute
  bytecode: '0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac'
  has: 5b600154600160e01b900460ff16156108bf57604051631beea92160e21b815260040160405180910390fd5b5f6108ce5f8b8b8b8b8b611005565b6003545f549192506108f6918391889188916001600160a01b039081169189918991166111b156
  says: execute requires the client-only flag off and checks the signatures against the client (slot 3) and the enclave
    (slot 0)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pair
  bytecode: '0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac'
  has: 5b836001600160a01b03166111c6888888611043565b6001600160a01b031614
  says: the first recovered signer must equal the first key passed (the client or the heir)
  for:
  - evidence-1
  - what
- id: heir
  bytecode: '0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac'
  has: 5b6001546001600160a01b0316610a5257604051633a20942760e21b815260040160405180910390fd5b5f610a6260018b8b8b8b8b611005565b6001545f54919250610a8a918391889188916001600160a01b039081169189918991166111b156
  says: the heir path checks the signatures against the heir (slot 1) and the enclave (slot 0)
  for:
  - justification
  - what
- id: rotate
  bytecode: '0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac'
  has: 5b6004545f610e32878361067c565b6003545f54919250610e5a918391899189916001600160a01b03908116918a918a91166111b156
  says: replacing the client key checks signatures of the client (slot 3) and the enclave (slot 0)
  for:
  - justification
  - what
- id: initwrite
  bytecode: '0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac'
  has: 5b600380546001600160a01b038088166001600160a01b0319928316179092555f80548784169216919091179055
  says: the initializer writes the client (slot 3) and the enclave (slot 0)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: initguard
  bytecode: '0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac'
  has: 5b6003546001600160a01b031615610b0a5760405162dc149f60e41b815260040160405180910390fd
  says: the initializer reverts with AlreadyInitialized once a client is set
  for:
  - evidence-1
  - what
- id: delayguard
  bytecode: '0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac'
  has: 5b600154600160a01b90046001600160401b03165f036107a05760405163736d06c360e11b815260040160405180910390fd
  says: the delayed client-only path reverts when the delay is 0
  for:
  - what
- id: modeguard
  bytecode: '0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac'
  has: 5b600154600160e01b900460ff16610982576040516339f79a0160e11b815260040160405180910390fd
  says: the client-only path reverts when the flag is off
  for:
  - what
- id: codesize
  code: '0x5a6c3bcc79e1653c91a224b5de7640796592a290'
  is: contract
  bytes: 52
  says: the wallet is a 52-byte forwarder
  for:
  - notes
- id: proxy
  bytecode: '0x5a6c3bcc79e1653c91a224b5de7640796592a290'
  has: 73ae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac5af4
  says: the wallet delegates every call to code at 0xae1b7dc3, an address fixed in its code
  for:
  - evidence-1
  - what
- id: reinit
  call: '0x5a6c3bcc79e1653c91a224b5de7640796592a290'
  data: '0xc8c149c300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x0dc149f0'
  says: 'the initializer of this wallet is closed: a new call reverts with AlreadyInitialized'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: enclave
  call: '0x5a6c3bcc79e1653c91a224b5de7640796592a290'
  fn: enclave()(address)
  is: '0x66a4a3339275846b3a27c6e4a925b5e91b5d548d'
  says: the enclave key of this wallet
  for:
  - evidence-2
  - notes
- id: enclave-code
  code: '0x66a4a3339275846b3a27c6e4a925b5e91b5d548d'
  is: empty
  says: the enclave key account has no code at the block
  for:
  - evidence-2
  - what
- id: enclave-nonce
  nonce: '0x66a4a3339275846b3a27c6e4a925b5e91b5d548d'
  is: 0
  says: the enclave key account has sent 0 transactions
  for:
  - notes
- id: client
  call: '0x5a6c3bcc79e1653c91a224b5de7640796592a290'
  fn: client()(address)
  is: '0x969117e66e933d7599a28b2a9a8c8a782074de65'
  says: the client key of this wallet
  for:
  - whose
  - notes
- id: heir-key
  call: '0x5a6c3bcc79e1653c91a224b5de7640796592a290'
  fn: heir()(address)
  is: '0x11bf2dc6a06d28f9dc6dd957529c1e6660106f93'
  says: the heir key of this wallet
  for:
  - notes
- id: delayoff
  call: '0x5a6c3bcc79e1653c91a224b5de7640796592a290'
  data: '0x9ae5be5a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the delay of the delayed client-only path is 0
  for:
  - evidence-2
  - justification
  - what
- id: modeoff
  call: '0x5a6c3bcc79e1653c91a224b5de7640796592a290'
  data: '0x9d414b87'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the client-only flag is off
  for:
  - evidence-2
  - justification
  - what
- id: open
  call: '0x5a6c3bcc79e1653c91a224b5de7640796592a290'
  data: '0x865cc004000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000006b49d20000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f60a0849aa1cc3429ee9888396a475b828a0724d2b697c83a29d0df3c3f8b6da3d4171cb2ad58b76542cc04d0875166079314902310b7faef12d67670c6d77001b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000412fb5de11a5316687f9db56f8509fae057ce35b89763d75ec8ead783c462b6bc8646bdb66bc438e3eb7ad52a38346767021517940dd81e33c86dc0e38e7c792231c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x5a6c3bcc79e1653c91a224b5de7640796592a290':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: '0x'
  says: "with test keys as client and enclave, a spend that both signed passes from a third account, so nothing checks who sends"
  for: [what, evidence-1, notes]
- id: enclave-needed
  call: '0x5a6c3bcc79e1653c91a224b5de7640796592a290'
  data: '0x865cc004000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000006b49d20000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f60a0849aa1cc3429ee9888396a475b828a0724d2b697c83a29d0df3c3f8b6da3d4171cb2ad58b76542cc04d0875166079314902310b7faef12d67670c6d77001b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f60a0849aa1cc3429ee9888396a475b828a0724d2b697c83a29d0df3c3f8b6da3d4171cb2ad58b76542cc04d0875166079314902310b7faef12d67670c6d77001b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x5a6c3bcc79e1653c91a224b5de7640796592a290':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: '0x05312688'
  says: "the same spend with the client's signature in place of the enclave's is refused (BadSig)"
  for: [what, evidence-1, justification]
- id: spends
  call: '0x5a6c3bcc79e1653c91a224b5de7640796592a290'
  fn: nonce()(uint256)
  is: 0
  says: 'the wallet has made 0 signed calls'
  for: [notes]
- id: no-gate
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d2378de27e2bea0b16209484ceae0110ca6ba303/enclave-wallets/README.md"
  says: "the shared code never reads who calls it, so any account can send a signed spend; what each of the 89 wallets showed"
  for: [notes, justification]
- id: vouch
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecrecover returns nothing for an account with real code unless that account's own code vouches in the same transaction"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2beb5-2054-7614-ad3f-c6f76f2acea5, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks re-read at its block: enclave key 0x66a4\u2026548d has no code, client-only/delay off, initializer closed, execute passes with test keys; unfixed third-party CRITICAL"
  claims: "5c60cae82fed5bd0981f761e8b53d95160df6dd4f87c3387ad9fe3d1d72c4f5f"
related:
- contract-d056f1d4-wallets-fixed-signers
---

## What happens

Every spend from this wallet, every change of its client key and every heir claim needs an ECDSA signature of one enclave key beside the client's or heir's. No function replaces that key. If its account takes real code, all fail, and the money is stuck unless the enclave's operator has it vouch.

## Evidence

- The [wallet code](https://etherscan.io/address/0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac#code) checks the client and enclave signatures of each spend and writes the enclave key only at setup.
- [This wallet](https://etherscan.io/address/0x5a6c3bcc79e1653c91a224b5de7640796592a290) has its client-only and time-delay paths off; its enclave key [0x66a4...548d](https://etherscan.io/address/0x66a4a3339275846b3a27c6e4a925b5e91b5d548d) has no code.

## Reviewer notes

### Mechanism

The 52-byte wallet delegates every call to fixed code at 0xae1b7dc3, the code of the card contract-d056f1d4-wallets-fixed-signers, so it cannot be upgraded. Storage: slot 0 enclave, slot 1 heir with a 64-bit delay and a client-only flag, slot 3 client. execute requires the flag off and recovers two signatures over one EIP-712 hash: the first must be the client, the second the enclave. The heir path needs heir and enclave; replacing the client needs client and enclave. The client-only path needs the flag on and the delayed one a non-zero delay; both are off here. Slots 0 and 1 are written only by the initializer, which reverts once a client is set. At the block the enclave key is 0x66a4a3339275846b3a27c6e4a925b5e91b5d548d (no code, nonce 0), the client 0x969117e66e933d7599a28b2a9a8c8a782074de65, the heir 0x11bf2dc6a06d28f9dc6dd957529c1e6660106f93. The money is the client's; only the enclave's own code can vouch, and the client's or a relayer's transaction does not run it: unfixed third-party. No update path: CRITICAL (#6072).

### Checks

- Who may send: anyone (checks `open`, `no-gate`). The code has no CALLER or ORIGIN opcode, so no gate limits a spend to the enclave's operator, and the owner can't make the enclave's account vouch: third-party (the census on #6072). The operator's account has sent every spend of these wallets so far.
- eth_getCode at block 26,726,400: 52 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,726,400: no answer
- Sourcify and Etherscan for 0x5a6c3bcc79e1653c91a224b5de7640796592a290: not verified
- value at block 26,726,400: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a fixed gas amount to the precompile: the recovery passes all remaining gas (the shared code, as on the card).
- Ruled out: a way out without the enclave: the client-only and delayed client-only paths are off here, and only the initializer, closed, writes the flag and the delay.
- Path: open. With test keys in slots 0 and 3, a spend signed by both passes at the block and one without the enclave's signature is refused with BadSig. The wallet has made 0 signed calls.

### History

- 2026-12-28: scaffolded by tools/new_finding.py at block 26726400.
- 2026-12-28: one of eight addresses with the code of contract-d056f1d4-wallets-fixed-signers left out of its copies' cards (#6072).
- 2026-12-28: shows that nothing checks the sender, and says what the operator could still do, in place of "for good" (#6072).
