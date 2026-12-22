---
id: crypt3dpunks-a50c3499-rotate-signer-before-migrating
format: 2
title: Crypt3DPunks pre-sale fails if its signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Pre-sale is closed and works until the signer's account takes real code; the owner can set a new
  signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa50c349912739a4fe4e50bafd3d8689210642d88'
  name: Crypt3DPunks
  code: verified
  code_url: https://etherscan.io/address/0xa50c349912739a4fe4e50bafd3d8689210642d88#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf312133fe779fe8a2e2e66198fa3075dbab66b27'
value:
  usd: 884
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Set a new signer with setSignerAddress before the current signer's account takes real code.
evidence_level: source
checks:
- id: msg
  source: '0xa50c349912739a4fe4e50bafd3d8689210642d88'
  file: Crypt3DPunks.sol
  line: 1183
  has: keccak256(abi.encodePacked(msg.sender))
  says: the signed message is the caller's address
  for:
  - what
- id: cmp
  source: '0xa50c349912739a4fe4e50bafd3d8689210642d88'
  file: Crypt3DPunks.sol
  lines:
  - 1187
  - 1189
  has: signerAddress ==
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xa50c349912739a4fe4e50bafd3d8689210642d88'
  file: Crypt3DPunks.sol
  line: 1281
  has: require(isValidAccessMessage(v, r, s), "Invalid access message.");
  says: preSaleMint requires the signer's signature
  for:
  - what
- id: setter
  source: '0xa50c349912739a4fe4e50bafd3d8689210642d88'
  file: Crypt3DPunks.sol
  lines:
  - 1165
  - 1167
  has: function setSignerAddress(address signer) external onlyOwner
  says: the owner replaces the signer
  for:
  - action
  - evidence-1
  - justification
- id: reopen
  source: '0xa50c349912739a4fe4e50bafd3d8689210642d88'
  file: Crypt3DPunks.sol
  lines:
  - 1133
  - 1135
  has: function setPreSaleEnd(uint32 end) external onlyOwner
  says: the owner can move the pre-sale end
  for:
  - what
- id: signer
  storage: '0xa50c349912739a4fe4e50bafd3d8689210642d88'
  slot: '0x6'
  is: '0x0000000000000000000000005a8a76ea7278803143294f1f9ce418dd7ed4c564'
  says: the stored signer is set at the block
  for:
  - what
- id: owner
  call: '0xa50c349912739a4fe4e50bafd3d8689210642d88'
  fn: owner()(address)
  is: '0xf312133fe779fe8a2e2e66198fa3075dbab66b27'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0xf312133fe779fe8a2e2e66198fa3075dbab66b27'
  is: empty
  says: the owner is an account without code, able to call
  for:
  - action
  - justification
- id: presale-off
  call: '0xa50c349912739a4fe4e50bafd3d8689210642d88'
  fn: preSaleIsActive()(bool)
  is: 'false'
  says: the pre-sale is closed at the block
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a50c3499, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Crypt3DPunks (verified): the pre-sale mint accepts a buyer only with a signature from the stored
    signer (plain ecrecover, all gas, no ERC-1271); the owner (no code) can replace it with setSignerAddress or
    reopen the pre-sale, which ended in 2022. The public sale (0.07 ETH, 10 per wallet) is a different act from
    the pre-sale (0.05 ETH, 2), so PQ-17. Re-rated from LOW to INFORMATIONAL PQ-17. The refuter agreed.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a passing check and by the verified source (preSaleMint requires the stored signerAddress to equal the ecrecover result, with no ERC-1271 path; an owner without code can rotate the signer and reopen the time-window pre-sale). PQ-17 is rated INFORMATIONAL with impact liveness and a rotate-first action, as the rules require."
  claims: "c6eab3b6d3c785aa8bace7f123036d8f1f6afd816760339fb20ea338fff1480d"
related: []
---

## What happens

The pre-sale mint accepts a buyer only with an ECDSA signature over the buyer's address from one stored signer key. If that key's account takes real code, the signature stops matching; an EIP-7702 delegation keeps working. The pre-sale is closed at this block; the owner can reopen it.

## Evidence

- [isValidAccessMessage](https://etherscan.io/address/0xa50c349912739a4fe4e50bafd3d8689210642d88#code) compares the ecrecover result with the stored signerAddress, and the owner replaces it with setSignerAddress.

## Reviewer notes

### Mechanism

preSaleMint (line 1257) requires preSaleIsActive and isValidAccessMessage(v,r,s) (line 1281). isValidAccessMessage hashes msg.sender (line 1183) with the eth_sign prefix and returns signerAddress == ecrecover(...) (lines 1187-1189), with no ERC-1271 path. signerAddress (storage slot 6) is 0x5a8a76ea7278803143294f1f9ce418dd7ed4c564 at the block; setSignerAddress (onlyOwner, line 1165) replaces it. The owner is an account without code. The pre-sale ended (preSaleIsActive false); setPreSaleEnd (onlyOwner) can reopen it. publicSaleMint (line 1293) mints without a signature at the public price and cap.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path: isValidAccessMessage has none.
- Ruled out: a fixed gas amount: ecrecover is called as a Solidity builtin with all gas.
- Ruled out: path closed for good: the owner is an account without code and can reopen the pre-sale with setPreSaleEnd.
- Ruled out: publicSaleMint mints without a signature, but at the public sale's price and per-wallet cap, so it is not the same act.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
