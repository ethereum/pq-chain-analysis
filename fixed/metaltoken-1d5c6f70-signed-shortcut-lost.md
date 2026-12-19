---
id: metaltoken-1d5c6f70-signed-shortcut-lost
format: 2
title: Test Theo Gold holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d5c6f70e709f99219a09c0d564d438bba726bf2'
  name: MetalToken
  code: verified
  code_url: https://etherscan.io/address/0xacfce29c8db7e39fb5f3ebacf4264ad8b37adf63#code
  proxy_of: '0xacfce29c8db7e39fb5f3ebacf4264ad8b37adf63'
  copies: 13
  family: 279d4db8e2f5ba36abd9c59176d181ae
  upgradeable: 'yes'
  admin: '0xeeaecade6a7fbfdc46c3cd7fc659fe9772270c89'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0x1d5c6f70e709f99219a09c0d564d438bba726bf2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000acfce29c8db7e39fb5f3ebacf4264ad8b37adf63'
  says: the proxy runs the MetalToken implementation
  for:
  - notes
- id: name
  call: '0x1d5c6f70e709f99219a09c0d564d438bba726bf2'
  fn: name()(string)
  is: Test Theo Gold
  says: the token's name at this address is Test Theo Gold
  for:
  - what
- id: supply
  call: '0x1d5c6f70e709f99219a09c0d564d438bba726bf2'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at this address at the block
  for:
  - what
- id: permit-body
  source: '0xacfce29c8db7e39fb5f3ebacf4264ad8b37adf63'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 49
  - 72
  has: _approve(owner, spender, value);
  says: permit sets the holder's allowance once the signature checks out
  for:
  - what
  - whose
- id: recover
  source: '0xacfce29c8db7e39fb5f3ebacf4264ad8b37adf63'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xacfce29c8db7e39fb5f3ebacf4264ad8b37adf63'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xacfce29c8db7e39fb5f3ebacf4264ad8b37adf63'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 149
  - 153
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-1271
  bytecode: '0xacfce29c8db7e39fb5f3ebacf4264ad8b37adf63'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xacfce29c8db7e39fb5f3ebacf4264ad8b37adf63'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1d5c6f70, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-1967 UUPS proxy running MetalToken (named Test Theo Gold): OpenZeppelin permit accepts only
    ECDSA signatures from the holder, so a holder whose account takes real code loses permit; approve still works.
    Re-rated LOW to INFORMATIONAL PQ-19. Supply 0 at the block but a minter and owner are set (owner has an EIP-7702
    delegation and nonce 246 and can upgrade), so it is in use. Refuter agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: permit recovers with ECDSA and must match the holder, no ERC-1271 selector, approve is direct; name Test Theo Gold and zero supply are read on chain and stated. INFORMATIONAL PQ-19 fits."
  claims: "33c4697bc2169af44f348ec51ac1c9ccb693d336624e8d94d020bc95858256cd"
related: []
---

## What happens

The Test Theo Gold token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No tokens exist at this block.

## Evidence

- [permit](https://etherscan.io/address/0xacfce29c8db7e39fb5f3ebacf4264ad8b37adf63#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xacfce29c8db7e39fb5f3ebacf4264ad8b37adf63#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation is MetalToken (implementation slot read at the block). permit (ERC20PermitUpgradeable.sol, lines 49-72) builds the EIP-712 digest, recovers the signer with ECDSA.recover on line 66 and requires it to equal the owner argument on line 67 before setting the allowance. approve (ERC20Upgradeable.sol, lines 149-153) sets the caller's own allowance without a signature. Nothing calls the holder's account: neither isValidSignature selector is in the implementation code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. totalSupply is 0 at the block, so no holder exists today; the minter (0x6c4e26764e2ec222f43a405540b462faf6e4fd01) can mint, and the owner (an account with an EIP-7702 delegation, nonce 246) can upgrade the implementation through UUPS.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation code, and permit's source has no such branch.
- Ruled out: another signed function: MetalToken adds only mint, setMinter and the initializer, none of which recovers a signature; permit is the only recovery.
- Ruled out: an unused implementation: this address is the initialized proxy (owner and minter set, name read through it), not the implementation behind it.
- Ruled out: a break with nobody migrating: ECDSA.recover forwards all gas to the precompile, and the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
