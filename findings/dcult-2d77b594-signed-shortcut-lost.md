---
id: dcult-2d77b594-signed-shortcut-lost
format: 2
title: dCULT delegateBySig stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves to real code loses signed delegation; direct delegate stays open unless
  it is a top staker.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d77b594b9bbaed03221f7c63af8c4307432daf1'
  name: Dcult
  code: verified
  code_url: https://etherscan.io/address/0x07885ac3e1a06bc13e25ec716bc46f0360c52663#code
  proxy_of: '0x07885ac3e1a06bc13e25ec716bc46f0360c52663'
  copies: 1
  upgradeable: 'no'
  admin: none
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell dCULT holders whose accounts will take real code to call delegate directly; signed delegation stops
  for them.
evidence_level: source
checks:
- id: impl
  storage: '0x2d77b594b9bbaed03221f7c63af8c4307432daf1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000007885ac3e1a06bc13e25ec716bc46f0360c52663'
  says: the proxy runs the Dcult code at 0x07885ac3
  for:
  - what
- id: delegate-sig
  source: '0x07885ac3e1a06bc13e25ec716bc46f0360c52663'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 156
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-use
  source: '0x07885ac3e1a06bc13e25ec716bc46f0360c52663'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 163
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - evidence-1
  - what
- id: delegate
  source: '0x07885ac3e1a06bc13e25ec716bc46f0360c52663'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 140
  - 141
  has: _delegate(_msgSender(), delegatee);
  says: delegate sets the caller's delegate without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sig
  source: '0x07885ac3e1a06bc13e25ec716bc46f0360c52663'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 63
  - 64
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the ECDSA-recovered address to be the owner
  for:
  - evidence-2
- id: approve
  source: '0x07885ac3e1a06bc13e25ec716bc46f0360c52663'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 138
  - 139
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance without a signature
  for:
  - notes
- id: deposit-pull
  source: '0x07885ac3e1a06bc13e25ec716bc46f0360c52663'
  file: contracts/dcult.sol
  line: 306
  has: pool.lpToken.safeTransferFrom(address(msg.sender), address(this), _amount);
  says: deposit pulls the staker's own CULT into the contract
  for:
  - evidence-3
  - whose
- id: deposit-mint
  source: '0x07885ac3e1a06bc13e25ec716bc46f0360c52663'
  file: contracts/dcult.sol
  line: 311
  has: _mint(msg.sender,_amount);
  says: deposit mints dCULT to the staker
  for:
  - what
  - whose
- id: cult-held
  call: '0xf0f9d895aca5c8678f706fb8216fa22957685a13'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2d77b594b9bbaed03221f7c63af8c4307432daf1'
  is: '1490905298860833084535154543487'
  says: the proxy holds about 1,490,905,298,860.83 CULT
  for:
  - evidence-3
  - whose
- id: supply
  call: '0x2d77b594b9bbaed03221f7c63af8c4307432daf1'
  fn: totalSupply()(uint256)
  is: '1479996329400924555574134103910'
  says: about 1,479,996,329,400.92 dCULT is in supply
  for:
  - evidence-3
- id: owner-zero
  call: '0x2d77b594b9bbaed03221f7c63af8c4307432daf1'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the proxy's owner is the zero address
  for:
  - admin
  - upgradeable
- id: authorize-upgrade
  source: '0x07885ac3e1a06bc13e25ec716bc46f0360c52663'
  file: contracts/dcult.sol
  line: 430
  has: require(owner() == msg.sender, "Only owner can upgrade implementation");
  says: an upgrade needs the owner as caller
  for:
  - admin
  - upgradeable
- id: non-transferable
  source: '0x07885ac3e1a06bc13e25ec716bc46f0360c52663'
  file: contracts/dcult.sol
  lines:
  - 417
  - 420
  has: revert("Non transferable token");
  says: every transfer that is not a mint or a burn reverts
  for:
  - evidence-2
  - what
- id: top-staker-guard
  source: '0x07885ac3e1a06bc13e25ec716bc46f0360c52663'
  file: contracts/dcult.sol
  line: 425
  has: require(!checkHighestStaker(0, delegator),"Top staker cannot delegate");
  says: a top staker cannot delegate, by signature or directly
  for:
  - justification
  - what
