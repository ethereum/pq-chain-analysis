---
id: usepools-main-v1-5-057a3048-rotate-signer-before-migrating
format: 2
title: Signed pool exits stop if the oracle's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the oracle's account takes real code, and the owner can list a new oracle key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x057a304816668fe4824227e7459ccbcac4c6f71b'
  name: UsePools_main_V1_5
  code: verified
  code_url: https://etherscan.io/address/0x057a304816668fe4824227e7459ccbcac4c6f71b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9e8c3f4874de273f9ac9ddd278d4604d7652172f'
value:
  usd: 11
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: List a new oracle key with setOracles and remove the old one before the oracle's account takes real code.
evidence_level: bytecode
checks:
- id: verify-listed
  call: '0x057a304816668fe4824227e7459ccbcac4c6f71b'
  fn: _verifyOracleSignature(bytes32,bytes)(bool)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x625704c33dc9ef0c81f521cfac3a731f33800a8a7a99341b638d8e0c64607a3c285d904e2355a2c7da1b4e53673028fcd2de2553f845475df3e191d9c4a874371c'
  override:
    '0x057a304816668fe4824227e7459ccbcac4c6f71b':
      stateDiff:
        '0x8790c3214e827aff5791142cef58005e820af178c6a72561557a8a28621a0977': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: true
  says: an ECDSA signature is accepted once its signer is listed in the oracles mapping
  for:
  - justification
  - what
- id: verify-unlisted
  call: '0x057a304816668fe4824227e7459ccbcac4c6f71b'
  fn: _verifyOracleSignature(bytes32,bytes)(bool)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x625704c33dc9ef0c81f521cfac3a731f33800a8a7a99341b638d8e0c64607a3c285d904e2355a2c7da1b4e53673028fcd2de2553f845475df3e191d9c4a874371c'
  reverts_with: '0xa3402a38'
  says: the same signature from an unlisted signer is refused
  for:
  - what
- id: leave-ok
  call: '0x057a304816668fe4824227e7459ccbcac4c6f71b'
  at: 22134410
  from: '0x429d4b2fc3abc8bef4cabfc34b22d6af5e01e271'
  data: '0x4dcec2a500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000cff06905e000000000000000000000000000000000000000000000000002a19832096a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000004197285c581a7a03fc5c442e09ff645259294376398f79b4a804205c2cc99d5d5b51789ce23e4cb22e3a99aedba203fbfdb31690b59386e7c0f278ff7e27c5e18e1c00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the real leavePool call succeeds with its oracle signature, re-run before its block
  for:
  - evidence-1
  - what
- id: leave-bad
  call: '0x057a304816668fe4824227e7459ccbcac4c6f71b'
  at: 22134410
  from: '0x429d4b2fc3abc8bef4cabfc34b22d6af5e01e271'
  data: '0x4dcec2a500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000cff06905e000000000000000000000000000000000000000000000000002a19832096a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000004100285c581a7a03fc5c442e09ff645259294376398f79b4a804205c2cc99d5d5b51789ce23e4cb22e3a99aedba203fbfdb31690b59386e7c0f278ff7e27c5e18e1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xa3402a38'
  says: the same leavePool call with one byte of the signature changed reverts with the oracle-signature error
  for:
  - evidence-1
  - what
- id: tx-leave
  tx: '0x2bf30dade9aa49765954d6d08eb28d037686030236e8fde0acdb1ab533fdaf17'
  to: '0x057a304816668fe4824227e7459ccbcac4c6f71b'
  ok: true
  says: the real pool exit went through
  for:
  - evidence-1
- id: contrib
  call: '0x057a304816668fe4824227e7459ccbcac4c6f71b'
  fn: userContributions(address,uint256)(uint256)
  args:
  - '0xb0dd17567933fc80810d7fd6b39409eb03dd23a6'
  - 3
  is: 5000000000000000
  says: a user other than the owner has 0.005 ETH recorded in pool 3
  for:
  - what
  - whose
- id: oracle-set
  call: '0x057a304816668fe4824227e7459ccbcac4c6f71b'
  fn: oracles(address)(bool)
  args:
  - '0xc91e0abbb83cf02cf6a3328564cc9b1f719dab36'
  is: true
  says: the current oracle key is listed at the block
  for:
  - evidence-2
  - what
- id: old-removed
  call: '0x057a304816668fe4824227e7459ccbcac4c6f71b'
  fn: oracles(address)(bool)
  args:
  - '0x3f535800749772c48a34c5f9c9b0ab0df272916a'
  is: false
  says: the old oracle key is no longer listed
  for:
  - evidence-2
- id: oracle-code
  code: '0xc91e0abbb83cf02cf6a3328564cc9b1f719dab36'
  is: empty
  says: the oracle account has no code at the block
  for:
  - what
- id: oracle-nonce
  nonce: '0xc91e0abbb83cf02cf6a3328564cc9b1f719dab36'
  is: 0
  says: the oracle key has never sent a transaction, so it is presumed live
  for:
  - what
- id: setter-owner
  call: '0x057a304816668fe4824227e7459ccbcac4c6f71b'
  from: '0x9e8c3f4874de273f9ac9ddd278d4604d7652172f'
  data: '0x30c92d240000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: setOracles from the owner succeeds
  for:
  - action
  - justification
  - what
- id: setter-other
  call: '0x057a304816668fe4824227e7459ccbcac4c6f71b'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0x30c92d240000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa7'
  says: setOracles from any other account reverts as unauthorized
  for:
  - what
