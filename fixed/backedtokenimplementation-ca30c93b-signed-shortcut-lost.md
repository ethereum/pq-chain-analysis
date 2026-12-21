---
id: backedtokenimplementation-ca30c93b-signed-shortcut-lost
format: 2
title: bIB01 signed permits and transfers stop for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed path; approve and transfer stay
  open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xca30c93b02514f86d5c86a6e375e3a330b435fb5'
  name: BackedTokenImplementation
  project: backed-finance
  code: verified
  code_url: https://etherscan.io/address/0x28a0b491650fe761c8a66528422bc7ca24ecaeda#code
  proxy_of: '0x28a0b491650fe761c8a66528422bc7ca24ecaeda'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf2057bdff8439dbffce073e14a9854945d5e5644'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve or transfer directly; an EIP-7702 delegation
  keeps signing.
evidence_level: source
checks:
- id: proxy-impl
  storage: '0xca30c93b02514f86d5c86a6e375e3a330b435fb5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000028a0b491650fe761c8a66528422bc7ca24ecaeda'
  says: the proxy runs the BackedTokenImplementation at 0x28a0b491
  for:
  - evidence-1
- id: name
  call: '0xca30c93b02514f86d5c86a6e375e3a330b435fb5'
  fn: name()(string)
  is: Backed IB01 $ Treasury Bond 0-1yr
  says: the token's name at the block
  for:
  - what
- id: supply
  call: '0xca30c93b02514f86d5c86a6e375e3a330b435fb5'
  fn: totalSupply()(uint256)
  is: '45326803000001158878263'
  says: about 45,327 bIB01 are outstanding at the block
  for:
  - notes
- id: checkowner
  source: '0x28a0b491650fe761c8a66528422bc7ca24ecaeda'
  file: contracts/ERC20PermitDelegateTransfer.sol
  lines:
  - 112
  - 113
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x28a0b491650fe761c8a66528422bc7ca24ecaeda'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, with all gas forwarded
  for:
  - action
  - justification
  - what
- id: permit-approve
  source: '0x28a0b491650fe761c8a66528422bc7ca24ecaeda'
  file: contracts/ERC20PermitDelegateTransfer.sol
  lines:
  - 75
  - 77
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - evidence-1
  - what
- id: delegated-transfer
  source: '0x28a0b491650fe761c8a66528422bc7ca24ecaeda'
  file: contracts/ERC20PermitDelegateTransfer.sol
  lines:
  - 96
  - 98
  has: _transfer(owner, to, value);
  says: a valid delegatedTransfer moves the holder's tokens to the named receiver
  for:
  - evidence-1
  - what
- id: permit-gate
  source: '0x28a0b491650fe761c8a66528422bc7ca24ecaeda'
  file: contracts/BackedTokenImplementation.sol
  line: 127
  has: public override allowedDelegate
  says: permit and delegatedTransfer both carry the allowedDelegate gate
  for:
  - what
- id: gate
  source: '0x28a0b491650fe761c8a66528422bc7ca24ecaeda'
  file: contracts/BackedTokenImplementation.sol
  line: 90
  has: 'require(delegateMode || delegateWhitelist[_msgSender()], "BackedToken: Unauthorized delegate");'
  says: the sender must be whitelisted unless delegate mode is on
  for:
  - what
- id: mode-off
  call: '0xca30c93b02514f86d5c86a6e375e3a330b435fb5'
  fn: delegateMode()(bool)
  is: 'false'
  says: delegate mode is off at the block
  for:
  - what
- id: not-whitelisted
  call: '0xca30c93b02514f86d5c86a6e375e3a330b435fb5'
  from: '0x000000000000000000000000000000000000dEaD'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'BackedToken: Unauthorized delegate'
  says: a permit sent by a sender that is not whitelisted reverts at the gate
  for:
  - what
- id: mode-setter
  source: '0x28a0b491650fe761c8a66528422bc7ca24ecaeda'
  file: contracts/BackedTokenImplementation.sol
  lines:
  - 270
  - 271
  has: delegateMode = _delegateMode;
  says: the owner can switch delegate mode on
  for:
  - notes
- id: owner
  call: '0xca30c93b02514f86d5c86a6e375e3a330b435fb5'
  fn: owner()(address)
  is: '0x22f2dFE84a2EaCfE5d3cA81d26E610CB94eB1603'
  says: the token's owner at the block
  for:
  - notes
- id: owner-threshold
  call: '0x22f2dfe84a2eacfe5d3ca81d26e610cb94eb1603'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe with a threshold of two
  for:
  - notes
- id: not-paused
  call: '0xca30c93b02514f86d5c86a6e375e3a330b435fb5'
  fn: isPaused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: approve-direct
  source: '0x28a0b491650fe761c8a66528422bc7ca24ecaeda'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - justification
  - what
- id: transfer-direct
  source: '0x28a0b491650fe761c8a66528422bc7ca24ecaeda'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 118
  - 120
  has: _transfer(owner, to, amount);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x28a0b491650fe761c8a66528422bc7ca24ecaeda'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - evidence-2
- id: no-1271-legacy
  bytecode: '0x28a0b491650fe761c8a66528422bc7ca24ecaeda'
  has: 20c13b0b
  absent: true
  says: the implementation has no legacy ERC-1271 selector
  for:
  - evidence-2
- id: team
  source: '0x28a0b491650fe761c8a66528422bc7ca24ecaeda'
  file: contracts/ERC20PermitDelegateTransfer.sol
  line: 4
  has: Copyright (c) 2021-2022 Backed Finance AG
  says: the verified source names Backed Finance AG as its author
  for:
  - project