- id: top-staker-listed
  call: '0x2d77b594b9bbaed03221f7c63af8c4307432daf1'
  fn: checkHighestStaker(uint256,address)(bool)
  args:
  - '0'
  - '0x5B8235604885B9Fb34e6DDe5d8b47fb92C0371A9'
  is: 'true'
  says: the top-staker list holds real holders at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-2d77b594, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: permit/approve: dCULT is non-transferable (dcult.sol 411-421), so no allowance can ever be spent;
    the card should drop permit and approve or say they have no effect; delegate: the top 50 stakers cannot delegate
    at all (dcult.sol 425, list filled at the block); the card should say the direct delegate stays open only to
    other holders; action and justification should name only delegate, with that limit (the card was edited after
    this answer)'
- who: reader-65, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: dCULT: ECDSA-only delegateBySig, direct delegate stays except for top stakers. PQ-19 migration
    notice, INFORMATIONAL (was LOW): nothing breaks unless a holder moves its account to real code; the direct call
    stays. Corrections from the refuter: dCULT is non-transferable, so permit is dropped from the claim; the top-50
    staker limit (line 425) is stated; amounts written at token decimals for the #1515 check. Check accepted.'
- who: "reader-65"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ECDSA, delegate is direct, the card states the top-staker limit (line 425) and that permit allowances cannot be spent"
  claims: "e231d41124b4f2079b54507c9462e49cf0abc407ff30a3fd071b3b58bc52699c"
related: []
---

## What happens

dCULT is the non-transferable receipt for CULT staked here; a holder sets its vote delegate by an ECDSA signature or a direct call. A holder whose account takes real code loses signed delegation and can still delegate directly, unless it is one of the top 50 stakers, who cannot delegate at all.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x07885ac3e1a06bc13e25ec716bc46f0360c52663#code) delegates the votes of the ECDSA-recovered signer; delegate does the same for the caller.
- [permit](https://etherscan.io/address/0x07885ac3e1a06bc13e25ec716bc46f0360c52663#code) also recovers with ECDSA, but dCULT cannot be transferred, so no allowance can be spent.
- [The proxy](https://etherscan.io/address/0x2d77b594b9bbaed03221f7c63af8c4307432daf1) holds about 1,490,905,298,860.83 CULT that its holders staked, against 1,479,996,329,400.92 dCULT in supply.

## Reviewer notes

### Mechanism

The ERC1967 proxy runs Dcult (implementation 0x07885ac3). delegateBySig (ERC20VotesUpgradeable, lines 147-164) recovers the signer of an EIP-712 Delegation message with OpenZeppelin ECDSA (which rejects a zero result) and calls _delegate(signer, delegatee); delegate (line 140) does the same for msg.sender. permit (draft-ERC20PermitUpgradeable, lines 48-67) requires the recovered address to equal owner and calls _approve; approve (ERC20Upgradeable, line 138) sets the caller's allowance. Under EIP-8151 an owner whose account has real code recovers nothing, so both signed paths revert for it; the direct calls stay open. dCULT cannot move between holders (_beforeTokenTransfer reverts unless minting or burning, dcult.sol line 420), so a permit allowance cannot be spent by transferFrom; delegation is the shortcut that matters. Deposits pull CULT from msg.sender and mint dCULT; withdraw and claimCULT pay msg.sender, with no signature. Upgrades need owner() == msg.sender (line 430) and owner() is zero at the block, so nobody can upgrade the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: delegateBySig and permit call ECDSA recover only, with no code check.
- Ruled out: a break with nobody migrating: the ECDSA library calls ecrecover with all remaining gas (ECDSAUpgradeable line 173), no fixed gas amount.
- Ruled out: a closed path: paused() is false and no function of Dcult checks the pause; the proxy holds staked CULT and 1,479,996,329,400.92 dCULT is in supply, so the token is in use.
- Ruled out: a lost direct path for top stakers: _delegate refuses delegation for the 50 largest stakers of pool 0 (dcult.sol line 425) by either path, which is not caused by EIP-8151.
- Ruled out: an upgrade fix: owner() is zero at the block and _authorizeUpgrade requires the owner, so the code cannot change; the notice needs no code change.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
