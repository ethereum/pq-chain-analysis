---
id: yvaultassetproxy-57a170ce-signed-shortcut-lost
format: 2
title: Element wrapped-position permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The permit shortcut is live; only holders whose accounts take real code lose it, and a direct approve
  call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x57a170cec0c9daa701d918d60809080c4ba3c570'
  name: YVaultAssetProxy
  project: element-finance
  code: verified
  code_url: https://etherscan.io/address/0x57a170cec0c9daa701d918d60809080c4ba3c570#code
  copies: 10
  family: 8c07cf2e4c5acb4af53af6ff40ff0062
  upgradeable: 'no'
  admin: '0x81758f3361a769016eae4844072fa6d7f828a651'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Tell holders whose accounts take real code to grant allowances with a direct approve call instead of a permit.
evidence_level: source
checks:
- id: permit-src
  source: '0x57a170cec0c9daa701d918d60809080c4ba3c570'
  file: contracts/libraries/ERC20Permit.sol
  line: 216
  has: 'require(owner == ecrecover(digest, v, r, s), "ERC20: invalid-permit");'
  says: permit accepts only an ECDSA signature that recovers the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x57a170cec0c9daa701d918d60809080c4ba3c570'
  file: contracts/libraries/ERC20Permit.sol
  lines:
  - 162
  - 173
  has: allowance[msg.sender][account] = amount;
  says: approve sets the caller's own allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x57a170cec0c9daa701d918d60809080c4ba3c570'
  file: contracts/WrappedPosition.sol
  line: 90
  has: _mint(_destination, shares);
  says: deposits mint tokens to the depositor's chosen destination
  for:
  - whose
- id: burn
  source: '0x57a170cec0c9daa701d918d60809080c4ba3c570'
  file: contracts/WrappedPosition.sol
  line: 173
  has: _burn(msg.sender, _shares);
  says: withdrawals burn the holder's own tokens
  for:
  - whose
- id: team
  source: '0x57a170cec0c9daa701d918d60809080c4ba3c570'
  file: contracts/YVaultAssetProxy.sol
  line: 13
  has: /// @author Element Finance
  says: the verified source names Element Finance as its author
  for:
  - project
  - what
- id: vault
  call: '0x57a170cec0c9daa701d918d60809080c4ba3c570'
  fn: vault()(address)
  is: '0xa354f35829ae975e850e23e9615b11da1b3dc4de'
  says: the Yearn vault this token wraps
  for:
  - what
- id: shares
  call: '0xa354f35829ae975e850e23e9615b11da1b3dc4de'
  fn: balanceOf(address)(uint256)
  args:
  - '0x57a170cec0c9daa701d918d60809080c4ba3c570'
  is: 11050294799
  says: the address holds Yearn vault shares that back its holders' tokens
  for:
  - what
  - whose
- id: permit-live
  call: '0x57a170cec0c9daa701d918d60809080c4ba3c570'
  data: '0xd505accf000000000000000000000000a1aa4fc191aee8afd74f40c6f973ec695f7cda3c000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000030390000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b79b0658f59c3c26010f372777ae4c5000390611a08caad1c0e87d0936848baec2539f92c075c3206c70fd7a49ad34fcad2c2f7db061da79586246aee392f4e42'
  is: 0x
  says: a permit signed for a fresh account is accepted at the block
  for:
  - evidence-1
  - justification
- id: approve-live
  call: '0x57a170cec0c9daa701d918d60809080c4ba3c570'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 12345
  from: '0xa1aa4fc191aee8afd74f40c6f973ec695f7cda3c'
  is: true
  says: the same fresh account can grant an allowance by calling approve
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-57a170ce, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Element Finance wrapped Yearn position: permit accepts only an ECDSA signature of the owner and
    is live at the block, beside approve for the caller. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration
    notice; confirmed. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires owner == ecrecover (permit-src) and is live (permit-live); approve sets the caller's allowance (approve-src, approve-live)"
  claims: "79e8a9930f0ef028264e4099eba35b28598ed6856b89c4ef9b15ffff930fc162"
related: []
---

## What happens

This Element Finance token wraps a Yearn vault position, and its holders approve spenders by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve stays open.

## Evidence

- [permit](https://etherscan.io/address/0x57a170cec0c9daa701d918d60809080c4ba3c570#code) accepts only an ECDSA signature that recovers the named holder, with no other signature check.
- [approve](https://etherscan.io/address/0x57a170cec0c9daa701d918d60809080c4ba3c570#code) sets the caller's own allowance by a direct call, with no signature.

## Reviewer notes

### Mechanism

permit (contracts/libraries/ERC20Permit.sol, lines 187-234) builds the EIP-712 digest from DOMAIN_SEPARATOR and nonces[owner], then requires owner != 0 (214), owner == ecrecover(digest, v, r, s) (216), a deadline of zero or not past (218-221) and s in the lower half of the curve order (223-227); it then increments nonces[owner] (229) and writes allowance[owner][spender] = value (231). Every guard is a call argument; the stored inputs are DOMAIN_SEPARATOR, set once in the constructor (58-68), and the owner's nonce. The contract's pause (YVaultAssetProxy.sol, notPaused on _deposit and _withdraw, lines 59-62, 66, 94) does not reach permit, approve or transferFrom. A permit signed at the block for a fresh account is accepted. approve (162-173) writes allowance[msg.sender][account] with no signature. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts with ERC20: invalid-permit; an EIP-7702 delegation still recovers. At the block the token wraps vault 0xa354f358... and holds 11,050,294,799 of its share units (vault.balanceOf), which back its holders' tokens. It is not a proxy.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: the verified source has one ecrecover (ERC20Permit.sol line 216) and no isValidSignature call.
- Ruled out: a pause or owner that closes the signed path: notPaused guards only _deposit and _withdraw; the owner's transition and the authorized pause do not touch allowances or DOMAIN_SEPARATOR.
- Ruled out: a rated issue on this path: the recovery is a Solidity ecrecover that forwards all gas, and the signature is used in the same call that checks it; the study lists no replay for this code.
- Ruled out: an unused copy: the address holds vault shares and the dossier counts 7 calls in the 90 days to the block; the nine other addresses that run this code are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
