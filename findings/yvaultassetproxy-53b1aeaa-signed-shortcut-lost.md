---
id: yvaultassetproxy-53b1aeaa-signed-shortcut-lost
format: 2
title: Element yvCurveLUSD permit stops for holders whose accounts take real code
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
  address: '0x53b1aeaa018da00b4f458cc13d40eb3e8d1b85d6'
  name: YVaultAssetProxy
  project: element-finance
  code: verified
  code_url: https://etherscan.io/address/0x53b1aeaa018da00b4f458cc13d40eb3e8d1b85d6#code
  copies: 3
  family: 8356f1cacfda1988ae982cc2c6b24f22
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 102
impact: liveness
action: Tell holders whose accounts take real code to grant allowances with a direct approve call instead of a permit
  signature.
evidence_level: source
checks:
- id: code
  code: '0x53b1aeaa018da00b4f458cc13d40eb3e8d1b85d6'
  is: contract
  bytes: 9060
  says: the address runs 9,060 bytes of contract code
  for:
  - what
- id: permit-src
  source: '0x53b1aeaa018da00b4f458cc13d40eb3e8d1b85d6'
  file: contracts/libraries/ERC20Permit.sol
  line: 216
  has: 'require(owner == ecrecover(digest, v, r, s), "ERC20: invalid-permit");'
  says: permit accepts only an ECDSA signature that recovers the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-live
  call: '0x53b1aeaa018da00b4f458cc13d40eb3e8d1b85d6'
  data: '0xd505accf0000000000000000000000004fe2ce6eca2f30dafdfc4e8bdca98901ebdf4914000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c3b3fdcb060c6f80d9778dda181fd0822054e251bdb2fd70b461e0d4ba8fa4c615bfe1c3712962d3e7a9436cac467843aae35218a89ba26e0b29839c5edad1426'
  is: 0x
  says: a permit signed for a fresh account is accepted at the block
  for:
  - justification
  - what
- id: permit-wrong-sig
  call: '0x53b1aeaa018da00b4f458cc13d40eb3e8d1b85d6'
  data: '0xd505accf0000000000000000000000004fe2ce6eca2f30dafdfc4e8bdca98901ebdf4914000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b3b3fdcb060c6f80d9778dda181fd0822054e251bdb2fd70b461e0d4ba8fa4c615bfe1c3712962d3e7a9436cac467843aae35218a89ba26e0b29839c5edad1426'
  reverts_with: 'ERC20: invalid-permit'
  says: a wrong signature is refused as an invalid permit
  for:
  - what
- id: permit-expired
  call: '0x53b1aeaa018da00b4f458cc13d40eb3e8d1b85d6'
  data: '0xd505accf000000000000000000000000bbd9ca0454a7a6d996d1e5f7cb63465860bca788000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b331cbf776d196ee1ea977ac214488c8bb24b5554acc44ab00248886191bb97402c61dec4c476da247493b53a2e473d35627afdf0f43a2fbb664f7057c7d92be4'
  reverts_with: 'ERC20: permit-expired'
  says: a permit past its deadline is refused
  for:
  - what
- id: permit-zero-owner
  call: '0x53b1aeaa018da00b4f458cc13d40eb3e8d1b85d6'
  data: '0xd505accf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b3b3fdcb060c6f80d9778dda181fd0822054e251bdb2fd70b461e0d4ba8fa4c615bfe1c3712962d3e7a9436cac467843aae35218a89ba26e0b29839c5edad1426'
  reverts_with: 'ERC20: invalid-address-0'
  says: a permit that names the zero address as owner is refused
  for:
  - what
- id: permit-high-s
  call: '0x53b1aeaa018da00b4f458cc13d40eb3e8d1b85d6'
  data: '0xd505accf0000000000000000000000004fe2ce6eca2f30dafdfc4e8bdca98901ebdf4914000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b3b3fdcb060c6f80d9778dda181fd0822054e251bdb2fd70b461e0d4ba8fa4c61a401e3c8ed69d2c1856bc9353b987bc40c79bb5c258e795b0d3a24c6e2892d1b'
  reverts_with: 'ERC20: invalid signature ''s'' value'
  says: a high-s signature that ecrecover accepts is still refused
  for:
  - what
