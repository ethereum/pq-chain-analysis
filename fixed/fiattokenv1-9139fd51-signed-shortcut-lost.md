---
id: fiattokenv1-9139fd51-signed-shortcut-lost
format: 2
title: USDX holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9139fd518ab676343305d5a01a1a5c12deb79dce'
  name: FiatTokenV1
  code: verified
  code_url: https://etherscan.io/address/0xc84a75c2ba365e5f7bfd62efb21bb32259609a17#code
  proxy_of: '0xc84a75c2ba365e5f7bfd62efb21bb32259609a17'
  copies: 2
  family: 7245c330a7d41cd3b4c3c1d63cbc35e9
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0x9139fd518ab676343305d5a01a1a5c12deb79dce'
  fn: name()(string)
  is: Trillion USD
  says: the proxy answers the token name Trillion USD at the block
  for:
  - what
- id: symbol
  call: '0x9139fd518ab676343305d5a01a1a5c12deb79dce'
  fn: symbol()(string)
  is: USDX
  says: the proxy answers the token symbol USDX at the block
  for:
  - what
- id: supply
  call: '0x9139fd518ab676343305d5a01a1a5c12deb79dce'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has zero supply at the block
  for:
  - what
- id: paused
  call: '0x9139fd518ab676343305d5a01a1a5c12deb79dce'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: impl
  storage: '0x9139fd518ab676343305d5a01a1a5c12deb79dce'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xc84a75c2ba365e5f7bfd62efb21bb32259609a17'
  says: the EIP-1967 implementation slot names the FiatTokenV1 code the proxy runs
  for:
  - notes
- id: permit-fn
  selector: '0xc84a75c2ba365e5f7bfd62efb21bb32259609a17'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xc84a75c2ba365e5f7bfd62efb21bb32259609a17'
  fn: approve(address,uint256)
  says: the implementation code has a direct approve
  for:
  - what
- id: no-1271
  bytecode: '0xc84a75c2ba365e5f7bfd62efb21bb32259609a17'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xc84a75c2ba365e5f7bfd62efb21bb32259609a17'
  has: 20c13b0b
  absent: true
  says: the implementation code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xc84a75c2ba365e5f7bfd62efb21bb32259609a17'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xc84a75c2ba365e5f7bfd62efb21bb32259609a17'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: the recovered address must equal the holder named in the permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xc84a75c2ba365e5f7bfd62efb21bb32259609a17'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - what
- id: approve-body
  source: '0xc84a75c2ba365e5f7bfd62efb21bb32259609a17'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 159
  has: address owner = _msgSender();
  says: approve sets the allowance of the address that sends the call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-call
  call: '0x9139fd518ab676343305d5a01a1a5c12deb79dce'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 2000000000
  - 27
  - '0x89734042e088fcbd24c2ef93eddd70fbefdeaeb229849bf758b3140bd453a604'
  - '0x18b50eea8e8cdcf1a0bf8fb291d75a9f57f4a6e288ff580968c6f2c1452163c8'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 0x
  says: a valid permit signed by the named holder is accepted at the block
  for:
  - what
- id: approve-call
  call: '0x9139fd518ab676343305d5a01a1a5c12deb79dce'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: a plain account approves by a direct call at the block
  for:
  - action
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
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
- who: r-9139fd51, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This address is an initialized proxy whose EIP-1967 implementation slot names FiatTokenV1 (0xc84a75c2ba365e5f7bfd62efb21bb32259609a17,
    verified). It is a dormant USDX token: totalSupply is 0 at the block, not paused, and a live MINTER_ROLE holder
    can still mint. Its EIP-2612 permit recovers with ecrecover and requires the holder, with no ERC-1271 path,
    so a holder whose account takes real code loses permit while direct approve stays open: migration notice, PQ-19,
    INFORMATIONAL (the study''s LOW is replaced). The fix is a notice: use approve directly once the account takes
    real code. Corrections to the author''s draft: none; the refuter agreed without objection. Ruled out: not a
    retired implementation (it is the proxy itself, initialized and live, with a live minter), no other card covers
    this address or code.'
- who: "reader-121"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The proxy's EIP-1967 slot names FiatTokenV1, whose permit recovers with ecrecover and requires the holder (ERC20PermitUpgradeable.sol 66) with no ERC-1271 selector, approve acts for msg.sender, and the token is dormant but not paused with a live minter."
  claims: "2d44ddcbc451c5bc9839c999dc4be84c510f11e5e18c2cbc2f2de61d0d0c397d"
related: []
---

## What happens

The Trillion USD token (USDX) lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token has zero supply at the block and is not paused.

## Evidence

- [permit](https://etherscan.io/address/0xc84a75c2ba365e5f7bfd62efb21bb32259609a17#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xc84a75c2ba365e5f7bfd62efb21bb32259609a17#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20PermitUpgradeable.sol, lines 49-72) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover (line 66; ECDSA.sol line 142 calls the ecrecover precompile with all remaining gas), and reverts unless the signer equals the named owner (lines 67-69) before _approve sets the allowance (line 71). approve (ERC20Upgradeable.sol, lines 155-159) sets the caller's own allowance with no signature. Nothing calls the holder's account: neither ERC-1271 selector is in the runtime code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. The address is an ERC-1967 proxy whose implementation slot names 0xc84a75c2ba365e5f7bfd62efb21bb32259609a17 (FiatTokenV1, verified source). At the block the proxy answers name Trillion USD, symbol USDX, totalSupply 0 and paused false; the token is dormant and permit is open.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, and permit has no such branch (ERC20PermitUpgradeable.sol lines 49-72).
- Ruled out: another signed function: the verified source has no call to ECDSA.recover or ecrecover except permit and the ECDSA library it calls.
- Ruled out: a fixed gas amount on the recovery: ECDSA.recover calls the ecrecover builtin, which forwards all remaining gas; nothing here fails on activation day by itself.
- Ruled out: not-affected because unused: totalSupply() is 0 at the block, but the proxy is initialized (name Trillion USD and symbol USDX are set), not paused, and a valid permit is accepted at the block; the signed path is open, so the card states the dormancy.
- Ruled out: an implementation-only copy: this address is the proxy itself, and its EIP-1967 implementation slot names the FiatTokenV1 code that answers permit and approve.
- Ruled out: a sender-gas-limits finding: the dossier has no replay or real transaction for this address, so none is cited.
- Ruled out: a different root issue: the recovered address is the holder named in the call, not a stored signer, and a direct approve sets the same allowance, so this is the signed-shortcut notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
