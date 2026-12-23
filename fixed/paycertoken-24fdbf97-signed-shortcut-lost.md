---
id: paycertoken-24fdbf97-signed-shortcut-lost
format: 2
title: PaycerToken permit and delegateBySig stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcuts stop for an account with real code; approve and delegate still work, so
  nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x24fdbf97a95d425e2e53d1d35c4920c82ba784f1'
  name: PaycerToken
  code: verified
  code_url: https://etherscan.io/address/0x24fdbf97a95d425e2e53d1d35c4920c82ba784f1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x51d484fe4e287dd972400e7516cd87df2c9bfe18'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve and delegate directly; permit and delegateBySig
  stop.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x24fdbf97a95d425e2e53d1d35c4920c82ba784f1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  lines:
  - 56
  - 57
  has: address signer = ECDSA.recover(hash, v, r, s); require(signer == owner
  says: permit recovers the signer with ECDSA and requires it to equal the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x24fdbf97a95d425e2e53d1d35c4920c82ba784f1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 59
  has: _approve(owner, spender, value);
  says: permit sets the allowance from the named owner to the spender
  for:
  - evidence-1
  - what
- id: delegate-ecdsa
  source: '0x24fdbf97a95d425e2e53d1d35c4920c82ba784f1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 153
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-act
  source: '0x24fdbf97a95d425e2e53d1d35c4920c82ba784f1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 160
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes to the delegatee
  for:
  - evidence-2
  - what
- id: ecrecover-empty
  source: '0x24fdbf97a95d425e2e53d1d35c4920c82ba784f1'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 173
  - 176
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: an empty ecrecover result makes ECDSA.recover return InvalidSignature, which reverts
  for:
  - justification
  - what
- id: approve-direct
  source: '0x24fdbf97a95d425e2e53d1d35c4920c82ba784f1'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 132
  - 133
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { _approve(_msgSender(),
    spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: delegate-direct
  source: '0x24fdbf97a95d425e2e53d1d35c4920c82ba784f1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 137
  - 138
  has: function delegate(address delegatee) public virtual { _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's own votes without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: supply-zero
  call: '0x24fdbf97a95d425e2e53d1d35c4920c82ba784f1'
  fn: totalSupply()(uint256)
  is: 0
  says: the token's total supply at the block is zero
  for:
  - what
- id: cap
  call: '0x24fdbf97a95d425e2e53d1d35c4920c82ba784f1'
  fn: cap()(uint256)
  is: 750000000000000000000000000
  says: the cap is 750,000,000 tokens, leaving room to mint from zero supply
  for:
  - what
- id: mint-owner
  source: '0x24fdbf97a95d425e2e53d1d35c4920c82ba784f1'
  file: contracts/PaycerToken.sol
  lines:
  - 24
  - 25
  has: function mint(address to, uint256 amount) public onlyOwner { _mint(to, amount);
  says: the owner can mint tokens up to the cap
  for:
  - what
- id: owner
  call: '0x24fdbf97a95d425e2e53d1d35c4920c82ba784f1'
  fn: owner()(address)
  is: '0x51d484fe4e287dd972400e7516cd87df2c9bfe18'
  says: the owner at the block is 0x51d484fe4e287dd972400e7516cd87df2c9bfe18
  for:
  - what
- id: owner-nonce
  nonce: '0x51d484fe4e287dd972400e7516cd87df2c9bfe18'
  is: 6
  says: the owner has sent six transactions, so it is not a dead address
  for:
  - what
- id: no-1271
  bytecode: '0x24fdbf97a95d425e2e53d1d35c4920c82ba784f1'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-proxy
  storage: '0x24fdbf97a95d425e2e53d1d35c4920c82ba784f1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x24fdbf97a95d425e2e53d1d35c4920c82ba784f1'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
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
- who: r-24fdbf97, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PaycerToken at 0x24fdbf97a95d425e2e53d1d35c4920c82ba784f1: permit and delegateBySig recover the
    signer with ECDSA/ecrecover and require or use the recovered address (draft-ERC20Permit.sol lines 56-59; ERC20Votes.sol
    lines 153-160; ECDSA.sol lines 173-176 revert on a zero recovery). Direct approve (ERC20.sol lines 132-133)
    and delegate (ERC20Votes.sol lines 137-138) act for msg.sender without a signature. No ERC-1271 path exists
    and the only ecrecover forwards all gas. A holder whose account takes real code loses permit and delegateBySig,
    while an EIP-7702 delegation keeps working and the direct calls stay open. LOW -> INFORMATIONAL PQ-19, liveness.
    totalSupply is 0, cap is 750,000,000 tokens, owner 0x51d484fe4e287dd972400e7516cd87df2c9bfe18 has no code and
    nonce 6 and can mint; the contract holds no ETH and is not a proxy with no upgrade function. The refuter agreed
    with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: permit and delegateBySig recover via ECDSA and use the recovered signer, direct approve and delegate act for msg.sender, no ERC-1271 selector exists, and supply/cap/owner facts match the node."
  claims: "93d396efa5d54372b76d694697c5012495cea81314b77e4f9393e6422026796e"
related: []
---

## What happens

PaycerToken has zero supply at the block; its owner can still mint. An account can approve or delegate by ECDSA signature (permit, delegateBySig), or by direct call. Under EIP-8151 an account with real code loses the signed paths; approve and delegate still work; an EIP-7702 delegation works.

## Evidence

- [permit](https://etherscan.io/address/0x24fdbf97a95d425e2e53d1d35c4920c82ba784f1#code) recovers the signer with ECDSA and requires it to equal the named owner.
- [delegateBySig](https://etherscan.io/address/0x24fdbf97a95d425e2e53d1d35c4920c82ba784f1#code) recovers the signer with ECDSA and delegates that signer's votes.
- [approve](https://etherscan.io/address/0x24fdbf97a95d425e2e53d1d35c4920c82ba784f1#code) and [delegate](https://etherscan.io/address/0x24fdbf97a95d425e2e53d1d35c4920c82ba784f1#code) act for the caller without a signature.

## Reviewer notes

### Mechanism

permit (draft-ERC20Permit.sol lines 41-60) hashes the EIP-712 Permit struct with the owner's nonce, calls ECDSA.recover(hash, v, r, s), requires the signer to equal the named owner, and calls _approve(owner, spender, value). delegateBySig (ERC20Votes.sol lines 144-161) recovers the signer with ECDSA from the Delegation struct, checks the signer's nonce, and calls _delegate(signer, delegatee). ECDSA.recover (ECDSA.sol lines 173-176) calls the ecrecover precompile and returns InvalidSignature, which reverts, when it returns address(0); under EIP-8151 that is the result for an account with real code. Both acts stay open directly: approve (ERC20.sol lines 132-135) and delegate (ERC20Votes.sol lines 137-139) act for msg.sender with no signature. At the block total supply is zero; the owner 0x51d484fe4e287dd972400e7516cd87df2c9bfe18 is an EOA with nonce 6 and can mint up to the 750,000,000 token cap.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no ERC-1271 path: no isValidSignature call in the source and no 0x1626ba7e selector in the bytecode.
- Ruled out: not a fixed-gas finding: ECDSA.recover calls ecrecover with the gas the call forwards; no literal gas cap is set.
- Ruled out: not a stored or fixed signer: the recovered address is compared with the owner named in the permit call or becomes the delegator in delegateBySig.
- Ruled out: not a later re-check: each signature is checked in the same call that uses it, and no signature is stored for a later step.
- Ruled out: not an exit-only path: approve and delegate do the same acts for the caller without a signature.
- Ruled out: not a proxy and not upgradeable: the EIP-1967 implementation slot is zero and upgradeTo(address) is absent.
- Ruled out: dormant at the block: total supply is zero; the owner is an EOA with nonce 6, mint is onlyOwner, and the cap of 750,000,000 tokens leaves room, so the token can be minted again.
- Ruled out: the old row rated this LOW; under the migration-notice rubric it is INFORMATIONAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
