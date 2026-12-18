---
id: coffremulti-a06e12cf-signed-shortcut-lost
format: 2
title: CoffreMulti's owner loses its signed shortcut if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The owner loses only the signed way, by moving to real code; its direct calls do the same and nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa06e12cf1a6bc589d71eb908b7469886c003cf1f'
  name: CoffreMulti
  code: bytecode
  code_url: https://etherscan.io/address/0xa06e12cf1a6bc589d71eb908b7469886c003cf1f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 239
  whose: operator
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Have the owner call the direct functions itself instead of signing messages for the relayer once its account
  takes real code.
evidence_level: executed
checks:
- id: domain
  call: '0xa06e12cf1a6bc589d71eb908b7469886c003cf1f'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - CoffreMulti
  - '1'
  - '1'
  - '0xa06e12cf1a6bc589d71eb908b7469886c003cf1f'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the contract's EIP-712 domain names it CoffreMulti, version 1, chain 1, this address
  for:
  - name
  - what
- id: owner
  call: '0xa06e12cf1a6bc589d71eb908b7469886c003cf1f'
  fn: proprietaire()(address)
  is: '0x8ca6ccc4b504fdd7425f7cda254f4f10ba5b64e9'
  says: the owner (proprietaire) is 0x8ca6...64e9
  for:
  - what
- id: owner-eoa
  code: '0x8ca6ccc4b504fdd7425f7cda254f4f10ba5b64e9'
  is: empty
  says: the owner's account has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x8ca6ccc4b504fdd7425f7cda254f4f10ba5b64e9'
  is: 5
  says: 'the owner''s key has sent 5 transactions: it is live'
  for:
  - notes
- id: owner-imm-open
  bytecode: '0xa06e12cf1a6bc589d71eb908b7469886c003cf1f'
  has: 7f0000000000000000000000008ca6ccc4b504fdd7425f7cda254f4f10ba5b64e96001600160a01b0316610c06
  says: the signed open-lot function (93d18354) loads the owner as a constant in the code before comparing the recovered
    address
  for:
  - evidence-1
  - what
- id: owner-imm-close
  bytecode: '0xa06e12cf1a6bc589d71eb908b7469886c003cf1f'
  has: 7f0000000000000000000000008ca6ccc4b504fdd7425f7cda254f4f10ba5b64e96001600160a01b0316610a8d
  says: the signed close-lot function (8fbbd3c8) loads the owner as a constant in the code before comparing the
    recovered address
  for:
  - evidence-1
  - what
- id: owner-imm-mark
  bytecode: '0xa06e12cf1a6bc589d71eb908b7469886c003cf1f'
  has: 7f0000000000000000000000008ca6ccc4b504fdd7425f7cda254f4f10ba5b64e96001600160a01b0316611481
  says: the signed mark function (f73984b3) loads the owner as a constant in the code before comparing the recovered
    address
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0xa06e12cf1a6bc589d71eb908b7469886c003cf1f'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the recovery is a STATICCALL to the ecrecover precompile (address 1) with all gas
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xa06e12cf1a6bc589d71eb908b7469886c003cf1f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa06e12cf1a6bc589d71eb908b7469886c003cf1f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: signed-open
  bytecode: '0xa06e12cf1a6bc589d71eb908b7469886c003cf1f'
  has: 5b610c37868661169256
  says: after the owner check, the signed open-lot function (93d18354) jumps to the lot-opening routine (0x1692)
  for:
  - evidence-3
- id: signed-close
  bytecode: '0xa06e12cf1a6bc589d71eb908b7469886c003cf1f'
  has: 5b610abd8461162456
  says: after the owner check, the signed close-lot function (8fbbd3c8) jumps to the lot-closing routine (0x1624)
  for:
  - evidence-3
- id: signed-mark
  bytecode: '0xa06e12cf1a6bc589d71eb908b7469886c003cf1f'
  has: 5b610c378686866118bf56
  says: after the owner check, the signed mark function (f73984b3) jumps to the marking routine (0x18bf)
  for:
  - evidence-3
