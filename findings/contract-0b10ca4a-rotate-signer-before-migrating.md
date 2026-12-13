---
id: contract-0b10ca4a-rotate-signer-before-migrating
format: 2
title: USDT voucher payouts stop if the signer key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Payouts work until the signer key moves to real code; the creator can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b10ca4ab3c3225cfec5695d02db56091f02aaaa'
  code: bytecode
  code_url: https://etherscan.io/address/0x0b10ca4ab3c3225cfec5695d02db56091f02aaaa#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 11
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSignerAddr from the creator account before the current signer's account takes real
  code.
evidence_level: bytecode
checks:
- id: target
  call: '0x0b10ca4ab3c3225cfec5695d02db56091f02aaaa'
  fn: getTargetContract()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the token the contract pays out is USDT
  for:
  - what
- id: signer
  call: '0x0b10ca4ab3c3225cfec5695d02db56091f02aaaa'
  fn: getSignerAddr()(address)
  is: '0x25a3c53d711e151cff7bddbb9d7cf266b2c9cf47'
  says: the stored signer key at the block
  for:
  - what
- id: running
  call: '0x0b10ca4ab3c3225cfec5695d02db56091f02aaaa'
  fn: getRuning()(bool)
  is: true
  says: the running flag that gates payouts is on at the block
  for:
  - what
- id: member-gate
  call: '0x0b10ca4ab3c3225cfec5695d02db56091f02aaaa'
  data: '0x85189512000000000000000000000000ab90b1d18037bb139b27f18d4bc687b1e5cb545c00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100b944f42767666110a39a181f26cc9f4cdf278fcd839212e9eca04b7d4ea51dc730484aeecf97ce51a057ddd9d2455a7f8f3e589588f9e90e2d855d2a98a0b4f4000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000009343038303030303030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000183136313636383538333430383233313430383030303030300000000000000000'
  from: '0xa2dcf7c6d076e82a5e21227fc27ae661997dd656'
  reverts_with: 'Modifier: Not a member'
  says: a caller the panel contract does not list as a member is refused
  for:
  - what
- id: member
  call: '0xa4db328ec52d56b53e9a2023110b98e15f201a89'
  fn: isMember(address)(bool)
  args:
  - '0xab90b1d18037bb139b27f18d4bc687b1e5cb545c'
  is: true
  says: the member paid in the past transaction is still a member at the block
  for:
  - notes
- id: signer-error
  call: '0x0b10ca4ab3c3225cfec5695d02db56091f02aaaa'
  data: '0x85189512000000000000000000000000ab90b1d18037bb139b27f18d4bc687b1e5cb545c00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100b944f42767666110a39a181f26cc9f4cdf278fcd839212e9eca04b7d4ea51dc730484aeecf97ce51a057ddd9d2455a7f8f3e589588f9e90e2d855d2a98a0b4f4000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000009343038303030303030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000183136313636383538333430383233313430383030303030300000000000000000'
  from: '0xab90b1d18037bb139b27f18d4bc687b1e5cb545c'
  reverts_with: 'Verify : signer error'
  says: a member's voucher with a changed signature reaches the recovery and is refused because it does not recover
    the stored signer
  for:
  - evidence-2
  - justification
  - what
- id: used
  call: '0x0b10ca4ab3c3225cfec5695d02db56091f02aaaa'
  data: '0x85189512000000000000000000000000ab90b1d18037bb139b27f18d4bc687b1e5cb545c00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100b944f42767666110a39a181f26cc9f4cdf278fcd839212e9eca04b7d4ea51dc730484aeecf97ce51a057ddd9d2455a7f8f3e589588f9e90e2d855d2a98a0b4f5000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000009343038303030303030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000183136313636383538333430383233313430383030303030300000000000000000'
  from: '0xab90b1d18037bb139b27f18d4bc687b1e5cb545c'
  reverts_with: 'Verify : signatrue used'
  says: the voucher of the past payout is refused at the block as already used
  for:
  - evidence-1
- id: past-tx
  tx: '0xbbfca3ab522e9ea6d85c6f5c4f70201ef9db10b7042a3865d2796cde70689f3d'
  to: '0x0b10ca4ab3c3225cfec5695d02db56091f02aaaa'
  ok: true
  says: a member's extractVerify call with a voucher succeeded
  for:
  - evidence-1
  - what
- id: past-transfer
  logs: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000b10ca4ab3c3225cfec5695d02db56091f02aaaa'
  from: 15981074
  to: 15981074
  has: ab90b1d18037bb139b27f18d4bc687b1e5cb545c
  min: 1
  says: in that transaction's block the contract sent USDT to the member
  for:
  - evidence-1
  - what
- id: set-signer-creator
  call: '0x0b10ca4ab3c3225cfec5695d02db56091f02aaaa'
  data: '0x37b3db73000000000000000000000000ab90b1d18037bb139b27f18d4bc687b1e5cb545c'
  from: '0xa2dcf7c6d076e82a5e21227fc27ae661997dd656'
  is: 0x
  says: setSignerAddr succeeds when the creator calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-signer-other
  call: '0x0b10ca4ab3c3225cfec5695d02db56091f02aaaa'
  fn: setSignerAddr(address)()
  args:
  - '0xab90b1d18037bb139b27f18d4bc687b1e5cb545c'
  from: '0xab90b1d18037bb139b27f18d4bc687b1e5cb545c'
  reverts_with: 'Modifier: The caller is not the creator'
  says: setSignerAddr is refused for any caller but the creator
  for:
  - action
  - evidence-2
