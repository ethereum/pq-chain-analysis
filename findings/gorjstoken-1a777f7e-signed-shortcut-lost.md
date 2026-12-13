---
id: gorjstoken-1a777f7e-signed-shortcut-lost
format: 2
title: GorjsToken holders whose accounts take real code lose signed permits
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut is lost; holders can still approve and delegate by direct calls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a777f7ef0fe80c45a9f4a7738eb03796545ed78'
  name: GorjsToken
  code: verified
  code_url: https://etherscan.io/address/0xea05f6ab64fa8f7af732c8662ee67582f69e03a5#code
  proxy_of: '0xea05f6ab64fa8f7af732c8662ee67582f69e03a5'
  copies: 2
  family: 8bb3d976594abddcf0539bcc1a66284c
  upgradeable: 'yes'
  admin: '0x5fa0ea29d63ed62cbebb694771efcbb235d18567'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Tell holders to use approve and delegate directly once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xea05f6ab64fa8f7af732c8662ee67582f69e03a5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-require
  source: '0xea05f6ab64fa8f7af732c8662ee67582f69e03a5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must be the owner named in the call
  for:
  - evidence-1
- id: permit-approve
  source: '0xea05f6ab64fa8f7af732c8662ee67582f69e03a5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 74
  has: _approve(owner, spender, value);
  says: a valid permit sets an allowance over the holder's own tokens
  for:
  - what
  - whose
- id: delegate-sig
  source: '0xea05f6ab64fa8f7af732c8662ee67582f69e03a5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 161
  - 168
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA and delegates the signer's votes
  for:
  - evidence-1
  - what
- id: ecdsa-zero
  source: '0xea05f6ab64fa8f7af732c8662ee67582f69e03a5'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 152
  - 154
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero recovery is rejected as an invalid signature
  for:
  - what
- id: approve
  source: '0xea05f6ab64fa8f7af732c8662ee67582f69e03a5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 145
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0xea05f6ab64fa8f7af732c8662ee67582f69e03a5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 145
  - 147
  has: _delegate(_msgSender(), delegatee);
  says: delegate moves the caller's votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: restricted
  call: '0x1a777f7ef0fe80c45a9f4a7738eb03796545ed78'
  fn: isTransferRestricted()(bool)
  is: true
  says: transfers are restricted to whitelisted senders or receivers at the block
  for:
  - notes
- id: supply
  call: '0x1a777f7ef0fe80c45a9f4a7738eb03796545ed78'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: the proxy is initialized and has minted its supply
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1a777f7e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GorjsToken proxy: permit and delegateBySig check ECDSA only (no ERC-1271 path); holders keep
    approve and delegate by direct call. Holds about 39.6M of its own unpriced GORJS for rewards; transfers are
    whitelist-restricted at the block. PQ-19 migration notice, INFORMATIONAL (was LOW). Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; ECDSA-only permit beside a direct call, a PQ-19 INFORMATIONAL notice"
  claims: "8402a4c77ccdc775f8035409c55d969ae95174c359dd91370c0090b0957dd83e"
related: []
---

## What happens

GorjsToken lets a holder approve a spender with a signed permit, or delegate votes with a signed message, beside direct approve and delegate calls. A holder whose account takes real code loses only the signed ways; an EIP-7702 delegation keeps them working.

## Evidence

- [permit](https://etherscan.io/address/0xea05f6ab64fa8f7af732c8662ee67582f69e03a5#code) requires the ECDSA signer to be the owner; delegateBySig delegates for the signer.
- [approve and delegate](https://etherscan.io/address/0xea05f6ab64fa8f7af732c8662ee67582f69e03a5#code) take no signature and act for the caller.

## Reviewer notes

### Mechanism

The proxy runs GorjsToken, an OpenZeppelin ERC20 with ERC20Permit and ERC20Votes. permit (draft-ERC20PermitUpgradeable.sol, lines 71-74) recovers the EIP-712 signer with ECDSAUpgradeable.recover, requires it to equal owner and sets the owner's allowance. delegateBySig (ERC20VotesUpgradeable.sol, lines 161-168) recovers the signer and delegates its votes. ECDSAUpgradeable.tryRecover (lines 152-154) turns a zero result into InvalidSignature, so under EIP-8151 a signer with real code makes both calls revert instead of acting for address zero. approve (ERC20Upgradeable.sol, lines 141-145) and delegate (ERC20VotesUpgradeable.sol, lines 145-147) do the same acts for msg.sender with no signature. At the block isTransferRestricted is true, so transferFrom moves tokens only when sender or receiver is whitelisted; this limits what an allowance is good for, whichever way it was set.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the token's ECDSA library and permit have none; a holder with real code acts by direct call instead.
- Ruled out: unused implementation: the address is an initialized proxy with name GorjsToken and a total supply of 100,000,000 tokens at the block.
- Ruled out: a break with nobody migrating: recovery goes through Solidity's ecrecover with all gas forwarded, no fixed gas amount; the dossier lists no replays.
- Ruled out: a closed path: the code has no pause on permit or delegateBySig; transfers are restricted at the block but approvals and delegations are not.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
