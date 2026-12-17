---
id: mpcboringvault-bf305716-signed-shortcut-lost
format: 2
title: MoreXRP+ vault share holders lose permit when their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder whose account takes real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf305716623b95f8553916ca569f939a8f5e3668'
  name: MpcBoringVault
  code: verified
  code_url: https://etherscan.io/address/0xbf305716623b95f8553916ca569f939a8f5e3668#code
  copies: 5
  family: eca09976738af7b522491e96a261a771
  upgradeable: 'no'
  admin: '0x1fc05979581037021929c197184ebef06605f919'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call instead of permit once a holder's account takes real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xbf305716623b95f8553916ca569f939a8f5e3668'
  file: node_modules/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xbf305716623b95f8553916ca569f939a8f5e3668'
  file: node_modules/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0xbf305716623b95f8553916ca569f939a8f5e3668'
  file: node_modules/solmate/src/tokens/ERC20.sol
  line: 156
  has: allowance[recoveredAddress][spender] = value;
  says: a valid permit sets the owner's allowance for the spender
  for:
  - what
- id: approve
  source: '0xbf305716623b95f8553916ca569f939a8f5e3668'
  file: src/boring-vault/MpcBoringVault.sol
  line: 25
  has: allowance[_msgSender()][spender] = amount;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: msgsender
  source: '0xbf305716623b95f8553916ca569f939a8f5e3668'
  file: src/metatx/MpcRecipient.sol
  line: 29
  has: sender = msg.sender;
  says: outside the trusted forwarder, the caller is msg.sender
  for:
  - action
  - evidence-2
  - what
- id: supply
  call: '0xbf305716623b95f8553916ca569f939a8f5e3668'
  fn: totalSupply()(uint256)
  args: []
  is: '16898646805'
  says: the vault has shares in supply at the block
  for:
  - what
- id: name
  call: '0xbf305716623b95f8553916ca569f939a8f5e3668'
  fn: name()(string)
  args: []
  is: MoreXRP+
  says: the share token's name is MoreXRP+
  for:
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
- who: r-bf305716, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "82484a859485a9c6f7ca32e89f2ad9fbae14315276f827a3cc465cbf5a59e315"
related: []
---

## What happens

This vault issues MoreXRP+ shares, and a holder can let a spender use its shares by signing a permit checked with ECDSA. Under EIP-8151 a holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and approve called directly still works.

## Evidence

- [permit](https://etherscan.io/address/0xbf305716623b95f8553916ca569f939a8f5e3668#code) recovers the signer with ecrecover and requires it to equal the owner; it has no ERC-1271 path.
- [approve](https://etherscan.io/address/0xbf305716623b95f8553916ca569f939a8f5e3668#code) sets the caller's allowance directly, with no signature.

## Reviewer notes

### Mechanism

permit (solmate ERC20.sol, lines 116-160) requires the deadline not to have passed (line 125), recovers the signer of the EIP-712 Permit message with ecrecover (line 130), requires it to be non-zero and equal to owner (line 154), and sets allowance[owner][spender] (line 156). It has no ERC-1271 branch and no pause or role check. MpcBoringVault overrides approve (lines 24-30) to set allowance[_msgSender()][spender]; _msgSender (MpcRecipient.sol, lines 22-31) is msg.sender unless the call comes from the trusted forwarder. So a holder whose account takes real code loses permit and keeps approve by a direct call. At block 26,438,999 the vault has 16,898.646805 shares in supply (6 decimals), name MoreXRP+.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: erc1271: permit (lines 116-160) has no ERC-1271 call; a holder with real code is not asked another way.
- Ruled out: breaks-by-itself: the recovery is Solidity's ecrecover, which forwards all available gas; no fixed gas amount.
- Ruled out: unused-implementation: not a proxy implementation; totalSupply is 16,898,646,805 base units at the block, so the share token is in use.
- Ruled out: rechecked-later: a permit sets an allowance when submitted; no signature is rechecked later.
- Ruled out: relayed calls: calls through the trusted forwarder (0x591395a654f194d99bcbbf9d93f7c432407f353e, a proxy) are verified in that forwarder, a separate address not judged on this card.
- Ruled out: holdings: value counts 0 in ETH and priced tokens; other tokens held by the vault were not enumerated, so the card makes no claim about holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