- id: same-open
  bytecode: '0xa06e12cf1a6bc589d71eb908b7469886c003cf1f'
  has: 5b610865828261169256
  says: the direct open-lot function (22a7a289) jumps to the same lot-opening routine (0x1692) as the signed one
  for:
  - action
  - evidence-3
  - justification
  - what
- id: same-close
  bytecode: '0xa06e12cf1a6bc589d71eb908b7469886c003cf1f'
  has: 5b6107fd8161162456
  says: the direct close-lot function (0fdb68af) jumps to the same lot-closing routine (0x1624) as the signed one
  for:
  - evidence-3
  - justification
- id: same-mark
  bytecode: '0xa06e12cf1a6bc589d71eb908b7469886c003cf1f'
  has: 5b61092a8383836118bf56
  says: the direct mark function (5dceaac8) jumps to the same marking routine (0x18bf) as the signed one
  for:
  - evidence-3
  - justification
- id: gate-open
  bytecode: '0xa06e12cf1a6bc589d71eb908b7469886c003cf1f'
  has: 336001600160a01b037f0000000000000000000000008ca6ccc4b504fdd7425f7cda254f4f10ba5b64e9161461085357
  says: the direct open-lot function (22a7a289) continues only when the caller is the owner fixed in the code
  for:
  - evidence-3
- id: direct-ok
  call: '0xa06e12cf1a6bc589d71eb908b7469886c003cf1f'
  data: '0x22a7a2890000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x8ca6ccc4b504fdd7425f7cda254f4f10ba5b64e9'
  is: 0x
  says: the owner opens a lot by a direct call, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: direct-refused
  call: '0xa06e12cf1a6bc589d71eb908b7469886c003cf1f'
  data: '0x22a7a2890000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x12a55aef68ec9c803aba89437750f32cb64a5fab'
  reverts_with: '0xac30f2da'
  says: the same direct call from another account (the relayer) is refused
  for:
  - evidence-3
- id: relayer
  call: '0xa06e12cf1a6bc589d71eb908b7469886c003cf1f'
  data: '0xef72f08b'
  is: '0x00000000000000000000000012a55aef68ec9c803aba89437750f32cb64a5fab'
  says: the stored relayer is 0x12a5...5fab, the account that sent the signed call
  for:
  - action
- id: relayed
  tx: '0x9904006ce7775d7493ef955aac2385ee09e3eed6794199b9f5de06090b6dc584'
  to: '0xa06e12cf1a6bc589d71eb908b7469886c003cf1f'
  ok: true
  says: a signed open-lot call (93d18354) sent to this address succeeded
  for:
  - evidence-2
  - what
- id: replay-eip8151
  replay: '0x9904006ce7775d7493ef955aac2385ee09e3eed6794199b9f5de06090b6dc584'
  run: eip8151
  ok: true
  says: under EIP-8151 alone the signed call still passes
  for:
  - evidence-2
- id: replay-code
  replay: '0x9904006ce7775d7493ef955aac2385ee09e3eed6794199b9f5de06090b6dc584'
  run: eip8151_signer_code
  ok: false
  says: with real code at the owner the signed call reverts
  for:
  - evidence-2
  - what
- id: replay-delegated
  replay: '0x9904006ce7775d7493ef955aac2385ee09e3eed6794199b9f5de06090b6dc584'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the owner the signed call passes
  for:
  - evidence-2
  - what
- id: gate-withdraw
  bytecode: '0xa06e12cf1a6bc589d71eb908b7469886c003cf1f'
  has: 336001600160a01b037f0000000000000000000000008ca6ccc4b504fdd7425f7cda254f4f10ba5b64e916146108bc57
  says: retirer (3ecf08cc) continues only when the caller is the owner
  for:
  - justification
  - whose
- id: withdraw-eth
  bytecode: '0xa06e12cf1a6bc589d71eb908b7469886c003cf1f'
  has: 5f7f0000000000000000000000008ca6ccc4b504fdd7425f7cda254f4f10ba5b64e96001600160a01b0316826040515f6040518083038185875af1
  says: retirer sends ETH to the owner
  for:
  - whose
