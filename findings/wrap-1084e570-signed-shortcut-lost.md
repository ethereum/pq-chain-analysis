---
id: wrap-1084e570-signed-shortcut-lost
format: 2
title: Wrap vault holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses only the signed permit; the direct approve call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1084e570650ff63c6a724bd2bd06572f33c17f96'
  name: Wrap
  code: verified
  code_url: https://etherscan.io/address/0x1084e570650ff63c6a724bd2bd06572f33c17f96#code
  copies: 4
  family: 097e98a549a2b7126b3d376421785f5c
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve directly once their account takes real code; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x1084e570650ff63c6a724bd2bd06572f33c17f96'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: 'the EIP-1967 implementation slot at this address is empty: no proxy points elsewhere'
  for:
  - notes
- id: contract-code
  code: '0x1084e570650ff63c6a724bd2bd06572f33c17f96'
  is: contract
  bytes: 6749
  says: 6,749 bytes of verified code run at this address itself
  for:
  - notes
- id: wrap-contract
  source: '0x1084e570650ff63c6a724bd2bd06572f33c17f96'
  file: src/Wrap.sol
  lines:
  - 8
  - 17
  has: vault = ERC4626(_token);
  says: Wrap is an ERC4626 vault whose constructor stores the wrapped vault
  for:
  - what
- id: wrap-deposit
  source: '0x1084e570650ff63c6a724bd2bd06572f33c17f96'
  file: src/Wrap.sol
  lines:
  - 20
  - 29
  has: vault.deposit(assets, address(this));
  says: deposits are forwarded to the wrapped vault and totalAssets is their redeem value
  for:
  - evidence-3
  - what
- id: wrapped-vault
  storage: '0x1084e570650ff63c6a724bd2bd06572f33c17f96'
  slot: '0x6'
  is: '0x4c406c068106375724275cbff028770c544a1333'
  says: the wrapped vault stored at slot 6 is 0x4c406c068106375724275cbff028770c544a1333
  for:
  - evidence-3
  - what
- id: wrapped-vault-name
  call: '0x4c406c068106375724275cbff028770c544a1333'
  fn: name()(string)
  is: Sandclock WETH Vault v2
  says: the wrapped vault is named Sandclock WETH Vault v2
  for:
  - evidence-3
  - what
- id: asset
  call: '0x1084e570650ff63c6a724bd2bd06572f33c17f96'
  fn: asset()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the vault's asset is WETH
  for:
  - what
- id: vault-name
  call: '0x1084e570650ff63c6a724bd2bd06572f33c17f96'
  fn: name()(string)
  is: qoop
  says: the vault's on-chain name is qoop
  for:
  - notes
- id: vault-symbol
  call: '0x1084e570650ff63c6a724bd2bd06572f33c17f96'
  fn: symbol()(string)
  is: qoop
  says: the vault's on-chain symbol is qoop
  for:
  - notes
- id: permit-fn
  selector: '0x1084e570650ff63c6a724bd2bd06572f33c17f96'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit entry point
  for:
  - what
- id: approve-fn
  selector: '0x1084e570650ff63c6a724bd2bd06572f33c17f96'
  fn: approve(address,uint256)
  says: the code has a direct approve entry point
  for:
  - evidence-2
  - what
- id: permit-recover
  source: '0x1084e570650ff63c6a724bd2bd06572f33c17f96'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 116
  - 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x1084e570650ff63c6a724bd2bd06572f33c17f96'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be non-zero and equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0x1084e570650ff63c6a724bd2bd06572f33c17f96'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 156
  has: allowance[recoveredAddress][spender] = value;
  says: an accepted permit sets the owner's allowance
  for:
  - notes
- id: approve-direct
  source: '0x1084e570650ff63c6a724bd2bd06572f33c17f96'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the pinned change returns the recovered address only for empty code or a 7702 delegation, empty output otherwise
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x1084e570650ff63c6a724bd2bd06572f33c17f96'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x1084e570650ff63c6a724bd2bd06572f33c17f96'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: no-pause
  selector: '0x1084e570650ff63c6a724bd2bd06572f33c17f96'
  fn: paused()
  absent: true
  says: the running code has no pause function
  for:
  - notes
- id: no-owner
  selector: '0x1084e570650ff63c6a724bd2bd06572f33c17f96'
  fn: owner()
  absent: true
  says: the running code has no owner function
  for:
  - notes
- id: no-upgrade
  selector: '0x1084e570650ff63c6a724bd2bd06572f33c17f96'
  fn: upgradeTo(address)
  absent: true
  says: the running code has no upgrade function
  for:
  - notes
- id: supply
  call: '0x1084e570650ff63c6a724bd2bd06572f33c17f96'
  fn: totalSupply()(uint256)
  is: 182397
  says: total supply at the block is 182,397 base units of shares
  for:
  - evidence-3
  - what
- id: holder
  call: '0x1084e570650ff63c6a724bd2bd06572f33c17f96'
  fn: balanceOf(address)(uint256)
  args:
  - '0x84f67f75daf6d57aef500e0c85c77b7b3bbc92a9'
  is: 182397
  says: the account 0x84f67f75daf6d57aef500e0c85c77b7b3bbc92a9 holds the whole supply
  for:
  - evidence-3
  - what
