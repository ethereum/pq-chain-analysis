---
id: contract-d871c03d-wallet-owner-keys
format: 2
title: 'Wallet with eight fixed ECDSA signers: forging four of their keys moves its ETH'
status: candidate
severity: CRITICAL
justification: Four of eight forged signer keys take everything; nothing changes the signers, and the money isn't shown as theirs.
category: quantum-exposure
pattern: PQ-12
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e'
  code: bytecode
  code_url: https://etherscan.io/address/0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e#code
  copies: 2
  family: c8330e19b6b243e08158ce45883a5cfb
  upgradeable: 'no'
value:
  usd: 36271805
  whose: users
  basis: held
activity:
  txs_90d: 9
impact: funds-loss
action: Have four signers move the funds to a wallet whose signers can be replaced by post-quantum ones, then stop
  using this one.
evidence_level: bytecode
checks:
- id: signers
  call: '0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e'
  fn: getSigners()(address[])
  is:
  - '0xba912a89eaf5badedeefb5d0142b9a4e0ce4d72f'
  - '0xc6108297b1f8e48afcd1bf72f3ca90e278097617'
  - '0x9d526d948f3ccd4af716485cc2806d5062466e61'
  - '0x5032281fee2bbf5c1422f75cd726135aff468f23'
  - '0x28b8221798bc0db33555cfc6c31aa7c3ee5a698c'
  - '0x031fbe1a0e4dc88e1bf797355293fb217d0ff111'
  - '0x14da72f479481e9548078800623884ce45436ed9'
  - '0x3a4f9ec5748f095792489a65c5ddd33a3c141c18'
  says: the wallet's stored signer list has eight addresses
  for:
  - action
  - evidence-3
  - justification
  - what
- id: n-signers
  storage: '0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e'
  slot: 1
  is: 8
  says: the signer array at slot 1 has eight entries
  for:
  - what
- id: threshold
  call: '0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e'
  fn: THRESHOLD()(uint256)
  is: 4
  says: the threshold is four
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dispatch
  bytecode: '0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e'
  has: 60806040526004361061007e575f3560e01c8063785ffb371161004d578063785ffb371461018b57806392e2d31b146101b557806394cf795e146101dd578063f54b5f6a14610207576100d3565b80631fcf5799146100d7578063248876ef146100ff5780633bb4d99e146101275780635d00bb121461014f576100d3565b366100d3573373ffffffffffffffffffffffffffffffffffffffff167fe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c346040516100c99190612207565b60405180910390a2005b5f5ffd
  says: the dispatcher has exactly eight selectors; empty calldata logs a deposit, anything else reverts
  for:
  - evidence-2
  - justification
  - what
- id: exact
  bytecode: '0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e'
  has: 7f000000000000000000000000000000000000000000000000000000000000000460ff168282905014
  says: the transfer requires the number of signatures to equal the immutable threshold 4
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e'
  has: 5b5f6001888888886040515f81526020016040526040516121679493929190613de6565b6020604051602081039080840390855afa
  says: each signature is recovered by a STATICCALL to precompile 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: recmsg
  bytecode: '0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e'
  has: 436f756c64206e6f74207265636f766572207369676e657220666f7220736967
  says: revert text 'Could not recover signer for signature at index'
  for:
  - what
- id: match
  bytecode: '0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e'
  has: 5b6001805490508160ff161015611177578273ffffffffffffffffffffffffffffffffffffffff1660018260ff1681548110611089576110886127d4565b5b905f5260205f20015f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff160361116457
  says: the recovered address is compared with each entry of the signer array at slot 1
  for:
  - evidence-1
  - justification
  - what
- id: matchmsg
  bytecode: '0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e'
  has: 20776173206e6f742076616c6964
  says: 'revert text '' was not valid'': a recovered address not in the list reverts'
  for:
  - what
- id: twice
  bytecode: '0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e'
  has: 207369676e6564207477696365
  says: 'revert text '' signed twice'': the same signer cannot count twice'
  for:
  - evidence-1
  - what
- id: authcaller
  bytecode: '0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e'
  has: 5b5f5f90505f5f90505b6003805490508160ff161015610f4c573373ffffffffffffffffffffffffffffffffffffffff16
  says: the one caller comparison walks the authority array at slot 3, not the signer list
  for:
  - evidence-2
  - what
