---
id: europtoken-888883b5-signed-shortcut-lost
format: 2
title: EURØP holders whose accounts take real code lose signed approvals and transfers
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals and transfers stop for a holder with real code; approve and transfer by direct
  call still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x888883b5f5d21fb10dfeb70e8f9722b9fb0e5e51'
  name: EUROPToken
  label: 'EURØP: EUROP Token'
  code: verified
  code_url: https://etherscan.io/address/0xfbdaf9745da69f927bc14bd73860ffdba82cff43#code
  proxy_of: '0xfbdaf9745da69f927bc14bd73860ffdba82cff43'
  copies: 2
  family: 06883a55654be2be3735e5f4fe9eeee9
  upgradeable: 'yes'
  admin: '0xe1f9754ff1f714cd3d0e939f368a97f87840cd16'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 6079
impact: liveness
action: Tell holders that signed approvals and transfers stop once their account takes real code; they can call
  approve or transfer.
evidence_level: source
checks:
- id: proxy
  storage: '0x888883b5f5d21fb10dfeb70e8f9722b9fb0e5e51'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000fbdaf9745da69f927bc14bd73860ffdba82cff43'
  says: the proxy runs the EUROPToken implementation at 0xfbdaf974
  for:
  - notes
- id: permit-recover
  source: '0xfbdaf9745da69f927bc14bd73860ffdba82cff43'
  file: Contracts/ERC20MetaTxUpgradeable.sol
  line: 91
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: permit-check
  source: '0xfbdaf9745da69f927bc14bd73860ffdba82cff43'
  file: Contracts/ERC20MetaTxUpgradeable.sol
  line: 92
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered address to be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xfbdaf9745da69f927bc14bd73860ffdba82cff43'
  file: Contracts/ERC20MetaTxUpgradeable.sol
  line: 94
  has: _approve(owner, spender, value);
  says: permit sets an allowance on the holder's own tokens
  for:
  - what
  - whose
- id: twa-recover
  source: '0xfbdaf9745da69f927bc14bd73860ffdba82cff43'
  file: Contracts/ERC20MetaTxUpgradeable.sol
  line: 112
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: transferWithAuthorization recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: twa-check
  source: '0xfbdaf9745da69f927bc14bd73860ffdba82cff43'
  file: Contracts/ERC20MetaTxUpgradeable.sol
  line: 113
  has: 'require(signer == owner, "ERC20TWA: invalid signature:");'
  says: transferWithAuthorization requires the recovered address to be the holder
  for:
  - evidence-1
  - justification
  - what
- id: twa-transfer
  source: '0xfbdaf9745da69f927bc14bd73860ffdba82cff43'
  file: Contracts/ERC20MetaTxUpgradeable.sol
  line: 115
  has: _transfer(owner, spender, value);
  says: transferWithAuthorization moves the holder's own tokens
  for:
  - what
  - whose
- id: approve
  source: '0xfbdaf9745da69f927bc14bd73860ffdba82cff43'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve lets the caller set an allowance directly, without a signature
  for:
  - action
  - justification
  - what
- id: transfer
  source: '0xfbdaf9745da69f927bc14bd73860ffdba82cff43'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 118
  - 120
  has: _transfer(owner, to, amount);
  says: transfer lets the caller send its tokens directly, without a signature
  for:
  - action
  - justification
  - what
- id: not-paused
  call: '0x888883b5f5d21fb10dfeb70e8f9722b9fb0e5e51'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-888883b5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x888883b5 is the EURØP token proxy (implementation 0xfbdaf974, verified): permit and transferWithAuthorization
    recover the signer with ECDSA and require the holder, with no ERC-1271 path, so a holder whose account takes
    real code loses both; direct approve and transfer stay open and the token is not paused at the block. PQ-19,
    INFORMATIONAL (re-rated from LOW). Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit/TWA recover with plain ecrecover and require signer==owner with no ERC-1271 branch (ERC20MetaTxUpgradeable.sol:91-94,112-115) while approve/transfer act for _msgSender; all node checks ok"
  claims: "6207bd95de8935c5e9f15ccd10a03d3419857703f58e5f327b7aead4958a7729"
related: []
---

## What happens

The EURØP token lets a holder approve a spender or send tokens with an ECDSA signature instead of a transaction. The recovered address must be the holder, so a holder whose account takes real code loses both; an EIP-7702 delegation keeps working, and approve and transfer by direct call still work.

## Evidence

- [permit and transferWithAuthorization](https://etherscan.io/address/0xfbdaf9745da69f927bc14bd73860ffdba82cff43#code) recover the signer with ECDSA and require it to equal the holder.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation slot points to 0xfbdaf974. permit (ERC20MetaTxUpgradeable.sol, lines 76-95) hashes an EIP-712 Permit with the owner's nonce, recovers the signer with ECDSAUpgradeable.recover (plain ecrecover, line 139 of the library) and requires signer == owner before _approve(owner, spender, value). transferWithAuthorization (lines 97-116) does the same and then _transfer(owner, spender, value). There is no ERC-1271 branch. approve and transfer (ERC20Upgradeable.sol, lines 118-120 and 141-143) act for _msgSender(), the direct caller unless the call comes from the trusted forwarder. At block 26,438,999 the token is not paused, has a supply of 10,883,066.991185 EUROP, and the gasless base fee and transfer fee rate are 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither function has one (lines 76-116); the verified sources hold no isValidSignature.
- Ruled out: a paused token: paused() is false at the block.
- Ruled out: citing the replay of tx 0x4b60463a…6fbf: it enters through a batch settlement (selector 0x13d79a0b) whose other signed steps were not isolated, so its revert with code at the signer is not cited; evidence stays source.
- Ruled out: a rated finding: the replay under EIP-8151 alone succeeds (dossier run eip8151 ok), and no fixed gas is given to the recovery; the trusted-forwarder path checks signatures in another contract, not examined here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
