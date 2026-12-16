---
id: token-4769734b-trusted-forwarder-ecdsa-only
format: 2
title: A forged relayed request can move any holder's tokens in this token
status: confirmed
severity: HIGH
justification: Its forwarder is fixed and accepts ECDSA only, and nobody can upgrade the token, so holders stay exposed.
category: quantum-exposure
pattern: PQ-1
study: null
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4769734b013ce356515b3bf68335482c0ad33d75'
  name: Token
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x4769734b013ce356515b3bf68335482c0ad33d75#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Deploy a token whose forwarder accepts post-quantum account signatures, and move holders to it.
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
  call: '0x4769734b013ce356515b3bf68335482c0ad33d75'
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
  source: '0x4769734b013ce356515b3bf68335482c0ad33d75'
  file: '@openzeppelin/contracts/metatx/ERC2771Context.sol'
  line: 13
  has: address private immutable _trustedForwarder;
  says: the trusted forwarder is an immutable with no setter
  for:
  - what
  - evidence-2
  - justification
  - action
- id: msgsender
  source: '0x4769734b013ce356515b3bf68335482c0ad33d75'
  file: contracts/Token.sol
  line: 333
  has: return ERC2771Context._msgSender();
  says: the token reads the sender through the forwarder context
  for:
  - what
  - evidence-2
- id: transfer
  source: '0x4769734b013ce356515b3bf68335482c0ad33d75'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 114
  has: address owner = _msgSender();
  says: transfer moves the balance of that sender
  for:
  - what
  - evidence-2
- id: supply
  call: '0x4769734b013ce356515b3bf68335482c0ad33d75'
  fn: totalSupply()(uint256)
  is: 11612215221709061705260
  says: the token has holders at the block
  for:
  - notes
- id: not-paused
  call: '0x4769734b013ce356515b3bf68335482c0ad33d75'
  fn: paused()(bool)
  is: false
  says: transfers are not paused at the block
  for:
  - what
- id: no-requirements
  call: '0x4769734b013ce356515b3bf68335482c0ad33d75'
  fn: requirements()(uint256)
  is: 0
  says: no allowList requirement is set, so no recipient is excluded
  for:
  - what
- id: pause-gate
  source: '0x4769734b013ce356515b3bf68335482c0ad33d75'
  file: contracts/Token.sol
  line: 264
  has: _requireNotPaused();
  says: every transfer stops while the token is paused
  for:
  - notes
- id: pause-role
  source: '0x4769734b013ce356515b3bf68335482c0ad33d75'
  file: contracts/Token.sol
  line: 316
  has: function pause() external onlyRole(PAUSER_ROLE) {
  says: a pauser can freeze every transfer
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: The forwarder appends the ECDSA signer, the token takes it as the transfer sender, and transfers are live with no allowList requirement."
  claims: "890724967339efdc3645e144cafb9f5440c7ae7bfacdaa2320673fc8d62c2401"
- who: "skylenet:T-01a27845-2200-7671-9db0-680f57e4bd19, DeepSeek"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The forwarder appends the ECDSA signer, the token takes it as the transfer sender, and transfers are live with no allowList requirement."
  claims: "71a537b2d9f445be94a6c78ec0ffbc307d9a295d23a69776228ddebe7fa7512e"
related:
- forwarder-aa3e82b4-signed-shortcut-lost
---

## What happens

This token takes the address its forwarder appends as the sender, so a relayed transfer moves that holder's tokens. Transfers are live and open to any recipient at the block. The forwarder accepts ECDSA only and is fixed in the code, so a forged key can move a holder's tokens.

## Evidence

- [The forwarder](https://etherscan.io/address/0xaa3e82b4c4093b4ba13cb5714382c99adbf750ca#code) accepts a request only when the ECDSA signer is the named user, and has no ERC-1271 path.
- [The token](https://etherscan.io/address/0x4769734b013ce356515b3bf68335482c0ad33d75#code) stores its forwarder as an immutable and takes the appended address as the sender of a transfer.

## Reviewer notes

### Mechanism

A relayer calls execute on the GSN forwarder with a request and its signature. The forwarder requires the ECDSA signer to equal req.from (Forwarder.sol line 139), appends req.from to the call data (line 67) and calls the token. The token overrides _msgSender with ERC2771Context, which reads the last 20 bytes when the caller is the trusted forwarder, an immutable set at construction. ERC20.transfer moves the balance of _msgSender (line 114). Every transfer also passes the allowList gate on sender and recipient, and requirements() is 0, which the token's own comment (Token.sol line 48) says lets everybody transfer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- eth_getCode at block 26,438,999: 11,957 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,438,999: no answer
- Sourcify/Blockscout/Routescan for 0x4769734b013ce356515b3bf68335482c0ad33d75: verified, name Token (TKNZ)
- value at block 26,438,999: 0.00 ETH + 0 priced tokens = $0
- Read: isTrustedForwarder(GSN forwarder) true at the block, totalSupply, paused(), requirements(), the forwarder's source and code (no isValidSignature).
- Ruled out: a setter for the forwarder (an immutable) and an upgrade path (no proxy, no upgrade selector).
- Ruled out: a pause as a fix. It freezes every transfer, so the token stops working for all holders rather than making the relayed path safe, and the pauser can unpause.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-15: read again for confirmation; paused() and requirements() read, the path stated live, the allowList and pauser questions settled in the notes.
