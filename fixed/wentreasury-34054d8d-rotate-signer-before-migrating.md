---
id: wentreasury-34054d8d-rotate-signer-before-migrating
format: 2
title: WenTreasury's operator key must be rotated before that account takes real code
status: candidate
severity: INFORMATIONAL
justification: Claims are paid only to the stored operator's signature; once that account takes real code, the owner
  must replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x34054d8d002e5ea4f585c4362f9fafd4d3b81d14'
  name: WenTreasury
  code: bytecode
  code_url: https://etherscan.io/address/0x34054d8d002e5ea4f585c4362f9fafd4d3b81d14#code
  copies: 1
  admin: '0x974e818f3d632c44ed19864d1c1d50e028bf3175'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Set a new operator with setOperator before the operator account takes real code, and re-sign the claims
  it signed.
evidence_level: bytecode
checks:
- id: contract
  code: '0x34054d8d002e5ea4f585c4362f9fafd4d3b81d14'
  is: contract
  bytes: 6365
  says: this address runs 6,365 bytes of code, verified nowhere
  for:
  - notes
- id: name
  call: '0x34054d8d002e5ea4f585c4362f9fafd4d3b81d14'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - WenTreasury
  - '1'
  - 1
  - '0x34054d8d002e5ea4f585c4362f9fafd4d3b81d14'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the signing domain this contract answers with is named WenTreasury
  for:
  - name
- id: claimsel
  selector: '0x34054d8d002e5ea4f585c4362f9fafd4d3b81d14'
  fn: claim(bytes32,address,address,uint256,uint256,bytes)
  says: the contract has a claim function that takes a signature
  for:
  - what
- id: recover
  bytecode: '0x34054d8d002e5ea4f585c4362f9fafd4d3b81d14'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code recovers a signature with a staticcall to address 1, forwarding all remaining gas
  for:
  - evidence-1
  - what
- id: opcheck
  bytecode: '0x34054d8d002e5ea4f585c4362f9fafd4d3b81d14'
  has: 506005546001600160a01b03838116911614155b15610afe57604051638baa579f60e0
  says: the recovered address is compared with the address in slot 5, and a mismatch reverts InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: opgetter
  call: '0x34054d8d002e5ea4f585c4362f9fafd4d3b81d14'
  fn: operator()(address)
  is: '0x0904bdf6e04b897a04702adf3f92eee500f1f98f'
  says: operator() returns 0x0904bdf6e04b897a04702adf3f92eee500f1f98f
  for:
  - justification
  - what
- id: opslot
  storage: '0x34054d8d002e5ea4f585c4362f9fafd4d3b81d14'
  slot: '0x05'
  is: '0x0000000000000000000000000904bdf6e04b897a04702adf3f92eee500f1f98f'
  says: slot 5 holds the operator address that operator() returns
  for:
  - notes
- id: opcode
  code: '0x0904bdf6e04b897a04702adf3f92eee500f1f98f'
  is: empty
  says: the operator account has no code, so its ECDSA signatures recover today
  for:
  - evidence-3
  - what
- id: opnonce
  nonce: '0x0904bdf6e04b897a04702adf3f92eee500f1f98f'
  min: 1
  says: the operator account has sent transactions of its own
  for:
  - notes
- id: op-tx
  tx: '0x5502006531d69de68ab29fab10f2b61ef576b3db965eddc7b4c12a46a2d5cddb'
  to: '0x34054d8d002e5ea4f585c4362f9fafd4d3b81d14'
  ok: true
  says: the operator called this contract's payout itself, and it succeeded
  for:
  - evidence-3
- id: payout-stranger
  call: '0x34054d8d002e5ea4f585c4362f9fafd4d3b81d14'
  data: '0x401047632222222222222222222222222222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x7c214f04'
  says: 'payout refuses an account other than the operator: it is not a user''s direct path'
  for:
  - evidence-3
