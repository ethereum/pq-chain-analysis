---
id: kongz-57a204aa-fixed-signer-mint
format: 2
title: Kongz ascension mints wait on the project's fixed signer key vouching
status: candidate
severity: INFORMATIONAL
justification: Ascensions mint only on the fixed signer's signature; holders cannot make that account vouch.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x57a204aa1042f6e66dd7730813f4024114d74f37"
  name: "Kongz"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x57a204aa1042f6e66dd7730813f4024114d74f37#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x5973955ff9a77b4be34f7040fa965894deec6767"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d: 324
  last: 2026-12-18
impact: liveness
unfixed: third-party
action: Ascend any reserved store item before the signer account takes code that does not vouch, or keep the key an EOA.
evidence_level: source
checks:
- id: sigconst
  source: '0x57a204aa1042f6e66dd7730813f4024114d74f37'
  file: Kongz.sol
  line: 2470
  has: address constant public SIGNER = address(0x5E5e683b687f509968D90Acd31ce6b8Cfa3d25E4)
  says: the signer is a constant with no setter
  for:
  - what
  - justification
- id: sigcmp
  source: '0x57a204aa1042f6e66dd7730813f4024114d74f37'
  file: Kongz.sol
  line: 2551
  has: recover(_sig) == SIGNER
  says: the ascension mint is gated on a signature from the fixed signer
  for:
  - evidence-1
  - justification
  - action
- id: sel-ascend
  selector: '0x57a204aa1042f6e66dd7730813f4024114d74f37'
  fn: ascend(uint256,uint256,bytes)
  says: the ascension function selector is in the runtime code
  for:
  - what
- id: signer-code
  code: '0x5e5e683b687f509968d90acd31ce6b8cfa3d25e4'
  is: empty
  says: the signer has no code at the block
  for:
  - action
  - justification
  - evidence-2
- id: notupg
  storage: '0x57a204aa1042f6e66dd7730813f4024114d74f37'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: no EIP-1967 implementation is set
  for:
  - what
sources:
- study: eip-8151-impact
  who: "parithosh:01a25f3a-cd7a"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Kongz mints a Kongz token to whoever calls ascend with a signature from a fixed
signer written into the code as a constant. A holder of the reserved OpenSea
store item submits the call, but cannot make the signer's account vouch once it
has code, so the mint refuses it until the key is replaced.

## Evidence

- [The signature gate](https://etherscan.io/address/0x57a204aa1042f6e66dd7730813f4024114d74f37#code): the mint
  requires the recovered address to equal a constant signer.
- [The signer](https://etherscan.io/address/0x5e5e683b687f509968d90acd31ce6b8cfa3d25e4) is a constant, so no
  setter can replace it; the address has no code at the block.

## Reviewer notes

### Mechanism

ascend(uint256,uint256,bytes) reads the caller's reserved item in the shared
OpenSea storefront, recovers the signature over (id, genes) with ecrecover, and
reverts unless the recovered address equals SIGNER, an address constant with no
setter (Kongz.sol line 2470, compare at line 2551). It then burns the caller's
store item and mints the token to msg.sender. The allowance-based claim() and
the voucher claim path use the Ownable owner, which has a setter, so only
ascend is this card's subject. After the signer's account takes code, the
recovery returns nothing for it unless that code vouches for the one signature
in the caller's transaction, which the caller cannot bring about; ascend
reverts for everyone until the project replaces the key or its new code vouches.

### Checks

- Verified source read on Etherscan (resolved as Kongz.sol by the scaffold);
  the constant at line 2470 and the compare at line 2551 back the claims above.
- eth_getCode at block 26,660,000: 14,777 bytes; not a proxy, no EIP-1967
  implementation set, so the code cannot change.
- The signer address 0x5E5e683b687f509968D90Acd31ce6b8Cfa3d25E4 has no code at
  the block: a live key whose account the holder could move to code.
- Activity: 324 transactions to the address in the 90 days to block 26,660,000
  (Xatu canonical address appearances, tx_to, blocks 26,014,319-26,660,000);
  the last was 2026-12-18. No KongAscended event in that window, so ascents
  themselves were dormant while the contract stayed in use.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.

