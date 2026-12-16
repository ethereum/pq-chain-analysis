---
id: aid-ea3b9306-signed-shortcut-lost
format: 2
title: AID Token holders whose accounts take real code lose signed permits
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed permit, and only by moving its own account to real code; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea3b9306c77d4ecafcb7f59dcaf15272f6061663'
  name: AID
  code: verified
  code_url: https://etherscan.io/address/0x681e22156741f66e51c4257d3cbf9669b648500d#code
  proxy_of: '0x681e22156741f66e51c4257d3cbf9669b648500d'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders with a direct approve call, not a signed permit, once their accounts take
  real code.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xea3b9306c77d4ecafcb7f59dcaf15272f6061663'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x681e22156741f66e51c4257d3cbf9669b648500d'
  says: the EIP-1967 implementation slot holds the AID implementation
  for:
  - what
- id: initialized
  storage: '0xea3b9306c77d4ecafcb7f59dcaf15272f6061663'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 1
  says: the proxy's initializer has been used
  for:
  - notes
- id: name
  call: '0xea3b9306c77d4ecafcb7f59dcaf15272f6061663'
  fn: name()(string)
  is: AID Token
  says: the token's name is AID Token
  for:
  - what
- id: supply
  call: '0xea3b9306c77d4ecafcb7f59dcaf15272f6061663'
  fn: totalSupply()(uint256)
  is: '75000000000000000000'
  says: total supply is 7.5e19 units
  for:
  - notes
- id: paused
  call: '0xea3b9306c77d4ecafcb7f59dcaf15272f6061663'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - notes
- id: recover
  source: '0x681e22156741f66e51c4257d3cbf9669b648500d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x681e22156741f66e51c4257d3cbf9669b648500d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 65
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the owner
  for:
  - evidence-1
  - justification
  - what
- id: act
  source: '0x681e22156741f66e51c4257d3cbf9669b648500d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 69
  has: _approve(owner, spender, value);
  says: permit then approves the spender for the owner
  for:
  - what
- id: ecdsa
  source: '0x681e22156741f66e51c4257d3cbf9669b648500d'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile with no fixed gas
  for:
  - notes
- id: approve-hdr
  source: '0x681e22156741f66e51c4257d3cbf9669b648500d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 143
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: the token has a direct approve function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-act
  source: '0x681e22156741f66e51c4257d3cbf9669b648500d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 144
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - what
- id: no1271
  bytecode: '0x681e22156741f66e51c4257d3cbf9669b648500d'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0x681e22156741f66e51c4257d3cbf9669b648500d'
  has: 20c13b0b
  absent: true
  says: the implementation code holds no legacy ERC-1271 selector
  for:
  - notes
- id: valid
  call: '0xea3b9306c77d4ecafcb7f59dcaf15272f6061663'
  data: '0xd505accf000000000000000000000000da7bc490f944aa1e9dabc2f98d76dd3062207ae0000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b1fc77b9216e7388fdd8ecc47ced596fa29a0297018cad6977d54b4dc57cafea45e2a680a3e52afe26a80a5371a3ba75dae44211f88ce104682c1885172b3377f'
  is: 0x
  says: a permit with a valid signature from a throwaway key returns
  for:
  - what
- id: changed
  call: '0xea3b9306c77d4ecafcb7f59dcaf15272f6061663'
  data: '0xd505accf000000000000000000000000da7bc490f944aa1e9dabc2f98d76dd3062207ae0000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b1fc77b9216e7388fdd8ecc47ced596fa29a0297018cad6977d54b4dc57cafea45e2a680a3e52afe26a80a5371a3ba75dae44211f88ce104682c1885172b3377f'
  reverts_with: '0x4b800e460000000000000000000000009b6b855a6d04a604a211b9e75669145608e0bc8c000000000000000000000000da7bc490f944aa1e9dabc2f98d76dd3062207ae0'
  says: the same permit with a changed value reverts with the invalid-signer error
  for:
  - what
