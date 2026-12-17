---
id: aloepoolcapped-f15b6b04-signed-shortcut-lost
format: 2
title: Aloe V1 vault shares lose permit once a holder's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit, and approve still does the same.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf15b6b046a2d9027c47d092b188bf833bc75220b'
  name: AloePoolCapped
  code: verified
  code_url: https://etherscan.io/address/0xf15b6b046a2d9027c47d092b188bf833bc75220b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: base
  source: '0xf15b6b046a2d9027c47d092b188bf833bc75220b'
  file: contracts/AloePoolERC20.sol
  line: 6
  has: contract AloePoolERC20 is ERC20Permit {
  says: the share token is an OpenZeppelin ERC20Permit
  for:
  - notes
- id: token-name
  source: '0xf15b6b046a2d9027c47d092b188bf833bc75220b'
  file: contracts/AloePoolERC20.sol
  line: 7
  has: ERC20("Aloe V1", "ALOE-V1")
  says: the verified source names the share token Aloe V1, symbol ALOE-V1
  for:
  - what
- id: permit-fn
  selector: '0xf15b6b046a2d9027c47d092b188bf833bc75220b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code exposes permit
  for:
  - what
- id: approve-fn
  selector: '0xf15b6b046a2d9027c47d092b188bf833bc75220b'
  fn: approve(address,uint256)
  says: the deployed code exposes approve
  for:
  - evidence-2
  - what
- id: recover
  source: '0xf15b6b046a2d9027c47d092b188bf833bc75220b'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  lines:
  - 57
  - 58
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the ECDSA-recovered address to equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xf15b6b046a2d9027c47d092b188bf833bc75220b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 79
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover builtin, with no fixed gas amount
  for:
  - evidence-1
  - what
- id: allowance
  source: '0xf15b6b046a2d9027c47d092b188bf833bc75220b'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 60
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance
  for:
  - notes
- id: approve-body
  source: '0xf15b6b046a2d9027c47d092b188bf833bc75220b'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 130
  - 131
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xf15b6b046a2d9027c47d092b188bf833bc75220b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf15b6b046a2d9027c47d092b188bf833bc75220b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: all-gas
  bytecode: '0xf15b6b046a2d9027c47d092b188bf833bc75220b'
  has: 855afa
  says: the precompile call passes all remaining gas (DUP6 GAS STATICCALL)
  for:
  - notes
- id: no-upgrade
  selector: '0xf15b6b046a2d9027c47d092b188bf833bc75220b'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: supply
  call: '0xf15b6b046a2d9027c47d092b188bf833bc75220b'
  fn: totalSupply()(uint256)
  is: '0'
  says: no ALOE-V1 shares exist at the block
  for:
  - what
- id: cap
  call: '0xf15b6b046a2d9027c47d092b188bf833bc75220b'
  fn: maxTotalSupply()(uint256)
  is: '0'
  says: the deposit cap is 0 at the block, so deposits revert
  for:
  - what
- id: cap-check
  source: '0xf15b6b046a2d9027c47d092b188bf833bc75220b'
  file: contracts/AloePoolCapped.sol
  line: 35
  has: 'require(totalSupply() <= maxTotalSupply, "Aloe: Pool already full");'
  says: deposit reverts when the minted supply exceeds the cap
  for:
  - what
- id: setcap
  source: '0xf15b6b046a2d9027c47d092b188bf833bc75220b'
  file: contracts/AloePoolCapped.sol
  lines:
  - 57
  - 58
  has: require(msg.sender == MULTISIG, "Not authorized");
  says: setMaxTotalSupply accepts only the stored MULTISIG address
  for:
  - what
- id: multisig
  call: '0xf15b6b046a2d9027c47d092b188bf833bc75220b'
  fn: MULTISIG()(address)
  is: '0xf63ff43c9155f25e3272f2b092943333c3db6308'
  says: the pool's stored multisig address
  for:
  - what
- id: multisig-code
  code: '0xf63ff43c9155f25e3272f2b092943333c3db6308'
  is: contract
  says: the stored multisig address holds code at the block
  for:
  - notes
- id: mint
  source: '0xf15b6b046a2d9027c47d092b188bf833bc75220b'
  file: contracts/AloePool.sol
  line: 151
  has: _mint(msg.sender, shares);
  says: shares are minted to the depositor
  for:
  - notes
- id: sweep
  source: '0xf15b6b046a2d9027c47d092b188bf833bc75220b'
  file: contracts/AloePoolCapped.sol
  lines:
  - 41
  - 46
  has: require(msg.sender == MULTISIG, "Not authorized");
  says: sweep accepts only the stored MULTISIG address and takes no signature
  for:
  - notes
- id: code-here
  code: '0xf15b6b046a2d9027c47d092b188bf833bc75220b'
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
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xf15b6b04, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An Aloe V1 vault copy: its only signed path is the OpenZeppelin permit, which requires the ECDSA-recovered
    address to equal the named owner with no ERC-1271 selector and no fixed gas (the precompile call forwards all
    remaining gas), so a holder whose account takes real code loses permit while a direct approve keeps working;
    an EIP-7702 delegation still recovers. PQ-19 (signed-shortcut-lost) re-rated LOW to INFORMATIONAL as a migration
    notice. Dormant, not closed: this copy''s deposit cap is 0 (totalSupply 0 too), and setMaxTotalSupply gated
    to its MULTISIG can reopen deposits - the refuter read that MULTISIG as a live Safe (threshold 1, nonce 33),
    so the reopening actor exists; whether a key still controls it stays unclaimed in the card. No upgrade path
    and no replay exist for this address. Author and refuter agree; no correction was needed.'
- who: "reader-123"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs the recovered signer to equal the holder with no ERC-1271 branch, approve sets the caller's allowance unsigned, and the card states the cap-0 dormancy it read at the block."
  claims: "2ee5a424e929d080310b0c73dd99712ff728e2aa39d2b54c2d93f0c7d9f471bc"
related: []
---

## What happens

This vault's ALOE-V1 shares set allowances by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. At the block no shares exist and the deposit cap is 0; the pool's stored multisig alone can raise the cap.

## Evidence

- [permit](https://etherscan.io/address/0xf15b6b046a2d9027c47d092b188bf833bc75220b#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xf15b6b046a2d9027c47d092b188bf833bc75220b#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

AloePoolCapped inherits AloePool, which inherits AloePoolERC20, an OpenZeppelin ERC20Permit named 'Aloe V1' (ALOE-V1). permit (draft-ERC20Permit.sol, lines 40-61) builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover (the ecrecover builtin, ECDSA.sol line 79), requires it to equal owner (line 58) and sets allowance[owner][spender] through _approve (line 60). approve and increaseAllowance (ERC20.sol lines 130-133, 170-173) set the caller's own allowance with no signature. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. Shares are minted to the depositor in deposit (AloePool.sol line 151) and burned from the caller in withdraw (line 237), so they would be users' claims on the vault. At the block totalSupply is 0 and maxTotalSupply is 0, so deposit (AloePoolCapped.sol lines 19-36) reverts on the cap check (line 35); setMaxTotalSupply (lines 57-59), the only writer of the cap in the verified source and gated to the stored MULTISIG address, can reopen deposits. The precompile call forwards all remaining gas (GAS before STATICCALL), so nothing breaks under the change with nobody migrating.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and permit has no such branch (lines 40-61).
- Ruled out: another signed function: the only ecrecover in the verified sources is OpenZeppelin's, used only by permit; the runtime code has one precompile-shaped call (DUP6 GAS STATICCALL, once).
- Ruled out: a gas amount fixed in code: that call passes all remaining gas and the dossier lists no replays, so nothing fails under the change with nobody migrating.
- Ruled out: an upgrade or proxy path: the tool read no EIP-1967 slot and no DELEGATECALL at this address, and the upgradeTo selector is absent, so the permit logic cannot be swapped out.
- Ruled out: a signature checked again later by another party: permit is checked in the same call that sets the allowance, so this stays a migration notice, not a rated issue.
- Ruled out: a closed path: totalSupply is 0 and the deposit cap is 0, but setMaxTotalSupply (multisig-only) can raise the cap, so the card states the dormancy instead of calling the path closed.
- Ruled out: sweep (AloePoolCapped.sol lines 41-47) and setMaxTotalSupply take no signature and accept only the stored MULTISIG address, which held code (170 bytes) at the block; whether a live key still controls it is not shown here, and neither is on the card.
- Ruled out: wrong code: the dossier's facts read this address (verified, 19,241 bytes, no copies, no dependents); every cited line is from its verified tree.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