- id: creator
  storage: '0x0b10ca4ab3c3225cfec5695d02db56091f02aaaa'
  slot: 0
  is: '0x000000000000000000000001a2dcf7c6d076e82a5e21227fc27ae661997dd656'
  says: slot 0 holds the creator address and the running flag
  for:
  - notes
- id: creator-eoa
  nonce: '0xa2dcf7c6d076e82a5e21227fc27ae661997dd656'
  is: 113
  says: the creator account has sent 113 transactions
  for:
  - notes
- id: creator-code
  code: '0xa2dcf7c6d076e82a5e21227fc27ae661997dd656'
  is: empty
  says: the creator account holds no code
  for:
  - notes
- id: signer-eoa
  code: '0x25a3c53d711e151cff7bddbb9d7cf266b2c9cf47'
  is: empty
  says: the signer account holds no code today, so its signatures still recover
  for:
  - what
- id: stop-creator
  call: '0x0b10ca4ab3c3225cfec5695d02db56091f02aaaa'
  data: '0x289798340000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa2dcf7c6d076e82a5e21227fc27ae661997dd656'
  is: 0x
  says: the creator can switch payouts off
  for:
  - notes
- id: sweep-creator
  call: '0x0b10ca4ab3c3225cfec5695d02db56091f02aaaa'
  data: '0x6982fb9e000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000a2dcf7c6d076e82a5e21227fc27ae661997dd6560000000000000000000000000000000000000000000000000000000000ab0158'
  from: '0xa2dcf7c6d076e82a5e21227fc27ae661997dd656'
  is: 0x
  says: the creator can move the held USDT out without any voucher
  for:
  - whose
- id: usdt-held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0b10ca4ab3c3225cfec5695d02db56091f02aaaa'
  is: 11207000
  says: the contract holds 11.207 USDT at the block
  for:
  - whose
- id: msg-prefix
  bytecode: '0x0b10ca4ab3c3225cfec5695d02db56091f02aaaa'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code hashes with the Ethereum Signed Message prefix
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0b10ca4a, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified USDT payout contract, read from bytecode and calls: it pays panel members against
    vouchers whose signature recovers (ecrecover, all gas) to one stored key; a voucher with a changed signature
    reverts ''Verify : signer error''; no ERC-1271. The creator (codeless) replaces the key with setSignerAddr,
    and can already void vouchers or sweep the 11.207 USDT without migrating, so a held voucher adds nothing: migration
    notice under rotate-signer, LOW to INFORMATIONAL. whose operator: the creator can sweep the balance. Refuter
    agreed; no corrections. Candidate: bytecode evidence.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A member's voucher with a changed signature reverts 'Verify : signer error' (signer-error); creator-only setSignerAddr succeeds (set-signer-creator/other); running flag on, member still listed"
  claims: "5161607193bb301b7c7b110feed050ccdd7a5285b4ba0eae0e5b2c595d5cf344"
related: []
---

## What happens

This contract pays USDT to approved members who present a voucher signed by one stored signer key. It is running at the block, and its creator can replace the key. If that key's account takes real code, every voucher fails; an EIP-7702 delegation keeps working.

## Evidence

- [A voucher payout](https://etherscan.io/tx/0xbbfca3ab522e9ea6d85c6f5c4f70201ef9db10b7042a3865d2796cde70689f3d) sent USDT to a member; the same voucher is now refused as used.
- [The code](https://etherscan.io/address/0x0b10ca4ab3c3225cfec5695d02db56091f02aaaa#code) refuses a voucher whose signature is not the stored signer's; only its creator can set a new signer.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. extractVerify(address,string,string,bytes32,bytes32,uint8) requires the running flag (slot 0, byte 20), asks the panel contract in slot 2 isMember(msg.sender), takes a reentrancy lock, requires msg.sender to be the address argument, rejects a signature already marked used (mapping in slot 5), hashes the address and two strings with the Ethereum Signed Message prefix, recovers with ecrecover and requires the result to equal the signer in slot 3 (revert 'Verify : signer error'), parses the first string as an amount and calls transfer on the token in slot 4 (USDT), then marks the signature used. setSignerAddr, setTargetContract, setPanelContract, setIsRuning and outToken(token,to,amount) are restricted to the creator address in slot 0 ('Modifier: The caller is not the creator'). The creator is an account with no code that has sent 113 transactions. The signer has no code and has sent no transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-size path for a signer with code: the signer branch reverts on any recovered address other than the stored signer (the changed-signature call), and no other path pays out on a voucher.
- Ruled out: A rated signed-voucher issue: vouchers are signed by the operator's own key, and the creator can already void them without migrating, by replacing the signer, setting the running flag to false, or moving the USDT out with outToken (all three succeed from the creator in calls at the block).
- Ruled out: Proxy or copy: the code holds no delegatecall per the scan and the dossier lists no copies or proxies.
- Ruled out: A fixed gas amount for the recovery: the call to the precompile passes GAS (opcode 5a before the staticcall), so nothing breaks under EIP-8151 with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
