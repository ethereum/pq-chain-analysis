---
id: xmdtreasury-a6707a8a-signed-shortcut-lost
format: 2
title: Metal Dollar holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Permit fails only for holders who move to real code; they can still approve by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa6707a8a00e94d1834ccda2856c9cf948941078d'
  name: XMDTreasury
  code: verified
  code_url: https://etherscan.io/address/0x5029559396f5c8eedd3fe0c4dacd2a23cece0abb#code
  proxy_of: '0x5029559396f5c8eedd3fe0c4dacd2a23cece0abb'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 360
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders directly once their accounts take real code, or add an ERC-1271 path to
  permit by upgrade.
evidence_level: source
checks:
- id: recover
  source: '0x5029559396f5c8eedd3fe0c4dacd2a23cece0abb'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 hash with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x5029559396f5c8eedd3fe0c4dacd2a23cece0abb'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 65
  - 69
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered signer is the owner, then approves
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x5029559396f5c8eedd3fe0c4dacd2a23cece0abb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover precompile
  for:
  - what
- id: approve
  source: '0x5029559396f5c8eedd3fe0c4dacd2a23cece0abb'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 145
  has: address owner = _msgSender();
  says: approve sets an allowance for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mintto
  source: '0x5029559396f5c8eedd3fe0c4dacd2a23cece0abb'
  file: contracts/XMDTreasury.sol
  line: 250
  has: _mint(msg.sender, xmdAmount);
  says: XMD is minted to the users who deposit stablecoins
  for:
  - whose
- id: supply
  call: '0xa6707a8a00e94d1834ccda2856c9cf948941078d'
  fn: totalSupply()(uint256)
  is: '328052875'
  says: 328.05 XMD are outstanding at the block
  for:
  - whose
- id: name
  call: '0xa6707a8a00e94d1834ccda2856c9cf948941078d'
  fn: name()(string)
  is: Metal Dollar
  says: the token at this address is Metal Dollar
  for:
  - what
- id: upgrade
  source: '0x5029559396f5c8eedd3fe0c4dacd2a23cece0abb'
  file: contracts/XMDTreasury.sol
  line: 863
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(ADMIN_ROLE) {}
  says: ADMIN_ROLE can upgrade the implementation
  for:
  - action
- id: adminrole
  call: '0xa6707a8a00e94d1834ccda2856c9cf948941078d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xa31282a32ea557eea738a392e433fdc5898abe00'
  is: 'true'
  says: 0xa31282a3 holds ADMIN_ROLE at the block
  for:
  - action
- id: impl
  storage: '0xa6707a8a00e94d1834ccda2856c9cf948941078d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005029559396f5c8eedd3fe0c4dacd2a23cece0abb'
  says: the proxy runs XMDTreasury
  for:
  - notes
- id: notpaused
  call: '0xa6707a8a00e94d1834ccda2856c9cf948941078d'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: fee-usdc
  call: '0xa6707a8a00e94d1834ccda2856c9cf948941078d'
  fn: collectedFeesByToken(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '19001722'
  says: 19.0 USDC of it are accrued fees
  for:
  - whose
- id: withdrawfees
  source: '0x5029559396f5c8eedd3fe0c4dacd2a23cece0abb'
  file: contracts/XMDTreasury.sol
  line: 551
  has: IERC20(token).safeTransfer(feeAccount, amount);
  says: accrued fees go to the operator's feeAccount
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a6707a8a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: about $35 of the $360 held is the operator''s accrued fees (collectedFeesByToken, withdrawn
    by ADMIN_ROLE to feeAccount); value.whose should be mixed, not users (the card was edited after this answer)'
- who: reader-36, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Metal Dollar permit is ECDSA-only and approve does the same by direct call: INFORMATIONAL under
    PQ-19 (was LOW). Correction after the refuter: whose is mixed, since part of what it holds is the operator''s
    accrued fees (collectedFeesByToken, withdrawn to feeAccount); resubmitted and accepted.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA.recover and reverts unless signer==owner (ERC20PermitUpgradeable.sol:64-67), no ERC-1271 path; approve (ERC20Upgradeable.sol:143) remains for msg.sender"
  claims: "f4e8c7f9a2060580fe241e1f2b168611a23467968ec7b2007c0ce1819363eae0"
related: []
---

## What happens

Metal Dollar (XMD) lets a holder approve a spender with an off-chain signature (permit), recovered with ECDSA and compared with the holder's address. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and a direct approve call still works.

## Evidence

- [permit](https://etherscan.io/address/0x5029559396f5c8eedd3fe0c4dacd2a23cece0abb#code) recovers the signer with ECDSA and reverts unless it equals the owner.
- [approve](https://etherscan.io/address/0x5029559396f5c8eedd3fe0c4dacd2a23cece0abb#code) sets an allowance for the caller itself, with no signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation slot points to XMDTreasury (0x50295593), a UUPS ERC-20 with ERC20PermitUpgradeable. permit (ERC20PermitUpgradeable.sol lines 47-70) builds the EIP-712 hash, recovers the signer with ECDSA.recover (line 64, ecrecover at ECDSA.sol line 148) and reverts with ERC2612InvalidSigner unless it equals owner (lines 65-67), then calls _approve. Under EIP-8151 the recovery returns nothing for an owner with real code, so permit reverts for that owner. approve (ERC20Upgradeable.sol lines 143-147) sets the allowance for msg.sender without a signature, so such a holder still approves by a direct call. At the block the token is not paused, its supply is 328.05 XMD, and 0xa31282a3 (an account with an EIP-7702 delegation) holds ADMIN_ROLE, which authorises upgrades (_authorizeUpgrade, XMDTreasury.sol line 863).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 55-70).
- Ruled out: a rated issue: no gas amount is fixed for the recovery (ECDSA.recover calls ecrecover with all gas), and no signature another party already holds is rechecked later.
- Ruled out: the implementation 0x50295593 alone: its initializers are disabled in the constructor and it was settled as not in use on its own; this proxy is the address in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
