---
id: toadkens-89bf3550-fixed-signer
format: 2
title: Toadkens presale mint stops once its constant signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x89bf355004f031e23bc31110a3f90ed7a485fe1c'
  name: Toadkens
  code: verified
  code_url: https://etherscan.io/address/0x89bf355004f031e23bc31110a3f90ed7a485fe1c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3e0b924b2f618d19f5e14fafd1f25151ecdbf8a8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 23
impact: liveness
unfixed: third-party
action: Keep signer 0x8f20d89b a plain account or an EIP-7702 delegation before turning the presale back on, or
  use the public mint.
evidence_level: source
checks:
- id: const
  source: '0x89bf355004f031e23bc31110a3f90ed7a485fe1c'
  file: Toadkens.sol
  line: 1382
  has: return (_recover(hash, signature) == 0x8f20d89bEe77ea2AbBaF46b5DEF3Ef109ab9d358);
  says: presale mint needs an ECDSA signature from the constant signer
  for:
  - evidence-1
  - justification
  - what
- id: key-eoa
  code: '0x8f20d89bee77ea2abbaf46b5def3ef109ab9d358'
  is: empty
  says: the signer's account has no code
  for:
  - action
- id: pre-off
  call: '0x89bf355004f031e23bc31110a3f90ed7a485fe1c'
  fn: presaleActive()(bool)
  is: 'false'
  says: the presale is off at the block
  for:
  - what
- id: toggle
  source: '0x89bf355004f031e23bc31110a3f90ed7a485fe1c'
  file: Toadkens.sol
  lines:
  - 1508
  - 1509
  has: presaleActive = !presaleActive;
  says: the owner can turn the presale back on
  for:
  - action
  - what
- id: owner
  call: '0x89bf355004f031e23bc31110a3f90ed7a485fe1c'
  fn: owner()(address)
  is: '0x3e0b924b2f618d19f5e14fafd1f25151ecdbf8a8'
  says: the owner
  for:
  - action
- id: owner-n
  nonce: '0x3e0b924b2f618d19f5e14fafd1f25151ecdbf8a8'
  is: '119'
  says: the owner is a live account
  for:
  - action
  - what
- id: sale-on
  call: '0x89bf355004f031e23bc31110a3f90ed7a485fe1c'
  fn: saleActive()(bool)
  is: 'true'
  says: the public mint is open
  for:
  - action
  - justification
  - what
- id: pub
  source: '0x89bf355004f031e23bc31110a3f90ed7a485fe1c'
  file: Toadkens.sol
  lines:
  - 1435
  - 1441
  has: require(saleActive,                                 "Sale must be active to mint");
  says: the public mint needs no signature, at the same price and supply cap
  for:
  - justification
  - what
- id: supply
  call: '0x89bf355004f031e23bc31110a3f90ed7a485fe1c'
  fn: totalSupply()(uint256)
  is: '3433'
  says: 3,433 minted, below the 3,844 public cap
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x89bf355004f031e23bc31110a3f90ed7a485fe1c'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: who-sends
  source: '0x89bf355004f031e23bc31110a3f90ed7a485fe1c'
  file: 'Toadkens.sol'
  line: 1420
  has: 'require(_verify(_hash(msg.sender), signature), "This hash''s signature is invalid.");'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-89bf3550, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: not anyone can mint publicly; mint() refuses contract callers (line 1436), so
    say any externally owned account can mint the same tokens at the same price (the card was edited after this
    answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Toadkens: the presale accepts only a constant signer''s signature, so presale mints stop if it
    takes code; the public mint stays open to any non-contract account at the same price. PQ-17, not PQ-19: the
    signer is a constant third party with no direct path (PR #94''s verifier). Re-rated MEDIUM to INFORMATIONAL.
    The refuter''s wording objection was applied earlier; the reader changed the pattern after the verifier.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "94c33dd9a7dea8340544682a1dae141d52db05052e481c31a42821096296b9c4"
related: []
---

## What happens

Toadkens' presale mint accepts only an ECDSA signature from a signer fixed in the code; the presale is off, and the live owner can turn it back on. If the signer's account takes real code, presale mints revert. The public mint is open, unsigned, same price. Minters can't make the key vouch.

## Evidence

- [_verify](https://etherscan.io/address/0x89bf355004f031e23bc31110a3f90ed7a485fe1c#code) compares the recovered address with 0x8f20d89bEe77ea2AbBaF46b5DEF3Ef109ab9d358.

## Reviewer notes

### Mechanism

mintPresale (line 1418) requires _verify(keccak(msg.sender), signature), which recovers with ECDSA and compares with a constant (line 1382), then presaleActive, at most 2 per wallet, supply <= publicSupply and price per token. mint (line 1434) requires saleActive (true at the block), supply <= publicSupply and the same price, with no signature. The owner (nonce 119) toggles both flags. The contract holds no ETH. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the recovered address is only compared with the constant.
- Ruled out: a closed path: presaleActive is false, but togglePresale (owner, live) can reopen it and 3,433 of 3,844 public tokens are minted.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