- id: no1271
  bytecode: '0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature(bytes32,bytes) selector is not in the code
  for:
  - evidence-1
  - what
- id: no1271old
  bytecode: '0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature(bytes,bytes) selector is not in the code
  for:
  - evidence-1
  - what
- id: addw
  bytecode: '0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e'
  has: '60038590806001815401808255'
  says: adding an authority pushes onto the array at slot 3, not the signer list
  for:
  - evidence-2
  - justification
  - what
- id: remw
  bytecode: '0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e'
  has: 5b6003600160038054
  says: removing an authority works on the array at slot 3, not the signer list
  for:
  - evidence-2
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e'
  is: '20100010900000000000000'
  says: the wallet holds 20,100.0109 ETH
  for:
  - what
- id: dep
  tx: '0xff50847b47ba7dd7e8996a6a0c79583047673e17c931bb3b3d643ae37c7263d9'
  to: '0x3262f13a39efaca789ae58390441c9ed76bc658a'
  ok: true
  says: a multisig transaction in block 26,385,048 whose execution sent 10,000 ETH to this wallet
  for:
  - notes
- id: sig1
  code: '0xba912a89eaf5badedeefb5d0142b9a4e0ce4d72f'
  is: empty
  says: signer 1 has no code
  for:
  - evidence-3
- id: nn1
  nonce: '0xba912a89eaf5badedeefb5d0142b9a4e0ce4d72f'
  is: 0
  says: signer 1 has sent no transaction
  for:
  - evidence-3
- id: sig2
  code: '0xc6108297b1f8e48afcd1bf72f3ca90e278097617'
  is: empty
  says: signer 2 has no code
  for:
  - evidence-3
- id: nn2
  nonce: '0xc6108297b1f8e48afcd1bf72f3ca90e278097617'
  is: 0
  says: signer 2 has sent no transaction
  for:
  - evidence-3
- id: sig3
  code: '0x9d526d948f3ccd4af716485cc2806d5062466e61'
  is: empty
  says: signer 3 has no code
  for:
  - evidence-3
- id: nn3
  nonce: '0x9d526d948f3ccd4af716485cc2806d5062466e61'
  is: 0
  says: signer 3 has sent no transaction
  for:
  - evidence-3
- id: sig4
  code: '0x5032281fee2bbf5c1422f75cd726135aff468f23'
  is: empty
  says: signer 4 has no code
  for:
  - evidence-3
- id: nn4
  nonce: '0x5032281fee2bbf5c1422f75cd726135aff468f23'
  is: 0
  says: signer 4 has sent no transaction
  for:
  - evidence-3
- id: sig5
  code: '0x28b8221798bc0db33555cfc6c31aa7c3ee5a698c'
  is: empty
  says: signer 5 has no code
  for:
  - evidence-3
- id: nn5
  nonce: '0x28b8221798bc0db33555cfc6c31aa7c3ee5a698c'
  is: 0
  says: signer 5 has sent no transaction
  for:
  - evidence-3
- id: sig6
  code: '0x031fbe1a0e4dc88e1bf797355293fb217d0ff111'
  is: empty
  says: signer 6 has no code
  for:
  - evidence-3
- id: nn6
  nonce: '0x031fbe1a0e4dc88e1bf797355293fb217d0ff111'
  is: 0
  says: signer 6 has sent no transaction
  for:
  - evidence-3
- id: sig7
  code: '0x14da72f479481e9548078800623884ce45436ed9'
  is: empty
  says: signer 7 has no code
  for:
  - evidence-3
- id: nn7
  nonce: '0x14da72f479481e9548078800623884ce45436ed9'
  is: 0
  says: signer 7 has sent no transaction
  for:
  - evidence-3
- id: sig8
  code: '0x3a4f9ec5748f095792489a65c5ddd33a3c141c18'
  is: empty
  says: signer 8 has no code
  for:
  - evidence-3
- id: nn8
  nonce: '0x3a4f9ec5748f095792489a65c5ddd33a3c141c18'
  is: 0
  says: signer 8 has sent no transaction
  for:
  - evidence-3
