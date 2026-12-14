---
id: contract-591f62ae-rotate-signer-before-migrating
format: 2
title: The stored signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the stored owner's account takes real code, and the holder can set a fresh
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x591f62ae79e827765a88c038a26a959a5c8d42bf'
  code: bytecode
  code_url: https://etherscan.io/address/0x591f62ae79e827765a88c038a26a959a5c8d42bf#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 7
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a fresh key with changeOwner before moving this account to real code; its old signatures stop verifying
  once the account has code.
evidence_level: executed
checks:
- id: owner
  storage: '0x591f62ae79e827765a88c038a26a959a5c8d42bf'
  slot: 0
  is: '0x000000000000000000000000d81c7565100c0eb3137121d564103682a3e46af1'
  says: the stored owner address the code compares recoveries with
  for:
  - action
  - what
- id: counter
  call: '0x591f62ae79e827765a88c038a26a959a5c8d42bf'
  fn: nonce()(uint256)
  is: 11
  says: the counter the signed message covers, which the contract advances after each use
  for:
  - notes
- id: claim-slot2
  storage: '0x591f62ae79e827765a88c038a26a959a5c8d42bf'
  slot: 2
  is: 0
  says: no recorded claimant at the block
  for:
  - notes
- id: claim-slot3
  storage: '0x591f62ae79e827765a88c038a26a959a5c8d42bf'
  slot: 3
  is: 0
  says: no recorded claim amount at the block
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x591f62ae79e827765a88c038a26a959a5c8d42bf'
  is: 4000000000000000
  says: the ETH the contract holds
  for:
  - whose
- id: signer-eoa
  code: '0xd81c7565100c0eb3137121d564103682a3e46af1'
  is: empty
  says: the stored signer's account is an ordinary key-held account at the block
  for:
  - action
- id: signer-live
  nonce: '0xd81c7565100c0eb3137121d564103682a3e46af1'
  min: 1
  says: the stored signer's key has sent transactions, so it is live
  for:
  - notes
- id: sig-site
  bytecode: '0x591f62ae79e827765a88c038a26a959a5c8d42bf'
  has: 6020604051602081039080840390855afa
  says: the code's recovery calls give the signature precompile all their gas
  for:
  - evidence-1
  - justification
- id: owner-cmp
  bytecode: '0x591f62ae79e827765a88c038a26a959a5c8d42bf'
  has: 60008054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461
  says: the recovered address is compared with the low 160 bits of the stored owner slot
  for:
  - what
- id: no-erc1271
  bytecode: '0x591f62ae79e827765a88c038a26a959a5c8d42bf'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is nowhere in the runtime code
  for:
  - what
- id: no-erc1271-alt
  bytecode: '0x591f62ae79e827765a88c038a26a959a5c8d42bf'
  has: 0b135d3f
  absent: true
  says: nor the push4 encoding of that selector that recent compilers emit
  for:
  - what
- id: no-erc1271-legacy
  bytecode: '0x591f62ae79e827765a88c038a26a959a5c8d42bf'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature(bytes,bytes) selector
  for:
  - what
- id: counter-inc
  bytecode: '0x591f62ae79e827765a88c038a26a959a5c8d42bf'
  has: 60016000815461033e90610994565b91905081905550
  says: the counter in slot 1 is read, incremented and stored back after a signature passes
  for:
  - notes
- id: hash-covers
  bytecode: '0x591f62ae79e827765a88c038a26a959a5c8d42bf'
  has: '6001856001543046'
  says: the hash takes the amount, the counter, the contract's address and the chain id
  for:
  - notes
- id: claim-write
  bytecode: '0x591f62ae79e827765a88c038a26a959a5c8d42bf'
  has: 33600260006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff16021790555084600381905550
  says: the recorded-claim entry writes a claimant address into slot 2 and the amount into slot 3
  for:
  - what
- id: setter-write
  bytecode: '0x591f62ae79e827765a88c038a26a959a5c8d42bf'
  has: 806000806101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: changeOwner writes the new address into the stored owner slot
  for:
  - action
