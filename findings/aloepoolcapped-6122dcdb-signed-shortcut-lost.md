---
id: aloepoolcapped-6122dcdb-signed-shortcut-lost
format: 2
title: Aloe V1 vault share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6122dcdb838f450dced022398d77f87eb66abd8d'
  name: AloePoolCapped
  code: verified
  code_url: https://etherscan.io/address/0x6122dcdb838f450dced022398d77f87eb66abd8d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell ALOE-V1 holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: recover
  source: '0x6122dcdb838f450dced022398d77f87eb66abd8d'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 57
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit
  source: '0x6122dcdb838f450dced022398d77f87eb66abd8d'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  lines:
  - 57
  - 60
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover-gas
  source: '0x6122dcdb838f450dced022398d77f87eb66abd8d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 79
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the Solidity builtin, which forwards all remaining gas
  for:
  - notes
- id: approve
  source: '0x6122dcdb838f450dced022398d77f87eb66abd8d'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 130
  - 131
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit
  source: '0x6122dcdb838f450dced022398d77f87eb66abd8d'
  file: contracts/AloePool.sol
  lines:
  - 147
  - 151
  has: _mint(msg.sender, shares);
  says: deposit takes the depositor's tokens and mints shares to the depositor
  for:
  - notes
- id: withdraw
  source: '0x6122dcdb838f450dced022398d77f87eb66abd8d'
  file: contracts/AloePool.sol
  lines:
  - 233
  - 237
  has: _burn(msg.sender, shares);
  says: withdraw pays the caller its share of the vault and burns the caller's shares, with no signature
  for:
  - evidence-2
- id: cap-check
  source: '0x6122dcdb838f450dced022398d77f87eb66abd8d'
  file: contracts/AloePoolCapped.sol
  line: 35
  has: 'require(totalSupply() <= maxTotalSupply, "Aloe: Pool already full");'
  says: a deposit reverts when it takes the supply above the cap
  for:
  - what
- id: name
  source: '0x6122dcdb838f450dced022398d77f87eb66abd8d'
  file: contracts/AloePoolERC20.sol
  line: 7
  has: ERC20("Aloe V1", "ALOE-V1")
  says: the vault's shares are the ERC-20 token Aloe V1 (ALOE-V1)
  for:
  - what
- id: sel-permit
  selector: '0x6122dcdb838f450dced022398d77f87eb66abd8d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has permit
  for:
  - notes
- id: no-1271
  selector: '0x6122dcdb838f450dced022398d77f87eb66abd8d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x6122dcdb838f450dced022398d77f87eb66abd8d'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: supply
  call: '0x6122dcdb838f450dced022398d77f87eb66abd8d'
  fn: totalSupply()(uint256)
  is: '0'
  says: no ALOE-V1 shares exist at the block
  for:
  - evidence-3
  - what
- id: cap
  call: '0x6122dcdb838f450dced022398d77f87eb66abd8d'
  fn: maxTotalSupply()(uint256)
  is: '100000000000000000000'
  says: the deposit cap is 1e20 units, 100 shares of 18 decimals
  for:
  - evidence-3
  - what
- id: decimals
  source: '0x6122dcdb838f450dced022398d77f87eb66abd8d'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 86
  has: return 18;
  says: the shares have 18 decimals
  for:
  - evidence-3
  - what
- id: code-here-notes
  code: '0x6122dcdb838f450dced022398d77f87eb66abd8d'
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
- who: r-6122dcdb, the row's refuter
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
    open. AloePoolCapped (verified); no shares at the block, so whose empty; no team named. Refuter agreed; card
    check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers only the named owner with ECDSA (draft-ERC20Permit.sol:57-58, no 1271 selector); approve (ERC20.sol:130) and withdraw act for msg.sender; supply 0, cap 1e20 on node"
  claims: "10abdbdb7920159608e7d5fce9289c91c6502536922e7be12528b32cfdd732dd"
related: []
---

## What happens

This Aloe vault's ALOE-V1 shares get an allowance by approve, or by permit when ECDSA recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. No shares exist at the block; its cap allows 100.

## Evidence

- [permit](https://etherscan.io/address/0x6122dcdb838f450dced022398d77f87eb66abd8d#code) sets an allowance only when ECDSA recovers the holder named in the call; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x6122dcdb838f450dced022398d77f87eb66abd8d#code) sets the caller's own allowance, and withdraw pays the caller, with no signature.
- [The vault](https://etherscan.io/address/0x6122dcdb838f450dced022398d77f87eb66abd8d#readContract) has no shares in supply, and its deposit cap is 100 shares.

## Reviewer notes

### Mechanism

AloePoolCapped inherits AloePool, AloePoolERC20 and OpenZeppelin 4.x ERC20Permit (token name Aloe V1, symbol ALOE-V1, 18 decimals). permit (draft-ERC20Permit.sol, lines 40-61) checks the deadline, hashes the EIP-712 permit with the owner's next nonce, recovers the signer with ECDSA.recover, which calls ecrecover with all remaining gas (ECDSA.sol line 79), requires it to equal the owner argument and sets that owner's allowance. There is no ERC-1271 branch. approve (ERC20.sol lines 130-133) sets the caller's allowance with no signature; transfer and withdraw (AloePool.sol lines 206-239) act for msg.sender, so a holder whose account takes real code keeps every act by a direct call. deposit mints shares to msg.sender (AloePool.sol line 151) and AloePoolCapped requires totalSupply <= maxTotalSupply afterwards (line 35). At block 26,438,999 totalSupply is 0 (no shares, so no holder today) and maxTotalSupply is 1e20 units (100 shares).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (draft-ERC20Permit.sol lines 40-61) and the runtime code holds neither isValidSignature selector (0x1626ba7e, 0x20c13b0b).
- Ruled out: a failure with nobody migrating: ecrecover is the Solidity builtin with all remaining gas (ECDSA.sol line 79), no fixed gas amount; the dossier lists no replays for this code.
- Ruled out: a second signed path: the only recovery in the verified source is ERC20Permit.permit; the scanner counts one recovery site in this code.
- Ruled out: implementation code unused on its own: the address is not a proxy and holds its own vault state; the dossier lists no copies or proxies of this code. Its supply is 0 at the block, so no holder is affected today; whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