- id: owner
  call: '0x34054d8d002e5ea4f585c4362f9fafd4d3b81d14'
  fn: owner()(address)
  is: '0x974e818f3d632c44ed19864d1c1d50e028bf3175'
  says: the owner that may replace the operator is 0x974e818f3d632c44ed19864d1c1d50e028bf3175
  for:
  - notes
- id: ownercode
  code: '0x974e818f3d632c44ed19864d1c1d50e028bf3175'
  is: empty
  says: the owner is an account without code, able to send a transaction
  for:
  - action
- id: ownernonce
  nonce: '0x974e818f3d632c44ed19864d1c1d50e028bf3175'
  min: 1
  says: the owner account has sent transactions
  for:
  - notes
- id: setop-owner
  call: '0x34054d8d002e5ea4f585c4362f9fafd4d3b81d14'
  data: '0xb3ab15fb0000000000000000000000002222222222222222222222222222222222222222'
  from: '0x974e818f3d632c44ed19864d1c1d50e028bf3175'
  is: 0x
  says: setOperator runs when the owner sends it
  for:
  - action
  - justification
  - what
- id: setop-stranger
  call: '0x34054d8d002e5ea4f585c4362f9fafd4d3b81d14'
  data: '0xb3ab15fb0000000000000000000000002222222222222222222222222222222222222222'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
  says: setOperator refuses every caller but the owner
  for:
  - notes
- id: paused
  call: '0x34054d8d002e5ea4f585c4362f9fafd4d3b81d14'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: claimdigest
  call: '0x34054d8d002e5ea4f585c4362f9fafd4d3b81d14'
  fn: claimDigest(bytes32,address,address,uint256,uint256)(bytes32)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x0000000000000000000000000000000000000000'
  - '0x1111111111111111111111111111111111111111'
  - 1
  - 2000000000
  is: '0x0338c3ced9bd2871be4e344590a768835565dc8e338f2e4a709e048b033cb1d0'
  says: the digest of the claim the next two checks send is 0x0338c3ce...
  for:
  - notes
- id: sigrec
  call: '0x0000000000000000000000000000000000000001'
  data: '0x0338c3ced9bd2871be4e344590a768835565dc8e338f2e4a709e048b033cb1d0000000000000000000000000000000000000000000000000000000000000001bc040b4a6ed60da0ef25d420ccaef4b19594738f268a27c37b96ea5da22c8641c5e5477613e236d50a577853669d259067bc6ecb2ee5ee13dd32ac89ed5679a1f'
  is: '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: that signature recovers to 0x7e5f4552091a69125d5dfcb7b8c2659029395bdf
  for:
  - evidence-2
- id: claim-refused
  call: '0x34054d8d002e5ea4f585c4362f9fafd4d3b81d14'
  data: '0xe82f1f831111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041c040b4a6ed60da0ef25d420ccaef4b19594738f268a27c37b96ea5da22c8641c5e5477613e236d50a577853669d259067bc6ecb2ee5ee13dd32ac89ed5679a1f1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  says: a claim signed by 0x7e5f... is refused with InvalidSignature while the operator is another key
  for:
  - action
  - evidence-2
  - what
- id: claim-accepted
  call: '0x34054d8d002e5ea4f585c4362f9fafd4d3b81d14'
  data: '0xe82f1f831111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041c040b4a6ed60da0ef25d420ccaef4b19594738f268a27c37b96ea5da22c8641c5e5477613e236d50a577853669d259067bc6ecb2ee5ee13dd32ac89ed5679a1f1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x34054d8d002e5ea4f585c4362f9fafd4d3b81d14':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0x
  says: the same claim goes through once slot 5 holds 0x7e5f..., so that slot is what the signer must match
  for:
  - evidence-2
  - what
- id: claimunused
  call: '0x34054d8d002e5ea4f585c4362f9fafd4d3b81d14'
  fn: claimUsed(bytes32)(bool)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  is: false
  says: the claim id used above is unused at the block
  for:
  - notes
