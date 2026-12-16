---
id: collectibledm-a07afb42-rotate-signer-before-migrating
format: 2
title: 'collectibledm: replace the owner key before its account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner's account takes real code, and the owner can replace its key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa07afb42e2ae6d2b6713bbcc72802ac7f571f68a'
  name: collectibledm
  code: verified
  code_url: https://etherscan.io/address/0xa07afb42e2ae6d2b6713bbcc72802ac7f571f68a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xda49994e683cc25b5a7c1f82ac3ede10b74f2798'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the owner key with transferOwnership before moving the owner's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa07afb42e2ae6d2b6713bbcc72802ac7f571f68a'
  file: collectibledm.sol
  line: 678
  has: require(owner == ecrecover(
  says: verifySign recovers the signature with ecrecover and requires the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: mint-call
  source: '0xa07afb42e2ae6d2b6713bbcc72802ac7f571f68a'
  file: collectibledm.sol
  line: 685
  has: verifySign(uri, _msgSender(), sign);
  says: mint calls verifySign for the caller and URI before minting
  for:
  - evidence-1
  - what
- id: onlyowner
  source: '0xa07afb42e2ae6d2b6713bbcc72802ac7f571f68a'
  file: collectibledm.sol
  line: 654
  has: 'require(owner == msg.sender, "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be the stored owner
  for:
  - action
  - evidence-2
  - justification
- id: setter
  source: '0xa07afb42e2ae6d2b6713bbcc72802ac7f571f68a'
  file: collectibledm.sol
  line: 661
  has: function transferOwnership(address newOwner) external onlyOwner returns(bool){
  says: transferOwnership is callable only by the owner
  for:
  - action
  - evidence-2
  - justification
- id: setter-write
  source: '0xa07afb42e2ae6d2b6713bbcc72802ac7f571f68a'
  file: collectibledm.sol
  line: 664
  has: owner = newOwner;
  says: transferOwnership writes the new owner into storage
  for:
  - action
  - evidence-2
- id: owner-getter
  call: '0xa07afb42e2ae6d2b6713bbcc72802ac7f571f68a'
  fn: owner()(address)
  is: '0xda49994e683cc25b5a7c1f82ac3ede10b74f2798'
  says: the stored owner at the block is 0xda49994e683cc25b5a7c1f82ac3ede10b74f2798
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xda49994e683cc25b5a7c1f82ac3ede10b74f2798'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xa07afb42e2ae6d2b6713bbcc72802ac7f571f68a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xa07afb42e2ae6d2b6713bbcc72802ac7f571f68a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: unused
  call: '0xa07afb42e2ae6d2b6713bbcc72802ac7f571f68a'
  fn: tokenURI(uint256)(string)
  args:
  - 1
  reverts_with: 'ERC1155Metadata: URI query for nonexistent token'
  says: token 1 does not exist at the block
  for:
  - evidence-3
  - what
- id: first-id
  source: '0xa07afb42e2ae6d2b6713bbcc72802ac7f571f68a'
  file: collectibledm.sol
  line: 635
  has: uint256 newItemId = 1;
  says: the first token id minted is 1
  for:
  - evidence-3
  - what
- id: id-increment
  source: '0xa07afb42e2ae6d2b6713bbcc72802ac7f571f68a'
  file: collectibledm.sol
  line: 688
  has: newItemId = newItemId + 1;
  says: newItemId advances after a successful mint
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a07afb42, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): mint trusts an ECDSA signature recovered with
    ecrecover and compared with the stored owner; no ERC-1271 path. The signed path is live and unused at block
    26,438,999; owner is a code-less account that can rotate the key with transferOwnership before migrating. Fix:
    transfer ownership to a new key before that account takes real code. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySign requires owner == ecrecover(...); transferOwnership (onlyOwner) replaces the owner; owner has no code, no ERC-1271, token 1 not minted"
  claims: "93271d158331fde982e5fec5f244b933d5a6ab1e9db87c24fb4aa5157cb569f9"
related: []
---

## What happens

collectibledm mints ERC-1155 tokens after an ECDSA signature recovers to the owner address it stores. If the owner's account takes real code, its signatures stop recovering and mint reverts; an EIP-7702 delegation keeps working. No token has been minted yet.

## Evidence

- [verifySign](https://etherscan.io/address/0xa07afb42e2ae6d2b6713bbcc72802ac7f571f68a#code) recovers the signature with ECDSA and requires the stored owner; the code has no ERC-1271 branch.
- [transferOwnership](https://etherscan.io/address/0xa07afb42e2ae6d2b6713bbcc72802ac7f571f68a#code) lets the current owner replace the key; the owner is an account without code at the block.
- Token 1 does not exist at the block ([contract](https://etherscan.io/address/0xa07afb42e2ae6d2b6713bbcc72802ac7f571f68a#code)): no mint has succeeded yet.

## Reviewer notes

### Mechanism

mint (collectibledm.sol, line 681) checks the nonce and URI are unused, calls verifySign (line 676) on line 685, then _mint (line 686) and advances newItemId (line 688). verifySign hashes this, the caller, the URI and the nonce and on line 678 requires owner == ecrecover(...). owner is a public storage variable (line 636), set in the constructor (line 650) and written by transferOwnership (line 664), which onlyOwner guards (line 654, line 661). Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so the owner's signature stops verifying and mint reverts; an EIP-7702 delegation still recovers. tokenURI(1) reverts at the block, so no token has been minted; the owner has no code, so the path is live and unused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the owner with real code: neither isValidSignature selector is in the bytecode and verifySign compares ecrecover's result directly.
- Ruled out: a second way to create tokens without the owner's signature: the compiled selectors hold one mint function, and only it calls _mint.
- Ruled out: a closed or unset signed path: owner() is a live account without code, transferOwnership is onlyOwner and callable by it, and mint has no pause or supply cap.
- Ruled out: a break under the change without the owner migrating: verifySign forwards all gas to ecrecover and no guard reads a fixed gas amount.
- Ruled out: another address running this code: recipes report no copies, no proxy, no delegate and no 7702 delegation at the block.
- Ruled out: a signature relied on earlier and checked later: mint verifies the signature in the same call that uses it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
