---
id: flymintervoucher-eb984829-fixed-signer
format: 2
title: FLY reward vouchers stop if their fixed signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb98482971810109cebce54307b1745865f27d08'
  name: FLYMinterVoucher
  code: verified
  code_url: https://etherscan.io/address/0xeb98482971810109cebce54307b1745865f27d08#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc90a5663326637d6c852258400ca9643ca4aef5f'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Before the signer account takes real code, deploy a new voucher contract with another signer and give it
  the FLY minter role.
evidence_level: source
checks:
- id: recover
  source: '0xeb98482971810109cebce54307b1745865f27d08'
  file: project:/contracts/FLYMinterVoucher.sol
  line: 55
  has: require(dg.recover(sig)==signer,"bad sig");
  says: claim accepts a voucher only when its ECDSA signature recovers to the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: immut
  source: '0xeb98482971810109cebce54307b1745865f27d08'
  file: project:/contracts/FLYMinterVoucher.sol
  line: 26
  has: address public immutable signer;
  says: the signer is immutable, set only at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xeb98482971810109cebce54307b1745865f27d08'
  file: project:/contracts/FLYMinterVoucher.sol
  line: 78
  has: fly.mint(msg.sender, hrs * emissionMul);
  says: a valid voucher mints FLY to the player who claims it
  for:
  - what
  - whose
- id: update
  source: '0xeb98482971810109cebce54307b1745865f27d08'
  file: project:/contracts/FLYMinterVoucher.sol
  line: 79
  has: pilot.updateMetrics(msg.sender,newH,score,ach);
  says: claim also updates the player's stats in the pilot contract
  for:
  - evidence-2
  - what
- id: signer
  call: '0xeb98482971810109cebce54307b1745865f27d08'
  fn: signer()(address)
  is: '0xc90a5663326637d6c852258400ca9643ca4aef5f'
  says: the signer is 0xc90a...
  for:
  - evidence-1
- id: signercode
  code: '0xc90a5663326637d6c852258400ca9643ca4aef5f'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-1
- id: pilotowner
  call: '0x258c85526b6185afd54cce49c97a0b3520d0e3b8'
  fn: owner()(address)
  is: '0xc90a5663326637d6c852258400ca9643ca4aef5f'
  says: the pilot stats contract is owned by the signer account, not by this contract
  for:
  - evidence-2
- id: pilotrefuses
  call: '0x258c85526b6185afd54cce49c97a0b3520d0e3b8'
  fn: updateMetrics(address,uint256,uint256,uint256)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 1
  - 1
  from: '0xeb98482971810109cebce54307b1745865f27d08'
  reverts_with: 'Ownable: caller is not the owner'
  says: the pilot contract refuses updateMetrics from this contract
  for:
  - evidence-2
  - what
- id: supply
  call: '0xeb02be1b083e47d25cfcdd27fabb13b4ff2205c0'
  fn: totalSupply()(uint256)
  is: 0
  says: no FLY has ever been minted
  for:
  - what
- id: minter
  call: '0xeb02be1b083e47d25cfcdd27fabb13b4ff2205c0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xeb98482971810109cebce54307b1745865f27d08'
  is: true
  says: this contract holds the FLY minter role
  for:
  - action
- id: admin
  call: '0xeb02be1b083e47d25cfcdd27fabb13b4ff2205c0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xc90a5663326637d6c852258400ca9643ca4aef5f'
  is: true
  says: the signer account holds the FLY default admin role
  for:
  - action
- id: roleadmin
  call: '0xeb02be1b083e47d25cfcdd27fabb13b4ff2205c0'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role grants and revokes the FLY minter role
  for:
  - action
- id: who-sends
  source: '0xeb98482971810109cebce54307b1745865f27d08'
  file: 'project:/contracts/FLYMinterVoucher.sol'
  line: 61
  has: 'uint256 lastP = lastPct[msg.sender];'
  says: 'claim books the result to its sender, who brings the signature'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-eb984829, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FLYMinterVoucher: vouchers need a signature from the immutable signer 0xc90a..., with no setter.
    PQ-17 notice, INFORMATIONAL from MEDIUM: breaks only if that key moves to real code; not PQ-15, since the signer,
    also owner, can already void vouchers. Claims revert today (the stats contract refuses updateMetrics) but are
    paused, not closed: the stats contract''s owner is that live signer and could hand ownership to this contract,
    unlike the removed sibling 0x82ebce4d. Refuter agrees.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claims require the immutable voucher signer; stats owner is the signer and could hand ownership back"
  claims: "e93c5e921237fee21cab076704b3dbabef1ccb09319f23e0c70b8cb6ba70eb8a"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants need the key's signature and lose the claim; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "02b8a60d1f743b306bccd435b946f1006ad790c78d8d35f88b945f09eff86416"
related: []
---

## What happens

This contract mints FLY to players who present a voucher signed by one key fixed at deployment. If that key's account takes real code, every voucher is refused. At this block claims revert: the stats contract refuses its update, and no FLY has been minted. Claimants can't make the key vouch.

## Evidence

- [claim](https://etherscan.io/address/0xeb98482971810109cebce54307b1745865f27d08#code) accepts a voucher only if it recovers to the immutable signer, an account without code at this block.
- The [stats contract](https://etherscan.io/address/0x258c85526b6185afd54cce49c97a0b3520d0e3b8) lets only its owner call updateMetrics, so each claim reverts at this block.

## Reviewer notes

### Mechanism

claim (lines 41-81) hashes the caller, the play stats and a nonce, marks the hash used, and requires ECDSA recover to return the immutable signer (line 55), set once in the constructor (line 37). It then mints FLY to the caller (line 78) and calls pilot.updateMetrics (line 79). The only owner function, setEmissionMul, changes the reward multiplier, not the signer. The signer 0xc90a... is an account without code that also owns this contract and the pilot stats contract, and holds the FLY admin role. The pilot contract reverts updateMetrics from this contract with 'Ownable: caller is not the owner', so every claim reverts at the block; FLY total supply is 0. The owner could transfer pilot ownership to this contract and reopen claims, so the path is dormant, not closed. Under the amended EIP-8151 only the key's own code could vouch for its signature. Claimants lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the signer: claim only compares the ECDSA recovery with the signer (line 55).
- Ruled out: a direct path: the owner has no function to pay a player's reward without a signature; setEmissionMul only changes the multiplier.
- Ruled out: a rechecked voucher (rated): no voucher has ever been redeemed (FLY supply is 0), and the signer, as pilot owner and FLY admin, can already void vouchers without migrating by raising a player's stats or revoking this contract's minter role.
- Ruled out: path closed for good: this contract holds the FLY minter role and the live pilot owner can make it the pilot owner, so claims can open again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