- id: deposit-1
  logs: "0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e"
  topic: "0xe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c"
  topics: ["0x0000000000000000000000003262f13a39efaca789ae58390441c9ed76bc658a"]
  from: 26291338
  to: 26291338
  count: 1
  says: "0x3262f13a paid 100 ETH into this wallet"
  for: [whose, notes]
- id: deposit-2
  logs: "0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e"
  topic: "0xe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c"
  topics: ["0x0000000000000000000000003262f13a39efaca789ae58390441c9ed76bc658a"]
  from: 26292032
  to: 26292032
  count: 1
  says: "0x3262f13a paid 10,000 ETH into this wallet"
  for: [whose, notes]
- id: deposit-3
  logs: "0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e"
  topic: "0xe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c"
  topics: ["0x0000000000000000000000003262f13a39efaca789ae58390441c9ed76bc658a"]
  from: 26385048
  to: 26385048
  count: 1
  says: "0x3262f13a paid 10,000 ETH into this wallet"
  for: [whose, notes]
- id: customers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f5c8c4c88d4911a9d3d1bef83825e594ed87901/custody-wallets/README.md"
  says: "the custodian takes ETH from thousands of accounts and pays them back"
  for: [whose, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d871c03d, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 're-rated: Quantum exposure (PQ-12): wallet holding 20,100 ETH pays out on 4 of 8 fixed signers'' ECDSA
    signatures from any sender; nothing replaces the signers. Re-rated HIGH to MEDIUM (the owners move funds to
    a new wallet). Refuter agreed with no objection.'
related: []
---

## What happens

This wallet sends ETH or tokens to anyone once four of its eight signers sign with ECDSA; it holds 20,100 ETH. No function changes the signers or the code, so forging four signer keys takes everything. A signer that upgrades its own account stays forgeable.

## Evidence

- [Its code](https://etherscan.io/address/0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e#code) recovers each signature with ECDSA; exactly four must come from different stored signers, and it never asks a signer's account.
- Its other [functions](https://etherscan.io/address/0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e#code) manage nonces and nonce-blocking authorities; none rewrites the signers.
- None of its [eight signers](https://etherscan.io/address/0xd871c03dd4e1ce40b51280ce58c6450b2e060d2e#readContract) has real code, and none has sent a transaction.

## Reviewer notes

### Mechanism

Unverified, read from the disassembly. Eight selectors: blockNonce, isNonceUsed, THRESHOLD, getSigners, the transfer 0x92e2d31b, add/remove of nonce-blocking authorities (0x3bb4d99e/0x248876ef, which write the array at slot 3) and 0xf54b5f6a, a view that checks the caller against that array. The transfer has no caller check: it needs an unused nonce, a signature count equal to the immutable threshold 4, a non-zero recipient, then recovers each signature with precompile 0x01 and all remaining gas, reverts on a failed recovery, requires the address to equal an entry of the signer array at slot 1 (eight) and rejects repeats. It marks the nonce and sends ETH or calls the token. Of the three CALLER bytes, one feeds the deposit event, one the authority view and one sits in the metadata; none is on the transfer path, so no branch skips a recovery. No DELEGATECALL or SELFDESTRUCT opcode; no selector writes slot 1. Anyone holding four signer keys, or forging them from public keys exposed by signatures on chain, moves all 20,100 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a signer change or upgrade: no selector writes slot 1; authorities live at slot 3 and only block nonces; no DELEGATECALL opcode.
- Ruled out: a check of a signer's account: neither ERC-1271 selector is in the code; the one EXTCODESIZE is in the token-send helper.
- Ruled out: nonce blocking as protection: an authority burns single nonces, and a forger picks another.
- Ruled out: signers who already moved: all eight accounts are empty with nonce 0 at the block, presumed live.
- Ruled out: the EIP-8151 effect: the migration notice on this address (custody-wallets-fixed-signers) carries it; this card is the quantum exposure alone.
- Ruled out: copies: one more address runs this code; this card is this address alone.
- Ruled out: whose money: not shown; the November 2026 deposits came from multisig 0x3262f13a39efaca789ae58390441c9ed76bc658a, not identified.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: MEDIUM to CRITICAL by step 4 (census ruling, #6482): nothing changes the owners or the check, and whose money it is isn't shown.
- 2026-12-29: whose set to users by deposit checks (#6493): a custodian's customers' money. CRITICAL stands.