- id: owner
  call: '0x057a304816668fe4824227e7459ccbcac4c6f71b'
  fn: owner()(address)
  is: '0x9e8c3f4874de273f9ac9ddd278d4604d7652172f'
  says: the owner at the block
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0x9e8c3f4874de273f9ac9ddd278d4604d7652172f'
  is: 29
  says: the owner account has sent transactions
  for:
  - notes
- id: rotate-tx
  tx: '0x22de4e63660db2609b34a2bf17b3da44a03385053f53c5bdfe7ad6c8811c9e68'
  to: '0x057a304816668fe4824227e7459ccbcac4c6f71b'
  ok: true
  says: the owner's setOracles call that listed the current oracle key succeeded
  for:
  - action
  - evidence-2
- id: remove-tx
  tx: '0xeba8770636a8883cd2728b5a3a93b61e86fed3612050e6ec2e45ad4fbec38eb3'
  to: '0x057a304816668fe4824227e7459ccbcac4c6f71b'
  ok: true
  says: the owner's setOracles call that removed the old oracle key succeeded
  for:
  - action
  - evidence-2
- id: no1271
  bytecode: '0x057a304816668fe4824227e7459ccbcac4c6f71b'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: src-name
  source: '0x057a304816668fe4824227e7459ccbcac4c6f71b'
  file: contracts/UsePools_main.sol
  line: 34
  has: contract UsePools_main_V1_5
  says: the verified source names the contract UsePools_main_V1_5
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-057a3048, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts: the card shows the code as verified, but no verified source exists for this address (dossier
    verified=false, unnamed, evidence bytecode); contract.code should be ''bytecode'' (the card was edited after
    this answer)'
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UsePools_main_V1_5 (verified on Sourcify, exact match; the dossier had read it unverified): leavePool
    accepts only a signature from an oracle key the owner lists (a real exit re-run succeeds, a one-byte change
    reverts 0xa3402a38). The owner (codeless, live) replaced the oracle in April 2026 with setOracles and can do
    so again; anyone can open a new active pool, so the path stays live. It breaks only if the oracle''s holder
    moves that account to real code: migration notice, LOW to INFORMATIONAL, same pattern. Reader corrections after
    the refuter, who objected that the code is unverified: Sourcify shows an exact match, so code stays verified;
    the name comes from the verified source (line 34); the reviewer notes no longer call it unverified. Candidate:
    whose and the other signed functions are open.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A real leavePool passes and reverts 0xa3402a38 with one signature byte changed; _verifyOracleSignature accepts only oracles[signer] (Validation.sol:286-288); owner-only setOracles succeeds"
  claims: "653f7e0bb6dd6e4c79dc590d1f38f20df0c325aa7360ed33b26b1c11d3e3d358"
related: []
---

## What happens

Users put ETH into pools here, and its pool exit leavePool checks a signature from an oracle key the owner lists. The listed key is live; if its account takes real code, its signatures stop counting (an EIP-7702 delegation keeps working). The owner can list a new key.

## Evidence

- A [real pool exit](https://etherscan.io/tx/0x2bf30dade9aa49765954d6d08eb28d037686030236e8fde0acdb1ab533fdaf17) succeeds when re-run before its block, and reverts once one byte of the oracle signature changes.
- The owner [listed the current oracle key](https://etherscan.io/tx/0x22de4e63660db2609b34a2bf17b3da44a03385053f53c5bdfe7ad6c8811c9e68) and then [removed the old one](https://etherscan.io/tx/0xeba8770636a8883cd2728b5a3a93b61e86fed3612050e6ec2e45ad4fbec38eb3).

## Reviewer notes

### Mechanism

Source verified on Sourcify (UsePools_main_V1_5, contracts/UsePools_main.sol); the author judged it by calls before the source was fetched. The public function _verifyOracleSignature(bytes32,bytes) (0x7e3f8aae) recovers the signer of the eth-signed-message hash and accepts it only if oracles(signer) is true (mapping at slot 2); otherwise it reverts with 0xa3402a38. A key-1 signature is accepted once slot keccak(key-1 address, 2) is set to 1 by state override, and reverts without it. leavePool (0x4dcec2a5) uses it: the real exit 0x2bf30dad... re-run at block 22,134,410 returns, and with the first byte of r changed it reverts with the same 0xa3402a38. setOracles(address,bool) (0x30c92d24) writes the list; from the owner 0x9e8c...172f (an account with no code, nonce 29) it succeeds, from another account it reverts OwnableUnauthorizedAccount (0x118cdaa7). The owner deployed this contract (nonce 0) and its only setOracles calls are nonce 1 (list 0x3f53...916a), nonce 26 (list 0xc91e...ab36, block 24,920,148) and nonce 27 (remove 0x3f53, block 24,920,150), found by bisecting its nonce; oracles(0xc91e...) is true at the block, an account with no code and nonce 0, presumed live. redeemShare takes no signature and was not read; other signed functions (setTargetBought, buyTargetPool, cancelOrder, acceptOffer, listOpenSea, allowOffer, forcePoolIsSolded, setNewCollection, resetPool) were not each executed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for an oracle with code: neither selector 0x1626ba7e nor 0x20c13b0b appears in the runtime code.
- Ruled out: path closed: the oracle list holds a live key at the block, and the owner (no code, sent transactions in 2026) can change it.
- Ruled out: the recoveries in the dossier (0x3f53...916a) are of the old oracle key, removed at block 24,920,150; the card speaks of the current key.
- Ruled out: no copies or proxies run this code (dossier copies empty); implementation() returns 0x99f0...c927 but the contract makes no delegatecall (scanner: 0 delegatecalls).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
