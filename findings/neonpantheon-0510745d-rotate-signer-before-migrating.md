---
id: neonpantheon-0510745d-rotate-signer-before-migrating
format: 2
title: NeonPantheon mint signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the admin can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0510745d2ca36729bed35c818527c4485912d99e'
  name: NeonPantheon
  code: bytecode
  code_url: https://etherscan.io/address/0x0510745d2ca36729bed35c818527c4485912d99e#code
  proxy_of: '0xd569963722ffb3987e700641ed5239fe9fbac2fa'
  copies: 2
  family: 93e4c50099a9eb92e9424aad7e0524ea
  upgradeable: 'yes'
  admin: '0xae4ad31506e9019ab64931eeb338b2c9a9384d92'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 27
impact: liveness
action: Set a new signer with setSignerAddress before the current signer's account moves to real code, if minting
  reopens.
evidence_level: bytecode
checks:
- id: name
  call: '0x0510745d2ca36729bed35c818527c4485912d99e'
  fn: name()(string)
  is: NeonPantheon
  says: the token names itself NeonPantheon on chain
  for:
  - name
- id: publicgate
  bytecode: '0xd569963722ffb3987e700641ed5239fe9fbac2fa'
  has: 5b61020154600160a01b900460ff1661105457
  says: mint first requires the public sale flag kept in slot 0x201
  for:
  - what
- id: presalegate
  bytecode: '0xd569963722ffb3987e700641ed5239fe9fbac2fa'
  has: 61020154600160a81b900460ff1661
  says: presaleMint first requires the presale flag kept in slot 0x201
  for:
  - what
- id: recover
  bytecode: '0xd569963722ffb3987e700641ed5239fe9fbac2fa'
  has: 5b6000612565838361307f565b610201546001600160a01b03918216911614
  says: the signature check compares the recovered address with the address stored in slot 0x201
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xd569963722ffb3987e700641ed5239fe9fbac2fa'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the recovery calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: signer
  storage: '0x0510745d2ca36729bed35c818527c4485912d99e'
  slot: '0x201'
  is: '0x000000000000000000000101534927dbf024725969eef85e63ded1b821d0eb8f'
  says: the signer is 0x534927db and both sale flags are on
  for:
  - evidence-1
  - what
- id: signercode
  code: '0x534927dbf024725969eef85e63ded1b821d0eb8f'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: supply
  call: '0x0510745d2ca36729bed35c818527c4485912d99e'
  fn: totalSupply()(uint256)
  is: '888'
  says: 888 tokens exist
  for:
  - evidence-2
  - what
- id: limit
  call: '0x0510745d2ca36729bed35c818527c4485912d99e'
  fn: totalSupplyLimit()(uint256)
  is: '888'
  says: the supply limit is 888
  for:
  - evidence-2
  - what
- id: soldout
  bytecode: '0xd569963722ffb3987e700641ed5239fe9fbac2fa'
  has: 5b6101f6546099541061
  says: mint requires totalSupply (slot 0x99) below the limit (slot 0x1f6)
  for:
  - what
- id: presalesoldout
  bytecode: '0xd569963722ffb3987e700641ed5239fe9fbac2fa'
  has: 6101f65460995410
  says: the same supply check appears again, in presaleMint
  for:
  - what
- id: setsigner
  bytecode: '0xd569963722ffb3987e700641ed5239fe9fbac2fa'
  has: 5b600080516020614852833981519152610b11813361246d565b5061020180546001600160a01b0319166001600160a01b0392909216919091179055
  says: setSignerAddress checks the caller's ADMIN_ROLE and writes the new signer into slot 0x201
  for:
  - action
  - evidence-2
  - justification
- id: setlimit
  bytecode: '0xd569963722ffb3987e700641ed5239fe9fbac2fa'
  has: 5b6000805160206148528339815191526113fe813361246d56
  says: setTotalSupplyLimit checks the caller's ADMIN_ROLE
  for:
  - evidence-2
  - what
- id: setlimitstore
  bytecode: '0xd569963722ffb3987e700641ed5239fe9fbac2fa'
  has: 5b506101f655
  says: setTotalSupplyLimit writes the limit into slot 0x1f6
  for:
  - what
