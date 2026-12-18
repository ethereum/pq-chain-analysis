---
id: contract-58497fbd-rotate-signer-before-migrating
format: 2
title: NFT allowlist mint stops if its signer key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x58497fbd4423b8621aadd5fde04444d8d21d14f2'
  code: bytecode
  code_url: https://etherscan.io/address/0x58497fbd4423b8621aadd5fde04444d8d21d14f2#code
  proxy_of: '0x0a206b94da9e1c2533d635307c61a48b3ae52e69'
  copies: 2
  family: 927b528150d8a417de7054e9e0a97748
  upgradeable: 'yes'
  admin: '0x9cc4681687c8db4cc5bb7071dd0dc3e50128098a'
value:
  usd: 8613
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer key with setSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: sigsel
  bytecode: '0x0a206b94da9e1c2533d635307c61a48b3ae52e69'
  has: 63d043298b
  says: the implementation has the signed mint entry point 0xd043298b
  for:
  - what
- id: cmp
  bytecode: '0x0a206b94da9e1c2533d635307c61a48b3ae52e69'
  has: 6112a560ff546101cc565b97469133611fe0565b
  says: the signed mint loads the signer from slot 255 and hashes the caller and chain id before the comparison
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  bytecode: '0x0a206b94da9e1c2533d635307c61a48b3ae52e69'
  has: 60809060015afa15
  says: the recovery is a staticcall to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: badsig
  call: '0x58497fbd4423b8621aadd5fde04444d8d21d14f2'
  data: '0xd043298b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x28c6c06298d514db089934071355e5743bf21d60'
  reverts_with: 'ITER: BADSIG'
  says: a mint in wave 0 with a signature not from the signer passes the wave and time guards and is refused at
    the signature check
  for:
  - evidence-1
  - what
- id: signer
  storage: '0x58497fbd4423b8621aadd5fde04444d8d21d14f2'
  slot: 255
  is: '0x90e0760da9ebc93ebe04ba95a4e3bf6f15b91e50'
  says: the stored signer is 0x90e0760d…
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x90e0760da9ebc93ebe04ba95a4e3bf6f15b91e50'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: token
  call: '0xef8bfc10eb11355b6297e73659851b9ed0e576ef'
  fn: name()(string)
  is: Iterative
  says: the token that wave 0 mints is named Iterative
  for:
  - what
- id: public
  call: '0x58497fbd4423b8621aadd5fde04444d8d21d14f2'
  fn: generalMint(uint256,uint256)()
  args:
  - 0
  - 1
  from: '0x28c6c06298d514db089934071355e5743bf21d60'
  reverts_with: 'ITER: FEE'
  says: 'the public mint takes no signature: it passes the wave, time and cap guards and stops only for the missing
    payment'
  for:
  - what
- id: rotate-owner
  call: '0x58497fbd4423b8621aadd5fde04444d8d21d14f2'
  fn: setSigner(address)()
  args:
  - '0x00000000000000000000000000000000000000bb'
  from: '0x9cc4681687c8db4cc5bb7071dd0dc3e50128098a'
  is: []
  says: the owner can replace the signer with setSigner
  for:
  - action
  - evidence-2
  - justification
- id: rotate-other
  call: '0x58497fbd4423b8621aadd5fde04444d8d21d14f2'
  fn: setSigner(address)()
  args:
  - '0x00000000000000000000000000000000000000bb'
  from: '0x28c6c06298d514db089934071355e5743bf21d60'
  reverts_with: Not manager
  says: another caller cannot replace the signer
  for:
  - action
  - evidence-2
- id: owner
  call: '0x58497fbd4423b8621aadd5fde04444d8d21d14f2'
  fn: owner()(address)
  is: '0x9cc4681687c8db4cc5bb7071dd0dc3e50128098a'
  says: the owner is 0x9cc4…
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: owner-nonce
  nonce: '0x9cc4681687c8db4cc5bb7071dd0dc3e50128098a'
  is: 77
  says: the owner is a live account that has sent 77 transactions
  for:
  - evidence-2
