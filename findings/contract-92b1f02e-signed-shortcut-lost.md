---
id: contract-92b1f02e-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose signed permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder that moves to real code; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x92b1f02ecc31e027920efb696f6ccdd6058c27b6'
  code: bytecode
  code_url: https://etherscan.io/address/0x92b1f02ecc31e027920efb696f6ccdd6058c27b6#code
  copies: 3
  family: ed03ae138df37b2f302cda6a28039d8f
  admin: '0xf65f96e729b24574849ee9403256c60ff596beeb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code, and that approve called directly keeps
  working.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x92b1f02ecc31e027920efb696f6ccdd6058c27b6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: permit-ok
  call: '0x92b1f02ecc31e027920efb696f6ccdd6058c27b6'
  data: '0xd505accf0000000000000000000000005ed35a99d9a3d52ac74d6a183657239a3a05c7bb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cfdec47d6d7519a4a15f57daf8c8a7d1fed8122db14fe904357544e5e26c2396862a0c143424f20eea509b3691f22b5d580ae9b14e16103531d5a4eddb805c33c'
  is: 0x
  says: a permit signed by the named holder's own key is accepted at the block
  for:
  - justification
  - what
- id: permit-bad
  call: '0x92b1f02ecc31e027920efb696f6ccdd6058c27b6'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cfdec47d6d7519a4a15f57daf8c8a7d1fed8122db14fe904357544e5e26c2396862a0c143424f20eea509b3691f22b5d580ae9b14e16103531d5a4eddb805c33c'
  reverts_with: '0x4b800e46'
  says: 'the same signature naming another holder reverts with ERC2612InvalidSigner: the recovered address must
    equal the holder'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-signer
  bytecode: '0x92b1f02ecc31e027920efb696f6ccdd6058c27b6'
  has: 4b800e46
  says: the code holds the ERC2612InvalidSigner error
  for:
  - evidence-1
- id: ecrecover
  bytecode: '0x92b1f02ecc31e027920efb696f6ccdd6058c27b6'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x92b1f02ecc31e027920efb696f6ccdd6058c27b6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x92b1f02ecc31e027920efb696f6ccdd6058c27b6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: approve
  call: '0x92b1f02ecc31e027920efb696f6ccdd6058c27b6'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  from: '0x000000000000000000000000000000000000bEEF'
  is: true
  says: a holder can approve by a direct call without a signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x92b1f02ecc31e027920efb696f6ccdd6058c27b6'
  fn: totalSupply()(uint256)
  is: '34900000000000000000000'
  says: the token has 34,900 tokens in circulation
  for:
  - notes
- id: unpaused
  call: '0x92b1f02ecc31e027920efb696f6ccdd6058c27b6'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-92b1f02e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Mainnet tSBMB (mSBMB), unverified (bytecode; live calls with a throwaway key): permit passes only
    when ECDSA recovers the named holder, else ERC2612InvalidSigner; no ERC-1271 selector in either form; approve
    works directly; not paused. A holder whose account takes real code loses only permit: PQ-19, INFORMATIONAL.
    Supply 34,900, whose left open. Refuter agreed on every part. Candidate: bytecode evidence. No corrections.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: calls at the block: a holder key's permit passes and the same signature for another holder reverts ERC2612InvalidSigner; approve works directly; no ERC-1271 selector in any form; supply 34,900 at 18 decimals"
  claims: "7395304f6272d648f93f7f503b44b4f6fbedac98a87f6181008236d89bacdb69"
related: []
---

## What happens

This token lets a holder approve a spender with a signed permit or by calling approve directly. Permit accepts only an ECDSA signature that recovers to the holder, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x92b1f02ecc31e027920efb696f6ccdd6058c27b6#code) recovers the signer with ECDSA and reverts with ERC2612InvalidSigner unless it is the named holder; the code has no ERC-1271 check.

## Reviewer notes

### Mechanism

Unverified bytecode of an OpenZeppelin v5-style ERC20Permit token (name() returns 'Mainnet tSBMB', symbol 'mSBMB'). permit (0xd505accf) checks the deadline (ERC2612ExpiredSignature), increments nonces[owner], builds the EIP-712 digest with the Permit typehash 0x6e71edae..., recovers it through the ecrecover precompile (PUSH1 0x01 GAS STATICCALL, all gas forwarded) and reverts with ERC2612InvalidSigner(recovered, owner) unless the recovered address equals the owner argument; then it sets the allowance and emits Approval. A permit signed by a fresh key at the block succeeds in an eth_call; the same signature with another owner reverts with ERC2612InvalidSigner. approve (0x095ea7b3) sets the allowance for msg.sender without a signature and returns true at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount to the precompile: the only ecrecover staticcall forwards GAS, so nothing breaks under the change by itself.
- Ruled out: an unused address: totalSupply is 34,900 tokens at the block, the owner holds none, and eip712Domain names this address as the verifying contract.
- Ruled out: a pause blocking approve: paused() is false at the block.
- Ruled out: replays: the dossier lists none for this code; two other addresses run the same code and are not covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
