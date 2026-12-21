---
id: onebillionpixels-7cbd134a-signed-shortcut-lost
format: 2
title: One Billion Pixels holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7cbd134aaaa5d43f064c1de306efcac2b02fb56a'
  name: OneBillionPixels
  code: verified
  code_url: https://etherscan.io/address/0x7cbd134aaaa5d43f064c1de306efcac2b02fb56a#code
  copies: 2
  family: 7f5b1e0eb47fe2a55b1a2e33f4d6a391
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to set allowances with approve; permit stops working for
  them.
evidence_level: source
checks:
- id: inherits
  source: '0x7cbd134aaaa5d43f064c1de306efcac2b02fb56a'
  file: contract-a295e69a07.sol
  line: 9
  has: contract OneBillionPixels is ERC20, ERC20Burnable, ERC20Permit, ERC20FlashMint {
  says: 'the token inherits only ERC20, burn, permit and flash mint: no owner, pause or upgrade code'
  for:
  - what
- id: oz-version
  source: '0x7cbd134aaaa5d43f064c1de306efcac2b02fb56a'
  file: contract-a295e69a07.sol
  line: 7
  has: import {ERC20Permit} from "@openzeppelin/contracts@5.6.0/token/ERC20/extensions/ERC20Permit.sol";
  says: permit comes from OpenZeppelin 5.6.0
  for:
  - notes
- id: recover
  source: '0x7cbd134aaaa5d43f064c1de306efcac2b02fb56a'
  file: '@openzeppelin/contracts@5.6.0/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0x7cbd134aaaa5d43f064c1de306efcac2b02fb56a'
  file: '@openzeppelin/contracts@5.6.0/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 64
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover-gas
  source: '0x7cbd134aaaa5d43f064c1de306efcac2b02fb56a'
  file: '@openzeppelin/contracts@5.6.0/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls ecrecover with all remaining gas
  for:
  - notes
- id: approve
  source: '0x7cbd134aaaa5d43f064c1de306efcac2b02fb56a'
  file: '@openzeppelin/contracts@5.6.0/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 124
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x7cbd134aaaa5d43f064c1de306efcac2b02fb56a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x7cbd134aaaa5d43f064c1de306efcac2b02fb56a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: no-1271-bytes
  bytecode: '0x7cbd134aaaa5d43f064c1de306efcac2b02fb56a'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 magic value appears nowhere in the runtime code
  for:
  - notes
- id: no-1271-shifted
  bytecode: '0x7cbd134aaaa5d43f064c1de306efcac2b02fb56a'
  has: 0b135d3f
  absent: true
  says: the shifted form of the ERC-1271 selector appears nowhere in the runtime code
  for:
  - notes
- id: no-owner
  selector: '0x7cbd134aaaa5d43f064c1de306efcac2b02fb56a'
  fn: owner()
  absent: true
  says: the code has no owner
  for:
  - what
- id: no-upgrade
  selector: '0x7cbd134aaaa5d43f064c1de306efcac2b02fb56a'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgrade function
  for:
  - what
- id: no-proxy
  storage: '0x7cbd134aaaa5d43f064c1de306efcac2b02fb56a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - what
- id: supply
  call: '0x7cbd134aaaa5d43f064c1de306efcac2b02fb56a'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 1,000,000,000 tokens (18 decimals) exist at the block
  for:
  - evidence-3
- id: holder
  call: '0x7cbd134aaaa5d43f064c1de306efcac2b02fb56a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xce1F1966b69959E3403177C7D1dc6B09CFD68436'
  is: '999999999999999999999999999'
  says: one account holds all of the supply but one wei
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-7cbd134a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): OneBillionPixels'' permit checks ECDSA
    only against the named holder; approve does the same directly. Live: no owner, pause or upgrade path. The refuter
    agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the holder by ECDSA only (ERC20Permit.sol:59-64, no 1271 selector or bytes) and approve sets the caller's allowance (ERC20.sol:120-124); no owner, upgrade or proxy"
  claims: "26873532c80c9b07b2d80f8101e0b34cb9ae85a21c04bf97d96670eb0cb2397f"
related: []
---

## What happens

The One Billion Pixels token has no owner or upgrade path. It sets an allowance when the holder calls approve, or when an ECDSA signature to permit recovers the holder. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x7cbd134aaaa5d43f064c1de306efcac2b02fb56a#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0x7cbd134aaaa5d43f064c1de306efcac2b02fb56a#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0x7cbd134aaaa5d43f064c1de306efcac2b02fb56a#readContract) has 1,000,000,000 tokens in supply, and one account holds all of it but one wei.

## Reviewer notes

### Mechanism

OneBillionPixels inherits OpenZeppelin 5.6.0 ERC20, ERC20Burnable, ERC20Permit and ERC20FlashMint and overrides nothing; the constructor mints 1,000,000,000 tokens to the deployer. permit (ERC20Permit.sol, lines 42-65) reverts after the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover, which calls ecrecover with all remaining gas (ECDSA.sol line 190), reverts unless the signer equals the owner argument, and sets that owner's allowance. There is no ERC-1271 branch. approve (ERC20.sol, lines 120-124) sets the caller's own allowance with no signature. The only guards on permit are the signature's own deadline, the holder's nonce and the signer match; nothing pauses or closes the path, and no owner or admin exists, so the path is live at the block and nobody can change it. At block 26,438,999 the EIP-1967 implementation slot is empty, totalSupply is 1,000,000,000 tokens and one account holds all but one wei.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20Permit.sol lines 42-65), and the runtime code holds neither isValidSignature selector nor the shifted form 0x0b135d3f.
- Ruled out: a failure with nobody migrating: ecrecover gets all remaining gas, no fixed gas amount.
- Ruled out: implementation code unused on its own: not a proxy, the constructor minted the supply at this address and an account holds it at the block.
- Ruled out: a second signed path: permit is the only recovery in the source; flash mint and burn take no signature.
- Ruled out: advice to sign before migrating: the signature is checked when permit is called, so a signature made earlier stops working too.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
