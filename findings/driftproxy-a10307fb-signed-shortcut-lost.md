---
id: driftproxy-a10307fb-signed-shortcut-lost
format: 2
title: DRIFT holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa10307fb3447c030fc222f31ea1cb1b4ef6e20cc'
  name: DriftProxy
  project: drift
  code: verified
  code_url: https://etherscan.io/address/0x38dd843cbd178fd68622018dd17585e13c8b1d30#code
  proxy_of: '0x38dd843cbd178fd68622018dd17585e13c8b1d30'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc2a47c9bd6b75832c6ec74be4338158b43ebad13'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0xa10307fb3447c030fc222f31ea1cb1b4ef6e20cc'
  slot: '0x20882e7e0b3c1661dc1474ff6a22afb8e557e42e9ade77c07c8ee84ac37bea1b'
  is: '0x00000000000000000000000038dd843cbd178fd68622018dd17585e13c8b1d30'
  says: the proxy's implementation slot names DriftToken 0x38dd843c
  for:
  - proxy_of
  - what
- id: impl-code
  code: '0x38dd843cbd178fd68622018dd17585e13c8b1d30'
  is: contract
  says: the named implementation holds running code
  for:
  - proxy_of
- id: upgrade-fn
  source: '0xa10307fb3447c030fc222f31ea1cb1b4ef6e20cc'
  file: DriftProxy.sol
  lines:
  - 594
  - 596
  has: function upgradeTo(address newImplementation) external isProxyAdminWithFallback {
  says: upgradeTo replaces the implementation for the proxy admin
  for:
  - upgradeable
- id: admin-guard
  source: '0xa10307fb3447c030fc222f31ea1cb1b4ef6e20cc'
  file: DriftProxy.sol
  lines:
  - 551
  - 557
  has: if (msg.sender == _getAdmin()) {
  says: the upgrade functions run only for the stored admin; other callers fall through to the token
  for:
  - upgradeable
- id: admin-slot
  storage: '0xa10307fb3447c030fc222f31ea1cb1b4ef6e20cc'
  slot: '0x444d5549c1b0fc679fe1d30daefb9b9e9d70ad980174932fc88b58cd57e10211'
  is: '0x000000000000000000000000c2a47c9bd6b75832c6ec74be4338158b43ebad13'
  says: the proxy admin slot holds 0xc2a47c9bd6b75832c6ec74be4338158b43ebad13
  for:
  - upgradeable
- id: admin-account
  code: '0xc2a47c9bd6b75832c6ec74be4338158b43ebad13'
  is: empty
  says: the proxy admin is an account without code
  for:
  - upgradeable
- id: admin-live
  nonce: '0xc2a47c9bd6b75832c6ec74be4338158b43ebad13'
  is: 336
  says: the proxy admin has sent 336 transactions
  for:
  - upgradeable
- id: permit-fn
  selector: '0x38dd843cbd178fd68622018dd17585e13c8b1d30'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x38dd843cbd178fd68622018dd17585e13c8b1d30'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x38dd843cbd178fd68622018dd17585e13c8b1d30'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x38dd843cbd178fd68622018dd17585e13c8b1d30'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x38dd843cbd178fd68622018dd17585e13c8b1d30'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 49
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x38dd843cbd178fd68622018dd17585e13c8b1d30'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x38dd843cbd178fd68622018dd17585e13c8b1d30'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 67
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-lib
  source: '0x38dd843cbd178fd68622018dd17585e13c8b1d30'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers through the ecrecover precompile
  for:
  - what
- id: approve-body
  source: '0x38dd843cbd178fd68622018dd17585e13c8b1d30'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 157
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
- id: pause-scope
  source: '0x38dd843cbd178fd68622018dd17585e13c8b1d30'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PausableUpgradeable.sol'
  line: 37
  has: function _update(address from, address to, uint256 value) internal virtual override whenNotPaused {
  says: the pause acts only on balance updates, not on approvals
  for:
  - notes
- id: symbol
  call: '0xa10307fb3447c030fc222f31ea1cb1b4ef6e20cc'
  fn: symbol()(string)
  is: DRIFT
  says: the token's symbol through the proxy is DRIFT
  for:
  - what
- id: paused
  call: '0xa10307fb3447c030fc222f31ea1cb1b4ef6e20cc'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
- id: supply
  call: '0xa10307fb3447c030fc222f31ea1cb1b4ef6e20cc'
  fn: totalSupply()(uint256)
  is: '8406666983000000000000000000'
  says: 8,406,666,983 DRIFT are outstanding at this address
  for:
  - what
- id: owner
  call: '0xa10307fb3447c030fc222f31ea1cb1b4ef6e20cc'
  fn: owner()(address)
  is: '0xc2a47c9bd6b75832c6ec74be4338158b43ebad13'
  says: the token's owner is the same account as the proxy admin
  for:
  - what
- id: owner-balance
  call: '0xa10307fb3447c030fc222f31ea1cb1b4ef6e20cc'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc2a47c9bd6b75832c6ec74be4338158b43ebad13'
  is: '8406666983000000000000000000'
  says: the owner holds the whole supply
  for:
  - what
- id: self-balance
  call: '0xa10307fb3447c030fc222f31ea1cb1b4ef6e20cc'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa10307fb3447c030fc222f31ea1cb1b4ef6e20cc'
  is: '0'
  says: the proxy holds none of its own DRIFT
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa10307fb3447c030fc222f31ea1cb1b4ef6e20cc'
  is: '0'
  says: the proxy holds no ETH
  for:
  - notes
- id: team
  source: '0x38dd843cbd178fd68622018dd17585e13c8b1d30'
  file: DriftToken.sol
  line: 18
  has: DRIFT is the studio token behind the Drift studio
  says: the token's verified source names the Drift studio as its team
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-a10307fb, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-118, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL migration notice: DriftProxy (custom slots) running DriftToken 0x38dd843c, 8.4bn
    DRIFT; permit ECDSA only with no ERC-1271 path, approve direct, pause and blacklist do not touch approve or
    permit; live EOA admin; refuter agrees'
- who: "reader-118"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: permit recovers via ECDSA.recover and requires signer == owner (ERC20PermitUpgradeable.sol:66-67), no isValidSignature, while approve (ERC20Upgradeable.sol:155) stays direct; unpaused, no guards on either, proxy in use."
  claims: "47e0f02dd4280a39328d7dfc669e3ae86cae7a3949e8ad59b3de6243fa59e8fb"
related: []
---

## What happens

This DRIFT token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token is not paused; its owner holds the whole supply of about 8.4 billion DRIFT.

## Evidence

- [permit](https://etherscan.io/address/0x38dd843cbd178fd68622018dd17585e13c8b1d30#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x38dd843cbd178fd68622018dd17585e13c8b1d30#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

Users call the proxy at this address; it delegates every call to the implementation named in its custom slot 0x20882e7e...ea1b, which holds DriftToken 0x38dd843c. permit (ERC20PermitUpgradeable.sol, line 49) builds the EIP-712 digest with the holder's nonce, recovers the signer with the ECDSA library (line 66), which calls the ecrecover precompile (ECDSA.sol, line 142), and requires it to equal the holder (line 67) before setting the allowance. Under EIP-8151 an account with real code recovers nothing and its permit reverts; a delegated account still recovers. approve (ERC20Upgradeable.sol, lines 155-157) sets the caller's own allowance. Guards: permit checks only the deadline and nonce; pause acts only on _update (ERC20PausableUpgradeable.sol, line 37) and the blacklist only on transfer and transferFrom (DriftToken.sol, lines 399-423), so neither touches permit or approve; the token is not paused anyway. The proxy's admin slot 0x444d...0211 holds 0xc2a47c9b, an account with no code that has sent 336 transactions; upgradeTo runs only for it (DriftProxy.sol, lines 551-557 and 594-596). The same account is the token's owner and holds the whole supply of 8,406,666,983 DRIFT.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the implementation's runtime code, and permit compares the recovered address with the holder directly (line 67).
- Ruled out: an unused implementation: this address is the proxy, initialized (initialized() is true), with its own supply; the implementation 0x38dd843c alone was never initialized.
- Ruled out: a closed path: permit has no pause, blacklist, role or phase guard; only the signed deadline and the holder's nonce.
- Ruled out: holdings: the proxy holds no ETH and none of its own DRIFT at the block; other tokens were not listed, so the card makes no claim that it holds nothing.
- Ruled out: another copy: the DRIFT proxy 0xb7cffebb06621287c7850ffefb22c30252e78e6b, with the same admin, runs a different implementation and has its own card; it is not described here.
- Ruled out: a sender-gas-limit or fixed-gas effect: the ECDSA library passes all remaining gas to the precompile, and the dossier lists no replay for this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
