---
id: audscupgradable-69160b9c-signed-shortcut-lost
format: 2
title: AUDSC holders whose accounts take real code lose permit and signed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals and transfers stop for an account with real code; direct approve and transfer
  keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x69160b9c6a68f701812be9f896d6d385db91eabd'
  name: AudscUpgradable
  code: verified
  code_url: https://etherscan.io/address/0xd9413bca2d1dc1cb3e1cde9eab27677338b4e0c9#code
  proxy_of: '0xd9413bca2d1dc1cb3e1cde9eab27677338b4e0c9'
  copies: 2
  family: 42fa7c164b9b6b3e7559705e83fd175c
  upgradeable: 'yes'
  admin: '0x00d2ef4da226eadbdace201b3fc9ef484365e2cc'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve and transfer by direct calls once their account takes real code; permit and signed
  transfers stop for them.
evidence_level: source
checks:
- id: name
  call: '0x69160b9c6a68f701812be9f896d6d385db91eabd'
  fn: name()(string)
  is: Australian Dollar Stablecoin
  says: the token is named Australian Dollar Stablecoin
  for:
  - what
- id: permit
  source: '0xd9413bca2d1dc1cb3e1cde9eab27677338b4e0c9'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 66
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: twa
  source: '0xd9413bca2d1dc1cb3e1cde9eab27677338b4e0c9'
  file: contracts/audsc.upgradable.sol
  lines:
  - 209
  - 214
  has: address signer = ECDSA.recover(_hashTypedDataV4(structHash), signature);
  says: transferWithAuthorization recovers the signer with ECDSA and moves tokens only if it equals from
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xd9413bca2d1dc1cb3e1cde9eab27677338b4e0c9'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 159
  has: address owner = _msgSender();
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - justification
  - what
- id: transfer
  source: '0xd9413bca2d1dc1cb3e1cde9eab27677338b4e0c9'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 131
  - 135
  has: _transfer(owner, to, value);
  says: transfer moves the caller's own tokens without a signature
  for:
  - action
  - justification
  - what
- id: no-1271
  selector: '0xd9413bca2d1dc1cb3e1cde9eab27677338b4e0c9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - notes
- id: paused
  call: '0x69160b9c6a68f701812be9f896d6d385db91eabd'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-2
- id: supply
  call: '0x69160b9c6a68f701812be9f896d6d385db91eabd'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at the block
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
- who: r-69160b9c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: AUDSC proxy permit and transferWithAuthorization ECDSA-only, approve and transfer
    open; initialized, not paused, supply 0. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: audscupgradable-69160b9c-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "73e703bd41d0166076f0d2e8c2688e3295a0fdfac7ce539b5206ce740d888284"
related: []
---

## What happens

This Australian Dollar Stablecoin token lets a holder approve a spender with permit, or move tokens with transferWithAuthorization, by an ECDSA signature. A holder whose account takes real code loses both; direct approve and transfer still work. No tokens exist at the block.

## Evidence

- [permit and transferWithAuthorization](https://etherscan.io/address/0xd9413bca2d1dc1cb3e1cde9eab27677338b4e0c9#code) recover the signer with ECDSA and require it to equal the holder.
- The [token](https://etherscan.io/address/0x69160b9c6a68f701812be9f896d6d385db91eabd#readProxyContract) is not paused and its total supply is zero.

## Reviewer notes

### Mechanism

The proxy runs AudscUpgradable, an OpenZeppelin ERC-20 with permit (ERC20PermitUpgradeable lines 49-72) and a custom transferWithAuthorization (audsc.upgradable.sol lines 166-215). Both build an EIP-712 digest, call ECDSA.recover (which calls ecrecover) and revert with ERC2612InvalidSigner unless the recovered address equals the named owner or from. Guards on the path: permit checks its deadline; transferWithAuthorization checks validAfter and validBefore and consumes the holder's nonce; the transfer itself runs _update, which checks the blocklist for both parties and the pause flag. At the block the token is not paused and its total supply is zero, so no holder has a balance to move, though permit still sets allowances. Under EIP-8151 ecrecover returns nothing for an account with real code, so both signed paths fail for it; approve and transfer take msg.sender and need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: the implementation's code has no isValidSignature(bytes32,bytes) selector, so a holder with code is not asked another way.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover with all remaining gas.
- Ruled out: an unused address: the proxy is initialized (name() and symbol() answer) and is not paused; its implementation disables initializers in its constructor.
- Ruled out: a direct path: approve and transfer in ERC20Upgradeable act for msg.sender without a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