- id: pay-caller
  bytecode: '0x591f62ae79e827765a88c038a26a959a5c8d42bf'
  has: 3373ffffffffffffffffffffffffffffffffffffffff166108fc869081150290604051600060405180830381858888f1
  says: the payout is a CALL to the caller with 2300 gas
  for:
  - notes
- id: exec-neg
  call: '0x591f62ae79e827765a88c038a26a959a5c8d42bf'
  fn: withdraw(uint256,uint8,bytes32,bytes32)()
  args:
  - 1
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xd81c7565100c0eb3137121d564103682a3e46af1'
  reverts_with: Signer is not owner
  says: a signature from any other key is refused, even from the owner's own account
  for:
  - evidence-1
  - justification
  - what
- id: exec-2022
  call: '0x591f62ae79e827765a88c038a26a959a5c8d42bf'
  data: '0x5ebfdfc600000000000000000000000000000000000000000000000000038d7ea4c68000000000000000000000000000000000000000000000000000000000000000001b7555fe67be0e8a658781d55854e4aed1d06076d4ed36f1d2bce5117c39cab82f5b848a226def28eacefd3cf877e7c71d84aac2d7793f4a6c9d1267b22734e542'
  from: '0xd81c7565100c0eb3137121d564103682a3e46af1'
  at: 16331162
  is: ''
  says: the stored owner's real December 2022 signature still passes the check when the call is replayed at its
    own block
  for:
  - evidence-2
  - what
- id: stale-sig
  call: '0x591f62ae79e827765a88c038a26a959a5c8d42bf'
  data: '0x5ebfdfc600000000000000000000000000000000000000000000000000038d7ea4c68000000000000000000000000000000000000000000000000000000000000000001b7555fe67be0e8a658781d55854e4aed1d06076d4ed36f1d2bce5117c39cab82f5b848a226def28eacefd3cf877e7c71d84aac2d7793f4a6c9d1267b22734e542'
  from: '0xd81c7565100c0eb3137121d564103682a3e46af1'
  reverts_with: Signer is not owner
  says: 'the used signature no longer verifies: the counter has moved since it was made'
  for:
  - notes
- id: rotate-gate
  call: '0x591f62ae79e827765a88c038a26a959a5c8d42bf'
  fn: changeOwner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Caller is not owner
  says: only the stored owner can replace the key
  for:
  - notes
- id: rotate-owner
  call: '0x591f62ae79e827765a88c038a26a959a5c8d42bf'
  fn: changeOwner(address)()
  args:
  - '0xd81c7565100c0eb3137121d564103682a3e46af1'
  from: '0xd81c7565100c0eb3137121d564103682a3e46af1'
  is: ''
  says: the owner can set the stored key, so the holder can rotate it
  for:
  - action
  - justification
  - what
- id: withdraw-gate
  call: '0x591f62ae79e827765a88c038a26a959a5c8d42bf'
  fn: ownerWithdraw(uint256)()
  args:
  - 1
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Caller is not owner
  says: the direct withdrawal is the stored owner's alone
  for:
  - what
  - whose
- id: withdraw-owner
  call: '0x591f62ae79e827765a88c038a26a959a5c8d42bf'
  fn: ownerWithdraw(uint256)()
  args:
  - 1
  from: '0xd81c7565100c0eb3137121d564103682a3e46af1'
  is: ''
  says: the owner can move held ETH out by direct call, with no signature
  for:
  - what
  - whose
- id: claim-gate
  call: '0x591f62ae79e827765a88c038a26a959a5c8d42bf'
  data: '0xb8cc3d16'
  from: '0xd81c7565100c0eb3137121d564103682a3e46af1'
  reverts: true
  says: the recorded claim's paying step takes only the recorded claimant
  for:
  - notes