- id: payout
  call: '0x58497fbd4423b8621aadd5fde04444d8d21d14f2'
  fn: PAYOUT()(address)
  is: '0x9cc4681687c8db4cc5bb7071dd0dc3e50128098a'
  says: withdrawals go to the owner's address
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x58497fbd4423b8621aadd5fde04444d8d21d14f2'
  is: 4773000000000000000
  says: the contract holds 4.773 ETH
  for:
  - whose
- id: mint-tx
  tx: '0x48ad6f2124220634a4310815dd8492b789b10f1c50c14301df31a62eb79e704d'
  to: '0x58497fbd4423b8621aadd5fde04444d8d21d14f2'
  ok: true
  says: a real signed mint succeeded through this address in March 2024
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-58497fbd, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17), candidate on bytecode. The Iterative NFT allowlist
    mint checks an ECDSA signature against one stored signer (slot 255), which the owner or manager can replace
    with setSigner; the sale has no end time and 312 of 1,111 are minted, so the path is open. The public generalMint
    needs no signature. The refuter agreed, with no objections; who holds the signer key stays an open question.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed mint compares ecrecover with slot-255 signer (cmp, ecr, badsig reverts ITER: BADSIG); owner 0x9cc4 can setSigner, others get Not manager (rotate-owner, rotate-other)"
  claims: "9be412f52a080642e438b56b45296b8b8d61abdb8045473abf6525dbcbd80dd9"
related: []
---

## What happens

This contract sells mints of the Iterative NFT. Its allowlist mint takes a buyer only with an ECDSA signature from one signer key kept in storage. If that key's account takes real code, the allowlist mint refuses every buyer; an EIP-7702 delegation keeps working. The public mint needs no signature.

## Evidence

- [The code](https://etherscan.io/address/0x0a206b94da9e1c2533d635307c61a48b3ae52e69#code) recovers the buyer's signature and compares it with the stored signer; a mismatch reverts with ITER: BADSIG.
- [The contract](https://etherscan.io/address/0x58497fbd4423b8621aadd5fde04444d8d21d14f2#code) lets its owner replace the signer with setSigner; other callers are refused.

## Reviewer notes

### Mechanism

The proxy (UUPS, implementation 0x0a206b94…) runs unverified code. Selector 0xd043298b(wave, quantity, allowance, signature) checks the wave index against slot 251, the wave start time, the price paid and the per-buyer allowance, then builds an eth_sign-prefixed hash of the caller, the chain id and the arguments, recovers it with the ecrecover precompile forwarding all gas (PUSH1 0x01 GAS STATICCALL), and compares the result with the address in slot 255 (PUSH1 0xff SLOAD ... EQ); a mismatch reverts ITER: BADSIG. At the block a bogus signature from an ordinary account reaches that revert, so the time and wave guards are open. Slot 255 holds 0x90e0760d…, the only address recovered in 34 real mints in March 2024; it has no code and has never sent a transaction. setSigner (0x6c19e783) writes slot 255 and is allowed for the owner (slot 151, 0x9cc4…, an account with 77 transactions) and reverts Not manager for others. generalMint(wave, quantity) needs no signature; at the block it passes the wave, time and cap guards and stops only at ITER: FEE when no ETH is sent (an eth_call with the wave price, 0.0666 ETH, succeeds). withdraw sends the balance to PAYOUT, which is the owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: a fixed gas amount: the recovery call forwards all remaining gas (60015afa), so the higher EIP-8151 price breaks nothing by itself.
- Ruled out: a closed sale: at the block wave 0 is active, 312 of 1,111 tokens are minted, and the signed mint reaches its signature check.
- Ruled out: a signature another party already holds and acts on later: the signature is checked once, when the buyer mints, so this is not a rechecked signature.
- Ruled out: unverified code: the card rests on bytecode and eth_calls at the block; the decompiler output was used only as a lead.

### Questions

- Who holds the signer key 0x90e0760da9ebc93ebe04ba95a4e3bf6f15b91e50? It has never sent a transaction, so the chain does not show whether it is the team's own server key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
