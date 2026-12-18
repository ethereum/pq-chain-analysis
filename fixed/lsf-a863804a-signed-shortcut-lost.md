---
id: lsf-a863804a-signed-shortcut-lost
format: 2
title: LSF token permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve stays open to that holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa863804a78d25187a2bc2eb36da2e0f528a5f0e7'
  name: LSF
  code: verified
  code_url: https://etherscan.io/address/0x90e27f69fcd516001d1f8198c09cb9ad39ac3b96#code
  proxy_of: '0x90e27f69fcd516001d1f8198c09cb9ad39ac3b96'
  copies: 1
  upgradeable: 'yes'
  admin: '0xff59fc7b66a52c609ea3fd8a43c90ac75e318ceb'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to approve spenders with approve instead of permit.
evidence_level: source
checks:
- id: permit-recover
  source: '0x90e27f69fcd516001d1f8198c09cb9ad39ac3b96'
  file: draft-ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x90e27f69fcd516001d1f8198c09cb9ad39ac3b96'
  file: draft-ERC20PermitUpgradeable.sol
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder named in the call; nothing else is asked
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x90e27f69fcd516001d1f8198c09cb9ad39ac3b96'
  file: draft-ERC20PermitUpgradeable.sol
  line: 74
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x90e27f69fcd516001d1f8198c09cb9ad39ac3b96'
  file: ECDSAUpgradeable.sol
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls the ecrecover precompile, which under EIP-8151 returns nothing for an account with real
    code
  for:
  - what
- id: approve-twin
  source: '0x90e27f69fcd516001d1f8198c09cb9ad39ac3b96'
  file: ERC20Upgradeable.sol
  lines:
  - 142
  - 143
  has: address owner = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the same allowance for the caller by a plain call, with no signature
  for:
  - action
  - justification
  - what
- id: symbol-src
  source: '0x90e27f69fcd516001d1f8198c09cb9ad39ac3b96'
  file: LSF.sol
  line: 16
  has: __ERC20_init("Longevity.Foundation", "LSF");
  says: the implementation's initializer sets the symbol LSF
  for:
  - what
- id: no-pause
  source: '0x90e27f69fcd516001d1f8198c09cb9ad39ac3b96'
  file: LSF.sol
  line: 11
  has: contract LSF is Initializable, ERC20Upgradeable, ERC20BurnableUpgradeable, ERC20PermitUpgradeable, AccessControlUpgradeable
    {
  says: the token inherits no pausable contract
  for:
  - what
- id: impl-slot
  storage: '0xa863804a78d25187a2bc2eb36da2e0f528a5f0e7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x90e27f69fcd516001d1f8198c09cb9ad39ac3b96'
  says: the proxy's EIP-1967 implementation slot names the LSF implementation
  for:
  - evidence-2
  - what
- id: admin-slot
  storage: '0xa863804a78d25187a2bc2eb36da2e0f528a5f0e7'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0xff59fc7b66a52c609ea3fd8a43c90ac75e318ceb'
  says: the proxy's EIP-1967 admin slot names its admin
  for:
  - evidence-2
- id: admin-impl
  call: '0xff59fc7b66a52c609ea3fd8a43c90ac75e318ceb'
  fn: getProxyImplementation(address)(address)
  args:
  - '0xa863804a78d25187a2bc2eb36da2e0f528a5f0e7'
  is: '0x90e27f69fcd516001d1f8198c09cb9ad39ac3b96'
  says: the admin is a ProxyAdmin that manages this proxy
  for:
  - evidence-2
- id: admin-owner
  call: '0xff59fc7b66a52c609ea3fd8a43c90ac75e318ceb'
  fn: owner()(address)
  is: '0x3c02cf8155527bd4e7f786cea31bae261a0d93a6'
  says: who owns the ProxyAdmin and can upgrade the proxy
  for:
  - notes
- id: initialized
  storage: '0xa863804a78d25187a2bc2eb36da2e0f528a5f0e7'
  slot: '0x0'
  is: 1
  says: the token was set up at the proxy, so its permit domain is set
  for:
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
- who: r-a863804a, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): the LSF token proxy''s permit recovers
    the holder with ECDSA only, beside the direct approve. Live: the proxy is set up and the token has no pause.
    The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer == owner (draft-ERC20PermitUpgradeable.sol:71-74) beside approve (ERC20Upgradeable.sol:141-145); proxy slots and initialized slot read as claimed"
  claims: "c7a3f8a96700612b46ae10fd093c0557b5efbb2259b7700f8a69dd052e1d5559"
related: []
---

## What happens

The LSF token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. Permit is open at the block: the token is set up and has no pause. A holder whose account takes real code loses permit; approve still works, as does an EIP-7702 delegation.

## Evidence

- [permit](https://etherscan.io/address/0x90e27f69fcd516001d1f8198c09cb9ad39ac3b96#code) recovers the signer with ECDSA, requires it to equal the holder, then sets the allowance.
- The [token's proxy](https://etherscan.io/address/0xa863804a78d25187a2bc2eb36da2e0f528a5f0e7#code) runs that code: its EIP-1967 slot names it, and its admin contract manages it.

## Reviewer notes

### Mechanism

Users call the proxy, which delegates every call from anyone but its admin to the LSF implementation. permit (ERC20 Permit extension, lines 56-75) checks the deadline, uses the holder's nonce, recovers the signer with the ECDSA library's ecrecover, requires it to equal the owner argument and calls _approve. approve (ERC20, lines 141-145) sets the same allowance for the caller by a plain call. The proxy's admin, a ProxyAdmin owned by 0x3c02cf8155527bd4e7f786cea31bae261a0d93a6, can upgrade the proxy through upgradeTo, which only the admin reaches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit compares the recovered address with the owner and asks nothing else (lines 71-72).
- Ruled out: a fixed gas amount: the library calls the ecrecover builtin, which forwards the gas it needs (ECDSA line 169).
- Ruled out: a signature relied on before it is checked: permit checks it in the same call that sets the allowance.
- Ruled out: a pause or window on permit: the token inherits no pausable contract (LSF line 11), and the deadline and nonce are the signer's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
