---
id: lantalminingautoken-3c35b1d8-signed-shortcut-lost
format: 2
title: LanTalMining Au (LMAU) holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c35b1d861f433a2a2253c2bef5932436e353980'
  name: LanTalMiningAuToken
  code: verified
  code_url: https://etherscan.io/address/0x736320eb4146f89979a09d6c9e3247a9f2be5a47#code
  proxy_of: '0x736320eb4146f89979a09d6c9e3247a9f2be5a47'
  copies: 2
  family: 2479e9f781f9462038262daed7876b55
  upgradeable: 'yes'
  admin: '0xb1a4226d1bd7e2a351779108e54db106f661f62c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0x3c35b1d861f433a2a2253c2bef5932436e353980'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x736320eb4146f89979a09d6c9e3247a9f2be5a47'
  says: the proxy runs the LanTalMiningAuToken implementation at 0x736320eb
  for:
  - notes
- id: permit-body
  source: '0x736320eb4146f89979a09d6c9e3247a9f2be5a47'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 49
  - 72
  has: _approve(owner, spender, value);
  says: permit sets the holder's allowance after the signature check
  for:
  - what
- id: recover
  source: '0x736320eb4146f89979a09d6c9e3247a9f2be5a47'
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
  source: '0x736320eb4146f89979a09d6c9e3247a9f2be5a47'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 67
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x736320eb4146f89979a09d6c9e3247a9f2be5a47'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 159
  has: _approve(owner, spender, value);
  says: the base approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-override
  source: '0x736320eb4146f89979a09d6c9e3247a9f2be5a47'
  file: contracts/token/LanTalMiningAuToken.sol
  lines:
  - 64
  - 69
  has: return super.approve(spender, value);
  says: the token's approve adds freeze and pause guards and calls the base approve
  for:
  - action
  - evidence-2
- id: no-1271
  bytecode: '0x736320eb4146f89979a09d6c9e3247a9f2be5a47'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x736320eb4146f89979a09d6c9e3247a9f2be5a47'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: name
  call: '0x3c35b1d861f433a2a2253c2bef5932436e353980'
  fn: name()(string)
  is: LanTalMining Au
  says: the token's name is LanTalMining Au
  for:
  - what
- id: symbol
  call: '0x3c35b1d861f433a2a2253c2bef5932436e353980'
  fn: symbol()(string)
  is: LMAU
  says: the token's symbol is LMAU
  for:
  - what
- id: supply
  call: '0x3c35b1d861f433a2a2253c2bef5932436e353980'
  fn: totalSupply()(uint256)
  is: 1247190000000000000000
  says: the token has a supply of 1,247.19 LMAU at the block
  for:
  - what
- id: paused
  call: '0x3c35b1d861f433a2a2253c2bef5932436e353980'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block, so permit and approve are open
  for:
  - notes
- id: owner
  call: '0x3c35b1d861f433a2a2253c2bef5932436e353980'
  fn: owner()(address)
  is: '0xb1a4226d1bd7e2a351779108e54db106f661f62c'
  says: the owner at the block, who can pause, freeze and upgrade
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-3c35b1d81, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LanTalMining Au (LMAU) proxy: permit is ecrecover only, approve stays open: PQ-19 INFORMATIONAL notice
    (re-rated from LOW). Not paused; a Safe owner can pause and upgrade. Refuter agreed. No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires signer == owner (ERC20PermitUpgradeable.sol:66-67); approve stays direct (LanTalMiningAuToken.sol:64-69); paused() false reads the path live"
  claims: "24cea54216d105945c97b123494562e02f5a3927c78997c72c2918029927a05c"
related: []
---

## What happens

The LanTalMining Au token (symbol LMAU) lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x736320eb4146f89979a09d6c9e3247a9f2be5a47#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x736320eb4146f89979a09d6c9e3247a9f2be5a47#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation 0x736320eb runs LanTalMiningAuToken (OpenZeppelin upgradeable ERC20Permit, UUPS). permit (ERC20PermitUpgradeable.sol lines 49-72) checks the deadline, recovers the signer with ECDSA on line 66, requires it to equal the holder on line 67, then calls _approve. The token overrides _approve (LanTalMiningAuToken.sol lines 130-137) with notFrozen on owner and spender and whenNotPaused; approve (lines 64-69) carries the same guards and calls the base approve, which sets the caller's own allowance (ERC20Upgradeable.sol lines 155-159). At the block the token is not paused and has a supply of 1,247.19 LMAU. The owner, a contract at 0xb1a4226d, can pause, freeze and upgrade (_authorizeUpgrade is onlyOwner, line 120); pausing closes permit and approve alike. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation's code, and permit has no such branch.
- Ruled out: another signed function: no function in the source recovers a signature except permit and the ECDSA library it calls.
- Ruled out: a closed path: paused() is false at the block and the supply is 1,247.19 LMAU, so permit is open.
- Ruled out: an unused address: this proxy is initialized (owner set, supply minted); no other address running this implementation was found in the study's copy tables.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