- id: no1271
  selector: '0x34054d8d002e5ea4f585c4362f9fafd4d3b81d14'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector, so a signer with code is not asked another way
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-34054d8d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WenTreasury, named from its EIP-712 domain, recovers a claim''s signer and requires it to equal the
    operator in storage slot 5; setOperator writes that slot and is owner-only (owner 0x974e...3175, a codeless
    EOA), and refuses the zero address. INFORMATIONAL, PQ-17: nothing fails unless the operator''s account takes
    real code, and the owner can replace it first. Candidate: the code is unverified and the card rests on a refused/accepted
    pair with a state override. The operator can also cancel a claim without migrating, which the refuter noted,
    so the notice stands. Refuter agreed.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The claim path recovers the signer and requires it to equal the operator in storage slot 5; setOperator writes that slot, is owner-only and refuses the zero address, and the owner is a codeless EOA. PQ-17 and INFORMATIONAL fit; the card is a candidate from unverified code and rests on a refused/accepted pair with a state override."
  claims: "af10d9a3fec63fbe94d2765ebb5fef3599af0e046d9034308fe3f33fe96e2b88"
related: []
---

## What happens

WenTreasury pays a claim only when the signature on it recovers to the operator key the contract stores. If that account takes real code, its signatures recover to nothing and its claims are refused until a new operator is set and they are signed again; an EIP-7702 delegation still signs.

## Evidence

- The [code](https://etherscan.io/address/0x34054d8d002e5ea4f585c4362f9fafd4d3b81d14#code) recovers each claim's signer and reverts InvalidSignature unless it is the stored operator.
- A claim signed by another key is refused; the same [claim](https://etherscan.io/address/0x34054d8d002e5ea4f585c4362f9fafd4d3b81d14#code) goes through once that key is the stored operator.
- The operator 0x0904bdf6e04b897a04702adf3f92eee500f1f98f has no code and called the operator-only [payout](https://etherscan.io/tx/0x5502006531d69de68ab29fab10f2b61ef576b3db965eddc7b4c12a46a2d5cddb).

## Reviewer notes

### Mechanism

Unverified code. claim(id, token, recipient, amount, expiry, signature) is nonReentrant and whenNotPaused, requires expiry > block.timestamp, rebuilds the EIP-712 digest of (id, token, recipient, amount, expiry) that claimDigest returns, and recovers the signer with OpenZeppelin tryRecover (a staticcall to address 1 with all remaining gas). It requires the recovery status to be zero and the recovered address to equal the address in slot 5, else it reverts InvalidSignature (0x8baa579f); the simulated claim shows the same calldata refused while slot 5 holds another key and accepted once slot 5 holds the signer. It then marks claimUsed[id], applies limits[token] (zero means no daily limit) and spentToday, and pays the token (address zero: ETH) to the recipient. operator() returns slot 5; setOperator(address), onlyOwner (_checkOwner compares slot 0 with the caller), writes slot 5. payout(id, token, recipient, amount) is operator-only (msg.sender == slot 5) and pays without a signature; sweep and withdraw are the operator's and the owner's. The owner 0x974e... is an account without code, so it can send setOperator; the operator 0x0904... is one too, so it signs today.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the code holds neither 0x1626ba7e nor 0x20c13b0b, its only recovery compares the address with slot 5, and its only EXTCODESIZE checks the recipient in the ETH send helper.
- Ruled out: a fixed gas amount on the recovery (PQ-14): the staticcall is made with GAS, all remaining gas, so nothing is capped.
- Ruled out: a signature others relied on before this check (PQ-15): claim recovers and pays in the same call.
- Ruled out: a direct path for the user beside the signed one (PQ-19): payout, sweep and withdraw are the operator's or the owner's; a payout from another account reverts NotOperator.
- Ruled out: the key being unset, already a contract, or the path closed: operator() is 0x0904... with no code, paused() is false, and the operator called the contract on 2026-11-17.
- Ruled out: an unused implementation: the address is not a proxy, has an owner and an operator set, and its operator-only payout was called at block 26,434,544.
- Ruled out: a second card for the operator's direct calls: they are the operator's own transactions, not a signature checked later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
