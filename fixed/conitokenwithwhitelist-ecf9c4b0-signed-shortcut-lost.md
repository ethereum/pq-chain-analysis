---
id: conitokenwithwhitelist-ecf9c4b0-signed-shortcut-lost
format: 2
title: CONI holders whose accounts take real code lose permit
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
  address: '0xecf9c4b0fcf0f5bd8092a94860fe41591b53e066'
  name: ConiTokenWithWhitelist
  project: direcon
  code: verified
  code_url: https://etherscan.io/address/0xac9e24c9c2cd8fa7e7b7885aff08b851044f4700#code
  proxy_of: '0xac9e24c9c2cd8fa7e7b7885aff08b851044f4700'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell holders, the vault first, that permit stops once their account takes real code; a direct approve keeps
  working.
evidence_level: source
checks:
- id: name
  source: '0xac9e24c9c2cd8fa7e7b7885aff08b851044f4700'
  file: contracts/ConiTokenWithWhitelist.sol
  line: 16
  has: contract ConiTokenWithWhitelist is
  says: the verified contract is ConiTokenWithWhitelist
  for:
  - name
- id: impl-slot
  storage: '0xecf9c4b0fcf0f5bd8092a94860fe41591b53e066'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ac9e24c9c2cd8fa7e7b7885aff08b851044f4700'
  says: the proxy runs the ConiTokenWithWhitelist code at 0xac9e24c9
  for:
  - what