- id: deadline-src
  source: '0x53b1aeaa018da00b4f458cc13d40eb3e8d1b85d6'
  file: contracts/libraries/ERC20Permit.sol
  lines:
  - 218
  - 221
  has: deadline == 0 || block.timestamp <= deadline,
  says: the deadline guard reads the call's deadline and the block time
  for:
  - what
- id: s-src
  source: '0x53b1aeaa018da00b4f458cc13d40eb3e8d1b85d6'
  file: contracts/libraries/ERC20Permit.sol
  lines:
  - 223
  - 227
  has: uint256(s) <= 0x7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF5D576E7357A4501DDFE92F46681B20A0,
  says: the s value must sit in the lower half of the curve order
  for:
  - what
- id: nonce-src
  source: '0x53b1aeaa018da00b4f458cc13d40eb3e8d1b85d6'
  file: contracts/libraries/ERC20Permit.sol
  line: 229
  has: nonces[owner]++;
  says: each permit increments the owner's nonce
  for:
  - what
- id: state-src
  source: '0x53b1aeaa018da00b4f458cc13d40eb3e8d1b85d6'
  file: contracts/libraries/ERC20Permit.sol
  lines:
  - 229
  - 231
  has: allowance[owner][spender] = value;
  says: the last step writes the owner's allowance for the spender
  for:
  - what
- id: domainsrc
  source: '0x53b1aeaa018da00b4f458cc13d40eb3e8d1b85d6'
  file: contracts/libraries/ERC20Permit.sol
  line: 58
  has: DOMAIN_SEPARATOR = keccak256(
  says: the permit domain separator is set once, in the constructor
  for:
  - what
- id: domain-call
  call: '0x53b1aeaa018da00b4f458cc13d40eb3e8d1b85d6'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x4771d2a5453bbb458ea41a9f69362805505bf869d172d01f90f2251ec2e513de'
  says: the domain separator the permit digest uses is set at the block
  for:
  - what
- id: no-pause
  selector: '0x53b1aeaa018da00b4f458cc13d40eb3e8d1b85d6'
  fn: paused()
  absent: true
  says: the deployed code has no paused() function
  for:
  - justification
  - what
- id: no-owner
  selector: '0x53b1aeaa018da00b4f458cc13d40eb3e8d1b85d6'
  fn: owner()
  absent: true
  says: the deployed code has no owner() function
  for:
  - justification
  - what
- id: no-admin
  selector: '0x53b1aeaa018da00b4f458cc13d40eb3e8d1b85d6'
  fn: admin()
  absent: true
  says: the deployed code has no admin() function
  for:
  - what
- id: no-upgrade
  selector: '0x53b1aeaa018da00b4f458cc13d40eb3e8d1b85d6'
  fn: upgradeTo(address)
  absent: true
  says: the deployed code has no upgrade function
  for:
  - what
- id: approve-src
  source: '0x53b1aeaa018da00b4f458cc13d40eb3e8d1b85d6'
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
- id: approve-live
  call: '0x53b1aeaa018da00b4f458cc13d40eb3e8d1b85d6'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 12345
  from: '0x4fE2ce6ECA2f30dafDFc4e8bdcA98901ebDf4914'
  is: true
  says: the same fresh account can grant an allowance by calling approve
  for:
  - action
  - what
- id: vaultsrc
  source: '0x53b1aeaa018da00b4f458cc13d40eb3e8d1b85d6'
  file: contracts/YVaultAssetProxy.sol
  lines:
  - 40
  - 41
  has: vault = IYearnVault(vault_);
  says: the vault is a Yearn vault, fixed when the contract was built
  for:
  - what
- id: vault
  call: '0x53b1aeaa018da00b4f458cc13d40eb3e8d1b85d6'
  fn: vault()(address)
  is: '0x5fA5B62c8AF877CB37031e0a3B2f34A78e3C56A6'
  says: the Yearn vault this token wraps
  for:
  - what
  - whose
- id: shares
  call: '0x5fa5b62c8af877cb37031e0a3b2f34a78e3c56a6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x53b1aeaa018da00b4f458cc13d40eb3e8d1b85d6'
  is: 19182296393393972384325
  says: the address holds Yearn vault shares that back its holders' tokens
  for:
  - what
  - whose
- id: mint
  source: '0x53b1aeaa018da00b4f458cc13d40eb3e8d1b85d6'
  file: contracts/WrappedPosition.sol
  line: 90
  has: _mint(_destination, shares);
  says: deposits mint tokens to the depositor's chosen destination
  for:
  - whose
- id: burn
  source: '0x53b1aeaa018da00b4f458cc13d40eb3e8d1b85d6'
  file: contracts/WrappedPosition.sol
  line: 173
  has: _burn(msg.sender, _shares);
  says: withdrawals burn the holder's own tokens
  for:
  - whose
- id: team
  source: '0x53b1aeaa018da00b4f458cc13d40eb3e8d1b85d6'
  file: contracts/YVaultAssetProxy.sol
  line: 10
  has: /// @author Element Finance
  says: the verified source names Element Finance as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-53b1aeaa, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: YVaultAssetProxy''s permit is its only signed path: it recovers with ecrecover and compares with
    the owner named in the call, with no ERC-1271 branch, and a direct approve stays open. A holder loses only the
    signed way, and only by moving its own account to real code: re-rated LOW to INFORMATIONAL (migration notice,
    PQ-19). Live at the block (a fresh signature is accepted, an expired one reverts, the nonce is read). The address
    holds 19,182.296 Yearn vault shares, stated in the card; its /bin/bash is ETH and priced tokens only. Refuter
    agreed; no corrections. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit 216) is the only signed path and is live at the block (valid signature accepted, expired one reverts), no 1271 selector, and approve from the same EOA returns true"
  claims: "4285a3d2fe9c337da7c028dcf11cfda88d3a1a820dc5d77aac11889fb3e5f0bb"
