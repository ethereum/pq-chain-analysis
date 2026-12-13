---
id: supertoken-dfd366d9-signed-shortcut-lost
format: 2
title: bLBTC holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: 'Nothing is locked: a holder whose account takes real code still approves by a direct call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdfd366d941a51e1f53fbddb19fb4ee3af17ff991'
  name: SuperToken
  code: verified
  code_url: https://etherscan.io/address/0xdfd366d941a51e1f53fbddb19fb4ee3af17ff991#code
  copies: 17
  family: 085c1ca352b06dd4b0af2812b752a6c6
  upgradeable: 'no'
  admin: '0x246d38588b16dd877c558b245e6d5a711c649fcf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Tell holders to call approve instead of signing a permit once their accounts take real code.
evidence_level: source
checks:
- id: contract-name
  source: '0xdfd366d941a51e1f53fbddb19fb4ee3af17ff991'
  file: contracts/token/SuperToken.sol
  line: 13
  has: contract SuperToken is ERC20, RescueBase {
  says: the verified contract is named SuperToken
  for:
  - name
- id: token-name
  call: '0xdfd366d941a51e1f53fbddb19fb4ee3af17ff991'
  fn: name()(string)
  is: Basis traded LBTC
  says: the token's name on chain is Basis traded LBTC
  for:
  - what
- id: permit-ecdsa
  source: '0xdfd366d941a51e1f53fbddb19fb4ee3af17ff991'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit accepts only an ECDSA signature that recovers to the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0xdfd366d941a51e1f53fbddb19fb4ee3af17ff991'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 125
  has: require(deadline >= block.timestamp, "PERMIT_DEADLINE_EXPIRED");
  says: the only guard before the recovery is the signature's own deadline
  for:
  - what
- id: approve
  source: '0xdfd366d941a51e1f53fbddb19fb4ee3af17ff991'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0xdfd366d941a51e1f53fbddb19fb4ee3af17ff991'
  fn: owner()(address)
  is: '0x246d38588b16dd877c558b245e6d5a711c649fcf'
  says: the owner at the block is a Safe at 0x246d…9fcf
  for:
  - notes
- id: controller
  call: '0xdfd366d941a51e1f53fbddb19fb4ee3af17ff991'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x7b765e0e932d348852a6f810bfa1ab891e259123f02db8cdcde614c570223357'
  - '0x954be1803546150bfd887c9ff70fd221f2f505d3'
  is: true
  says: the bridge controller holds CONTROLLER_ROLE at the block
  for:
  - notes
- id: minted
  call: '0x954be1803546150bfd887c9ff70fd221f2f505d3'
  fn: totalMinted()(uint256)
  is: 486510403
  says: the controller has minted 4.86510403 bLBTC, the whole supply
  for:
  - notes
- id: supply
  call: '0xdfd366d941a51e1f53fbddb19fb4ee3af17ff991'
  fn: totalSupply()(uint256)
  is: 486510403
  says: the token's supply is 4.86510403 bLBTC
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dfd366d9, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: bLBTC (SuperToken): permit ECDSA-only and live; approve works; holders unknown (whose open).
    PQ-19 INFORMATIONAL candidate. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bLBTC SuperToken: permit ECDSA-only and live (deadline only); approve works. Checks back each part; whose open, stays candidate. PQ-19 INFORMATIONAL."
  claims: "13c6df4662f1df9f2dfb704d1f6f93dcea0681ed77e89e5a79be40698177a0b0"
related: []
---

## What happens

The Basis traded LBTC token lets a holder approve a spender with an ECDSA permit signature or by calling approve directly. The permit path is live: only its deadline guards it, with no pause. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xdfd366d941a51e1f53fbddb19fb4ee3af17ff991#code) recovers the signer with ecrecover and requires it to be the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

SuperToken inherits solmate ERC20. permit (ERC20.sol lines 116-160) checks only the deadline (line 125), recovers the signer with ecrecover (line 130), requires it to equal owner (line 154) and sets allowance[owner][spender] (line 156). There is no ERC-1271 branch and no pause or other guard. approve (lines 68-74) sets allowance[msg.sender][spender] with no signature, so the same act stays open to a holder by a direct call. The code is not a proxy and has no upgrade function. The owner, a Safe at 0x246d38588b16dd877c558b245e6d5a711c649fcf, can grant CONTROLLER_ROLE; the controller 0x954be1803546150bfd887c9ff70fd221f2f505d3 holds that role at the block and mints and burns for the bridge (SuperToken.sol lines 38-50); its totalMinted equals totalSupply (4.86510403 bLBTC). Neither changes how permit checks a holder's signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 17 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20.sol lines 116-160).
- Ruled out: a rated issue: the recovery is the plain ecrecover precompile call with all gas forwarded, and no permit signature is checked again later; the dossier lists no replays or recoveries.
- Ruled out: the address being unused: the controller's totalMinted equals the token's supply of 4.86510403 bLBTC at the block, and a holder sent approve in transaction 0xa4a47cc00de9d1bcd883f513ec4d9b5b4503d2d2eaf2699f04be001347eae317 (block 26,362,393).
- Ruled out: 16 other addresses run this code; each has its own state and is not described here.

### Questions

- Who holds the 4.86510403 bLBTC supply at block 26,438,999? Reading Transfer logs of this address from its deployment (block 22,035,023) would show whether users or one operator account hold it; the controller, the owner Safe and the minter 0xd1e1b0cbea0cff6d8287d87c7bba62067a81911c (0.00115879 bLBTC) hold almost none of it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