- id: adminrole
  call: '0x0510745d2ca36729bed35c818527c4485912d99e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xae4ad31506e9019ab64931eeb338b2c9a9384d92'
  is: 'true'
  says: 0xae4ad315 holds ADMIN_ROLE, the role both setters require
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminlive
  nonce: '0xae4ad31506e9019ab64931eeb338b2c9a9384d92'
  min: 58
  says: the admin account has sent 58 transactions
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0xd569963722ffb3987e700641ed5239fe9fbac2fa'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - what
- id: no1271s
  bytecode: '0xd569963722ffb3987e700641ed5239fe9fbac2fa'
  has: 0b135d3f
  absent: true
  says: the implementation has no shifted ERC-1271 selector
  for:
  - what
- id: proxyno1271
  bytecode: '0x0510745d2ca36729bed35c818527c4485912d99e'
  has: 1626ba7e
  absent: true
  says: the proxy has no ERC-1271 selector
  for:
  - what
- id: proxyno1271s
  bytecode: '0x0510745d2ca36729bed35c818527c4485912d99e'
  has: 0b135d3f
  absent: true
  says: the proxy has no shifted ERC-1271 selector
  for:
  - what
- id: roleconst
  bytecode: '0xd569963722ffb3987e700641ed5239fe9fbac2fa'
  has: a49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775
  says: the role the setters load from code is ADMIN_ROLE
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0510745d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NeonPantheon proxy (implementation unverified, read from bytecode, stays a candidate): mint and
    presaleMint accept a buyer only with an ECDSA signature from the stored signer (no code, nonce 0), all gas forwarded,
    no ERC-1271 selector in either form; the only unsigned mint, gift, is admin-only. The ADMIN_ROLE holder (no
    code, 58 transactions) can replace the signer and raise the limits; minting is closed at 888 of 888. Migration
    notice under PQ-17, INFORMATIONAL (re-rated from the study''s LOW). The refuter agreed on every part.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show recovery compared with slot 0x201 signer; supply equals limit 888 so mint is dormant, as stated; ADMIN_ROLE holder 0xae4ad315 (live) can set signer and limit."
  claims: "873b9d4cbcb05d1b8c13513d54c2bca0578a5abe259540cbc57758470ce67449"
related: []
---

## What happens

NeonPantheon's two mint functions accept a buyer only with a signature from one stored signer key. All 888 tokens are minted, so minting is closed; an admin can reopen it by raising the limit. If the signer's account takes real code, mints fail; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0xd569963722ffb3987e700641ed5239fe9fbac2fa#code) recovers the mint signature with ECDSA and compares it with the signer kept in storage.
- On the [token page](https://etherscan.io/address/0x0510745d2ca36729bed35c818527c4485912d99e#readProxyContract) the total supply equals its limit of 888, and an admin can change the limit and the signer.

## Reviewer notes

### Mechanism

The proxy runs implementation 0xd5699637 (EIP-1967 slot). mint (0x1a2bf8c4) requires publicSaleActive (bit 160 of slot 0x201), then calls the routine at 0x2559, which recovers the signer from the hash and signature through the ecrecover precompile with all gas (STATICCALL at 0x3b1f) and compares it with the address in the low 160 bits of slot 0x201; a mismatch reverts 'Direct minting is not allowed'. It then requires totalSupply (slot 0x99) below totalSupplyLimit (slot 0x1f6), else 'All tokens have been minted'. presaleMint (0xa3b7ca1c) does the same with presaleActive (bit 168) and the same 0x99 < 0x1f6 check. setSignerAddress (0x046dc166) writes slot 0x201's address and setTotalSupplyLimit (0x1b5c1d0e) writes slot 0x1f6; both require ADMIN_ROLE (constant at code offset 0x4852), which 0xae4ad315 holds; it is an account without code that has sent 58 transactions, also owner and proxy admin. At the block both sales flags are on, the signer is 0x534927db (no code, never sent a transaction) and totalSupply equals the limit, 888.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither the proxy nor the implementation contains 0x1626ba7e or its shifted form 0x0b135d3f.
- Ruled out: a path closed for good: the sale is sold out, but the admin, an account without code that has sent 58 transactions, can raise the limit and the presale allocation.
- Ruled out: a mint without the signer: gift (admin only) mints from the giveaway supply, which is used up (135 of 135); burning lowers totalSupply but the public and presale counters stay at their caps.
- Ruled out: a break under EIP-8151 alone: the recovery forwards all gas, and the dossier lists no replay; the 27 recent calls are transfers and approvals, not mints.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
