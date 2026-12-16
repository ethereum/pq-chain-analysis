---
id: token-e0db221d-trusted-forwarder-ecdsa-only
format: 2
title: A forged relayed request can move any holder's tokens in this token
status: confirmed
severity: HIGH
justification: Its forwarder accepts ECDSA only; an admin role can upgrade, but who holds it is not established.
category: quantum-exposure
pattern: PQ-1
study: null
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe0db221d22dc344bec5a118a311d2691e7e26023'
  name: Token
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xe0db221d22dc344bec5a118a311d2691e7e26023#code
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
  call: '0xe0db221d22dc344bec5a118a311d2691e7e26023'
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
  call: '0xe0db221d22dc344bec5a118a311d2691e7e26023'
  fn: totalSupply()(uint256)
  is: 5864939675947021164602
  says: the token has holders at the block
  for:
  - notes
- id: not-paused
  call: '0xe0db221d22dc344bec5a118a311d2691e7e26023'
  fn: paused()(bool)
  is: false
  says: transfers are not paused at the block
  for:
  - what
- id: no-requirements
  call: '0xe0db221d22dc344bec5a118a311d2691e7e26023'
  fn: requirements()(uint256)
  is: 0
  says: no allowList requirement is set, so no recipient is excluded
  for:
  - what
- id: pause-gate
  source: '0xdbc24a8f7bb96c546f854829959d97852446ec58'
  file: contracts/Token.sol
  line: 323
  has: _requireNotPaused();
  says: every transfer stops while the token is paused
  for:
  - notes
- id: pause-role
  source: '0xdbc24a8f7bb96c546f854829959d97852446ec58'
  file: contracts/Token.sol
  line: 373
  has: function pause() external onlyRole(PAUSER_ROLE) {
  says: a pauser can freeze every transfer
  for:
  - notes
- id: admin-gone
  call: '0xe0db221d22dc344bec5a118a311d2691e7e26023'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf619a35bf49a93dd6463ccb30713bde4e70c1127'
  is: false
  says: the address granted the upgrade role at deployment does not hold it at the block
  for:
  - justification
- id: admin-factory
  call: '0xe0db221d22dc344bec5a118a311d2691e7e26023'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x5c44501a25112cb6dca3dd33569f2482ee947ab9'
  is: false
  says: the factory that deployed the token does not hold the upgrade role at the block
  for:
  - justification
sources:
- who: casparschwa:T-01a268eb-ba10-75f8-b695-d88751bb149e (Claude)
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a27845-2200-7671-9db0-680f57e4bd19, DeepSeek"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The forwarder appends the ECDSA signer, transfers are live, and the upgrade role's deployment grantees do not hold it at the block, so the step-4 rating stands."
  claims: "21422571f1c23b466baf857390a5d9480d8b80d81f9728337da4c82e06b77c19"
- who: "skylenet:T-01a27845-2200-7671-9db0-680f57e4bd19, DeepSeek"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The forwarder appends the ECDSA signer, transfers are live, and the upgrade role's deployment grantees do not hold it at the block, so the step-4 rating stands."
  claims: "d59d0784c83406bb1b88f4106cefe50eb554dc41c2f613fd78f8168855a0e1d1"
related:
- forwarder-aa3e82b4-signed-shortcut-lost
---

## What happens

This token takes the address its forwarder appends as the sender, so a relayed transfer moves that holder's tokens. Transfers are live and open to any recipient at the block. The forwarder accepts ECDSA only and is fixed in the implementation; no holder of the upgrade role was established.

## Evidence

- [The forwarder](https://etherscan.io/address/0xaa3e82b4c4093b4ba13cb5714382c99adbf750ca#code) accepts a request only when the ECDSA signer is the named user, and has no ERC-1271 path.
- [The token's code](https://etherscan.io/address/0xdbc24a8f7bb96c546f854829959d97852446ec58#code) stores its forwarder as an immutable and takes the appended address as the sender of a transfer.

## Reviewer notes

### Mechanism

A relayer calls execute on the GSN forwarder; it requires the ECDSA signer to equal req.from (Forwarder.sol line 139), appends req.from (line 67) and calls this proxy. The token code overrides _msgSender with ERC2771ContextUpgradeable, which reads the appended address when the caller is the trusted forwarder, an immutable of the implementation. ERC20Upgradeable.transfer moves the balance of _msgSender (line 119). Transfers pass the allowList gate, and requirements() is 0, which the token's own comment (Token.sol line 72) says lets everybody transfer. The token can be upgraded by DEFAULT_ADMIN_ROLE (Token.sol line 190).

The upgrade role's holder is not established: the address granted it at deployment and the factory that deployed the token do not hold it at the block, and the role is not enumerable. The card is rated by step 4 of the quantum-exposure table, as if nobody can upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- eth_getCode at block 26,438,999: 168 bytes
- EIP-1967 implementation slot at block 26,438,999: 0xdbc24a8f7bb96c546f854829959d97852446ec58
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,438,999: no answer
- the verified source of 0xdbc24a8f7bb96c546f854829959d97852446ec58 can upgrade: _authorizeUpgrade in Token does not always revert
- Sourcify/Blockscout/Routescan for 0xe0db221d22dc344bec5a118a311d2691e7e26023: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0xdbc24a8f7bb96c546f854829959d97852446ec58: verified, name Token (HDSP)
- value at block 26,438,999: 0.00 ETH + 0 priced tokens = $0
- Read: isTrustedForwarder(GSN forwarder) true through the proxy, totalSupply, paused(), requirements(), the forwarder's source and code (no isValidSignature), the implementation's upgrade guard, and hasRole(DEFAULT_ADMIN_ROLE) for the deployment's grantees.
- Ruled out: a setter for the forwarder (an immutable of the implementation) and a pause as a fix: it freezes every transfer, and the pauser can unpause.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-15: read again for confirmation; paused() and requirements() read, the path stated live, the upgrade role looked for and not found, so the card keeps the step-4 rating.
