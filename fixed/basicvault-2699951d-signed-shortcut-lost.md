---
id: basicvault-2699951d-signed-shortcut-lost
format: 2
title: Mitosis vault share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2699951d2926e039ffda7ea268d0925ef267d4a4'
  name: BasicVault
  project: mitosis
  code: verified
  code_url: https://etherscan.io/address/0x9837e78c080e9fb6110dbd524d545be1362a3d2e#code
  proxy_of: '0x9837e78c080e9fb6110dbd524d545be1362a3d2e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x587006c6ba7ce26991bf7fd6698a7561578ac58a'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell share holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: owner
  call: '0x2699951d2926e039ffda7ea268d0925ef267d4a4'
  fn: owner()(address)
  is: '0x587006c6ba7ce26991bf7fd6698a7561578ac58a'
  says: the vault's owner is 0x587006c6
  for:
  - what
  - whose
- id: fund
  tx: '0xbcfdc90b71e7d7229d30daedcfe238f9cc7a1df76a11dc938d5e526122fc0123'
  to: '0xb517d68a0a0ea0619423a03fc043537185431b83'
  ok: true
  says: a transaction to the holder 0xb517d68a succeeded at block 23,238,325
  for:
  - what
  - whose
- id: fund-before
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb517d68a0a0ea0619423a03fc043537185431b83'
  at: 23238324
  is: '1791279694711264'
  says: the holder's ETH balance before block 23,238,325
  for:
  - what
  - whose
- id: fund-after
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb517d68a0a0ea0619423a03fc043537185431b83'
  at: 23238325
  is: '101791279694711264'
  says: the holder's ETH balance rose by 0.1 ETH in block 23,238,325
  for:
  - what
  - whose
- id: owner-nonce-before
  nonce: '0x587006c6ba7ce26991bf7fd6698a7561578ac58a'
  at: 23238324
  is: 295
  says: the owner had sent 295 transactions before block 23,238,325
  for:
  - what
  - whose
- id: owner-nonce-after
  nonce: '0x587006c6ba7ce26991bf7fd6698a7561578ac58a'
  at: 23238325
  is: 296
  says: 'the owner sent one transaction in block 23,238,325: funding transaction 0xbcfdc90b, from the owner to the
    holder'
  for:
  - what
  - whose
- id: mints
  logs: '0x2699951d2926e039ffda7ea268d0925ef267d4a4'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x000000000000000000000000b517d68a0a0ea0619423a03fc043537185431b83'
  from: 22068190
  to: 22068757
  count: 2
  has: d3c21bcecceda1000000
  says: the vault minted shares to the holder twice in its first 568 blocks
  for:
  - whose
- id: dep1
  tx: '0x0272a4365db7eeeca0741f00cf2c2ddb0203b7b702d21f0cc5bcd669a3e8ff59'
  to: '0x447af19a0367d3c7369ad1ad09faf4a7ccf6c18f'
  ok: true
  says: the holder's first deposit through router 0x447af19a succeeded at block 22,068,738
  for:
  - whose
- id: dep2
  tx: '0x7d74daf0c0bd6ce7fffdb2b66732ed52fa14648d9c60825c95849e1377a9276b'
  to: '0x447af19a0367d3c7369ad1ad09faf4a7ccf6c18f'
  ok: true
  says: the holder's second deposit through router 0x447af19a succeeded at block 22,068,747
  for:
  - whose
- id: asset-assets
  call: '0x96f7acb43520c48b47b69a7b1bcc1516ef72a411'
  fn: totalAssets()(uint256)
  is: '1900000000000000'
  says: the asset token's whole supply is backed by 1.9e15 wei of its underlying
  for:
  - what
- id: asset-underlying
  call: '0x96f7acb43520c48b47b69a7b1bcc1516ef72a411'
  fn: asset()(address)
  is: '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  says: the asset token's underlying is weETH
  for:
  - what
- id: name
  call: '0x2699951d2926e039ffda7ea268d0925ef267d4a4'
  fn: name()(string)
  is: Mitosis Matrix weETH (Concrete Morph 6Months Vault)
  says: the vault's own name names Mitosis
  for:
  - project
  - what
- id: beacon
  storage: '0x2699951d2926e039ffda7ea268d0925ef267d4a4'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0x000000000000000000000000fefb7de70d2e32503b820fac01898dd4e1d1e044'
  says: the vault's beacon slot names beacon 0xfefb7de7
  for:
  - what
- id: impl
  call: '0xfefb7de70d2e32503b820fac01898dd4e1d1e044'
  fn: implementation()(address)
  is: '0x9837e78c080e9fb6110dbd524d545be1362a3d2e'
  says: the beacon points at the BasicVault implementation
  for:
  - what