- id: holder-code
  code: '0x84f67f75daf6d57aef500e0c85c77b7b3bbc92a9'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the holder account holds an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b
  for:
  - what
- id: total-assets
  call: '0x1084e570650ff63c6a724bd2bd06572f33c17f96'
  fn: totalAssets()(uint256)
  is: 186523
  says: totalAssets at the block is 186,523 wei of WETH
  for:
  - evidence-3
- id: permit-live
  call: '0x1084e570650ff63c6a724bd2bd06572f33c17f96'
  data: '0xd505accf000000000000000000000000e5208e3693b42a0059d6a565925aa3afc49cf963000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c01f4c0e7e95662619d4c89f10aa852e2679bc3e2289b199164c343e4e7ca0dc82dd8deb8192b67c568a2d80783b43b2a1c9f22659b38c6a9870079dca5ddab02'
  from: '0xe5208e3693b42a0059d6a565925aa3afc49cf963'
  is: 0x
  says: a permit signed by a fresh account is accepted at the block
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
- who: r-1084e570, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: qoop ERC-4626 vault permit (solmate ERC20.sol ecrecover == owner,
    no ERC-1271 path) is its only signed path; approve stays open; whole dust supply 182,397 base units (186,523
    wei WETH assets) held by one EIP-7702-delegated account, so permit still works for it'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: solmate ERC20 permit recovers with ecrecover and requires the owner with no ERC-1271 path, approve is direct, and the vault is a live ERC-4626 wrapper with dust supply in one 7702-delegated account. All 25 re-runnable checks pass; the EIP-8151 ref is a written record."
  claims: "5986dabd6377a9c222b80ab89773ff477cee907b045c87eba483427457f70e66"
related: []
---

## What happens

This ERC-4626 vault wraps Sandclock WETH Vault v2 shares and accepts ECDSA-signed permits or direct approve. Its whole supply is 182,397 base units in one account with an EIP-7702 delegation. An account that takes real code loses permit; approve still works, and a 7702 delegation keeps permit.

## Evidence

- The [verified source](https://etherscan.io/address/0x1084e570650ff63c6a724bd2bd06572f33c17f96#code) recovers the permit signer with ecrecover and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x1084e570650ff63c6a724bd2bd06572f33c17f96#code) sets the caller's own allowance without a signature.
- This [vault](https://etherscan.io/address/0x1084e570650ff63c6a724bd2bd06572f33c17f96) has total assets of 186,523 wei of WETH held as shares of Sandclock WETH Vault v2, and a supply of 182,397 base units in one account.

## Reviewer notes

### Mechanism

Wrap is a solmate ERC4626 vault: its constructor stores the vault it wraps (slot 6 holds 0x4c406c068106375724275cbff028770c544a1333, Sandclock WETH Vault v2) and sets asset to that vault's asset, WETH; deposits go to vault.deposit and totalAssets is vault.previewRedeem(vault.balanceOf(this)). It inherits solmate ERC20's EIP-2612 permit: permit (lib/solmate/src/tokens/ERC20.sol lines 116-160) builds the EIP-712 digest, recovers the signer with ecrecover (line 130), requires the recovered address to be non-zero and equal to the owner argument (line 154), then sets allowance[recoveredAddress][spender] (line 156). approve (lines 68-69) sets allowance[msg.sender][spender] directly. Nothing on the permit path calls the owner's account and the code holds no ERC-1271 selector. Under EIP-8151 the recovery returns no address for an owner whose account has real code, so permit reverts; an EIP-7702 delegation still recovers. At the block totalSupply is 182,397 base units, all held by 0x84f67f75daf6d57aef500e0c85c77b7b3bbc92a9 (a delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b), and totalAssets is 186,523 wei of WETH. The vault's on-chain name and symbol are both qoop.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: An ERC-1271 path for holders with real code: neither isValidSignature selector is in the code (checks no-1271, no-1271-legacy), and permit has no branch that calls the holder's account (ERC20.sol lines 116-157).
- Ruled out: Another signed function left out: the only ecrecover in the verified source is permit's (ERC20.sol line 130); Wrap adds only vault hooks (src/Wrap.sol lines 20-29).
- Ruled out: A failure with nobody migrating: permit calls the plain ecrecover precompile with all remaining gas (line 130, no fixed amount), so only accounts that take real code lose it; a fresh permit is accepted at the block (check permit-live).
- Ruled out: An unused implementation or retired copy: this address is not a proxy (empty EIP-1967 slot, check impl-slot), 6,749 bytes of verified code run at it (check contract-code), and its nonzero supply is all held by one account with a delegation (checks supply, holder, holder-code).
- Ruled out: The wrapped vault as the source of the signature check: it is called only by totalAssets, afterDeposit and beforeWithdraw (src/Wrap.sol lines 20-29); permit and approve are this contract's own ERC20 code.
- Ruled out: A pause, owner or upgrade: the code has no paused, owner or upgradeTo selector (checks no-pause, no-owner, no-upgrade), the EIP-1967 slot is empty, and a fresh permit is accepted at the block (check permit-live).
- Ruled out: A replay: the dossier lists none for this code family, so the card cites none and claims nothing about gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
