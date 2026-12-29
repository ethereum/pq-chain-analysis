---
id: contract-29654f5d-fixed-signer
format: 2
title: Token sale deposits stop if its approval signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the deposit and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x29654f5d964b261ac20b7afca045f767b65df322'
  code: bytecode
  code_url: https://etherscan.io/address/0x29654f5d964b261ac20b7afca045f767b65df322#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1cf9ffb24cbfb6909950dea1543c121a622d5683'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: "Keep the signer's account free of real code (an EIP-7702 delegation still works), or deploy a new contract with another signer first."
evidence_level: bytecode
checks:
- id: signer
  storage: '0x29654f5d964b261ac20b7afca045f767b65df322'
  slot: '0x4'
  is: '0x000000000000000000000000976ea74026e726554db657fa54763abd0c3a0aa9'
  says: storage slot 4 holds the signer address 0x976ea740
  for:
  - evidence-2
- id: cmp
  bytecode: '0x29654f5d964b261ac20b7afca045f767b65df322'
  has: 600460009054906101000a900473ffffffffffffffffffffffffffffffffffffffff16
  says: the code loads the address in slot 4 for the comparison with the recovered signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: reject
  call: '0x29654f5d964b261ac20b7afca045f767b65df322'
  data: '0x0f5d032a00000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041427e88e20467c7610dd5631de020304ebb006bd48c4ac3284f9f9b16587649b331259f950b68b17e7b1ef9899c3b3815ebcd685b1578860351c3692c062d87e61c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: verification_failed
  says: depositUSDC with a signature from another key reverts with verification_failed
  for:
  - evidence-1
  - justification
  - what
- id: accept
  call: '0x29654f5d964b261ac20b7afca045f767b65df322'
  data: '0x0f5d032a00000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041427e88e20467c7610dd5631de020304ebb006bd48c4ac3284f9f9b16587649b331259f950b68b17e7b1ef9899c3b3815ebcd685b1578860351c3692c062d87e61c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  override:
    '0x29654f5d964b261ac20b7afca045f767b65df322':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: '0xf4059071'
  says: with slot 4 set to the signing key the same call passes the check and fails later at the token pull
  for:
  - evidence-1
  - what
- id: perbuyer1
  call: '0x29654f5d964b261ac20b7afca045f767b65df322'
  fn: getMessageHash()(bytes32)
  from: '0x1111111111111111111111111111111111111111'
  is: '0xefda2c2822100aaf94fb77c3765831ce37fc3c02cbc11603dd6ffa9c0d25ec55'
  says: the signed message depends on the caller (first caller)
  for:
  - what
- id: perbuyer2
  call: '0x29654f5d964b261ac20b7afca045f767b65df322'
  fn: getMessageHash()(bytes32)
  from: '0x2222222222222222222222222222222222222222'
  is: '0x3e52d38afc818492f352a9e01ab9de98dcaab3d6e46c6a62367c4e9ce56d0187'
  says: the signed message depends on the caller (second caller)
  for:
  - what
- id: selsale
  selector: '0x29654f5d964b261ac20b7afca045f767b65df322'
  fn: totalTokensSold()
  says: the contract keeps a count of tokens sold, a token sale
  for:
  - what
- id: paused
  call: '0x29654f5d964b261ac20b7afca045f767b65df322'
  fn: paused()(bool)
  is: false
  says: the sale is not paused at the block
  for:
  - what
- id: stageit
  call: '0x29654f5d964b261ac20b7afca045f767b65df322'
  fn: stageIterator()(uint256)
  is: 0
  says: the sale is in stage 0
  for:
  - what
- id: stages
  call: '0x29654f5d964b261ac20b7afca045f767b65df322'
  fn: numberOfStages()(uint256)
  is: 1
  says: the sale has one stage
  for:
  - what
- id: sigcode
  code: '0x976ea74026e726554db657fa54763abd0c3a0aa9'
  is: delegation
  target: '0x8a67b5020ee254ef48e3b6a04927f39baf7e408a'
  says: the signer holds an EIP-7702 delegation, not real code
  for:
  - evidence-2
