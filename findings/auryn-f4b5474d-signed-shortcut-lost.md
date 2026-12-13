---
id: auryn-f4b5474d-signed-shortcut-lost
format: 2
title: Auryn token holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4b5474d6aa11a0047df81947eabc59ae40d5c0b'
  name: Auryn
  code: verified
  code_url: https://etherscan.io/address/0xf4b5474d6aa11a0047df81947eabc59ae40d5c0b#code
  copies: 4
  family: 0bd690aa32f292aa12f6aa9a9052cd26
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders directly, not by permit, once their account takes real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xf4b5474d6aa11a0047df81947eabc59ae40d5c0b'
  file: Auryn.sol
  lines:
  - 2257
  - 2258
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-ecrecover
  source: '0xf4b5474d6aa11a0047df81947eabc59ae40d5c0b'
  file: Auryn.sol
  line: 1671
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - what
- id: approve
  source: '0xf4b5474d6aa11a0047df81947eabc59ae40d5c0b'
  file: Auryn.sol
  lines:
  - 1160
  - 1162
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xf4b5474d6aa11a0047df81947eabc59ae40d5c0b'
  fn: totalSupply()(uint256)
  is: '0'
  says: no Auryn tokens exist at the block
  for:
  - what
- id: no-proxy
  storage: '0xf4b5474d6aa11a0047df81947eabc59ae40d5c0b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f4b5474d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0xf4b5474d is the Auryn token (verified): permit (lines 2242-2261) requires the builtin ecrecover
    to return the owner, with no ERC-1271 path, so a holder whose account takes real code loses permit; approve
    stays open. Total supply is 0 at the block. PQ-19, INFORMATIONAL (re-rated from LOW), candidate: who holds the
    admin and minter roles needs logs. Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit recovers via ecrecover and requires signer==owner (Auryn.sol:2257-2258), no ERC-1271; approve (1160) is the direct same act; supply 0 and no proxy confirmed"
  claims: "1a3a4baa327aedcd520d59fc17cddbef6257e5329390d9614e56b8eb2184ee0f"
related: []
---

## What happens

The Auryn token lets a holder approve a spender with an ECDSA-signed permit, recovered and matched against the holder. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. No tokens exist at the block: the total supply is zero.

## Evidence

- [permit](https://etherscan.io/address/0xf4b5474d6aa11a0047df81947eabc59ae40d5c0b#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes no signature.

## Reviewer notes

### Mechanism

Auryn is OpenZeppelin 4.9.6 ERC20 with ERC20Permit and AccessControl. permit (lines 2242-2261) builds the EIP-712 digest, calls ECDSA.recover (ecrecover at line 1671) and requires signer == owner, then sets the allowance. ERC-1271 is never asked. approve (lines 1160-1164) sets the same allowance for msg.sender without a signature, so an owner whose account has real code keeps the act by calling it directly. MINTER_ROLE holders mint (onlyRole), so supply can appear later; totalSupply is 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 2242-2261), the source contains no isValidSignature.
- Ruled out: a proxy: the code is not upgradeable and the EIP-1967 implementation slot is empty.
- Ruled out: a signature another party already holds and relies on later: permit takes effect at once and sets an allowance the owner can change by approve, so this is not rechecked later.
- Ruled out: a gas amount fixed in code: recovery goes through the Solidity ecrecover builtin with all gas.
- Ruled out: the row's activity of 4,631 transactions: the dossier's own read shows no call to this address in the 90 days to the block; the figure seems to belong to the family of 4 addresses.

### Questions

- Who holds DEFAULT_ADMIN_ROLE and MINTER_ROLE at the block (only RoleGranted logs show it), and whether tokens were ever minted here; the supply is zero at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
