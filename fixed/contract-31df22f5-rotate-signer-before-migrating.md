---
id: contract-31df22f5-rotate-signer-before-migrating
format: 2
title: Reward withdrawals stop if the signer account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer account takes real code; the owner, that same live account, can set a new
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31df22f5f672192d27197f6f4f926946f7c9a14f'
  code: bytecode
  code_url: https://etherscan.io/address/0x31df22f5f672192d27197f6f4f926946f7c9a14f#code
  copies: 2
  family: 8a18c8872f8b33c0bce2e92b2b38461b
  upgradeable: 'no'
  admin: '0xb0c71e33690601d85f581b64b4f2e66854cc0937'
value:
  usd: 190
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setSigner with a new key before moving the signer account to real code.
evidence_level: bytecode
checks:
- id: withdraw-sel
  selector: '0x31df22f5f672192d27197f6f4f926946f7c9a14f'
  fn: withdrawUsdt(uint256,string)
  says: the signed withdrawal function is in the code
  for:
  - evidence-1
- id: setsig-sel
  selector: '0x31df22f5f672192d27197f6f4f926946f7c9a14f'
  fn: setSigner(address)
  says: the setter of the signer is in the code
  for:
  - evidence-3
- id: ecrec
  bytecode: '0x31df22f5f672192d27197f6f4f926946f7c9a14f'
  has: 60019060a0016020604051602081039080840390855afa
  says: a STATICCALL to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x31df22f5f672192d27197f6f4f926946f7c9a14f'
  has: 5b6006546001600160a01b0390811691161461075a5760405162461bcd60e51b81526020600482015260166024820152753932bbb0b9321d1034b73b30b634b21039b4b3b732b960511b
  says: 'the recovered address must equal slot 6, else the call reverts with ''reward: invalid signer'''
  for:
  - evidence-1
  - what
- id: setsig
  bytecode: '0x31df22f5f672192d27197f6f4f926946f7c9a14f'
  has: 5b60005460408051808201909152600681526530313830303160d01b6020820152906001600160a01b0316331461040a5760405162461bcd60e51b815260040161031591906111ef565b50600680546001600160a01b0319166001600160a01b0392909216919091179055
  says: setSigner requires the caller to be the owner in slot 0 (error 018001) and writes the new signer into slot
    6
  for:
  - action
  - evidence-3
  - what
- id: signer
  storage: '0x31df22f5f672192d27197f6f4f926946f7c9a14f'
  slot: 6
  is: '0xb0c71e33690601d85f581b64b4f2e66854cc0937'
  says: the stored signer at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x31df22f5f672192d27197f6f4f926946f7c9a14f'
  fn: owner()(address)
  is: '0xb0c71e33690601d85f581b64b4f2e66854cc0937'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: eoa
  code: '0xb0c71e33690601d85f581b64b4f2e66854cc0937'
  is: empty
  says: the signer and owner account has no code at the block
  for:
  - evidence-3
  - justification
- id: owner-nonce
  nonce: '0xb0c71e33690601d85f581b64b4f2e66854cc0937'
  is: 55
  says: the owner account has sent 55 transactions
  for:
  - notes
- id: setowner
  call: '0x31df22f5f672192d27197f6f4f926946f7c9a14f'
  fn: setSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xb0c71e33690601d85f581b64b4f2e66854cc0937'
  is: []
  says: the owner can replace the signer at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setother
  call: '0x31df22f5f672192d27197f6f4f926946f7c9a14f'
  fn: setSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 018001
  says: any other caller is refused
  for:
  - evidence-3
- id: badsig
  call: '0x31df22f5f672192d27197f6f4f926946f7c9a14f'
  fn: withdrawUsdt(uint256,string)()
  args:
  - 1000000000000
  - '11111111111111111111111111111111111111111111111111111111111111112222222222222222222222222222222222222222222222222222222222222222'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'reward: invalid signer'
  says: a signature that does not recover to the signer is refused
  for:
  - evidence-1
  - what
- id: pay
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x31df22f5f672192d27197f6f4f926946f7c9a14f'
  is: 190114604
  says: the address holds 190.11 USDT at the block
  for:
  - what
- id: takeout
  call: '0x31df22f5f672192d27197f6f4f926946f7c9a14f'
  fn: takeOutErrorTransfer(address,address,uint256)()
  args:
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  - '0xb0c71e33690601d85f581b64b4f2e66854cc0937'
  - 1
  from: '0xb0c71e33690601d85f581b64b4f2e66854cc0937'
  reverts: true
  says: the owner's token exit reverts for USDT at the block
  for:
  - notes
