---
id: slickswapv1-98a7af39-signed-shortcut-lost
format: 2
title: SlickSwap wallet loses signed withdrawals if its owner takes real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed, relayed path stops; the owner can still withdraw and upgrade by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x98a7af3950c2bfaca4af6f18b4b209310c63bf59'
  name: SlickSwapV1
  code: verified
  code_url: https://etherscan.io/address/0x48d03c9f1da2472224bd4aca7769021d7e93aa0f#code
  proxy_of: '0x48d03c9f1da2472224bd4aca7769021d7e93aa0f'
  copies: 159
  family: 1055d69625dd78e4bde5c7ac28caccbd
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: recover
  source: '0x48d03c9f1da2472224bd4aca7769021d7e93aa0f'
  file: src/contracts/Ownable.sol
  line: 62
  has: address signer = ecrecover(hash, signature.v, signature.r, signature.s);
  says: the signer of the explicit signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: sigw
  source: '0x48d03c9f1da2472224bd4aca7769021d7e93aa0f'
  file: src/SlickSwapV1.sol
  line: 132
  has: onlySignedBy(_owner,
  says: the relayed withdraw requires the recovered signer to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: directw
  source: '0x48d03c9f1da2472224bd4aca7769021d7e93aa0f'
  file: src/SlickSwapV1.sol
  line: 116
  has: function withdraw(address to, address token, uint256 amount) external onlyBy(_owner)
  says: the direct withdraw is open to the owner as caller, with no signature
  for:
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x98a7af3950c2bfaca4af6f18b4b209310c63bf59'
  fn: _owner()(address)
  is: '0xda611b3339aa6b2680f7f886c89965d02334c472'
  says: the stored owner at the block
  for:
  - what
- id: ownercode
  code: '0xda611b3339aa6b2680f7f886c89965d02334c472'
  is: empty
  says: the owner is a plain account with no code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-98a7af39, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: 'agree: action: left empty though direct call or rotating the owner first would be safe to state; upgradeable
    could be ''yes'' (owner upgrade() at line 73)'
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: SlickSwapV1 wallet (an 80-byte clone of verified implementation 0x48d03c9f; this row stands for
    159 clones, this card is this address only; holds about 2 USD; owner a plain account): the owner''s withdraw
    and upgrade each exist as a direct call (onlyBy, SlickSwapV1.sol lines 73 and 116) and as a relayed ECDSA signature
    (onlySignedBy, no ERC-1271): moved from rotate-signer-before-migrating to signed-shortcut-lost, INFORMATIONAL
    PQ-19, candidate. Refuter agreed; its two small objections left as the author wrote them: the action stays empty
    (nothing shows whether SlickSwap or the user holds the owner key, as the card says) and ''Upgradeable: not established''
    is the tool''s read of a proxy-less clone. The other 158 clones were not read.'
related: []
---

## What happens

This SlickSwap wallet lets its owner withdraw or upgrade either by calling directly or by handing a relayer an ECDSA signature. If the owner's account takes real code, the signed path stops; the direct call still works. An EIP-7702 delegation keeps working.

## Evidence

- [The signed withdraw](https://etherscan.io/address/0x48d03c9f1da2472224bd4aca7769021d7e93aa0f#code) needs the signer to equal the owner; the direct withdraw needs the caller to equal the owner.

## Reviewer notes

### Mechanism

Ownable.onlySignedBy recovers the signer with ecrecover and requires it to equal _owner; onlyBy requires msg.sender == _owner. withdraw and upgrade each exist in both forms, and setNextOwner/acceptNextOwner too. Under EIP-8151 an owner account with real code recovers nothing, so only the direct forms remain.

### Checks

- Header facts: this address alone, at block 26,438,999; 159 addresses run this code.
- Ruled out: an ERC-1271 path: onlySignedBy has none (Ownable.sol lines 58-70).
- Ruled out: recovery is not the only path: direct withdraw and upgrade are open to the owner (SlickSwapV1.sol lines 73 and 116).
- Ruled out: fixed gas: the recovery is a Solidity ecrecover call that forwards the available gas.
- Ruled out: copies: 158 more addresses run this code; their owners are their own.

### Questions

- Who holds the owner key (SlickSwap or the user) is not shown by the chain, so whose money it is and who the action is for are left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
