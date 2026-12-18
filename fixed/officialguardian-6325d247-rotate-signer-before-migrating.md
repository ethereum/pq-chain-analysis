---
id: officialguardian-6325d247-rotate-signer-before-migrating
format: 2
title: Loopring guardian managers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a manager moves to real code; the owner can replace that manager key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6325d247696d39ee59ffd931a87e022a68bbbe4f'
  name: OfficialGuardian
  project: loopring
  code: verified
  code_url: https://etherscan.io/address/0xabf1bcf046612f0abc1b705ba78355330b2fb72f#code
  proxy_of: '0xabf1bcf046612f0abc1b705ba78355330b2fb72f'
  copies: 2
  family: 24ebc6e01fa8d883a45a797705c4acc4
  upgradeable: 'yes'
  admin: '0xbbe10ea584db52b8b5ec8a228e66fd6e1d2d76a4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 171
impact: liveness
action: Replace a manager with addManager and removeManager before that manager's account moves to real code.
evidence_level: source
checks:
- id: impl
  storage: '0x6325d247696d39ee59ffd931a87e022a68bbbe4f'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0xabf1bcf046612f0abc1b705ba78355330b2fb72f'
  says: the proxy's implementation slot points at the OfficialGuardian code
  for:
  - proxy_of
- id: proxyowner
  call: '0x6325d247696d39ee59ffd931a87e022a68bbbe4f'
  fn: proxyOwner()(address)
  is: '0xfbbdec9bd33324b960195d9ff951377d41a35980'
  says: the proxy has a set owner
  for:
  - upgradeable
- id: upgrade
  source: '0x6325d247696d39ee59ffd931a87e022a68bbbe4f'
  file: OwnedUpgradeabilityProxy.sol
  line: 171
  has: function upgradeTo(address implementation) public onlyProxyOwner
  says: the proxy owner can replace the implementation
  for:
  - upgradeable
- id: recover1271
  source: '0xabf1bcf046612f0abc1b705ba78355330b2fb72f'
  file: OfficialGuardian.sol
  line: 891
  has: return isManager(_signHash.recoverECDSASigner(_signature))?
  says: the ERC-1271 answer is yes only when the ECDSA-recovered signer is a manager
  for:
  - evidence-1
  - justification
  - what
- id: nonested
  source: '0xabf1bcf046612f0abc1b705ba78355330b2fb72f'
  file: OfficialGuardian.sol
  line: 660
  has: return ecrecover(signHash, v, r, s);
  says: the recovery is a plain ecrecover, with no ERC-1271 fallback for the manager
  for:
  - evidence-1
  - what
- id: managers
  call: '0x6325d247696d39ee59ffd931a87e022a68bbbe4f'
  fn: numManagers()(uint256)
  is: 2
  says: two managers are set at the block
  for:
  - what
- id: rotate
  source: '0xabf1bcf046612f0abc1b705ba78355330b2fb72f'
  file: OfficialGuardian.sol
  lines:
  - 839
  - 854
  has: function removeManager(address manager)
  says: the owner adds and removes managers
  for:
  - action
  - admin
  - evidence-2
  - justification
- id: owner
  call: '0x6325d247696d39ee59ffd931a87e022a68bbbe4f'
  fn: owner()(address)
  is: '0xbbe10ea584db52b8b5ec8a228e66fd6e1d2d76a4'
  says: the owner who can rotate managers is a set account
  for:
  - action
  - admin
  - evidence-2
  - justification
- id: ownerlive
  nonce: '0xbbe10ea584db52b8b5ec8a228e66fd6e1d2d76a4'
  is: 3895
  says: the owner account is in use
  for:
  - action
  - evidence-2
- id: team
  source: '0xabf1bcf046612f0abc1b705ba78355330b2fb72f'
  file: OfficialGuardian.sol
  line: 868
  has: kongliang@loopring.org
  says: the verified source names a Loopring author
  for:
  - project
- id: name-src
  source: '0xabf1bcf046612f0abc1b705ba78355330b2fb72f'
  file: OfficialGuardian.sol
  line: 869
  has: contract OfficialGuardian
  says: the implementation this proxy runs is the verified contract OfficialGuardian
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6325d247, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-64, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Loopring OfficialGuardian behind an OwnedUpgradeabilityProxy (implementation 0xabf1…): isValidSignature
    approves only when a plain ecrecover returns one of its 2 managers (both EOAs), no ERC-1271; the live owner
    0xbbe1… can rotate managers with addManager/removeManager. PQ-17, INFORMATIONAL (re-rated from LOW), confirmed.
    Refuter agrees. Correction by the reader (card check): the name is now the implementation''s OfficialGuardian,
    backed by a source check.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (OfficialGuardian.sol:891, 905-906) approves only a plain-ecrecover signer in the manager set; onlyOwner addManager/removeManager (839-854) rotate it; owner live"
  claims: "3e2982841eb6e0c5e5a4edd31bcba1b89388c94a707391882d206993fd81ebfc"
related: []
---

## What happens

Loopring's official guardian answers wallets' signature checks: it recovers an ECDSA signer and approves only if that signer is one of its two stored managers. A manager whose account moves to real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xabf1bcf046612f0abc1b705ba78355330b2fb72f#code) recovers the signer with ECDSA and checks it against the manager set.
- [addManager and removeManager](https://etherscan.io/address/0xabf1bcf046612f0abc1b705ba78355330b2fb72f#code) let the owner replace a manager.

## Reviewer notes

### Mechanism

The address is a ZeppelinOS-style OwnedUpgradeabilityProxy; its implementation slot keccak256('org.zeppelinos.proxy.implementation') holds 0xabf1bcf0…, which runs OfficialGuardian. Wallets ask it through ERC-1271: isValidSignature(bytes32,bytes) (lines 882-894) and isValidSignature(bytes,bytes) (lines 896-907) call SignatureUtil.recoverECDSASigner (lines 632-664, plain ecrecover) and return the magic value only if isManager(recovered). Under EIP-8151 a manager with real code recovers to nothing, so isManager fails and the guardian's approval is refused. The manager set is changed by addManager and removeManager (lines 839-854, onlyOwner). At the block owner() is 0xbbe10ea5…, an account without code that has sent 3,895 transactions; it is also one of the two managers, with 0x52dd2260… (no code, 3,640 transactions). The owner acts by direct call, so it can rotate managers even after moving to code. The proxy owner 0xfbbdec9b… (no code, 501 transactions) can upgrade the implementation.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a manager with code: isValidSignature only recovers with ecrecover and looks the address up (lines 891 and 905-906); it never asks the manager.
- Ruled out: an unused implementation: the address itself is the proxy, with its owner and two managers set at the block.
- Ruled out: a fixed gas amount: the recovery is a plain Solidity ecrecover (line 660).
- Ruled out: transact (lines 918-933) is a direct call by a manager to whitelisted targets; it needs no signature and is not affected.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