- id: burner
  call: '0xca30c93b02514f86d5c86a6e375e3a330b435fb5'
  fn: burner()(address)
  is: '0x5f7a4c11bde4f218f0025ef444c369d838ffa2ad'
  says: the token's burner at the block
  for:
  - what
- id: burner-whitelisted
  call: '0xca30c93b02514f86d5c86a6e375e3a330b435fb5'
  fn: delegateWhitelist(address)(bool)
  args:
  - '0x5f7a4c11bde4f218f0025ef444c369d838ffa2ad'
  is: true
  says: the burner is on the delegate whitelist at the block
  for:
  - what
- id: burner-eoa
  code: '0x5f7a4c11bde4f218f0025ef444c369d838ffa2ad'
  is: empty
  says: the burner is an account without code
  for:
  - notes
- id: permit-1271
  call: '0xca30c93b02514f86d5c86a6e375e3a330b435fb5'
  from: '0x5f7a4c11bde4f218f0025ef444c369d838ffa2ad'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b4fca228aafb6edf04ee7dfd997077b61de6ef3f5019be4ae198f50b59b7f2863690b2880f8c1037105876561d758abc5643f8c43031c6843ff7571ae3902d59b'
  override:
    '0x000000000000000000000000000000000000dead':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: permit sent by the whitelisted burner for an owner whose code accepts any ERC-1271 signature still fails
  for:
  - action
  - evidence-2
  - justification
  - what
- id: dt-1271
  call: '0xca30c93b02514f86d5c86a6e375e3a330b435fb5'
  from: '0x5f7a4c11bde4f218f0025ef444c369d838ffa2ad'
  data: '0xaea77ac3000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b4fca228aafb6edf04ee7dfd997077b61de6ef3f5019be4ae198f50b59b7f2863690b2880f8c1037105876561d758abc5643f8c43031c6843ff7571ae3902d59b'
  override:
    '0x000000000000000000000000000000000000dead':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: delegatedTransfer from the whitelisted burner for an owner whose code accepts any ERC-1271 signature still
    fails
  for:
  - action
  - evidence-2
  - justification
  - what
- id: whitelist-setter
  source: '0x28a0b491650fe761c8a66528422bc7ca24ecaeda'
  file: contracts/BackedTokenImplementation.sol
  lines:
  - 257
  - 258
  has: delegateWhitelist[whitelistAddress] = status;
  says: the owner can add or remove senders on the delegate whitelist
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
- who: r-ca30c93bb, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-151, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Settled again after the card check rejected it as unproven: the reader had the ERC-1271 claim backed
    by a call that gives the holder code answering ERC-1271 and shows permit (and delegateBySig on ROOK) still reverts,
    plus reads for unbacked notes; Backed bIB01 now states its path is live for the whitelisted burner. Finding
    and rating unchanged.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkowner/ecrecover lines, permit-1271 and dt-1271 reverts, approve/transfer direct lines, and mode-off plus burner-whitelisted (EOA) showing the signed path live settle every claim"
  claims: "6fda655e44368156fb88d6393325ce7e0a5e2befc9a00b8241b295d0093b7ba6"
related: []
---

## What happens

The Backed bIB01 token sets an allowance or moves tokens when the holder signs with ECDSA, sent by a whitelisted sender. Delegate mode is off; the token's burner is whitelisted, so the path is live. A holder whose account takes real code loses this; approve and transfer still work for it.

## Evidence

- [_checkOwner](https://etherscan.io/address/0x28a0b491650fe761c8a66528422bc7ca24ecaeda#code) recovers the signer with ECDSA and requires it to be the holder named in permit or delegatedTransfer.
- The [code](https://etherscan.io/address/0x28a0b491650fe761c8a66528422bc7ca24ecaeda#code) has no ERC-1271 path: a holder whose code accepts any ERC-1271 signature still fails the signature check.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 slot names implementation 0x28a0b491 (BackedTokenImplementation 1.1.0). permit and delegatedTransfer (BackedTokenImplementation.sol lines 119-153) carry the allowedDelegate modifier (line 90): the sender must be whitelisted unless delegateMode is on. They hash an EIP-712 message with the holder's nonce and call _checkOwner (ERC20PermitDelegateTransfer.sol lines 109-114), which recovers with OpenZeppelin ECDSA (ecrecover, line 169) and requires the result to equal the owner argument; then _approve or _transfer. Under EIP-8151 a holder whose account has real code recovers nothing and the call reverts; an EIP-7702 delegation still recovers. approve and transfer (ERC20Upgradeable lines 118-145) act for msg.sender with no signature. At the block delegateMode is false and delegateWhitelist holds the burner 0x5f7a4c11, an account without code, so the signed path is live for it. With the owner given code that accepts any ERC-1271 signature, permit and delegatedTransfer sent by the burner with a signature that does not recover to the owner still revert with ERC20Permit: invalid signature. Also at the block the token is not paused, and owner() is a 2-of-3 Safe 0x22f2dfe8 that can switch delegateMode (line 270) and the whitelist (line 257).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's runtime code, and permit and delegatedTransfer still revert for an owner whose code accepts any ERC-1271 signature.
- Ruled out: a gas amount fixed in code: the recovery is OpenZeppelin ECDSA.recover, which forwards all gas.
- Ruled out: a rated issue: the signature is checked in the same call that uses it, so no other party already relies on it.
- Ruled out: unused address: the proxy has 45,326.8 bIB01 outstanding; the implementation itself is not used alone (its own initializer ran in its constructor). The other nine Backed token proxies are rows of their own.
- Ruled out: a dormant signed path: delegate mode is off, but the burner is on the delegate whitelist at the block. Other whitelisted senders would need the whitelist's logs; the card does not depend on them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