- id: withdraw-token
  bytecode: '0xa06e12cf1a6bc589d71eb908b7469886c003cf1f'
  has: 5b6118786001600160a01b0383167f0000000000000000000000008ca6ccc4b504fdd7425f7cda254f4f10ba5b64e983611eeb56
  says: retirer transfers a token to the owner
  for:
  - justification
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa06e12cf1a6bc589d71eb908b7469886c003cf1f'
  is: '238892516'
  says: the contract holds 238.89 USDT
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa06e12cf1a6bc589d71eb908b7469886c003cf1f'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a06e12cf, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: CoffreMulti (unverified): its three signed lot functions recover one ECDSA signature and accept
    only the owner fixed in the code, with no ERC-1271 path; each has an owner-only direct twin running the same
    routine, and the owner''s emergency withdrawal needs no signature. Moved from fixed-signer (was LOW) to signed-shortcut-lost,
    INFORMATIONAL PQ-19: the owner loses only the relayed path if its account takes real code. Holds 238.89 USDT,
    the operator''s. The refuter agreed; replays pass under EIP-8151 alone and with a delegation.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show signed 93d18354/8fbbd3c8/f73984b3 compare ecrecover with the immutable owner, no 1271, and owner-gated 22a7a289/0fdb68af/5dceaac8 reach the same routines"
  claims: "e2a7d48d19969e14cf784a1329982a70ab65879ae754509a7f45ecbc56dbd80b"
related: []
---

## What happens

CoffreMulti lets the owner fixed in its code open and close lots and mark their entries by an ECDSA-signed message that a relayer submits, or by a direct call. If the owner's account takes real code, its signed messages are refused; its direct calls still work, and an EIP-7702 delegation keeps both.

## Evidence

- [The code](https://etherscan.io/address/0xa06e12cf1a6bc589d71eb908b7469886c003cf1f#code) recovers each signer with ECDSA, asks no ERC-1271, and requires the owner fixed in the code.
- [A relayed signed call](https://etherscan.io/tx/0x9904006ce7775d7493ef955aac2385ee09e3eed6794199b9f5de06090b6dc584) replayed with real code at the owner reverts; with an EIP-7702 delegation it passes.
- [The owner's direct functions](https://etherscan.io/address/0xa06e12cf1a6bc589d71eb908b7469886c003cf1f#code) run the same lot updates without a signature; any other caller is refused.

## Reviewer notes

### Mechanism

Unverified code, read as bytecode. The owner 0x8ca6...64e9 is an immutable (PUSH32 in the code, not in storage); proprietaire() returns it. Three signed functions (selectors 8fbbd3c8, 93d18354, f73984b3) hash an EIP-712 message, recover it with OpenZeppelin ECDSA (STATICCALL to address 1 with all gas), compare the result with the immutable and revert 0x39e583f1 on a mismatch; 93d18354 also checks a deadline. On a match they jump to internal code that closes a lot (0x1624), opens a lot with three amounts (0x1692) or marks entries of a lot (0x18bf). Three direct functions (0fdb68af, 22a7a289, 5dceaac8) require msg.sender to equal the same immutable (else 0xac30f2da) and jump to the same three internal routines. Withdrawals (retirer 3ecf08cc and 0599bd91) require the owner as caller and pay ETH or the token to the owner. A relayer stored in slot 3 (0x12a5...5fab, set by the owner through c10f8694) submits signed calls and alone may call 99d61517, which takes no signature. Under EIP-8151 the recovery returns nothing for an owner with real code, so the signed functions revert; the direct functions still accept the owner as caller.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed-signer, the old root issue: every signed function has a direct twin that the owner calls without a signature (same internal jump targets), so the owner loses a shortcut, not access.
- Ruled out: An ERC-1271 or code-test path: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the code; the only STATICCALLs are the recovery and a token balanceOf.
- Ruled out: A fixed gas amount: the recovery gets all gas (GAS before STATICCALL), and the replay under EIP-8151 alone passes.
- Ruled out: A sender gas limit fault: the relayed transaction passes under EIP-8151 alone (85,298 gas used, limit 105,446).
- Ruled out: The key unset or already code: the owner is an account with no code and nonce 5.
- Ruled out: Locked funds: the contract holds 238.89 USDT and no ETH; the owner's direct withdrawals take no signature.
- Ruled out: Copies: the dossier lists none; this address is in use (a relayed signed call in block 26,359,118).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
