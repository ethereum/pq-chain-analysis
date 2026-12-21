---
id: stakedusdev2-6bf96728-signed-shortcut-lost
format: 2
title: stUSDe permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals of holders who move to real code stop; approve still works and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6bf967288ffef9420b142fb97ccf236584bac41d'
  name: StakedUSDeV2
  code: verified
  code_url: https://etherscan.io/address/0x6bf967288ffef9420b142fb97ccf236584bac41d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3aa3fd1b762cac519d405297ce630bed30430b00'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to approve spenders by calling approve directly.
evidence_level: source
checks:
- id: erc4626
  source: '0x6bf967288ffef9420b142fb97ccf236584bac41d'
  file: StakedUSDe.sol
  line: 20
  has: contract StakedUSDe is Context, AccessControl, Ownable, ReentrancyGuard, ERC20Permit, ERC4626, IStakedUSDe
    {
  says: the contract inherits ERC20Permit and ERC4626
  for:
  - what
- id: permit-selector
  selector: '0x6bf967288ffef9420b142fb97ccf236584bac41d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0x6bf967288ffef9420b142fb97ccf236584bac41d'
  file: ERC20Permit.sol
  lines:
  - 64
  - 67
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA, requires it to equal the owner and sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-precompile
  source: '0x6bf967288ffef9420b142fb97ccf236584bac41d'
  file: ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.tryRecover calls the ecrecover builtin with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0x6bf967288ffef9420b142fb97ccf236584bac41d'
  file: ECDSA.sol
  lines:
  - 140
  - 142
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero recovery is reported as InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-throw
  source: '0x6bf967288ffef9420b142fb97ccf236584bac41d'
  file: ECDSA.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'recover reverts with ECDSA: invalid signature on a zero recovery'
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x6bf967288ffef9420b142fb97ccf236584bac41d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0x6bf967288ffef9420b142fb97ccf236584bac41d'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - what
- id: approve
  source: '0x6bf967288ffef9420b142fb97ccf236584bac41d'
  file: ERC20.sol
  lines:
  - 136
  - 140
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-eoa
  call: '0x6bf967288ffef9420b142fb97ccf236584bac41d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1000
  from: '0x308f8AeB820458232732298227beB0dF7d0253C3'
  is: true
  says: a direct approve call from an account without code succeeds at the block
  for:
  - action
  - evidence-2
  - what
- id: approve-code
  call: '0x6bf967288ffef9420b142fb97ccf236584bac41d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1000
  from: '0x308f8AeB820458232732298227beB0dF7d0253C3'
  override:
    '0x308f8aeb820458232732298227beb0df7d0253c3':
      code: '0x00'
  is: true
  says: a direct approve call from an account with code succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-ok
  call: '0x6bf967288ffef9420b142fb97ccf236584bac41d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x308f8AeB820458232732298227beB0dF7d0253C3'
  - '0x000000000000000000000000000000000000beef'
  - 1000
  - 2000000000
  - 27
  - '0xda84969341e8eb3dfcd9a8c4806b617f3573d931927e47915a44c5709bd6a3f3'
  - '0x70ab1d086568d88bd3d6db7ab4f9ee3f98fb95040b649d338a1d0734797aa95e'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: a valid signature by an account without code is accepted at the block
  for:
  - evidence-1
  - what
- id: permit-wrong
  call: '0x6bf967288ffef9420b142fb97ccf236584bac41d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000beef'
  - 1000
  - 2000000000
  - 27
  - '0xda84969341e8eb3dfcd9a8c4806b617f3573d931927e47915a44c5709bd6a3f3'
  - '0x70ab1d086568d88bd3d6db7ab4f9ee3f98fb95040b649d338a1d0734797aa95e'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a signature by another key is refused
  for:
  - evidence-1
- id: permit-zero
  call: '0x6bf967288ffef9420b142fb97ccf236584bac41d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x308f8AeB820458232732298227beB0dF7d0253C3'
  - '0x000000000000000000000000000000000000beef'
  - 1000
  - 2000000000
  - 0
  - '0xda84969341e8eb3dfcd9a8c4806b617f3573d931927e47915a44c5709bd6a3f3'
  - '0x70ab1d086568d88bd3d6db7ab4f9ee3f98fb95040b649d338a1d0734797aa95e'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'ECDSA: invalid signature'
  says: 'a zero recovery reverts with ECDSA: invalid signature'
  for:
  - notes
- id: symbol
  call: '0x6bf967288ffef9420b142fb97ccf236584bac41d'
  fn: symbol()(string)
  is: stUSDe
  says: the token's symbol is stUSDe
  for:
  - evidence-3
  - what
- id: name
  call: '0x6bf967288ffef9420b142fb97ccf236584bac41d'
  fn: name()(string)
  is: Staked USDe
  says: the token's name is Staked USDe
  for:
  - notes
- id: asset
  call: '0x6bf967288ffef9420b142fb97ccf236584bac41d'
  fn: asset()(address)
  is: '0x8191DC3053Fe4564c17694cB203663d3C07B8960'
  says: the vault's asset is the token at 0x8191dc3053fe4564c17694cb203663d3c07b8960
  for:
  - evidence-3
  - what
- id: supply
  call: '0x6bf967288ffef9420b142fb97ccf236584bac41d'
  fn: totalSupply()(uint256)
  is: '384962243560000000000'
  says: 384.96 stUSDe exist at the block
  for:
  - evidence-3
  - what
- id: asset-bal
  call: '0x8191dc3053fe4564c17694cb203663d3c07b8960'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6bf967288ffef9420b142fb97ccf236584bac41d'
  is: '384962243560000000000'
  says: the vault holds 384.96 of its USDe asset at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0x6bf967288ffef9420b142fb97ccf236584bac41d'
  fn: owner()(address)
  is: '0x3Aa3Fd1B762CaC519D405297CE630beD30430b00'
  says: the owner is 0x3aa3fd1b762cac519d405297ce630bed30430b00
  for:
  - notes
- id: owner-code
  code: '0x3aa3fd1b762cac519d405297ce630bed30430b00'
  is: empty
  says: the owner is an account without code at the block
  for:
  - notes
- id: no-pause
  selector: '0x6bf967288ffef9420b142fb97ccf236584bac41d'
  fn: pause()
  absent: true
  says: the runtime code has no pause function
  for:
  - notes
- id: no-proxy
  storage: '0x6bf967288ffef9420b142fb97ccf236584bac41d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x6bf967288ffef9420b142fb97ccf236584bac41d'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgrade function
  for:
  - notes
- id: no-upgrade-call
  selector: '0x6bf967288ffef9420b142fb97ccf236584bac41d'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the runtime code has no upgradeToAndCall function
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
- who: r-6bf96728, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-153, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: stUSDe at 0x6bf96728 is a StakedUSDeV2 vault inheriting OpenZeppelin 4.9 ERC20Permit: permit recovers
    the signer with ECDSA/ecrecover (all gas) and requires it to equal the holder, with no ERC-1271 path, beside
    direct approve that sets the caller''s allowance. A holder whose account takes real code loses permit only;
    approve stays and an EIP-7702 delegation keeps permit. At the block 384.96 stUSDe is outstanding and the vault
    holds 384.96 USDe. Migration notice PQ-19 INFORMATIONAL, liveness; refuter agreed.'
- who: "reader-153"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: StakedUSDeV2 inherits OZ ERC20Permit: permit recovers with ECDSA/ecrecover and requires it to equal the holder, no ERC-1271, beside direct approve; 384.96 stUSDe at the block."
  claims: "ac432fbc8d52081b20bb52e2560ca408bf62144a988d55ca4c6e72200580b2ce"
related: []
---

## What happens

This stUSDe vault token lets holders approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. At the block the vault has 384.96 stUSDe outstanding and holds 384.96 USDe.

## Evidence

- [permit](https://etherscan.io/address/0x6bf967288ffef9420b142fb97ccf236584bac41d#code) recovers the signer with ECDSA and requires it to be the holder.
- [approve](https://etherscan.io/address/0x6bf967288ffef9420b142fb97ccf236584bac41d#code) sets the caller's allowance with no signature; a holder with real code can still call it.
- The [vault](https://etherscan.io/address/0x6bf967288ffef9420b142fb97ccf236584bac41d#code) has 384.96 stUSDe outstanding and holds 384.96 USDe at the block.

## Reviewer notes

### Mechanism

StakedUSDeV2 inherits OpenZeppelin ERC20Permit through StakedUSDe (StakedUSDe.sol line 20; constructor ERC20Permit('stUSDe') at line 83, so the EIP-712 name is stUSDe). permit (ERC20Permit.sol lines 49-68) checks the deadline, builds the EIP-712 digest with the owner's nonce, calls ECDSA.recover(hash, v, r, s) (line 64), requires the signer to equal the owner argument (line 65) and calls _approve(owner, spender, value) (line 67). ECDSA.tryRecover calls the ecrecover builtin (ECDSA.sol line 139); a zero result becomes InvalidSignature (lines 140-142) and recover reverts 'ECDSA: invalid signature' (line 27). Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so that owner's permits revert; an EIP-7702 delegation still recovers. No ERC-1271 branch exists (the runtime code has neither 0x1626ba7e nor 0x20c13b0b). approve (ERC20.sol lines 136-140) sets allowance[msg.sender][spender] with no signature, so the same act stays open by a direct call. permit has no pause or admin guard; the runtime code has no pause or upgrade selector and the EIP-1967 slot is empty. At the block totalSupply is 384.96224356 stUSDe and the vault holds 384.96224356 of its USDe asset at 0x8191dc3053fe4564c17694cb203663d3c07b8960. A valid EOA permit call succeeds at the block; a wrong key reverts ERC20Permit: invalid signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit calls only ECDSA.recover (ERC20Permit.sol lines 64-65); the runtime code has neither isValidSignature selector.
- Ruled out: a fixed gas amount: the recovery is the Solidity ecrecover builtin (ECDSA.sol line 139), which forwards all remaining gas.
- Ruled out: a later re-check: the signature is verified in the same call that sets the allowance (ERC20Permit.sol lines 58-67).
- Ruled out: a stored or fixed signer: the recovered address is compared with the owner argument, and a direct approve call does the same act.
- Ruled out: a closed or paused path: permit has only the deadline and nonce guards; the runtime code has no pause selector.
- Ruled out: a proxy or unused implementation: the EIP-1967 slot is empty, no upgrade selector exists, and the address runs its own state.
- Ruled out: another signed function: ecrecover appears once in the verified source (ECDSA.sol line 139), reached only through permit.
- Ruled out: a rated issue: nothing breaks on activation with nobody migrating, and no signature is checked after another party relied on it.
- Ruled out: no replay cited: the dossier lists no scan families or replays; the evidence is the verified source and calls at block 26,438,999.
- Ruled out: other copies: the dossier lists no copies of this code and no proxy points here; the card's facts and reads are this address's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