related: []
---

## What happens

This token wraps a Yearn vault position. Its permit is live, with no pause or owner function: it grants an allowance when an ECDSA signature recovers the named holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and a direct approve call stays open.

## Evidence

- [permit](https://etherscan.io/address/0x53b1aeaa018da00b4f458cc13d40eb3e8d1b85d6#code) accepts only an ECDSA signature that recovers the named holder, with no other signature check.
- [approve](https://etherscan.io/address/0x53b1aeaa018da00b4f458cc13d40eb3e8d1b85d6#code) sets the caller's own allowance by a direct call, with no signature.

## Reviewer notes

### Mechanism

permit (contracts/libraries/ERC20Permit.sol, lines 187-234) builds the EIP-712 digest from DOMAIN_SEPARATOR and nonces[owner], then requires owner != 0 (214), owner == ecrecover(digest, v, r, s) (216), a deadline of zero or not past (218-221) and s in the lower half of the curve order (223-227); it then increments nonces[owner] (229) and writes allowance[owner][spender] = value (231). Every guard is a call argument: the only stored inputs are DOMAIN_SEPARATOR, assigned once in the constructor (58-68), and the owner's nonce, so no stored flag can close the path. The deployed code has no paused(), owner(), admin() or upgradeTo() selector and no delegatecall. At block 26,438,999 a permit signed for a fresh account is accepted, while a wrong v, an expired deadline and a high s are each refused with their own reason, so the path is live. approve (162-173) writes allowance[msg.sender][account] with no signature. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts with ERC20: invalid-permit; an EIP-7702 delegation still recovers. The address holds 19,182.29 Yearn vault shares (vault.balanceOf) that back its holders' tokens. It is not a proxy.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20Permit.sol lines 187-234); it compares the named owner with ecrecover only.
- Ruled out: a second, rated issue on this path: the contract's only ecrecover is this permit, checked in the same call that uses it, so no signature is re-checked after another party acted on it; the recovery forwards all gas, so no fixed gas amount; the study lists no replay for this code.
- Ruled out: a pause, owner, admin or upgrade that could close the path: the deployed code carries none of those selectors and no delegatecall, and the only stored input of the digest is set in the constructor.
- Ruled out: the two other addresses that run this code: this card reads only this address's own state, which holds vault shares and which the dossier counts as called 102 times in the 90 days to the block; each copy is its own row.
- Ruled out: a replay of a real permit call: the study lists none for this code, so the EIP-8151 effect rests on the source and the change's rule, not on an executed run.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
