---
id: contract-f28be03d-signed-shortcut-lost
format: 2
title: IM Miner holders whose accounts take real code lose signed permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder can still call approve directly, so no right is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf28be03d5f087c991a00d5d56997f6075cee0a46'
  code: bytecode
  code_url: https://etherscan.io/address/0xf28be03d5f087c991a00d5d56997f6075cee0a46#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc0c9ae9012cea2d2bfe7b9952fd3e9720aba0085'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 137
impact: liveness
action: Approve spenders with a direct approve call instead of a permit signature after moving the account to real
  code.
evidence_level: bytecode
checks:
- id: name
  call: '0xf28be03d5f087c991a00d5d56997f6075cee0a46'
  fn: name()(string)
  args: []
  is: IM Miner
  says: the token's on-chain name is IM Miner
  for:
  - what
- id: permit-sel
  selector: '0xf28be03d5f087c991a00d5d56997f6075cee0a46'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code exposes EIP-2612 permit
  for:
  - evidence-1
  - justification
  - what
- id: typehash
  bytecode: '0xf28be03d5f087c991a00d5d56997f6075cee0a46'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code hashes the EIP-2612 Permit typehash
  for:
  - what
- id: ecrecover
  bytecode: '0xf28be03d5f087c991a00d5d56997f6075cee0a46'
  has: 60015afa156112df57
  says: the code calls the ecrecover precompile (address 1) forwarding all remaining gas
  for:
  - evidence-1
  - what
- id: signer-cmp
  bytecode: '0xf28be03d5f087c991a00d5d56997f6075cee0a46'
  has: 6325c0072360e11b
  says: the code reverts with ERC2612InvalidSigner when the recovered signer is not the owner
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf28be03d5f087c991a00d5d56997f6075cee0a46'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xf28be03d5f087c991a00d5d56997f6075cee0a46'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: approve-direct
  call: '0xf28be03d5f087c991a00d5d56997f6075cee0a46'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x0000000000000000000000000000000000000001'
  is: 'true'
  says: any holder can set an allowance by a direct approve call, without a signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xf28be03d5f087c991a00d5d56997f6075cee0a46'
  fn: totalSupply()(uint256)
  args: []
  is: '8550000000000000000000000'
  says: 8.55 million tokens are in circulation
  for:
  - whose
- id: self-balance
  call: '0xf28be03d5f087c991a00d5d56997f6075cee0a46'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf28be03d5f087c991a00d5d56997f6075cee0a46'
  is: '855000000000000000105'
  says: the contract itself holds about 855 tokens, 0.01% of supply; the rest belongs to other holders
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f28be03d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: IM Miner (unverified OZ-style ERC20Permit): permit accepts only the holder''s ECDSA signature, direct
    approve stays open; INFORMATIONAL PQ-19, candidate on bytecode. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode builds the Permit digest, calls ecrecover and reverts ERC2612InvalidSigner unless the owner; no ERC-1271 selectors; approve succeeds by direct call"
  claims: "38895deea7281ced4b4aacf9328976adc58d1470f0fa23f533ecd05a5001dca7"
related: []
---

## What happens

The IM Miner token lets a holder approve a spender with a signed permit, which recovers the signer and requires it to be the holder. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and a direct approve call still works.

## Evidence

- The [contract code](https://etherscan.io/address/0xf28be03d5f087c991a00d5d56997f6075cee0a46#code) is unverified; its permit recovers the signer with ECDSA and reverts unless it is the holder.

## Reviewer notes

### Mechanism

Unverified bytecode, read from a disassembly. The dispatcher sends selector 0xd505accf (permit) to offset 0x098c: it checks the deadline, increments the holder's nonce (mapping at slot 7), hashes the EIP-2612 Permit typehash 0x6e71ed..., builds the EIP-712 digest with 0x1901 and the domain separator, and calls the shared recover routine at 0x25d2. That routine rejects high-s values and calls the ecrecover precompile (address 1) with all remaining gas (PUSH1 1, GAS, STATICCALL). Back at 0x0a8c the recovered address is compared with the owner argument; on mismatch it reverts with ERC2612InvalidSigner (0x25c00723 << 1 = 0x4b800e46), else it sets the allowance (0x24d5). This matches OpenZeppelin v5 ERC20Permit. There is no ERC-1271 branch. approve (0x095ea7b3) lets any caller set its own allowance directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all remaining gas (GAS before STATICCALL), so nothing breaks by itself under EIP-8151.
- Ruled out: a lost right: approve is a direct call open to any holder, including one whose account has real code; a read-only approve from an arbitrary address returns true.
- Ruled out: a rechecked signature: a permit is consumed at once (nonce incremented); nobody holds it for later checking on chain.
- Ruled out: copies: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
