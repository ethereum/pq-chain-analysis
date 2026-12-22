---
id: usdm-3175b3c6-signed-shortcut-lost
format: 2
title: USDM token permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit by moving its own account to real code; approve still grants the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3175b3c65202099bc14d3056d0b894b42bbb5087'
  name: USDM
  code: verified
  code_url: https://etherscan.io/address/0xc9acbe000213c09152ac2fb33586df286103c82e#code
  proxy_of: '0xc9acbe000213c09152ac2fb33586df286103c82e'
  copies: 2
  family: 14a6aaa3aa5771d2b112b2b9af4a6578
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use approve instead of permit for this token once your account takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0x3175b3c65202099bc14d3056d0b894b42bbb5087'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c9acbe000213c09152ac2fb33586df286103c82e'
  says: the proxy's EIP-1967 implementation slot holds the USDM implementation
  for:
  - evidence-1
  - what
- id: recover
  source: '0xc9acbe000213c09152ac2fb33586df286103c82e'
  file: contracts/USDM.sol
  line: 730
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 Permit hash with ECDSA
  for:
  - evidence-1
  - what
- id: permit
  source: '0xc9acbe000213c09152ac2fb33586df286103c82e'
  file: contracts/USDM.sol
  lines:
  - 732
  - 736
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer is the owner, then sets the allowance
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xc9acbe000213c09152ac2fb33586df286103c82e'
  file: contracts/USDM.sol
  lines:
  - 550
  - 556
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance by a direct call with no signature
  for:
  - action
  - justification
  - what
- id: approve-works
  call: '0x3175b3c65202099bc14d3056d0b894b42bbb5087'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: a direct approve from an account succeeds at the block
  for:
  - action
  - what
- id: no1271
  selector: '0xc9acbe000213c09152ac2fb33586df286103c82e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 entry point
  for:
  - justification
  - what
- id: permit-works
  call: '0x3175b3c65202099bc14d3056d0b894b42bbb5087'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b3790db567840ca6c568bbf799aaaa2fc196947d9d6ace3104d025f9b9bac0b6c45d29427f7fbd4592659e42a1b628e59f4de3067d620d7bd182e1077e019044c'
  is: 0x
  says: a permit signed by a test key over this token's domain passes at the block
  for:
  - what
- id: permit-bad
  call: '0x3175b3c65202099bc14d3056d0b894b42bbb5087'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000dEaD'
  - '2'
  - '4102444800'
  - '27'
  - '0x3790db567840ca6c568bbf799aaaa2fc196947d9d6ace3104d025f9b9bac0b6c'
  - '0x45d29427f7fbd4592659e42a1b628e59f4de3067d620d7bd182e1077e019044c'
  reverts_with: '0x0c4e31980000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead'
  says: the same signature over another value recovers another address and is refused
  for:
  - notes
- id: supply
  call: '0x3175b3c65202099bc14d3056d0b894b42bbb5087'
  fn: totalSupply()(uint256)
  is: 0
  says: no USDM exists at this address at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-3175b3c61, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: USDM proxy set up as Mountain Protocol USD but empty (no supply or shares), not Mountain''s main
    USDM: permit is ECDSA only, no ERC-1271, approve stays open: PQ-19 INFORMATIONAL notice. Refuter agreed. No
    correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (contracts/USDM.sol:730-736) recovers with ECDSA and must equal owner; approve (550-556) grants the same allowance; permit-works shows the signed path live at the block"
  claims: "a1da511087429e907b04166ff172c4875e1c9b904992da327daffb19de2edb1f"
related: []
---

## What happens

This USDM token lets a holder grant an allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps working. No USDM exists at this address at the block.

## Evidence

- [permit](https://etherscan.io/address/0xc9acbe000213c09152ac2fb33586df286103c82e#code) recovers the signer with ECDSA and reverts unless it equals the owner named in the call.

## Reviewer notes

### Mechanism

The address is an ERC1967Proxy whose implementation slot holds 0xc9acbe00 (USDM). permit (contracts/USDM.sol, lines 715-737) checks the deadline, hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with ECDSAUpgradeable.recover (Solidity ecrecover) and reverts ERC2612InvalidSignature unless it equals owner, then sets the allowance. It has no pause or blocklist guard. approve (lines 550-556) sets the same allowance from msg.sender. A test permit signed by private key 1 over this proxy's domain passes at the block, and the same signature over another value reverts ERC2612InvalidSignature, so the signed path is live. The proxy is initialized (name Mountain Protocol USD, rewardMultiplier 1e18), not paused, and its totalSupply and totalShares are 0 at the block. Upgrades go through UUPS, gated by UPGRADE_ROLE.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the implementation has no isValidSignature(bytes32,bytes) selector, and permit compares the recovered address only.
- Ruled out: a closed signed path: permit has no pause, phase or blocklist guard, the token is not paused, and a valid test permit passes at the block.
- Ruled out: a gas amount fixed in the code: the recovery uses the Solidity ecrecover builtin, which forwards all gas.
- Ruled out: an unused implementation: this address is the proxy, initialized with its own name and state; the implementation 0xc9acbe00 is the code it runs.
- Ruled out: the same code as Mountain Protocol's main USDM at 0x59d9356e: that proxy runs another implementation (0x7f2f92c4) at the block, so it is not this card; who deployed this address and whether it is retired was not established (role holders need logs), so no project is named.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
