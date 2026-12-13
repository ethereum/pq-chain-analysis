---
id: sfrxeth-c0497c07-signed-shortcut-lost
format: 2
title: Holders of a dormant sfrxETH vault lose permit if accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc0497c072d3015fd7d45893157bcdcc1bcfeb6b5'
  name: sfrxETH
  code: verified
  code_url: https://etherscan.io/address/0xc0497c072d3015fd7d45893157bcdcc1bcfeb6b5#code
  copies: 5
  family: d8293b23fa2843370f72d252fe1ce091
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve instead of permit before their accounts take real code; EIP-7702 delegations
  keep working.
evidence_level: source
checks:
- id: permit-line
  source: '0xc0497c072d3015fd7d45893157bcdcc1bcfeb6b5'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit accepts only the recovered owner's ECDSA signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xc0497c072d3015fd7d45893157bcdcc1bcfeb6b5'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the allowance by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xc0497c072d3015fd7d45893157bcdcc1bcfeb6b5'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist
  for:
  - evidence-2
  - what
- id: assets
  call: '0xc0497c072d3015fd7d45893157bcdcc1bcfeb6b5'
  fn: totalAssets()(uint256)
  is: '0'
  says: the vault holds no frxETH
  for:
  - evidence-2
  - what
- id: lastsync
  call: '0xc0497c072d3015fd7d45893157bcdcc1bcfeb6b5'
  fn: lastSync()(uint32)
  is: '0'
  says: rewards were never synced
  for:
  - evidence-2
- id: asset
  call: '0xc0497c072d3015fd7d45893157bcdcc1bcfeb6b5'
  fn: asset()(address)
  is: '0x67218f66a84809201CfBa5c8b46dBd3aB95A42da'
  says: the vault's asset is this frxETH
  for:
  - evidence-3
- id: fxsupply
  call: '0x67218f66a84809201cfba5c8b46dbd3ab95a42da'
  fn: totalSupply()(uint256)
  is: '0'
  says: the asset has no supply
  for:
  - evidence-3
  - what
- id: nominter
  call: '0x67218f66a84809201cfba5c8b46dbd3ab95a42da'
  fn: minters_array(uint256)(address)
  args:
  - 0
  reverts: true
  says: the asset has no minter
  for:
  - evidence-3
  - what
- id: fx-owner
  call: '0x67218f66a84809201cfba5c8b46dbd3ab95a42da'
  fn: owner()(address)
  is: '0xB1748C79709f4Ba2Dd82834B8c82D4a505003f27'
  says: the asset's owner
  for:
  - evidence-3
  - what
- id: timelock
  call: '0x67218f66a84809201cfba5c8b46dbd3ab95a42da'
  fn: timelock_address()(address)
  is: '0x8412ebf45bAC1B340BbE8F318b928C466c4E39CA'
  says: the asset's timelock
  for:
  - evidence-3
- id: safe-threshold
  call: '0xb1748c79709f4ba2dd82834b8c82d4a505003f27'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner is a Safe with threshold 3
  for:
  - evidence-3
- id: safe-nonce
  call: '0xb1748c79709f4ba2dd82834b8c82d4a505003f27'
  fn: nonce()(uint256)
  is: '8112'
  says: the owner Safe has executed 8,112 transactions
  for:
  - evidence-3
- id: addminter-by-owner
  call: '0x67218f66a84809201cfba5c8b46dbd3ab95a42da'
  data: '0x983b2d560000000000000000000000000000000000000000000000000000000000000001'
  from: '0xB1748C79709f4Ba2Dd82834B8c82D4a505003f27'
  is: 0x
  says: the owner can add a minter
  for:
  - evidence-3
  - what
- id: addminter-by-timelock
  call: '0x67218f66a84809201cfba5c8b46dbd3ab95a42da'
  data: '0x983b2d560000000000000000000000000000000000000000000000000000000000000001'
  from: '0x8412ebf45bAC1B340BbE8F318b928C466c4E39CA'
  is: 0x
  says: the timelock can add a minter
  for:
  - evidence-3
- id: addminter-by-other
  call: '0x67218f66a84809201cfba5c8b46dbd3ab95a42da'
  data: '0x983b2d560000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: Not owner or timelock
  says: anyone else is refused
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c0497c07, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: not removed; a live owner (Frax Safe, nonce 8112) can addMinter on the stand-in frxETH
    and restart this vault, so it stays a PQ-19 migration notice that states the dormancy (no shares, no assets,
    lastSync 0). (the card was edited after this answer)'
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0xc0497c07 is an unused sfrxETH copy: permit is ECDSA-only with no ERC-1271 path, so a holder
    whose account takes real code loses permit; approve stays open. Dormant, not closed: no shares, no assets, and
    its stand-in frxETH has no minter, but that token''s owner Safe or its timelock can call addMinter and restart
    it. PQ-19, INFORMATIONAL (re-rated from LOW). Proposed as not affected; the refuter showed the reopening path,
    and the author corrected it. The copy in use, 0xac3e0184, is a row of its own.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit needs recovered==owner with no ERC-1271 (ERC20.sol:154) beside direct approve; node shows dormant vault restartable by owner/timelock addMinter"
  claims: "7b830f39a8788562f51c82a34ede61d80a2dff3aded464857827676817e92129"
related: []
---

## What happens

This sfrxETH vault lets a holder approve a spender by ECDSA signature (permit) or by a direct approve call. It is dormant: no shares or assets, and its frxETH has no minter until that token's owner adds one. A holder whose account takes real code loses permit; an EIP-7702 delegation still signs.

## Evidence

- [permit](https://etherscan.io/address/0xc0497c072d3015fd7d45893157bcdcc1bcfeb6b5#code) sets an allowance only when the recovered signer is the owner; approve does it by direct call.
- [The vault](https://etherscan.io/address/0xc0497c072d3015fd7d45893157bcdcc1bcfeb6b5#readContract) has no shares and no assets, and has never synced rewards.
- [Its frxETH](https://etherscan.io/address/0x67218f66a84809201cfba5c8b46dbd3ab95a42da#readContract) has no supply or minter; its owner, a Safe with threshold 3, or its timelock can add one.

## Reviewer notes

### Mechanism

permit (solmate ERC20, lines 116-160) recovers an EIP-712 signature with ecrecover and sets the allowance only when the recovered address is the owner named in the call and not zero (line 154); there is no ERC-1271 path. approve (line 68) sets the same allowance by a direct call from the holder. depositWithSignature (sfrxETH.sol line 97) forwards a permit to the asset for msg.sender. State at the block: totalSupply 0, totalAssets 0, lastSync 0 (deposit, mint, withdraw and redeem would have synced after the first cycle end, 1665014400). The asset 0x67218f66 is a separate frxETH with supply 0 and no minter; its owner 0xb1748c79 (a Safe, threshold 3, nonce 8112) and its timelock 0x8412ebf4 can call addMinter (eth_call succeeds), others revert with 'Not owner or timelock'. A minter could mint frxETH, deposits would issue shares, and permit would matter again.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: not in use for good: the vault is dormant, but the frxETH owner Safe or its timelock can add a minter and restart deposits, so the path is not closed.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20.sol lines 116-160).
- Ruled out: a break with nobody migrating: the dossier's replay under EIP-8151 alone succeeds, and it is a transaction of the other copy 0xac3e018457b222d93114458476f3e3416abbe38f, which holds the real sfrxETH supply and is its own row.
- Ruled out: depositWithSignature: it checks the signature in the asset's permit, not here; a direct approve on the asset then deposit remains.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
