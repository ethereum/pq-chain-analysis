---
id: certcoin-main-a5206d50-signed-shortcut-lost
format: 2
title: Certcoin holders whose accounts take real code lose permit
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
  address: '0xa5206d50679d64b43a8d755ff2454e46a8410827'
  name: Certcoin_Main
  code: verified
  code_url: https://etherscan.io/address/0xdfb6966688e92a5af3c01de32deeb7fbb3f2cd87#code
  proxy_of: '0xdfb6966688e92a5af3c01de32deeb7fbb3f2cd87'
  copies: 2
  family: a770a9cdf34edddae640dbe19c2ce56d
  upgradeable: 'yes'
  admin: '0x3f1ee7dabe77ec24e8e93c9cd5f6c70302a582eb'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: proxy-code
  code: '0xa5206d50679d64b43a8d755ff2454e46a8410827'
  is: contract
  bytes: 225
  says: the address is a contract with 225 bytes of code (the ERC-1967 proxy)
  for:
  - notes
- id: impl-slot
  storage: '0xa5206d50679d64b43a8d755ff2454e46a8410827'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000dfb6966688e92a5af3c01de32deeb7fbb3f2cd87'
  says: the proxy's EIP-1967 implementation slot holds 0xdfb6966688e92a5af3c01de32deeb7fbb3f2cd87
  for:
  - what
- id: no-1271
  bytecode: '0xdfb6966688e92a5af3c01de32deeb7fbb3f2cd87'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xdfb6966688e92a5af3c01de32deeb7fbb3f2cd87'
  has: 20c13b0b
  absent: true
  says: the implementation code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xdfb6966688e92a5af3c01de32deeb7fbb3f2cd87'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0xdfb6966688e92a5af3c01de32deeb7fbb3f2cd87'
  fn: approve(address,uint256)
  says: the implementation code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: permit-body
  source: '0xdfb6966688e92a5af3c01de32deeb7fbb3f2cd87'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 47
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0xdfb6966688e92a5af3c01de32deeb7fbb3f2cd87'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xdfb6966688e92a5af3c01de32deeb7fbb3f2cd87'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 65
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover-line
  source: '0xdfb6966688e92a5af3c01de32deeb7fbb3f2cd87'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0xdfb6966688e92a5af3c01de32deeb7fbb3f2cd87'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 143
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0xa5206d50679d64b43a8d755ff2454e46a8410827'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x3f1ee7dabe77ec24e8e93c9cd5f6c70302a582eb'
  is: true
  says: the owner's direct approve call succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
- id: permit-revert
  call: '0xa5206d50679d64b43a8d755ff2454e46a8410827'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x3f1ee7dabe77ec24e8e93c9cd5f6c70302a582eb'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 9999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf645eedf'
  says: permit with a zero signature reverts in ECDSA recovery with ECDSAInvalidSignature
  for:
  - notes
- id: supply
  call: '0xa5206d50679d64b43a8d755ff2454e46a8410827'
  fn: totalSupply()(uint256)
  is: 10000000000000000000000000000
  says: 'the token has a supply at this address: it is in use here'
  for:
  - notes
- id: symbol
  call: '0xa5206d50679d64b43a8d755ff2454e46a8410827'
  fn: symbol()(string)
  is: CERT
  says: the token's symbol is CERT
  for:
  - what
- id: name
  call: '0xa5206d50679d64b43a8d755ff2454e46a8410827'
  fn: name()(string)
  is: Certcoin
  says: the token's name is Certcoin
  for:
  - what
- id: owner
  call: '0xa5206d50679d64b43a8d755ff2454e46a8410827'
  fn: owner()(address)
  is: '0x3f1ee7dabe77ec24e8e93c9cd5f6c70302a582eb'
  says: the proxy's owner is 0x3f1ee7dabe77ec24e8e93c9cd5f6c70302a582eb
  for:
  - notes
- id: paused
  call: '0xa5206d50679d64b43a8d755ff2454e46a8410827'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-a5206d50, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This address is an initialized, in-use proxy named Certcoin (symbol CERT, totalSupply 1e28) that
    delegates to the implementation 0xdfb6966688e92a5af3c01de32deeb7fbb3f2cd87 (EIP-1967 slot holds it; the owner
    can upgrade the implementation). The implementation''s permit recovers the signer with ECDSA and requires it
    to equal the holder, with no ERC-1271 selector in the runtime code; approve sets the caller''s own allowance
    by a direct call, and an owner approve call succeeds at the block. A holder whose account takes real code loses
    permit; an EIP-7702 delegation keeps working. Migration notice, PQ-19, INFORMATIONAL (the study''s LOW is replaced).
    The fix is a notice: use approve directly once the account takes real code. The refuter agreed without objection.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and checks settle it: the proxy delegates to 0xdfb696, permit recovers with ECDSA and requires the holder with no ERC-1271 path, approve acts directly, and supply is 1e28 (in use)."
  claims: "6f5e8b690c6e9ab6f528c57760ec646a965c8790618b424657a51274c18eb378"
related: []
---

## What happens

The Certcoin token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xdfb6966688e92a5af3c01de32deeb7fbb3f2cd87#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xdfb6966688e92a5af3c01de32deeb7fbb3f2cd87#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy 0xa5206d50679d64b43a8d755ff2454e46a8410827 delegates to 0xdfb6966688e92a5af3c01de32deeb7fbb3f2cd87 (EIP-1967 implementation slot). permit (ERC20PermitUpgradeable.sol, line 47) builds the EIP-712 digest and recovers the signer on line 64 through ECDSA.recover, which calls ecrecover (ECDSA.sol, line 148); line 65 requires the recovered address to equal the holder before _approve on line 69. approve (ERC20Upgradeable.sol, line 143) sets the caller's own allowance. Neither ERC-1271 selector is in the implementation code, and the source calls ECDSA.recover only in permit. Under EIP-8151 ecrecover returns no address for an account with real code, so permit reverts for such a holder; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the implementation code, and permit has no such branch.
- Ruled out: another signed function: the source calls ECDSA.recover only in permit; mint, pause, unpause and the UUPS upgrade are onlyOwner and take no signature.
- Ruled out: an idle or unused copy: this proxy is initialized and in use: name() is Certcoin, symbol() is CERT, totalSupply() is 10000000000000000000000000000 base units, owner() is 0x3f1ee7dabe77ec24e8e93c9cd5f6c70302a582eb and paused() is false.
- Ruled out: a fixed gas limit on the recovery: the source calls the ecrecover builtin (ECDSA.sol, line 148), which forwards the remaining gas, so nothing fails on activation day with nobody migrating.
- Ruled out: the verified source not matching the runtime code: the implementation's runtime code carries the permit and approve selectors and answers name, symbol, totalSupply, owner, paused and approve as the source says; the proxy's runtime code is the ERC-1967 delegatecall and its implementation slot holds 0xdfb6966688e92a5af3c01de32deeb7fbb3f2cd87.
- Ruled out: a different copy of the code: 2 addresses run this code; this card is about this address alone.
- Ruled out: an owner action that closes the issue for holders: the owner 0x3f1ee7dabe77ec24e8e93c9cd5f6c70302a582eb can upgrade the implementation (UUPS, onlyOwner), but that is a contract change; the notice stands for the code as it runs at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
