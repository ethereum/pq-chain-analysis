---
id: contract-089e0a3f-wallets-fixed-signers
format: 2
title: "User's wallet locks if its fixed enclave co-signer key takes real code"
status: candidate
severity: CRITICAL
justification: "The owner's money would lock: every way to move it needs the enclave key, and nothing replaces that key."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x089e0a3fd512b2dfda934d065382f08f942e3708"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x089e0a3fd512b2dfda934d065382f08f942e3708#code
  proxy_of:
  copies: 90
  family: 'ec3d3092516d904a0866847c925cdc71'
  upgradeable:
  admin:
value:
  usd: 9648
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
  code: '0x089e0a3fd512b2dfda934d065382f08f942e3708'
  is: contract
  bytes: 52
  says: the wallet is a 52-byte forwarder
  for:
  - notes
- id: proxy
  bytecode: '0x089e0a3fd512b2dfda934d065382f08f942e3708'
  has: 73ae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac5af4
  says: the wallet delegates every call to code at 0xae1b7dc3, an address fixed in its code
  for:
  - evidence-1
  - what
- id: reinit
  call: '0x089e0a3fd512b2dfda934d065382f08f942e3708'
  data: '0xc8c149c300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x0dc149f0'
  says: 'the initializer of this wallet is closed: a new call reverts with AlreadyInitialized'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: enclave
  call: '0x089e0a3fd512b2dfda934d065382f08f942e3708'
  fn: enclave()(address)
  is: '0x96ed2fb89fe977f5bdec80595071fe141bbedbe5'
  says: the enclave key of this wallet
  for:
  - evidence-2
  - notes
- id: enclave-code
  code: '0x96ed2fb89fe977f5bdec80595071fe141bbedbe5'
  is: empty
  says: the enclave key account has no code at the block
  for:
  - evidence-2
  - what
- id: enclave-nonce
  nonce: '0x96ed2fb89fe977f5bdec80595071fe141bbedbe5'
  is: 0
  says: the enclave key account has sent 0 transactions
  for:
  - notes
- id: client
  call: '0x089e0a3fd512b2dfda934d065382f08f942e3708'
  fn: client()(address)
  is: '0xd14792e9dc146e2cd39c8ffc6645cd3e13d5299b'
  says: the client key of this wallet
  for:
  - whose
  - notes
- id: heir-key
  call: '0x089e0a3fd512b2dfda934d065382f08f942e3708'
  fn: heir()(address)
  is: '0x30b333411c303f0595e0cf912d01d7cf011492dd'
  says: the heir key of this wallet
  for:
  - notes
- id: delayoff
  call: '0x089e0a3fd512b2dfda934d065382f08f942e3708'
  data: '0x9ae5be5a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the delay of the delayed client-only path is 0
  for:
  - evidence-2
  - justification
  - what
- id: modeoff
  call: '0x089e0a3fd512b2dfda934d065382f08f942e3708'
  data: '0x9d414b87'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the client-only flag is off
  for:
  - evidence-2
  - justification
  - what
- id: open
  call: '0x089e0a3fd512b2dfda934d065382f08f942e3708'
  data: '0x865cc004000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000006b2b3a1f00000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418f3eecd3d98b6e2efdf34b269af640894be57029f9de68772a673ef1abdbb85c762147b22aec54e1c5748a25f7cd3d7b9c227e8ca1af20a5f17e736e13689f5e1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416c7d0a4ea66788b53315625c06d6e1576c364cbfdaf4e501d734fe126643926e7519c3840434a3c40a3925507036183d00b92b09ed4bbb8ffc02a482f7a514bb1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x089e0a3fd512b2dfda934d065382f08f942e3708':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: '0x'
  says: "with test keys as client and enclave, a spend that both signed passes from a third account, so nothing checks who sends"
  for: [what, evidence-1, notes]
- id: enclave-needed
  call: '0x089e0a3fd512b2dfda934d065382f08f942e3708'
  data: '0x865cc004000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000006b2b3a1f00000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418f3eecd3d98b6e2efdf34b269af640894be57029f9de68772a673ef1abdbb85c762147b22aec54e1c5748a25f7cd3d7b9c227e8ca1af20a5f17e736e13689f5e1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418f3eecd3d98b6e2efdf34b269af640894be57029f9de68772a673ef1abdbb85c762147b22aec54e1c5748a25f7cd3d7b9c227e8ca1af20a5f17e736e13689f5e1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x089e0a3fd512b2dfda934d065382f08f942e3708':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: '0x05312688'
  says: "the same spend with the client's signature in place of the enclave's is refused (BadSig)"
  for: [what, evidence-1, justification]
