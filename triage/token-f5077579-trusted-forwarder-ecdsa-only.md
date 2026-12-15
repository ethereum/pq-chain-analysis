---
id: token-f5077579-trusted-forwarder-ecdsa-only
format: 2
title: A forged relayed request can move any holder's tokens in this token
status: candidate
severity: HIGH
justification: Its forwarder accepts ECDSA only; an admin role can upgrade, but who holds it is not established.
category: quantum-exposure
pattern: PQ-1
study: null
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf507757996d47db4ce8988da51bee77318e2b7dc'
  name: Token
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xf507757996d47db4ce8988da51bee77318e2b7dc#code
  proxy_of: '0xdbc24a8f7bb96c546f854829959d97852446ec58'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Upgrade to code that trusts a forwarder accepting post-quantum account signatures, before keys can be forged.
evidence_level: source
primitive: ecrecover
checks:
- id: fwd-recover
  source: '0xaa3e82b4c4093b4ba13cb5714382c99adbf750ca'
  file: /Users/dror/IdeaProjects/depl/gsn/packages/contracts/src/forwarder/Forwarder.sol
  line: 139
  has: digest.recover(sig) == req.from
  says: the forwarder accepts a request only if the ECDSA signer is the named user
  for: &id001
  - what
  - evidence-1
  - justification
- id: fwd-append
  source: '0xaa3e82b4c4093b4ba13cb5714382c99adbf750ca'
  file: /Users/dror/IdeaProjects/depl/gsn/packages/contracts/src/forwarder/Forwarder.sol
  line: 67
  has: abi.encodePacked(req.data, req.from)
  says: the forwarder appends the named user to the call it makes
  for:
  - what
  - notes
- id: fwd-no1271
  bytecode: '0xaa3e82b4c4093b4ba13cb5714382c99adbf750ca'
  has: 1626ba7e
  absent: true
  says: the forwarder code has no ERC-1271 isValidSignature selector
  for: *id001
- id: trusts
  call: '0xf507757996d47db4ce8988da51bee77318e2b7dc'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0xaa3e82b4c4093b4ba13cb5714382c99adbf750ca'
  is: true
  says: this contract trusts the forwarder at the block
  for:
  - what
  - evidence-2
  - justification
- id: immut
  source: '0xdbc24a8f7bb96c546f854829959d97852446ec58'
  file: node_modules/@openzeppelin/contracts-upgradeable/metatx/ERC2771ContextUpgradeable.sol
  line: 18
  has: address private immutable _trustedForwarder;
  says: the trusted forwarder is an immutable of the code
  for:
  - evidence-2
  - justification
- id: msgsender
  source: '0xdbc24a8f7bb96c546f854829959d97852446ec58'
  file: contracts/Token.sol
  line: 388
  has: return ERC2771ContextUpgradeable._msgSender();
  says: the token reads the sender through the forwarder context
  for:
  - what
  - evidence-2
- id: transfer
  source: '0xdbc24a8f7bb96c546f854829959d97852446ec58'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  line: 119
  has: address owner = _msgSender();
  says: transfer moves the balance of that sender
  for:
  - what
  - evidence-2
- id: upgrade-role
  source: '0xdbc24a8f7bb96c546f854829959d97852446ec58'
  file: contracts/Token.sol
  line: 190
  has: onlyRole(DEFAULT_ADMIN_ROLE)
  says: only the admin role can upgrade the token
  for:
  - justification
  - action
  - notes
- id: supply
  call: '0xf507757996d47db4ce8988da51bee77318e2b7dc'
  fn: totalSupply()(uint256)
  is: 5302000000000000000000
  says: the token has holders at the block
  for:
  - notes
sources:
- who: casparschwa:T-01a268eb-ba10-75f8-b695-d88751bb149e (Claude)
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews: []
related:
- forwarder-aa3e82b4-signed-shortcut-lost
---

## What happens

This token takes the address its trusted forwarder appends as the sender, so a relayed transfer moves that holder's tokens. The forwarder accepts a request only on an ECDSA signature, so whoever forges a holder's key can move the holder's tokens.

## Evidence

- [The forwarder](https://etherscan.io/address/0xaa3e82b4c4093b4ba13cb5714382c99adbf750ca#code) accepts a request only when the ECDSA signer is the named user, and has no ERC-1271 path.
- [The token's code](https://etherscan.io/address/0xdbc24a8f7bb96c546f854829959d97852446ec58#code) stores its forwarder as an immutable and takes the appended address as the sender of a transfer.

## Reviewer notes

### Mechanism

A relayer calls execute on the GSN forwarder; it requires the ECDSA signer to equal req.from (Forwarder.sol line 139), appends req.from (line 67) and calls this proxy. The token code overrides _msgSender with ERC2771ContextUpgradeable, which reads the appended address when the caller is the trusted forwarder, an immutable of the implementation. ERC20Upgradeable.transfer moves the balance of _msgSender (line 119). Transfers pass the allowList gate. The token can be upgraded by the DEFAULT_ADMIN_ROLE (Token.sol line 190).

### Checks

- eth_getCode at block 26,438,999: 168 bytes
- EIP-1967 implementation slot at block 26,438,999: 0xdbc24a8f7bb96c546f854829959d97852446ec58
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,438,999: no answer
- the verified source of 0xdbc24a8f7bb96c546f854829959d97852446ec58 can upgrade: _authorizeUpgrade in Token does not always revert
- Sourcify/Blockscout/Routescan for 0xf507757996d47db4ce8988da51bee77318e2b7dc: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0xdbc24a8f7bb96c546f854829959d97852446ec58: verified, name Token
- value at block 26,438,999: 0.00 ETH + 0 priced tokens = $0
- Read: isTrustedForwarder(GSN forwarder) true through the proxy, totalSupply, the forwarder's source and code (no isValidSignature), the implementation's upgrade guard. Rated by the rubric's step 4, since who holds the admin role is not established.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26438999.

### Questions

- Who holds DEFAULT_ADMIN_ROLE, the role that can upgrade the token, is not established; the role is not enumerable and only logs show it.
- Which recipients the allowList accepts decides where a forged transfer can send; it was not read.
