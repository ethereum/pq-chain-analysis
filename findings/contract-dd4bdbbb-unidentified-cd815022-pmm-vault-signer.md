---
id: contract-dd4bdbbb-unidentified-cd815022-pmm-vault-signer
format: 2
title: Market-maker vault trusts an operator ECDSA key a quantum computer could forge
status: confirmed
severity: LOW
justification: 'LOW: the owner Safe can unflag the operator by calling setOperator, a setting, not an upgrade.'
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdd4bdbbb5e2e69165397f4af16ae520e549da1e4'
  code: decompiled
  code_url: code/0x9ccc309852968117da0c810a134e08d1e5c1a8c28b857d96e4db8fbed5d78825.sol
  proxy_of: '0x1bdb1d6bbe6d3bd03ec2897bcce530926493680f'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbc6eeb953c3f9879da28a8a2b3158c06c7f349a7'
value:
  usd: 34
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Unflag the operator with setOperator from the 2-of-5 Safe now; upgrade only if quoting with operator signatures
  must continue.
evidence_level: bytecode
checks:
- id: sel-ivs
  selector: '0x1bdb1d6bbe6d3bd03ec2897bcce530926493680f'
  fn: isValidSignature(bytes32,bytes)
  says: the implementation exposes the ERC-1271 check
  for:
  - evidence-1
  - what
- id: sel-unw
  bytecode: '0x1bdb1d6bbe6d3bd03ec2897bcce530926493680f'
  has: 630befee98
  says: the implementation dispatches selector 0x0befee98
  for:
  - what
- id: op
  call: '0xdd4bdbbb5e2e69165397f4af16ae520e549da1e4'
  fn: isOperator(address)(bool)
  args:
  - '0xdd5ceab2c1a491f66535ead5426032d70a846490'
  is: true
  says: 0xdd5ceab2 is a flagged operator
  for:
  - evidence-1
  - what
- id: op-eoa
  code: '0xdd5ceab2c1a491f66535ead5426032d70a846490'
  is: empty
  says: the operator is an account with no code
  for:
  - what
- id: unw-op
  call: '0xdd4bdbbb5e2e69165397f4af16ae520e549da1e4'
  data: '0x0befee980000000000000000000000000000000000000000000000000000000000000001'
  from: '0xdd5ceab2c1a491f66535ead5426032d70a846490'
  is: 0x
  says: the operator alone can unwrap the vault's WETH and receive the ETH
  for:
  - what
- id: unw-other
  call: '0xdd4bdbbb5e2e69165397f4af16ae520e549da1e4'
  data: '0x0befee980000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: not permitted
  says: 0x0befee98 is gated on the operator flag
  for:
  - what
- id: maxnum
  call: '0xdd4bdbbb5e2e69165397f4af16ae520e549da1e4'
  fn: maxNum()(uint256)
  is: '100000000000000000'
  says: each operator unwrap is capped at 0.1 ETH
  for:
  - what
- id: owner
  call: '0xdd4bdbbb5e2e69165397f4af16ae520e549da1e4'
  fn: owner()(address)
  is: '0x91fD09982eFFF951df4fF80e7e78fee1981Ac51d'
  says: the vault's owner is Safe 0x91fd0998
  for:
  - whose
- id: setop-safe
  call: '0xdd4bdbbb5e2e69165397f4af16ae520e549da1e4'
  data: '0x558a7297000000000000000000000000dd5ceab2c1a491f66535ead5426032d70a8464900000000000000000000000000000000000000000000000000000000000000000'
  from: '0x91fd09982efff951df4ff80e7e78fee1981ac51d'
  is: 0x
  says: setOperator(0xdd5ceab2, false) succeeds when called from the owner Safe
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setop-other
  call: '0xdd4bdbbb5e2e69165397f4af16ae520e549da1e4'
  data: '0x558a7297000000000000000000000000dd5ceab2c1a491f66535ead5426032d70a8464900000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead'
  says: setOperator reverts OwnableUnauthorizedAccount for a non-owner caller
  for:
  - evidence-2
  - justification
  - what
