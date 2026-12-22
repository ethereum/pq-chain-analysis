---
id: erc1967proxy-e97b7783-signed-shortcut-lost
format: 2
title: XEBB holders whose accounts take real code lose permit and signed delegation
status: candidate
severity: INFORMATIONAL
justification: Only signed approvals and delegations stop for a holder who moves to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe97b7783fa1e8b860a267af4885f9b689502232f'
  name: ERC1967Proxy
  code: bytecode
  code_url: https://etherscan.io/address/0xe97b7783fa1e8b860a267af4885f9b689502232f#code
  proxy_of: '0x1069be3274e334b7b2a51dc8f50452c56f98f58f'
  copies: 1
  upgradeable: 'yes'
  admin: '0x40e8a78ed179be1b2302c5437f19f9d9be258223'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve and delegate by direct call once their accounts take real code; their signatures
  stop counting.
evidence_level: bytecode
checks:
- id: permit-ok
  call: '0xe97b7783fa1e8b860a267af4885f9b689502232f'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c6a27817a32a4005e557f82ccd3be56dbb363b8de8da1879c523c150c9584e1ce2c78830cd5e738056b46ae9ed0903f0a80029cead8a4d6f3427293d93e81fdaa'
  is: 0x
  says: a permit signed with ECDSA by a holder key (here a fresh key) is accepted at the block
  for:
  - what
- id: permit-bad
  call: '0xe97b7783fa1e8b860a267af4885f9b689502232f'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c6a27817a32a4005e557f82ccd3be56dbb363b8de8da1879c523c150c9584e1ce2c78830cd5e738056b46ae9ed0903f0a80029cead8a4d6f3427293d93e81fdaa'
  reverts_with: '0x4b800e46'
  says: 'the same signature for another owner reverts with ERC2612InvalidSigner: the recovered address must equal
    the owner'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dbs-ok
  call: '0xe97b7783fa1e8b860a267af4885f9b689502232f'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b476b899081ed057a6c2729ffd1e9d3094c94764ec3b5c0edf4db9a0f6347a1371bdb8fd3959db974a785f50c3c5d4f1d7560f8c44b507798591048405e8ddc6a'
  is: 0x
  says: delegateBySig with an ECDSA signature is accepted at the block
  for:
  - what
- id: ecrecover
  bytecode: '0x1069be3274e334b7b2a51dc8f50452c56f98f58f'
  has: 60015afa
  says: the implementation calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x1069be3274e334b7b2a51dc8f50452c56f98f58f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: approve
  call: '0xe97b7783fa1e8b860a267af4885f9b689502232f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1000
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: true
  says: a holder approves a spender by a direct call, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  call: '0xe97b7783fa1e8b860a267af4885f9b689502232f'
  fn: delegate(address)()
  args:
  - '0x000000000000000000000000000000000000beef'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: []
  says: a holder delegates its votes by a direct call, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xe97b7783fa1e8b860a267af4885f9b689502232f'
  fn: owner()(address)
  is: '0x40e8a78ed179be1b2302c5437f19f9d9be258223'
  says: the token's owner at the block
  for:
  - evidence-3
  - what
- id: owner-live
  nonce: '0x40e8a78ed179be1b2302c5437f19f9d9be258223'
  min: 454
  says: the owner key has sent 454 transactions, so it is live
  for:
  - evidence-3
- id: upgrade-owner
  call: '0xe97b7783fa1e8b860a267af4885f9b689502232f'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x1069be3274e334b7b2a51dc8f50452c56f98f58f'
  - 0x
  from: '0x40e8a78ed179be1b2302c5437f19f9d9be258223'
  is: []
  says: the owner can upgrade the proxy's code
  for:
  - evidence-3
  - what
- id: upgrade-other
  call: '0xe97b7783fa1e8b860a267af4885f9b689502232f'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x1069be3274e334b7b2a51dc8f50452c56f98f58f'
  - 0x
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x118cdaa7'
  says: anyone else gets OwnableUnauthorizedAccount
  for:
  - evidence-3
  - what
- id: proxy-name
  source: '0xe97b7783fa1e8b860a267af4885f9b689502232f'
  file: ERC1967Proxy.sol
  line: 15
  has: contract ERC1967Proxy is Proxy {
  says: the verified source at this address names the contract ERC1967Proxy
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e97b7783, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: XEBB Token proxy (unverified implementation): permit and delegateBySig ECDSA-only and live; direct
    approve and delegate work; owner can upgrade. PQ-19 INFORMATIONAL candidate. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: XEBB proxy (unverified implementation): permit and delegateBySig ECDSA-only and live; direct calls work; owner can upgrade. Call checks; stays candidate. PQ-19 INFORMATIONAL."
  claims: "8cc830507a00e522c046994cff5cd5a93433087e4b136086682094cfdfdd72c1"
related: []
---

## What happens

XEBB Token lets a holder approve a spender or delegate votes by an ECDSA signature, or by a direct call. The signed path is live. A holder whose account takes real code loses it; an EIP-7702 delegation keeps working. The owner can replace the code.

## Evidence

- [permit](https://etherscan.io/address/0x1069be3274e334b7b2a51dc8f50452c56f98f58f#code) recovers the signer with ECDSA and reverts when it is not the named owner; the code has no ERC-1271 check.
- Direct [approve and delegate](https://etherscan.io/address/0xe97b7783fa1e8b860a267af4885f9b689502232f) calls succeed for any holder without a signature.
- The [proxy](https://etherscan.io/address/0xe97b7783fa1e8b860a267af4885f9b689502232f#code) accepts an upgrade from its owner and refuses one from anyone else.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation (unverified, 11,521 bytes) is an upgradeable ERC-20 with permit (EIP-2612), votes with delegateBySig, burn, a minter and UUPS upgradeToAndCall guarded by Ownable. Its only ecrecover is a STATICCALL to address 1 with all remaining gas; there is no isValidSignature selector. A permit signed by a fresh key passes at the block; the same signature with another owner reverts with ERC2612InvalidSigner(recovered, owner). delegateBySig makes the recovered address the delegator (nonce checked), so a holder whose account has real code cannot delegate by signature either. approve and delegate work as direct calls. The owner 0x40e8...8223 (an EOA with an EIP-7702 delegation, nonce 454) can upgradeToAndCall; others get OwnableUnauthorizedAccount. MAX_SUPPLY and totalSupply are both 1e26.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a pause: paused() reverts (no such function) and a permit call passes at the block.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e is absent from the implementation.
- Ruled out: a fixed gas amount: the only ecrecover call passes GAS (all remaining gas) to the precompile.
- Ruled out: the minter 0xb3260bc9 (a proof-of-work faucet owned by the same owner): totalMined() is 0 and the supply already equals MAX_SUPPLY; it does not use signatures of holders.

### Questions

- Who holds the supply? The dead address holds 976,378.9 XEBB and the Uniswap V2 pair 0xd857f643 holds 14,697.8 of 100,000,000; the owner, the minter and the proxy hold none. Without a Transfer log scan the other ~99% holders are unknown, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