- id: lasttx
  tx: '0xc8522d062e17bed900faa67bd745e7f2f43280b41a9315f0f201808ccb4d90ea'
  to: '0x31df22f5f672192d27197f6f4f926946f7c9a14f'
  ok: true
  says: a withdrawUsdt call of block 18,495,789 (2023-11-04) succeeded
  for:
  - evidence-2
  - what
- id: rec
  call: '0x0000000000000000000000000000000000000001'
  data: '0x97d6936d9216263834c46ad09a6e166bf8a43133d3941dc46f3a1ff3f040ebe8000000000000000000000000000000000000000000000000000000000000001c8e7c25cae3a8c9ab0dfb9a8ea2af9e6d94c0708dd3628414af6d8c15afe5669f4635ed7f685d12681952ca2caa7a0a9623df6f7e2c37cd4cb27b443218aa18a9'
  is: '0x000000000000000000000000b0c71e33690601d85f581b64b4f2e66854cc0937'
  says: the signature in that transaction, over keccak256(abi.encode(sender, 160000000, 1011)), recovers to the
    signer
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-31df22f5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: USDT reward payer (unverified): withdrawUsdt pays only on an ECDSA match with the signer in slot
    6, which is the owner''s live account and replaceable with owner-only setSigner; no ERC-1271 path. Holds 190
    USDT. INFORMATIONAL PQ-17 migration notice; candidate; refuter agreed and decoded the last withdrawal''s signature
    to the signer.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle it: ecrecover result compared with slot 6 (cmp, badsig), signer = owner EOA (signer, owner, eoa), and only the owner can call setSigner (setowner, setother)."
  claims: "a64c1e851ebc34ace597a59f428a9823b4ebf5829a382429db92a8596236bd39"
related: []
---

## What happens

It pays USDT rewards on an ECDSA signature from one stored signer, its owner's own account. If that account takes real code, withdrawals stop until the owner sets a new signer; an EIP-7702 delegation keeps working. Idle: the latest signed withdrawal on record is from November 2023.

## Evidence

- [Its code](https://etherscan.io/address/0x31df22f5f672192d27197f6f4f926946f7c9a14f#code) recovers the signature with ECDSA and reverts with "reward: invalid signer" unless it is the stored signer.
- [A withdrawal of November 2023](https://etherscan.io/tx/0xc8522d062e17bed900faa67bd745e7f2f43280b41a9315f0f201808ccb4d90ea) carries a signature of the signer, which is also the owner.
- The [owner](https://etherscan.io/address/0xb0c71e33690601d85f581b64b4f2e66854cc0937), an account without code, can replace the signer with setSigner; other callers are refused.

## Reviewer notes

### Mechanism

Unverified bytecode, read from the disassembly. withdrawUsdt(uint256 amount, string sig) (selector 0xc4932b6a) requires the signer in slot 6 to be non-zero ("InvalidSigner"), returns without effect when amount is not above the caller's cumulative claimed amount (mapping at slot 5), hashes abi.encode(msg.sender, amount, 1011) with keccak256 (no message prefix), decodes the hex-string signature, and when it is 65 bytes calls the ecrecover precompile with all remaining gas. The result must equal slot 6, else it reverts with "reward: invalid signer". It then stores amount as the caller's claimed total and sends 95% of the difference in USDT (slot 8) through a transfer helper. setSigner (0x6c19e783) requires msg.sender to equal the owner in slot 0 (error "018001") and writes slot 6. At the block slot 6 and the owner are both 0xb0c7...0937, an account without code. The owner can still call setSigner if its account later takes code that makes calls, so rotation stays open to it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the code, and the recovered address is compared directly with slot 6.
- Ruled out: a gas amount fixed in the code: the precompile call takes all remaining gas (GAS right before STATICCALL), so nothing breaks with nobody migrating; the dossier lists no replays.
- Ruled out: a closed signed path: the signer is set at the block, no pause or phase flag guards withdrawUsdt, and the address holds 190.11 USDT; the only per-caller guard is the cumulative claimed amount.
- Ruled out: an owner exit for the USDT: takeOutErrorTransfer, owner-only, reverts for USDT at the block, so USDT leaves through the signed withdrawal.
- Ruled out: a dead owner: the owner has no code and has sent 55 transactions.
- Ruled out: an unused implementation: the dossier shows no proxy pointing here; this address holds the code family's value and made signed withdrawals in 2023; the family's other address is not named in the dossier and holds no priced value in the study's data.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