- id: signonce
  nonce: '0x976ea74026e726554db657fa54763abd0c3a0aa9'
  is: 312
  says: the signer account has sent 312 transactions
  for:
  - notes
- id: gas
  bytecode: '0x29654f5d964b261ac20b7afca045f767b65df322'
  has: 6020604051602081039080840390855afa
  says: the recovery STATICCALL forwards all remaining gas
  for:
  - notes
- id: owner
  call: '0x29654f5d964b261ac20b7afca045f767b65df322'
  fn: owner()(address)
  is: '0x1cf9ffb24cbfb6909950dea1543c121a622d5683'
  says: the owner in slot 0 differs from the signer in slot 4
  for:
  - notes
- id: "who-sends"
  call: "0x29654f5d964b261ac20b7afca045f767b65df322"
  data: "0x0f5d032a00000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041427e88e20467c7610dd5631de020304ebb006bd48c4ac3284f9f9b16587649b331259f950b68b17e7b1ef9899c3b3815ebcd685b1578860351c3692c062d87e61c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "verification_failed"
  says: "an account with no role gets as far as the signature check: any account can bring the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-29654f5d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty, but the key has no setter and the contract is not upgradeable; it should say to
    deploy a new sale whose signer is a private, replaceable key; evidence-2/what-1: the signer 0x976ea740 is Hardhat''s
    default test account #6 with a published private key (a signature from it passes at the block); the card should
    say so, since anyone, not only the team, holds it (the card was edited after this answer)'
- who: reader-142, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified token sale: six deposit functions require a signature for the caller from the key in
    slot 4, recovered with ecrecover, no ERC-1271; not upgradeable. Moved by the author from rotate-signer-before-migrating
    to fixed-signer; PQ-17, INFORMATIONAL, candidate on bytecode evidence with its open question (who holds the
    key), action left empty. The refuter asked for an action and wording on who holds the key; the reader left both
    out, since the holder is not established. Corrections by the reader after two verify_card rejections: removed
    every claim that nothing writes or replaces the key, and the byte-pattern check behind it.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: slot 4 holds the delegated signer and the reject/accept override calls show deposits gated on it; not paused, stage 0 of 1 with 1841 of 2000 left, so the path is live"
  claims: "cd8b8042034fe52e09aabbad770c74b8f372dae9e7350d609dea77b0be6cfeb7"
related: []
---

## What happens

Each of this token sale's six deposit functions requires a signature made for the caller by one signer key kept in storage. If its account takes real code, deposits fail. Buyers cannot make it vouch; an EIP-7702 delegation keeps working. At the block the sale is not paused and is in its one stage.

## Evidence

- [Bytecode](https://etherscan.io/address/0x29654f5d964b261ac20b7afca045f767b65df322#code): each deposit compares the recovered address with the signer in storage slot 4.
- The signer [0x976ea740](https://etherscan.io/address/0x976ea74026e726554db657fa54763abd0c3a0aa9) holds an EIP-7702 delegation at the block, not real code.

## Reviewer notes

### Mechanism

All six deposit functions (depositCoin, depositCoinTo, depositUSDC, depositUSDCTo, depositUSDT, depositUSDTTo) take a bytes signature. After the pause and reentrancy checks they build a message from the caller's address (getMessageHash changes with the caller), wrap it as an Ethereum signed message, recover it with ecrecover (STATICCALL forwarding all gas) and compare the result with the address in storage slot 4 (bytecode at 0x1d42: PUSH1 4, SLOAD, mask, EQ). A mismatch reverts with verification_failed. With slot 4 overridden to a test key that signed for the caller, the same call passes the check and reverts later with SafeTransferFromFailed, the token pull. The contract is not upgradeable (no DELEGATECALL). Amended text: buyers need the key's signature and lose the deposit when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards GAS, so nothing breaks at activation by itself.
- Ruled out: an ERC-1271 path: the recovered address is compared directly with slot 4; no isValidSignature call exists in the code.
- Ruled out: the key already unusable: the signer is an EOA with nonce 312 and an EIP-7702 delegation at the block, so it signs today.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: read again before the census: open questions answered or dropped where they change nothing.
- 2026-12-29: screened for a reader: the check on the fixed signer now backs the action (#209).