- id: recover
  source: '0x9837e78c080e9fb6110dbd524d545be1362a3d2e'
  file: dependencies/@openzeppelin-contracts-upgradeable-4.9.3/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9837e78c080e9fb6110dbd524d545be1362a3d2e'
  file: dependencies/@openzeppelin-contracts-upgradeable-4.9.3/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 72
  - 74
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x9837e78c080e9fb6110dbd524d545be1362a3d2e'
  file: dependencies/@openzeppelin-contracts-upgradeable-4.9.3/utils/cryptography/ECDSAUpgradeable.sol
  lines:
  - 139
  - 142
  has: if (signer == address(0)) {
  says: a zero recovery is an invalid signature, so recover reverts
  for:
  - action
  - what
- id: approve
  source: '0x9837e78c080e9fb6110dbd524d545be1362a3d2e'
  file: dependencies/@openzeppelin-contracts-upgradeable-4.9.3/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 145
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x9837e78c080e9fb6110dbd524d545be1362a3d2e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x9837e78c080e9fb6110dbd524d545be1362a3d2e'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - what
- id: supply
  call: '0x2699951d2926e039ffda7ea268d0925ef267d4a4'
  fn: totalSupply()(uint256)
  is: '1900000000000000000000000'
  says: the vault has issued 1.9e24 shares
  for:
  - what
  - whose
- id: holder-bal
  call: '0x2699951d2926e039ffda7ea268d0925ef267d4a4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb517d68a0a0ea0619423a03fc043537185431b83'
  is: '1900000000000000000000000'
  says: one account holds all 1.9e24 shares
  for:
  - what
  - whose
- id: holder-code
  code: '0xb517d68a0a0ea0619423a03fc043537185431b83'
  is: empty
  says: that holder has no code today
  for:
  - what
- id: not-halted
  call: '0x2699951d2926e039ffda7ea268d0925ef267d4a4'
  fn: isHalted(uint8)(bool)
  args:
  - 4
  is: false
  says: share transfers are not halted, so an allowance can be spent
  for:
  - notes
- id: held
  call: '0x96f7acb43520c48b47b69a7b1bcc1516ef72a411'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2699951d2926e039ffda7ea268d0925ef267d4a4'
  is: '1900000000000000000000000'
  says: the vault holds 1.9e24 units of its asset
  for:
  - what
- id: asset-supply
  call: '0x96f7acb43520c48b47b69a7b1bcc1516ef72a411'
  fn: totalSupply()(uint256)
  is: '1900000000000000000000000'
  says: that is the asset token's whole supply
  for:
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
- who: r-2699951d, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Mitosis vault 24 (BasicVault beacon proxy) 0x2699: share permit is ECDSA only (zero recovery
    reverts); approve stays open; no ERC-1271; transfers not halted, so live. The only holder (all 1.9e24 shares,
    about 0.0019 weETH) is an account the vault owner funded, which minted them itself (whose = operator). LOW ->
    INFORMATIONAL PQ-19, liveness. The refuter objected that whose was missing; the author added it with checks,
    and the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit recovery and direct approve establish PQ-19; pinned checks confirm the active proxy, uncoded holder and unhalted transfers, with no duplicate finding."
  claims: "b9b0ad5457322eb440c67f103bef2b751384f34c9d3b8a7027ff9f8d7fa51228"
related: []
---

## What happens

This Mitosis vault's permit sets a holder's share allowance when the holder signs with ECDSA. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps working. Its only holder is an account its owner funded, with shares worth about 0.0019 weETH.

## Evidence

- [permit](https://etherscan.io/address/0x9837e78c080e9fb6110dbd524d545be1362a3d2e#code) recovers the signer with ECDSA and requires it to be the named holder; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The vault is a beacon proxy; its beacon points at the BasicVault implementation. BasicVault inherits OpenZeppelin 4.9.3 ERC20PermitUpgradeable. permit (lines 56-75) hashes the EIP-712 Permit with the holder's nonce, recovers the signer with ECDSAUpgradeable.recover and requires it to equal the owner named in the call, then sets the allowance. recover reverts 'ECDSA: invalid signature' when ecrecover returns zero, which is what EIP-8151 returns for a signer with real code, so permit reverts for such a holder. approve (ERC20Upgradeable lines 141-145) sets the caller's own allowance with no signature, so the same act stays open by a direct call. No ERC-1271 selector is in the implementation. At the block, the vault has issued 1.9e24 shares, all held by one account without code, 0xb517d68a. It minted them through two deposits via router 0x447af19a at blocks 22,068,738 and 22,068,747, 548 and 557 blocks after the vault was created; the vault's owner 0x587006c6 sent it 0.1 ETH at block 23,238,325. The vault holds its asset's whole supply (1.9e24 units of a Concrete weETH vault token backed by 1.9e15 wei of weETH), so the shares are a dust position of the operator's. Transfers are not halted, so an allowance can be spent.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation's code.
- Ruled out: the deposit with permitData: it calls the asset token's own permit, then falls back to an existing allowance; that recovery is the asset's, and the holder can approve the asset directly.
- Ruled out: a fixed gas amount: OpenZeppelin's recover calls ecrecover with all remaining gas, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a closed path: isHalted(Transfer) is false at the block, and permit itself has no halt guard.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