- id: admin-owner
  call: '0xbc6eeb953c3f9879da28a8a2b3158c06c7f349a7'
  fn: owner()(address)
  is: '0x91fD09982eFFF951df4fF80e7e78fee1981Ac51d'
  says: the same Safe owns the ProxyAdmin that can upgrade the vault
  for:
  - action
  - evidence-3
  - what
- id: safe-thr
  call: '0x91fd09982efff951df4ff80e7e78fee1981ac51d'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs 2 signatures
  for:
  - action
  - evidence-3
  - what
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review08 (bytecode, proxy slots, Safe reads, deployer siblings, token flows)
  date: 2026-11-17
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: RefuterB44b, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Quantum exposure (PQ-4): the PMM vault''s ERC-1271 check accepts an operator''s ECDSA key; the
    owner Safe''s setOperator (checked live) can unflag the operator, closing the forgeable path by a setting: LOW,
    as 0x807cf9a7; the operator can also unwrap the vault''s WETH directly (at most 0.1 ETH per 30 minutes). Re-rated
    MEDIUM to LOW. The first refuter''s objections were applied by the author; a second round agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: re-run: with a test key flagged as operator its signature gets the ERC-1271 answer and another key's doesn't; the 2-of-5 owner Safe can unflag it; the unwrap is capped at 0.1 ETH."
  claims: "4f24276fb1f5506487ad4f9a202162b7892ebed719090f4bd3d0521c92ad18bf"
related: []
---

## What happens

This vault approves any order for a 65-byte signature from its flagged operator, an EOA with a known public key. The operator alone can unwrap the vault's WETH for ETH, up to 0.1 ETH every 30 min. The owner Safe can unflag the operator with setOperator (a setting); it also owns the ProxyAdmin.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x1bdb1d6bbe6d3bd03ec2897bcce530926493680f#code) approves orders signed by a flagged operator.
- [setOperator](https://etherscan.io/address/0x1bdb1d6bbe6d3bd03ec2897bcce530926493680f#code) succeeds from the owner Safe, which can unflag the operator.
- [The ProxyAdmin](https://etherscan.io/address/0xbc6eeb953c3f9879da28a8a2b3158c06c7f349a7#code) that can upgrade the vault is owned by the same Safe.

## Reviewer notes

### Mechanism

EIP-1967 proxy over implementation 0x1bdb1d6bbe6d3bd03ec2897bcce530926493680f. isValidSignature(bytes32,bytes) requires a 65-byte signature, recovers the signer with ECDSA, and returns the ERC-1271 magic value only when storage_map_a[recovered].field_0 is set; isOperator reads that flag and setOperator (owner-only) writes it. 0xdd5ceab2c1a491f66535ead5426032d70a846490 is flagged operator and has sent 83 transactions, so its public key is known to a quantum attacker. Separately, selector 0x0befee98, gated only on isOperator(msg.sender), unwraps WETH and sends the ETH to the caller, capped at maxNum (0.1 ETH) once per 1,800 seconds -- the operator can use this directly, without forging anything, confirmed to succeed from the operator and revert for others. setOperator, multiSend and renounceOwnership require msg.sender == owner (reverting OwnableUnauthorizedAccount otherwise); the owner is Safe 0x91fd0998 (2-of-5, confirmed on chain), which also owns the ProxyAdmin (0xbc6eeb95) that can retarget this proxy's implementation. Because the live owner Safe can unflag the forgeable operator today -- a setting, not an upgrade -- this rates LOW, like the sibling vault 0x807cf9a7.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for an operator with code: isValidSignature's reachable path holds only the length check, the ECDSA recovery and the operator-flag read.
- Ruled out: a CALLER-based bypass of setOperator/multiSend/renounceOwnership: all revert OwnableUnauthorizedAccount (0x118cdaa7) for a caller other than the stored owner.
- Ruled out: 'only the owner Safe can move tokens out': the operator can unwrap and take out WETH as ETH directly through 0x0befee98, capped at 0.1 ETH per 30 minutes.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
