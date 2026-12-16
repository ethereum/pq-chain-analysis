---
id: aloeblendcapped-6385dfcc-signed-shortcut-lost
format: 2
title: Aloe V1 vault holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and approve stays open; no shares exist today.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6385dfccd98c658d818436923a5e30d2c8932115'
  name: AloeBlendCapped
  code: verified
  code_url: https://etherscan.io/address/0x6385dfccd98c658d818436923a5e30d2c8932115#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders whose accounts move to real code to call approve themselves instead of signing a permit.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6385dfccd98c658d818436923a5e30d2c8932115'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 55
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x6385dfccd98c658d818436923a5e30d2c8932115'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  lines:
  - 56
  - 58
  has: 'require(signer == owner, "ERC20Permit: invalid signature"); _approve(owner, spender, value);'
  says: permit sets the allowance only when the recovered address is the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x6385dfccd98c658d818436923a5e30d2c8932115'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 107
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover, with no ERC-1271 branch
  for:
  - evidence-1
  - what
- id: approve
  source: '0x6385dfccd98c658d818436923a5e30d2c8932115'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 130
  - 133
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance for a spender with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  source: '0x6385dfccd98c658d818436923a5e30d2c8932115'
  file: contracts/AloeBlendERC20.sol
  line: 7
  has: ERC20Permit("Aloe V1") ERC20("Aloe V1", "ALOE-V1")
  says: the share token is named Aloe V1, symbol ALOE-V1, with permit
  for:
  - what
- id: inherits
  source: '0x6385dfccd98c658d818436923a5e30d2c8932115'
  file: contracts/AloeBlend.sol
  line: 52
  has: contract AloeBlend is AloeBlendERC20
  says: the vault is the share token
  for:
  - what
- id: capped
  source: '0x6385dfccd98c658d818436923a5e30d2c8932115'
  file: contracts/AloeBlendCapped.sol
  line: 9
  has: contract AloeBlendCapped is AloeBlend
  says: the deployed contract inherits the vault
  for:
  - what
- id: mint
  source: '0x6385dfccd98c658d818436923a5e30d2c8932115'
  file: contracts/AloeBlend.sol
  line: 174
  has: _mint(msg.sender, shares);
  says: deposit mints shares to the depositor
  for:
  - notes
- id: burn
  source: '0x6385dfccd98c658d818436923a5e30d2c8932115'
  file: contracts/AloeBlend.sol
  line: 216
  has: _burn(msg.sender, shares);
  says: withdraw burns the caller's own shares after paying it
  for:
  - notes
- id: sel-permit
  selector: '0x6385dfccd98c658d818436923a5e30d2c8932115'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has permit
  for:
  - what
- id: sel-approve
  selector: '0x6385dfccd98c658d818436923a5e30d2c8932115'
  fn: approve(address,uint256)
  says: the runtime code has approve
  for:
  - action
  - evidence-2
  - what
- id: supply
  call: '0x6385dfccd98c658d818436923a5e30d2c8932115'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares are outstanding at the block
  for:
  - justification
  - what
- id: cap
  call: '0x6385dfccd98c658d818436923a5e30d2c8932115'
  fn: maxTotalSupply()(uint256)
  is: '100000000000000000000'
  says: the deposit cap is above the supply, so it does not stop new shares
  for:
  - notes
- id: code-here-notes
  code: '0x6385dfccd98c658d818436923a5e30d2c8932115'
  is: contract
  says: the address holds the code the notes describe
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6385dfcc, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. AloeBlendCapped (verified); no shares at the block, so whose empty. Refuter agreed; card check ran on
    the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover with no ERC-1271 (draft-ERC20Permit.sol:55-58, ECDSA.sol:107); approve (ERC20.sol:130-133) stays; totalSupply 0 read at the block"
  claims: "da45808502dfe1495ecd938a9b01ac21df6b70693c17edded246d508c9af7873"
related: []
---

## What happens

This Aloe V1 vault issues ALOE-V1 shares; a holder can set a spender's allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. No shares exist at the block.

## Evidence

- [permit](https://etherscan.io/address/0x6385dfccd98c658d818436923a5e30d2c8932115#code) sets an allowance only when the ECDSA-recovered address equals the owner named in the call.
- [approve](https://etherscan.io/address/0x6385dfccd98c658d818436923a5e30d2c8932115#code) sets the same allowance for the calling holder, with no signature.

## Reviewer notes

### Mechanism

AloeBlendCapped inherits AloeBlend, which inherits AloeBlendERC20 (OpenZeppelin ERC20Permit, name 'Aloe V1', symbol 'ALOE-V1'). deposit mints shares to the depositor (AloeBlend.sol line 174); withdraw burns the caller's shares and pays it its part (line 216). permit (draft-ERC20Permit.sol lines 40-59) hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with ECDSA.recover (ECDSA.sol line 107, Solidity's ecrecover with all gas) and requires it to equal the owner argument, then calls _approve(owner, spender, value). There is no ERC-1271 branch. ERC20.approve (lines 130-133) and increaseAllowance (lines 176-179) set the same allowance for msg.sender with no signature. Under EIP-8151 a holder whose account has real code no longer recovers, so permit reverts for it; approve stays open. Deposit, withdraw and transfer need no signature. At the block totalSupply is 0 and maxTotalSupply is 1e20.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a rated issue: the only recovery is in permit, through Solidity's ecrecover with all remaining gas (ECDSA.sol line 107), so no gas amount is fixed in the code, and the scan lists no replay for this code.
- Ruled out: a recheck of a signature another party holds: a permit takes effect when it is submitted; a holder who has not submitted one can set the allowance with approve.
- Ruled out: no copies and no dependents are listed in the dossier; this card is about this address alone.
- Ruled out: a live vault: totalSupply is 0 at the block, so no holder can sign a permit today; the deposit cap (maxTotalSupply 1e20) does not stop new shares, so the path is not closed for good.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