- id: tx-2022
  tx: '0xf5d1054b310a0fc639152f36f0bd0e55092008c8fc66d33b47b316a055993d1d'
  to: '0x591f62ae79e827765a88c038a26a959a5c8d42bf'
  ok: true
  says: a real December 2022 payment that the stored owner's signature authorized
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-591f62ae, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-48, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unnamed unverified contract that pays ETH on the stored owner''s signature, at once or as a recorded
    claim; changeOwner (owner-gated, signature-free) replaces the key, ownerWithdraw moves ETH without a signature.
    INFORMATIONAL PQ-17 notice, not LOW: nothing breaks unless the owner account takes real code; every paying path
    sends with a 2300-gas transfer, which the card states. The path is idle, not closed (counter at 11, no claim
    recorded, owner a live key account, the December 2022 call re-runs at its own block). Executed checks back the
    signature check. Reader corrections: whose corrected to operator, since the owner can withdraw the whole balance
    by direct call; and the payment wording no longer names a recipient. Refuter agreed; no objections.'
- who: "reader-48"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: executed checks re-run the owner's real December 2022 signature through the recovery at its own block, the counter has since moved so it fails today, and the owner-gated changeOwner keeps the key rotatable"
  claims: "2adf7b86c73517bf84d23690906bb20fb32ad9cc04735f8b1d77abc7259fb353"
related: []
---

## What happens

The contract pays ETH on the stored owner's signature, at once or as a recorded claim; the owner can also withdraw directly. If the owner's account takes real code, signatures stop verifying and the paid paths stop until a fresh key is set; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x591f62ae79e827765a88c038a26a959a5c8d42bf#code) recovers each signature with the precompile and refuses any address but the stored owner.
- A [December 2022 payment](https://etherscan.io/tx/0xf5d1054b310a0fc639152f36f0bd0e55092008c8fc66d33b47b316a055993d1d) went through on the owner's signature; replayed there, the same call succeeds.

## Reviewer notes

### Mechanism

Two entries take an amount and a signature: withdraw(uint256,uint8,bytes32,bytes32), which pays out the signed amount, and the recorded-claim entry (0x69d1f186), which records a claimant address and the amount for a no-argument entry (0xb8cc3d16) that pays out the recorded claim and zeroes both. Both hash the amount, the stored counter, the contract's address and the chain id, recover the signature with the precompile given all their gas, and compare the recovered address with the low 160 bits of slot 0; a mismatch reverts 'Signer is not owner'. Both advance the counter in slot 1, which nonce() returns, after the check, so one signature cannot be used twice; the December 2022 signature now reverts on the moved counter. changeOwner(address) writes slot 0 behind a gate on the caller ('Caller is not owner'); ownerWithdraw(uint256) pays out the given amount behind the same gate. Every paying path moves ETH with a 2300-gas transfer, so an owner account whose new code refuses such a transfer cannot be paid directly; it can still call changeOwner to hand the key to a fresh account. At the block the owner is 0xd81c7565100c0eb3137121d564103682a3e46af1, a key-held account with 26 outgoing transactions; the counter is 11 and the claim slots are zero, so no claim is recorded. The contract holds 0.004 ETH and nothing called it in the 90 days to the block (the dossier's reads show the last recoveries in January 2023); no function is paused and the paths still run.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the runtime code holds neither the final isValidSignature selector 1626ba7e, nor the push4 form 0b135d3f that recent compilers emit, nor the legacy 20c13b0b form.
- Ruled out: a fixed gas amount for the recovery: both recoveries forward all their gas (GAS immediately before the STATICCALL), and the dossier lists no replays for this contract.
- Ruled out: not in use or closed: this is the only copy of the code, live at this address with a stored owner and 0.004 ETH; the paths still run (the December 2022 call re-runs at its own block and the stale signature now fails on the moved counter), so the contract is idle, not closed.
- Ruled out: a second trusted key or signer set: both recoveries compare the recovered address with the one word at slot 0 alone; no other address is stored (slots 2 and 3 hold only the recorded claim, zero at the block).
- Ruled out: another contract on the path: the only external calls are the signature precompile and the ETH payout; the code delegates to nothing and reads no other contract, and the dossier lists no dependents.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
