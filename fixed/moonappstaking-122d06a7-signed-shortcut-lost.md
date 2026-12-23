---
id: moonappstaking-122d06a7-signed-shortcut-lost
format: 2
title: Staking token holders with real code lose permit and delegateBySig
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder who moves its account to real code; approve and delegate stay open by direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x122d06a722f3ee4afa33d3b19aba0671bfc98581'
  name: MoonAppStaking
  code: verified
  code_url: https://etherscan.io/address/0x108379f8561c8f1a0e6fff22465bf1e533b1d23e#code
  proxy_of: '0x108379f8561c8f1a0e6fff22465bf1e533b1d23e'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbce5d3d18a26ce37c8808aedda9ad22841d8a202'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve and delegate by direct call once their accounts take real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x108379f8561c8f1a0e6fff22465bf1e533b1d23e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with the ECDSA library
  for:
  - evidence-1
  - justification
  - what
- id: permit-eq
  source: '0x108379f8561c8f1a0e6fff22465bf1e533b1d23e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the owner named in the call
  for:
  - evidence-1
  - what
- id: permit-guards
  source: '0x108379f8561c8f1a0e6fff22465bf1e533b1d23e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 64
  - 74
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit's body checks only the deadline, the nonce and the signature before setting the allowance
  for:
  - evidence-3
  - what
- id: dbs-ecdsa
  source: '0x108379f8561c8f1a0e6fff22465bf1e533b1d23e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 182
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with the ECDSA library
  for:
  - evidence-1
  - justification
  - what
- id: dbs-act
  source: '0x108379f8561c8f1a0e6fff22465bf1e533b1d23e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 189
  has: _delegate(signer, delegatee);
  says: delegateBySig moves the recovered signer's votes
  for:
  - evidence-1
- id: dbs-guards
  source: '0x108379f8561c8f1a0e6fff22465bf1e533b1d23e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 180
  - 190
  has: 'require(block.timestamp <= expiry, "ERC20Votes: signature expired");'
  says: delegateBySig's body checks only the expiry, the signature and the signer's nonce
  for:
  - evidence-3
  - what
- id: approve
  source: '0x108379f8561c8f1a0e6fff22465bf1e533b1d23e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 145
  has: address owner = _msgSender();
  says: approve sets the caller's allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0x108379f8561c8f1a0e6fff22465bf1e533b1d23e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 167
  has: _delegate(_msgSender(), delegatee);
  says: delegate moves the caller's votes by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0x108379f8561c8f1a0e6fff22465bf1e533b1d23e'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the library uses the ecrecover precompile, which EIP-8151 changes
  for:
  - what
- id: nontransfer
  source: '0x108379f8561c8f1a0e6fff22465bf1e533b1d23e'
  file: contracts/staking/MoonAppStaking.sol
  line: 439
  has: revert("NON_TRANSFERABLE");
  says: the staking token's transfers always revert
  for:
  - what
- id: stake-in
  source: '0x108379f8561c8f1a0e6fff22465bf1e533b1d23e'
  file: contracts/staking/MoonAppStaking.sol
  line: 123
  has: stakingToken.safeTransferFrom(msg.sender, address(this), _amount);
  says: stakers deposit the staking token into the contract
  for:
  - notes
- id: claim-out
  source: '0x108379f8561c8f1a0e6fff22465bf1e533b1d23e'
  file: contracts/staking/MoonAppStaking.sol
  line: 295
  has: stakingToken.safeTransfer(_user, returnAmount);
  says: a claim pays the deposit back to the staker
  for:
  - notes
- id: impl-slot
  storage: '0x122d06a722f3ee4afa33d3b19aba0671bfc98581'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000108379f8561c8f1a0e6fff22465bf1e533b1d23e'
  says: the proxy's EIP-1967 implementation slot names the MoonAppStaking code
  for:
  - evidence-3
  - what
- id: supply
  call: '0x122d06a722f3ee4afa33d3b19aba0671bfc98581'
  fn: totalSupply()(uint256)
  args: []
  is: '7148903555611002233837587'
  says: 'the proxy has staked tokens outstanding: it was set up and holders exist who can sign'
  for:
  - evidence-3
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
- who: r-122d06a7, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MoonAppStaking proxy with staked supply: permit and delegateBySig ECDSA-only beside approve and
    delegate, live. PQ-19 migration notice, INFORMATIONAL (was LOW). Refuter agreed.'
- who: "reader-116"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig ECDSA-only, approve and delegate direct; impl slot and staked supply read; only deadline and nonce guard them"
  claims: "29293f8b8a4245f8e316dcc29efff7a76384487dd3febd8ab09eaaf48dc6bddf"
related: []
---

## What happens

This proxy runs a non-transferable staking token whose permit and delegateBySig accept only an ECDSA signature of the holder. A holder whose account takes real code loses both; approve and delegate still work by direct call, and an EIP-7702 delegation keeps working. Both signed paths are live.

## Evidence

- [permit](https://etherscan.io/address/0x108379f8561c8f1a0e6fff22465bf1e533b1d23e#code) requires the ECDSA signer to be the owner; delegateBySig moves the recovered signer's votes.
- [approve and delegate](https://etherscan.io/address/0x108379f8561c8f1a0e6fff22465bf1e533b1d23e#code) do the same acts for the caller by a direct call.
- The [proxy](https://etherscan.io/address/0x122d06a722f3ee4afa33d3b19aba0671bfc98581) runs this code and has staked supply; the signed paths check only a deadline, a nonce and the signature.

## Reviewer notes

### Mechanism

permit (ERC20PermitUpgradeable.sol 56-75) checks the deadline, hashes the request with the owner's next nonce, recovers the signer with the ECDSA library (ecrecover, all gas forwarded) and requires it to equal owner, then sets the allowance. delegateBySig (ERC20VotesUpgradeable.sol 173-190) checks the expiry, recovers the signer, consumes its nonce and moves its votes. approve (ERC20Upgradeable.sol 141-145) and delegate (ERC20VotesUpgradeable.sol 166-168) do the same for msg.sender. MoonAppStaking overrides _transfer to revert, so transferFrom can never spend an allowance; a permit only records one. Staking re-delegates the staker to itself (MoonAppStaking.sol 172). No stakingAllowed, unstakingAllowed or claimingAllowed flag sits on either signed path; they guard stake, unstake and claim only (lines 120, 182, 273).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: no isValidSignature or 1271 anywhere in the implementation's source tree.
- Ruled out: a fixed gas amount: the ECDSA library calls the ecrecover builtin, which forwards the gas it needs (ECDSAUpgradeable.sol 139).
- Ruled out: another signature recovery: only the permit and delegateBySig call the ECDSA library; EIP712Upgradeable mentions recover in a comment only.
- Ruled out: the implementation as its own row: it was removed as code not in use at its own address; this proxy is the address in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