- id: stub-bad
  call: '0xea3b9306c77d4ecafcb7f59dcaf15272f6061663'
  data: '0xd505accf000000000000000000000000da7bc490f944aa1e9dabc2f98d76dd3062207ae0000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b1fc77b9216e7388fdd8ecc47ced596fa29a0297018cad6977d54b4dc57cafea45e2a680a3e52afe26a80a5371a3ba75dae44211f88ce104682c1885172b3377f'
  override:
    '0xda7bc490f944aa1e9dabc2f98d76dd3062207ae0':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e460000000000000000000000009b6b855a6d04a604a211b9e75669145608e0bc8c000000000000000000000000da7bc490f944aa1e9dabc2f98d76dd3062207ae0'
  says: 'with the owner holding code that answers the ERC-1271 magic value, the bad permit reverts the same way:
    the account is not asked'
  for:
  - evidence-1
  - what
- id: approve-code
  call: '0xea3b9306c77d4ecafcb7f59dcaf15272f6061663'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0xda7bc490f944aa1e9dabc2f98d76dd3062207ae0'
  override:
    '0xda7bc490f944aa1e9dabc2f98d76dd3062207ae0':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  says: approve called from an address holding code returns true
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-ea3b9306, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: AID Token proxy running 0x681e2215: permit ECDSA-only, approve open; supply 7.5e19, not
    paused. PQ-19 INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: aid-ea3b9306-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "83016c7cfb66fb7d2b524773381b33a50e7320fefdecedf278235125e30ac23d"
related: []
---

## What happens

AID Token's permit recovers the signer with ECDSA and approves the spender only if it equals the owner. An owner whose account takes real code loses permit; an EIP-7702 delegation keeps working. A direct approve call still works from an account with code.

## Evidence

- [permit](https://etherscan.io/address/0x681e22156741f66e51c4257d3cbf9669b648500d#code) recovers the signer with ECDSA and reverts unless it equals the owner; there is no ERC-1271 path.
- [approve](https://etherscan.io/address/0x681e22156741f66e51c4257d3cbf9669b648500d#code) sets the caller's allowance directly, with no signature.

## Reviewer notes

### Mechanism

The address is an ERC1967 UUPS proxy whose implementation slot holds 0x681e22156741f66e51c4257d3cbf9669b648500d (AID); it is initialized (Initializable slot 1) and answers name AID Token, version 1, chain 1, this address as its EIP-712 domain. permit (ERC20PermitUpgradeable.sol 47-70) checks the deadline (56), uses the owner's nonce (60), recovers the signer with ECDSA.recover (64), which calls ecrecover with all gas (ECDSA.sol 142), reverts unless signer == owner (65), then _approve(owner, spender, value) (69). No pause flag, role or deny-list check sits on that path: AID only overrides _update, and _approve does not call it. A valid permit from a throwaway key returns; the same with a changed value reverts with ERC2612InvalidSigner, and still does when the owner address holds code that answers the ERC-1271 magic value, so the account is never asked. Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit reverts for it; an EIP-7702 delegation still recovers. approve (ERC20Upgradeable.sol 143-147) sets the caller's allowance with no signature and returns true from an address holding code. paused() reads false and total supply reads 75 tokens (7.5e19 units).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation code holds neither 1626ba7e nor 20c13b0b, and a code-holding owner that answers the magic value is not asked (no1271, no1271-legacy, stub-bad).
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover with no gas operand (ecdsa).
- Ruled out: a guard that closes permit at the block: paused() reads false, and permit's path has no pause, role or deny-list check (paused, valid).
- Ruled out: an unused address: this proxy is initialized and has supply; the implementation 0x681e2215 alone was removed as not in use (impl-slot, initialized, supply).
- Ruled out: other signed paths: AID.sol defines no other function that recovers a signature; mint, burn, bridge and admin functions are role-gated calls.
- Ruled out: who holds DEFAULT_ADMIN_ROLE (who can upgrade) was not read: only role logs show it, and the notice does not depend on it.
- Ruled out: what the contract holds beyond priced tokens (mint pulls an asset into it) was not read; the card makes no claim about holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