- id: permit-body
  source: '0xac9e24c9c2cd8fa7e7b7885aff08b851044f4700'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 56
  - 75
  has: function permit(
  says: permit is defined here and sets the allowance after the signature check
  for:
  - evidence-1
  - what
- id: recover
  source: '0xac9e24c9c2cd8fa7e7b7885aff08b851044f4700'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xac9e24c9c2cd8fa7e7b7885aff08b851044f4700'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-fn
  selector: '0xac9e24c9c2cd8fa7e7b7885aff08b851044f4700'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xac9e24c9c2cd8fa7e7b7885aff08b851044f4700'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0xac9e24c9c2cd8fa7e7b7885aff08b851044f4700'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xac9e24c9c2cd8fa7e7b7885aff08b851044f4700'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: paused
  call: '0xecf9c4b0fcf0f5bd8092a94860fe41591b53e066'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: supply
  call: '0xecf9c4b0fcf0f5bd8092a94860fe41591b53e066'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: the total supply is 100M CONI
  for:
  - evidence-3
  - whose
- id: vault-balance
  call: '0xecf9c4b0fcf0f5bd8092a94860fe41591b53e066'
  fn: balanceOf(address)(uint256)
  args:
  - '0x92b1df9e40723ab7c9ba7d9585204f514b1e1598'
  is: '100000000000000000000000000'
  says: the vault holds the whole supply
  for:
  - action
  - evidence-3
  - whose
- id: mint
  source: '0xac9e24c9c2cd8fa7e7b7885aff08b851044f4700'
  file: contracts/ConiTokenWithWhitelist.sol
  lines:
  - 54
  - 55
  has: // MINT 100M tokens to Direcon Inc. vault for distribution
  says: initialize mints the supply to Direcon Inc.'s vault
  for:
  - evidence-3
  - project
  - whose
- id: upgrade-auth
  source: '0xac9e24c9c2cd8fa7e7b7885aff08b851044f4700'
  file: contracts/ConiTokenWithWhitelist.sol
  lines:
  - 90
  - 94
  has: onlyRole(UPGRADER_ROLE)
  says: an account with UPGRADER_ROLE can upgrade the code
  for:
  - what
- id: upgrader
  call: '0xecf9c4b0fcf0f5bd8092a94860fe41591b53e066'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0xeba0cc0d68f2141974195480fd6118aa578a9790'
  is: 'true'
  says: 0xeba0cc0d holds UPGRADER_ROLE at the block
  for:
  - what
- id: approve-no-pause
  source: '0xac9e24c9c2cd8fa7e7b7885aff08b851044f4700'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 321
  - 331
  has: _allowances[owner][spender] = amount;
  says: _approve writes the allowance with no pause modifier
  for:
  - what
- id: whitelist-gate
  source: '0xac9e24c9c2cd8fa7e7b7885aff08b851044f4700'
  file: contracts/ConiTokenWithWhitelist.sol
  lines:
  - 124
  - 127
  has: require(hasRole(WHITELIST_ROLE, tx.origin)
  says: pause and the whitelist gate only token moves, by tx.origin
  for:
  - what
- id: whitelist-on
  call: '0xecf9c4b0fcf0f5bd8092a94860fe41591b53e066'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Only wallets with whitelist role can transfer tokens
  says: 'the whitelist flag is on: a zero transfer from a non-whitelisted origin reverts'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ecf9c4b0, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: permit is live regardless of pause (permit and _approve carry no whenNotPaused); the
    card should say permit is live, and that while the whitelist flag is on any allowance is spent only in a transaction
    from a whitelisted wallet. (the card was edited after this answer)'
- who: reader-71, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ConiToken proxy: permit (OZ 4.x) ECDSA-only and live; approve works; the Direcon vault holds
    the supply. Refuter objected that pause does not gate permit and the whitelist flag was missing; fixed: live
    without pause or whitelist check, and allowances spend only from whitelisted senders. PQ-19 INFORMATIONAL.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ConiToken proxy: permit OZ 4.x ECDSA-only and live (no pause or whitelist check); allowances spendable only from whitelisted senders; upgrader can replace code; Direcon vault holds the supply. Checks back each part. PQ-19 INFORMATIONAL."
  claims: "56502b8fc0501062a07f3e0d656d1df9f07187c35919c6e4078a575d4f351880"
related: []
---

## What happens

Holders approve a spender directly or by an ECDSA permit; permit is live, with no pause or whitelist check. Allowances are spent only from whitelisted senders. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it. The upgrader can replace the code.

## Evidence

- [permit](https://etherscan.io/address/0xac9e24c9c2cd8fa7e7b7885aff08b851044f4700#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xac9e24c9c2cd8fa7e7b7885aff08b851044f4700#code) sets the caller's own allowance without a signature.
- One account, the [vault](https://etherscan.io/address/0x92b1df9e40723ab7c9ba7d9585204f514b1e1598) the supply was minted to, holds all 100M CONI.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 slot points at ConiTokenWithWhitelist (0xac9e24c9). permit (OpenZeppelin 4.x draft-ERC20PermitUpgradeable, lines 56-75) builds the EIP-712 digest, recovers the signer with ECDSAUpgradeable.recover (line 71), requires it to equal the owner (line 72) and sets the allowance. No ERC-1271 call exists: neither isValidSignature selector is in the implementation's code. approve (ERC20Upgradeable line 141) sets the caller's own allowance. Guards read at the block: paused() is false (slot 151 is 0); permit itself has no whitelist check, while _beforeTokenTransfer (lines 124-133) requires a whitelisted tx.origin for transfers, and the whitelist-only flag (storage slot 506) is 1, so spending an allowance needs a whitelisted sender either way. The whole supply of 1e26 sits at 0x92b1df9e (an account without code, nonce 409, WHITELIST_ROLE and EDITOR_ROLE), the vault initialize minted to; its permit nonce is 0. 0xeba0cc0d holds DEFAULT_ADMIN_ROLE, UPGRADER_ROLE, PAUSER_ROLE and EDITOR_ROLE; _authorizeUpgrade (lines 90-94) lets UPGRADER_ROLE upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: selectors 0x1626ba7e and 0x20c13b0b are absent from the implementation's code, and permit has no such branch.
- Ruled out: another signed function: the only recovery in the source is permit's call to ECDSAUpgradeable.recover; the ERC-1363 functions use no signature.
- Ruled out: a closed path: the token is not paused at the block and permit is not behind the whitelist check.
- Ruled out: an unused address: this proxy is initialized (slot 0 is 1) and its totalSupply() is 1e26; the implementation row was removed separately.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
