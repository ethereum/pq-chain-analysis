---
id: contract-6b370b06-7702-own-key-only
format: 2
title: Account's own-key token transfers stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account moves to real code; as an EIP-7702 delegation its signatures still count.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b370b06545771f62149fb8735a010b5a3e1b002'
  code: bytecode
  code_url: https://etherscan.io/address/0x6b370b06545771f62149fb8735a010b5a3e1b002#code
  copies: 170
  family: '0x30185c8b281e4f4277c0bfcf3af12d5c9a5eab3aa19a9f9f444699393b9e82f3'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move the account's tokens and ETH out, before giving it real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x6b370b06545771f62149fb8735a010b5a3e1b002'
  is: delegation
  target: '0x9e521689ddb320631cb6de9c96187d3a13c9bf18'
  says: the account holds an EIP-7702 delegation to 0x9e521689, which EIP-8151 still recovers
  for:
  - action
  - justification
  - what
  - whose
- id: own
  bytecode: '0x9e521689ddb320631cb6de9c96187d3a13c9bf18'
  has: 60015afa15610dc7575f516001600160a01b03168015610d95573003610d60
  says: the recovery gets all gas and must equal the account's own address, else it reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: badsig
  bytecode: '0x9e521689ddb320631cb6de9c96187d3a13c9bf18'
  has: 6c426164207369676e6174757265
  says: the logic holds the revert text Bad signature
  for:
  - evidence-1
- id: transfer
  bytecode: '0x9e521689ddb320631cb6de9c96187d3a13c9bf18'
  has: 63a9059cbb60e01b
  says: the logic calls an ERC-20 transfer
  for:
  - what
- id: no1271
  selector: '0x9e521689ddb320631cb6de9c96187d3a13c9bf18'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature
  for:
  - evidence-2
  - what
- id: junk-sig
  call: '0x6b370b06545771f62149fb8735a010b5a3e1b002'
  from: '0x2222222222222222222222222222222222222222'
  data: '0x1a87fd6e0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000003333333333333333333333333333333333333333000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ee6b280000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Bad signature
  says: a transfer signed by another key is refused with Bad signature
  for:
  - evidence-1
  - what
- id: paused
  call: '0x6b370b06545771f62149fb8735a010b5a3e1b002'
  fn: paused()(bool)
  is: false
  says: the account's logic is not paused at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6b370b06545771f62149fb8735a010b5a3e1b002'
  is: 58275636595504
  says: the account holds 0.0000583 ETH
  for:
  - action
- id: tx-use
  tx: '0x16e754fa2f066ddbd2339acfbce92fa428bca306e3fc9594465f7797f9a66c8b'
  to: '0x6b370b06545771f62149fb8735a010b5a3e1b002'
  ok: true
  says: a relayer's transaction to the account succeeded
  for:
  - evidence-3
- id: event-topic
  bytecode: '0x9e521689ddb320631cb6de9c96187d3a13c9bf18'
  has: 7f95b576c926f6e98e7d6e4269f6131c2913275f1d3133799bd4dfd7be2cf33d0a
  says: the signed transfer function emits event 0x95b576c9
  for:
  - evidence-3
- id: use-event
  logs: '0x6b370b06545771f62149fb8735a010b5a3e1b002'
  topic: '0x95b576c926f6e98e7d6e4269f6131c2913275f1d3133799bd4dfd7be2cf33d0a'
  from: 23230699
  to: 23230699
  count: 1
  says: the account emitted the signed transfer event in that transaction's block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6b370b06, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-38, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Account with an EIP-7702 delegation to unverified logic 0x9e52... (read from bytecode): its two
    signed transfer functions move the account''s tokens only when ECDSA recovers the account itself; no isValidSignature,
    no stored key, and the pause is set only by the account''s own signature; no function sends ETH. A relayed transfer
    through it succeeded. As real code its key would recover nothing, so what it holds would lock; as a delegation
    all keeps working. PQ-20, INFORMATIONAL (was LOW), funds-locked. Candidate on bytecode evidence. Refuter agreed,
    no objection; no correction.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own requires the recovered signer to be the account itself, junk-sig reverts 'Bad signature', no1271 absent; use-event shows a relayed signed transfer ran"
  claims: "58ae8674e68db4d1df8c3a55a431efed84df28d18b62523135ddd0c168bccfd8"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok at the block: transfers revert 'Bad signature' unless recovery equals the account, other-key call reverted so, path live (not paused, relayed transfer logged); no other finding filed."
  claims: "599a82ad78a9861b6fcf95ab912d4549ea1dd64418faa0fc5fe451d8f4408f98"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (11 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "f481bb23a022fc440b08b4bca02f2aa31966b17a43182b68adfec8bbfd2684ab"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 170, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "821c20bf6aeb0c687ecdc8c55d188f8cb37f5cc73dc45744bd2669530f75a12d"
related: []
---

## What happens

This account's EIP-7702 logic moves its ERC-20 tokens for a relayer only on an ECDSA signature that recovers to the account itself. If the account takes this logic as real code, its own signatures stop counting and its tokens can no longer move through it. The delegation keeps working.

## Evidence

- [The account's logic](https://etherscan.io/address/0x9e521689ddb320631cb6de9c96187d3a13c9bf18#code) recovers the signer with ECDSA and reverts with "Bad signature" unless it is the account itself.
- [The account's logic](https://etherscan.io/address/0x9e521689ddb320631cb6de9c96187d3a13c9bf18#code) has no isValidSignature, so it asks no contract to approve a signature.
- [A relayed transfer](https://etherscan.io/tx/0x16e754fa2f066ddbd2339acfbce92fa428bca306e3fc9594465f7797f9a66c8b) called this account, ran its signed transfer and succeeded.

## Reviewer notes

### Mechanism

The account holds an EIP-7702 delegation to 0x9e521689ddb320631cb6de9c96187d3a13c9bf18 (4,469 bytes, unverified; read from its disassembly). Two functions move ERC-20 tokens out of the account with SafeERC20 transfer: 1a87fd6e (token, recipient, amount, fee recipient, fee, deadline, signature) and e6af0937 (a batch of recipients and amounts). Each checks the pause flag, a deadline and a reentrancy lock, hashes an EIP-712 message that includes the caller and a nonce, and recovers the signer through the precompile with all remaining gas. When the result is not ADDRESS (the account itself) it reverts with Bad signature; on a match it bumps the operation nonce and transfers. 007ff916 sets the pause flag on a signature checked the same way (admin nonce). The code has no isValidSignature and no other key. At the block the account is not paused and holds 0.0000583 ETH. A relayer's call in block 23,230,699 ran 1a87fd6e and emitted the transfer event. If the account took this logic as real code, EIP-8151 would return no address for its key, every signed call would revert with Bad signature, and EIP-3607 would stop the key from sending transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 170 accounts delegate to this code.
- Ruled out: an ERC-1271 or second-key path: the logic has no isValidSignature selector and compares the recovery only with ADDRESS.
- Ruled out: a gas amount fixed in the code: the recovery passes all remaining gas (GAS before STATICCALL to 0x01), so nothing breaks with nobody migrating.
- Ruled out: a closed path: paused() is false at the block, and the pause flag itself is set only by the account's own signature.
- Ruled out: a direct call that moves tokens without a signature: the only outgoing call is the token transfer reached after the signature check; there is no caller check for the account itself.
- Ruled out: copy rows: 170 other accounts delegate to the same logic; each is its own account, and EIP-7702 accounts get no copy rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 171 -> 170, every account on the delegate at block 26,438,999 (#3670).
