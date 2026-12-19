---
id: greenroomv2-54041bbf-rotate-signer-before-migrating
format: 2
title: NFT item creation stops if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Only a signer that moves to real code stops counting, and the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x54041bbf04ed7994cb5ac0e3ca421cef5b8ef8b4'
  name: GreenRoomV2
  code: verified
  code_url: https://etherscan.io/address/0x54041bbf04ed7994cb5ac0e3ca421cef5b8ef8b4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd2e2e23b9f82e1351cb38987da181c22d0492aab'
value:
  usd: 36
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner call setSignerAddress with a new key before the signer's account moves to real code.
evidence_level: source
checks:
- id: create
  source: '0x54041bbf04ed7994cb5ac0e3ca421cef5b8ef8b4'
  file: GreenRoomV2.sol
  lines:
  - 2155
  - 2167
  has: signerAddress ==
  says: createItem requires the stored signer address to equal the address recovered from the signature
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x54041bbf04ed7994cb5ac0e3ca421cef5b8ef8b4'
  file: GreenRoomV2.sol
  lines:
  - 2243
  - 2247
  has: ECDSA.recover(
  says: the recovered address comes from plain ECDSA recovery, with no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: newitem
  source: '0x54041bbf04ed7994cb5ac0e3ca421cef5b8ef8b4'
  file: GreenRoomV2.sol
  line: 2174
  has: items[_itemId] = Item(
  says: createItem is where a new item is written
  for:
  - what
- id: rotate
  source: '0x54041bbf04ed7994cb5ac0e3ca421cef5b8ef8b4'
  file: GreenRoomV2.sol
  lines:
  - 2276
  - 2278
  has: function setSignerAddress(address _signerAddress) external onlyOwner
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0x54041bbf04ed7994cb5ac0e3ca421cef5b8ef8b4'
  slot: '0x6'
  is: '0x000000000000000000000000a2bcd5cc70e1e568dd31c475fcb19e8c367b2202'
  says: the stored signer is 0xa2bc...2202
  for:
  - what
- id: signercode
  code: '0xa2bcd5cc70e1e568dd31c475fcb19e8c367b2202'
  is: delegation
  target: '0x0727ca41efc85f75cef26ee48f825893b4836786'
  says: the signer's account holds an EIP-7702 delegation, not real code, so it still recovers today
  for:
  - what
- id: owner
  call: '0x54041bbf04ed7994cb5ac0e3ca421cef5b8ef8b4'
  fn: owner()(address)
  is: '0xd2E2E23b9f82e1351cB38987DA181c22D0492AAB'
  says: the owner is 0xd2e2...2aab
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: ownercode
  code: '0xd2e2e23b9f82e1351cb38987da181c22d0492aab'
  is: empty
  says: the owner is an account without code, so it can send the transaction that replaces the signer
  for:
  - action
  - what
- id: withdraw
  source: '0x54041bbf04ed7994cb5ac0e3ca421cef5b8ef8b4'
  file: GreenRoomV2.sol
  lines:
  - 2280
  - 2281
  has: function withdrawAll() external onlyOwner
  says: only the owner can withdraw what the contract holds, which is the proceeds of its sales
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x54041bbf04ed7994cb5ac0e3ca421cef5b8ef8b4'
  is: '20000000000000000'
  says: the contract holds 0.02 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-54041bbf, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GreenRoomV2: new items are created only for terms signed by its stored ECDSA signer, which holds
    an EIP-7702 delegation (still recovers) at the block; the owner replaces the key with setSignerAddress first.
    A migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL; a candidate. The card makes no dormancy
    claim. The refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: createItem (GreenRoomV2.sol:2155-2167) needs signerAddress == plain ECDSA recovery; items[] is only created there (2174); setSignerAddress (2276) is onlyOwner and the owner is codeless."
  claims: "133cb02ec9aa7f57ec3d39ff3e53cd0aa7d9d753f4f3f0e9e0c5e5ee9738d353"
related: []
---

## What happens

GreenRoomV2 creates a new NFT item only for terms that its stored signer key signed with ECDSA. If that signer's account takes real code, its signatures stop counting; its current EIP-7702 delegation still recovers. The owner, an account without code, can set a new signer.

## Evidence

- [createItem](https://etherscan.io/address/0x54041bbf04ed7994cb5ac0e3ca421cef5b8ef8b4#code) requires the stored signer to have signed the item's terms.
- [setSignerAddress](https://etherscan.io/address/0x54041bbf04ed7994cb5ac0e3ca421cef5b8ef8b4#code) lets the owner replace that signer.

## Reviewer notes

### Mechanism

createItem (lines 2146-2178) requires signerAddress == recoverAddress(...), which is plain OpenZeppelin ECDSA.recover over an EIP-712 hash of the item terms and msg.sender (lines 2234-2248). Only createItem writes a new entry in items (line 2174); updateItem edits existing ones. signerAddress is storage slot 6, set to 0xa2bc...2202 in the constructor and replaceable by the owner with setSignerAddress (line 2276). At the block that signer has an EIP-7702 delegation (0xef0100 + target), which EIP-8151 still recovers; only real code makes its signatures fail. The owner is an account without code. The signer gates nothing else.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: recoverAddress calls ECDSA.recover only (lines 2243-2247).
- Ruled out: a direct path: mint(itemId, quantity) is public and needs no signature (line 2127), but it only sells items that already exist; a new item can be created only through createItem.
- Ruled out: another gate on the signer key: signerAddress is read only in createItem; withdrawAll, updateItem and setSignerAddress are owner-only.
- Ruled out: a proxy admin: the contract is not a proxy and has no upgrade path.
- Ruled out: no call to this contract in the 90 days to the block per the study's table; this is not claimed as dormancy, and the owner can keep using it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
