---
id: token-3cb19072-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: permit recovers with ECDSA, an owner's ERC-1271 answer does not help it, and approve returns true
  for the holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3cb19072bebc7076948dee2a6c66c8738d08299f'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x3cb19072bebc7076948dee2a6c66c8738d08299f#code
  copies: 2
  family: eefb7c236a616b7c75f13f52d32ae983
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x3cb19072bebc7076948dee2a6c66c8738d08299f'
  file: src/Token.sol
  has: contract Token is ERC20
  says: the contract declaration line
  line: 11
  for:
  - name
- id: hdr-permit
  source: '0x3cb19072bebc7076948dee2a6c66c8738d08299f'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  has: function permit(
  says: permit is declared here
  line: 42
  for:
  - what
- id: rec-permit
  source: '0x3cb19072bebc7076948dee2a6c66c8738d08299f'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  line: 59
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x3cb19072bebc7076948dee2a6c66c8738d08299f'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  has: if (signer != owner) {
  says: permit compares the recovered address with the owner
  line: 60
  for:
  - evidence-1
  - what
- id: act
  source: '0x3cb19072bebc7076948dee2a6c66c8738d08299f'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  has: _approve(owner, spender, value);
  says: permit approves the spender for the owner
  line: 64
  for:
  - notes
- id: ecrec
  source: '0x3cb19072bebc7076948dee2a6c66c8738d08299f'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls ecrecover
  line: 190
  for:
  - what
- id: no-1271
  bytecode: '0x3cb19072bebc7076948dee2a6c66c8738d08299f'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector bytes are absent from the runtime code
  for:
  - what
- id: supply
  call: '0x3cb19072bebc7076948dee2a6c66c8738d08299f'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: valid
  call: '0x3cb19072bebc7076948dee2a6c66c8738d08299f'
  data: '0xd505accf0000000000000000000000005973263e5aca81a24d436975f0e9a0328510779f0000000000000000000000000000000000000000000000000000000000000abc0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b2638ded009cdfdb7b7d454e43eddb6574884d0f663c6cc16141387e0b95d31f752611d18d533fc14c5da4eccc8af9d02f8590b8deb02c22781f7b53e94b4c419'
  is: 0x
  says: permit with a valid signature of a key whose account has no code, value 1 and the largest 64-bit deadline
    returns without reverting
  for:
  - what
- id: changed
  call: '0x3cb19072bebc7076948dee2a6c66c8738d08299f'
  data: '0xd505accf0000000000000000000000005973263e5aca81a24d436975f0e9a0328510779f0000000000000000000000000000000000000000000000000000000000000abc0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b2638ded009cdfdb7b7d454e43eddb6574884d0f663c6cc16141387e0b95d31f752611d18d533fc14c5da4eccc8af9d02f8590b8deb02c22781f7b53e94b4c419'
  reverts_with: '0x4b800e46'
  says: the same call with another value reverts with the invalid-signer error
  for:
  - what
- id: stub
  call: '0x3cb19072bebc7076948dee2a6c66c8738d08299f'
  data: '0xd505accf0000000000000000000000005973263e5aca81a24d436975f0e9a0328510779f0000000000000000000000000000000000000000000000000000000000000abc0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c3867374c58ba60c021e0c5d53496e9691cffd2fc0d0debe9bae147974c2237dd1b5572ca98efcfe02309317fc6d5031baf6810b4e74a90754b34431f6f9b29cd'
  reverts_with: '0x4b800e46'
  override:
    '0x5973263e5aca81a24d436975f0e9a0328510779f':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: another key's signature for that owner is refused although the owner's code returns the ERC-1271 magic value
  for:
  - justification
  - what
- id: hdr-approve
  source: '0x3cb19072bebc7076948dee2a6c66c8738d08299f'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  has: function approve(address spender, uint256 value)
  says: approve is declared here
  line: 120
  for:
  - evidence-2
  - what
- id: act-approve
  source: '0x3cb19072bebc7076948dee2a6c66c8738d08299f'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  has: _approve(owner, spender, value);
  says: approve approves the spender for the caller
  line: 122
  for:
  - evidence-2
  - what
- id: approve
  call: '0x3cb19072bebc7076948dee2a6c66c8738d08299f'
  data: '0x095ea7b30000000000000000000000000000000000000000000000000000000000000abc0000000000000000000000000000000000000000000000000000000000000005'
  from: '0x5973263e5aca81a24d436975f0e9a0328510779f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a direct approve call from that owner returns true
  for:
  - justification
  - what
- id: hdr-twa
  source: '0x3cb19072bebc7076948dee2a6c66c8738d08299f'
  file: src/Token.sol
  has: function transferWithAuthorization(
  says: a second signed function is declared here
  line: 126
  for:
  - notes
- id: whole-permit
  source: '0x3cb19072bebc7076948dee2a6c66c8738d08299f'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 42
  - 65
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the whole permit function, lines 42 to 65, recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: appr-owner
  source: '0x3cb19072bebc7076948dee2a6c66c8738d08299f'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  line: 121
  has: address owner = _msgSender();
  says: approve takes the owner from the caller
  for:
  - evidence-2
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
- who: r-0x3cb19072, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit recovers with ECDSA, an owner''s ERC-1271 answer does not help it,
    and approve returns true for the holder.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and compares to owner (ERC20Permit.sol:59-60); stub shows ERC-1271 owner refused; approve twin returns true; valid call shows permit live at the block"
  claims: "aacf06b6a665f75ba2abbe6b772625bd315536e561df0d40dfc750e596b4642f"
related: []
---

## What happens

permit recovers the signer with ECDSA and requires it to equal the owner. An owner whose code returns the ERC-1271 magic value is still refused for another key's signature. A direct approve call returns true. A valid permit call succeeds; total supply reads 0.

## Evidence

- [permit](https://etherscan.io/address/0x3cb19072bebc7076948dee2a6c66c8738d08299f#code) recovers the signer with ECDSA and compares it with the owner.
- [approve](https://etherscan.io/address/0x3cb19072bebc7076948dee2a6c66c8738d08299f#code) approves the spender for the caller.

## Reviewer notes

### Mechanism

hdr-permit, rec-permit and cmp read permit; act reads its approval; ecrec reads the recovery call; no-1271 and stub read the owner side; hdr-approve, act-approve and approve read the direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: stub: an owner address whose code returns the magic value is refused, same call as changed but another key's signature.
- Ruled out: hdr-twa: transferWithAuthorization is a second signed function; this card judges permit and approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
