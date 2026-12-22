---
id: contract-60d60dce-rotate-signer-before-migrating
format: 2
title: Paid mint stops if the NFT owner's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the owner moves its account to real code; it can hand ownership to another
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x60d60dcebfb0e23367d3caa63eb249cb7dcda7ce'
  code: bytecode
  code_url: https://etherscan.io/address/0x60d60dcebfb0e23367d3caa63eb249cb7dcda7ce#code
  proxy_of: '0x2b448b7732686a66e6afde5f51153298e86819e3'
  copies: 1
  upgradeable: 'yes'
  admin: '0x125cc34cef45cf47ea8ab6375cedcd4d7b13f394'
value:
  usd: 127
  whose: operator
  basis: held
activity: {}
impact: funds-locked
action: Transfer ownership to a key that stays an ordinary account before moving the owner's account to real code.
evidence_level: bytecode
checks:
- id: mint-sel
  bytecode: '0x2b448b7732686a66e6afde5f51153298e86819e3'
  has: 6394d008ef
  says: the implementation has the payable signed mint
  for:
  - evidence-1
  - what
- id: transfer-sel
  selector: '0x2b448b7732686a66e6afde5f51153298e86819e3'
  fn: transferOwnership(address)
  says: the implementation has transferOwnership
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x60d60dcebfb0e23367d3caa63eb249cb7dcda7ce'
  fn: owner()(address)
  is: '0x90ee54a5027831d472c764528841dfe988e462d7'
  says: the proxy's owner, whose signature the mint requires
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x90ee54a5027831d472c764528841dfe988e462d7'
  is: empty
  says: the owner has no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: name
  call: '0x60d60dcebfb0e23367d3caa63eb249cb7dcda7ce'
  fn: name()(string)
  is: Blockchain Home Registry
  says: the token's name
  for:
  - what
- id: stipend
  bytecode: '0x2b448b7732686a66e6afde5f51153298e86819e3'
  has: 6108fc
  says: the implementation pushes the 2,300-gas transfer stipend
  for:
  - whose
- id: admin-owner
  call: '0x125cc34cef45cf47ea8ab6375cedcd4d7b13f394'
  fn: owner()(address)
  is: '0x90ee54a5027831d472c764528841dfe988e462d7'
  says: the ProxyAdmin is owned by the same key
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x60d60dcebfb0e23367d3caa63eb249cb7dcda7ce'
  is: '70210842464000000'
  says: the proxy holds 0.0702 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-60d60dce-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: the only ETH exit (withdraw) pays the owner by a 2,300-gas transfer and the upgrade path
    needs the same key, so impact is funds-locked, not liveness; whose: the ETH held is the operator''s mint proceeds;
    value.whose should be operator, and the action should also say withdraw first (the card was edited after this
    answer)'
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Added in review (proxy of the removed implementation 0x2b448b77): the Blockchain Home Registry
    mints for buyers only with a signature from its owner, a key account that can hand ownership to another key
    first. Re-rated from LOW to INFORMATIONAL PQ-17. Corrected after the refuter: impact funds-locked (the 0.07
    ETH of mint proceeds leaves only by withdraw, a 2,300-gas transfer to the owner, and the ProxyAdmin is owned
    by the same key) and whose = operator; every other part held.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass; the implementation has the ecrecover signed mint and the owner is a code-less key that can transferOwnership; INFORMATIONAL PQ-17 with funds-locked follows the 2,300-gas withdraw rule (ProxyAdmin owned by the same key)."
  claims: "93d2368b2183a86b66263d3def99abb35198022e0f77ccfa7664aed82e235acd"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: withdraw (0x3ccfd60b) succeeds in eth_call from owner 0x90ee54a5 and reverts from any other caller at block 26438999, so only the owner sends the push of its own mint proceeds to itself (the owner''s ruling on #3455); the mint signer is owner(), which transferOwnership replaces by a direct call behind a plain Ownable check (reverts for others), so the key is replaceable (the owner''s ruling on #3442).'
related: []
---

## What happens

Blockchain Home Registry sells NFTs through a paid mint that needs a signature from the contract's owner. If the owner's account takes real code, those signatures stop verifying and buyers cannot mint; an EIP-7702 delegation keeps working.

## Evidence

- The [implementation's bytecode](https://etherscan.io/address/0x2b448b7732686a66e6afde5f51153298e86819e3#code) has the signed mint (selector 0x94d008ef) and transferOwnership.
- The [owner](https://etherscan.io/address/0x90ee54a5027831d472c764528841dfe988e462d7) is an ordinary account with no code at the block.

## Reviewer notes

### Mechanism

Decompiled implementation 0x2b448b77 (unverified). Function 0x94d008ef(address to, uint256 hash, bytes sig) is payable: it requires msg.value >= the stored price, an unused hash, a 65-byte signature, recovers the signer and requires it equal owner() (revert DIRECT_MINT_DISALLOWED), then mints the next token to 'to' and marks the hash used. transferOwnership (0xf2fde38b) lets the current owner set a new owner. The owner can also mint directly through owner-only 0x1e3c9352, but buyers have no unsigned path. The ETH it holds (mint proceeds) leaves only through withdraw, which sends it to the owner with a 2,300-gas transfer, and the ProxyAdmin that could upgrade it is owned by the same key: if the owner migrates unprepared, that ETH is locked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the decompiled mint compares the recovered address with owner() and asks no contract.
- Ruled out: unused implementation: this proxy is initialized (name set, owner set in slot 0x97).

### Questions

- When was the signed mint last used? Logs were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
