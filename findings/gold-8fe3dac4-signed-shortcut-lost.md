---
id: gold-8fe3dac4-signed-shortcut-lost
format: 2
title: GOLD token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8fe3dac4d8bc19be6c875be27d56aaad35deed09'
  name: GOLD
  code: verified
  code_url: https://etherscan.io/address/0xbfa3203150d5cc70b39cf172fef960888a104e56#code
  proxy_of: '0xbfa3203150d5cc70b39cf172fef960888a104e56'
  copies: 2
  family: 256489ae10db185b6eb318e933d59361
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell GOLD holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: recover
  source: '0xbfa3203150d5cc70b39cf172fef960888a104e56'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xbfa3203150d5cc70b39cf172fef960888a104e56'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 67
  - 71
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: guards
  source: '0xbfa3203150d5cc70b39cf172fef960888a104e56'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 58
  - 60
  has: if (block.timestamp > deadline) {
  says: the deadline given in the call is the time guard on permit
  for:
  - what
- id: nonce-guard
  source: '0xbfa3203150d5cc70b39cf172fef960888a104e56'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 62
  has: _useNonce(owner)
  says: each permit uses the holder's own next nonce
  for:
  - what
- id: ecrecover-gas
  source: '0xbfa3203150d5cc70b39cf172fef960888a104e56'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls ecrecover with all remaining gas
  for:
  - notes
- id: approve
  source: '0xbfa3203150d5cc70b39cf172fef960888a104e56'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 150
  - 154
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: inherits
  source: '0xbfa3203150d5cc70b39cf172fef960888a104e56'
  file: contracts/GOLD.sol
  line: 10
  has: contract GOLD is Initializable, ERC20Upgradeable, ERC20PermitUpgradeable, UUPSUpgradeable, AccessControlUpgradeable
    {
  says: GOLD inherits the upgradeable ERC20 and ERC20Permit
  for:
  - evidence-2
  - what
- id: name-line
  source: '0xbfa3203150d5cc70b39cf172fef960888a104e56'
  file: contracts/GOLD.sol
  line: 29
  has: __ERC20_init("100% Backed Physical Gold Test", "tGOLD");
  says: initialize names the token 100% Backed Physical Gold Test, symbol tGOLD
  for:
  - what
- id: init-admin
  source: '0xbfa3203150d5cc70b39cf172fef960888a104e56'
  file: contracts/GOLD.sol
  line: 33
  has: _grantRole(DEFAULT_ADMIN_ROLE, initialOwner);
  says: initialize grants the admin role to its initialOwner argument
  for:
  - notes
- id: authorize
  source: '0xbfa3203150d5cc70b39cf172fef960888a104e56'
  file: contracts/GOLD.sol
  lines:
  - 139
  - 143
  has: onlyRole(DEFAULT_ADMIN_ROLE)
  says: upgrades need the default admin role
  for:
  - notes
- id: no-1271
  selector: '0xbfa3203150d5cc70b39cf172fef960888a104e56'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0xbfa3203150d5cc70b39cf172fef960888a104e56'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: no-1271-bytes
  bytecode: '0xbfa3203150d5cc70b39cf172fef960888a104e56'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector appears nowhere in the implementation's runtime code
  for:
  - what
- id: impl-slot
  storage: '0x8fe3dac4d8bc19be6c875be27d56aaad35deed09'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000bfa3203150d5cc70b39cf172fef960888a104e56'
  says: the proxy runs the GOLD implementation at the block
  for:
  - evidence-1
  - evidence-3
  - what
- id: supply
  call: '0x8fe3dac4d8bc19be6c875be27d56aaad35deed09'
  fn: totalSupply()(uint256)
  is: '2000000000000000000000'
  says: 2,000 tokens (18 decimals) exist at the block
  for:
  - evidence-3
  - what
- id: admin-role
  call: '0x8fe3dac4d8bc19be6c875be27d56aaad35deed09'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x32f238d9d047b049a46b04d5f59280e4ba736975'
  is: true
  says: this account holds the default admin role, which can upgrade the token
  for:
  - notes
- id: decimals
  source: '0xbfa3203150d5cc70b39cf172fef960888a104e56'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 99
  has: return 18;
  says: the token has 18 decimals (GOLD does not override decimals)
  for:
  - evidence-3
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
- who: r-8fe3dac4, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): the tGOLD token proxy''s permit checks
    ECDSA only against the holder; approve does the same directly. Live: no pause, with 2,000 tokens. The refuter
    agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20PermitUpgradeable.sol:58-71) needs ECDSA to recover the named holder, no ERC-1271; approve (ERC20Upgradeable.sol:150-154) sets the same allowance directly; no duplicate"
  claims: "594c19155a801d57291c4f8cd8f05b388aae5bd69ef0246870d7e6ea867282db"
related: []
---

## What happens

The tGOLD test token sets an allowance when the holder calls approve, or when an ECDSA signature to permit recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. Permit is live; 2,000 tokens exist.

## Evidence

- [permit](https://etherscan.io/address/0xbfa3203150d5cc70b39cf172fef960888a104e56#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0xbfa3203150d5cc70b39cf172fef960888a104e56#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0x8fe3dac4d8bc19be6c875be27d56aaad35deed09#readProxyContract) runs this code behind an upgradeable proxy and has 2,000 tokens in supply.

## Reviewer notes

### Mechanism

The address is an OpenZeppelin ERC1967Proxy whose implementation slot points to GOLD at 0xbfa3...4e56. GOLD inherits OpenZeppelin's upgradeable ERC20 and ERC20Permit and overrides neither permit nor approve (it overrides transfer, transferFrom, adds mint, burn and burnFrom with a fee, a whitelist and a treasury). permit (ERC20PermitUpgradeable.sol lines 49-72) reverts after the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover, which calls ecrecover with all remaining gas (ECDSA.sol line 148), reverts unless the signer is the owner argument, and sets that owner's allowance. There is no ERC-1271 branch. approve (ERC20Upgradeable.sol lines 150-154) sets the caller's own allowance with no signature. The only guards on permit are the deadline argument and the holder's own nonce; GOLD inherits no pause contract (GOLD.sol line 10). Upgrades go through UUPS _authorizeUpgrade, gated by DEFAULT_ADMIN_ROLE (GOLD.sol lines 139-143); initialize granted that role to its initialOwner argument (line 33), and 0x32f2...6975 holds the role at the block (the tool reads no admin, as GOLD has no owner getter).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20PermitUpgradeable.sol lines 49-72), and the implementation's runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ecrecover gets all remaining gas through ECDSA.recover, no fixed gas amount.
- Ruled out: a second signed path: GOLD.sol and its parents have no other recovery; mint, the whitelist, the treasury, the fees and upgrades are role-gated calls with no signature.
- Ruled out: code not in use here: this address is the proxy users call; its implementation slot points to GOLD, an admin role holder is set and 2,000 tokens exist; the implementation's constructor disables its own initializers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