- id: spends
  call: '0x089e0a3fd512b2dfda934d065382f08f942e3708'
  fn: nonce()(uint256)
  is: 0
  says: 'the wallet has made 0 signed calls'
  for: [notes]
- id: bal-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args: ['0x089e0a3fd512b2dfda934d065382f08f942e3708']
  is: '128010000'
  says: 'the wallet holds 128 USDT'
  for: [what, whose]
- id: bal-paxg
  call: '0x45804880de22913dafe09f4980848ece6ecbaf78'
  fn: balanceOf(address)(uint256)
  args: ['0x089e0a3fd512b2dfda934d065382f08f942e3708']
  is: '2656497680182508400'
  says: 'the wallet holds 2.656 PAXG'
  for: [what, whose]
- id: bal-xaut
  call: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  fn: balanceOf(address)(uint256)
  args: ['0x089e0a3fd512b2dfda934d065382f08f942e3708']
  is: '6678'
  says: 'the wallet holds 0.006678 XAUt'
  for: [what, whose]
- id: no-gate
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d2378de27e2bea0b16209484ceae0110ca6ba303/enclave-wallets/README.md"
  says: "the shared code never reads who calls it, so any account can send a signed spend; what each of the 89 wallets showed"
  for: [notes, justification]
- id: vouch
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecrecover returns nothing for an account with real code unless that account's own code vouches in the same transaction"
  for: [what, notes]
sources:
- who: "skylenet:T-01a2a63e-373a-7215-ab7d-029c9f940799, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-d056f1d4-wallets-fixed-signers
---

## What happens

Every spend from this wallet, every change of its client key and every heir claim needs an ECDSA signature of one enclave key beside the client's or heir's. No function replaces that key. If its account takes real code, all fail, and the money is stuck unless the enclave's operator has it vouch.

## Evidence

- The [wallet code](https://etherscan.io/address/0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac#code) checks the client and enclave signatures of each spend and writes the enclave key only at setup.
- [This wallet](https://etherscan.io/address/0x089e0a3fd512b2dfda934d065382f08f942e3708) has its client-only and time-delay paths off; its enclave key [0x96ed...dbe5](https://etherscan.io/address/0x96ed2fb89fe977f5bdec80595071fe141bbedbe5) has no code.

## Reviewer notes

### Mechanism

The 52-byte wallet delegates every call to fixed code at 0xae1b7dc3, the code of the card contract-d056f1d4-wallets-fixed-signers, so it cannot be upgraded. Storage: slot 0 enclave, slot 1 heir with a 64-bit delay and a client-only flag, slot 3 client. execute requires the flag off and recovers two signatures over one EIP-712 hash: the first must be the client, the second the enclave. The heir path needs heir and enclave; replacing the client needs client and enclave. The client-only path needs the flag on and the delayed one a non-zero delay; both are off here. Slots 0 and 1 are written only by the initializer, which reverts once a client is set. At the block the enclave key is 0x96ed2fb89fe977f5bdec80595071fe141bbedbe5 (no code, nonce 0), the client 0xd14792e9dc146e2cd39c8ffc6645cd3e13d5299b, the heir 0x30b333411c303f0595e0cf912d01d7cf011492dd. The money is the client's; only the enclave's own code can vouch, and the client's or a relayer's transaction does not run it: unfixed third-party. No update path: CRITICAL (#6072).

### Checks

- Who may send: anyone (checks `open`, `no-gate`). The code has no CALLER or ORIGIN opcode, so no gate limits a spend to the enclave's operator, and the owner can't make the enclave's account vouch: third-party (the census on #6072). The operator's account has sent every spend of these wallets so far.
- eth_getCode at block 26,690,000: 52 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x089e0a3fd512b2dfda934d065382f08f942e3708: not verified
- value at block 26,690,000: 0.00 ETH + 3 priced tokens = $9,648
- Ruled out: a fixed gas amount to the precompile: the recovery passes all remaining gas (the shared code, as on the card).
- Ruled out: a way out without the enclave: the client-only and delayed client-only paths are off here, and only the initializer, closed, writes the flag and the delay.
- Path: open. With test keys in slots 0 and 3, a spend signed by both passes at the block and one without the enclave's signature is refused with BadSig. The wallet has made 0 signed calls.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of contract-d056f1d4-wallets-fixed-signers, found by the search for copies of the PQ-17 cards' code (#5023).
- 2026-12-24: confirmed by a second reader (#5108), who read the shared code, the wallet's keys and closed paths, and ran a spend with test keys at the block.
- 2026-12-28: INFORMATIONAL to CRITICAL: the owner's money locks for good, and the shared code has no way out that works without the enclave key (the census on #6011, #6072).
- 2026-12-28: shows that nothing checks the sender, and says what the operator could still do, in place of "for good" (#6072).
