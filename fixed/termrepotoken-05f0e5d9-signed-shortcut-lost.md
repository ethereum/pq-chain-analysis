---
id: termrepotoken-05f0e5d9-signed-shortcut-lost
format: 2
title: Term repo token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: 'Only the signed shortcut is lost: holders can still call approve themselves. No tokens are outstanding
  now.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05f0e5d9dc8b8740d0eaed5f036d1243b1fd0477'
  name: TermRepoToken
  code: verified
  code_url: https://etherscan.io/address/0x76e7bdbd5e86f1be88ac65c44b772ae299ea6320#code
  proxy_of: '0x76e7bdbd5e86f1be88ac65c44b772ae299ea6320'
  copies: 28
  family: c430cb7bed25b6bbb58e4d87acbf0723
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Tell holders whose accounts will take real code to approve spenders by a direct call instead of signing
  permits.
evidence_level: source
checks:
- id: permit-recover
  source: '0x76e7bdbd5e86f1be88ac65c44b772ae299ea6320'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 66
  - 71
  has: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) { revert ERC2612InvalidSigner(signer,
    owner); } _approve(owner, spender, value);
  says: permit sets the owner's allowance only when ECDSA recovers the owner's address
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: ecrecover
  source: '0x76e7bdbd5e86f1be88ac65c44b772ae299ea6320'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover precompile
  for:
  - what
- id: approve
  source: '0x76e7bdbd5e86f1be88ac65c44b772ae299ea6320'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 149
  - 151
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: supply
  call: '0x05f0e5d9dc8b8740d0eaed5f036d1243b1fd0477'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens are outstanding at the block
  for:
  - evidence-2
  - justification
  - what
- id: config
  call: '0x05f0e5d9dc8b8740d0eaed5f036d1243b1fd0477'
  fn: config()(uint256,address,address,address)
  is:
  - 1788537600
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  - '0xaB0536496DEbDF8D95d8e2450a9F684F8592DDb7'
  - '0xe1fBc2CCA6B776147c1b3430989FD9b046bf694B'
  says: the redemption timestamp is 1788537600 (2026-09-04 16:00 UTC), the purchase token is USDC, and the servicer
    is 0xab05...ddb7
  for:
  - evidence-2
  - what
- id: config-field
  source: '0x76e7bdbd5e86f1be88ac65c44b772ae299ea6320'
  file: contracts/lib/TermRepoTokenConfig.sol
  lines:
  - 6
  - 7
  has: /// @dev The date and time at which the Term Repo associated with this Term Repo Token comes due uint256
    redemptionTimestamp;
  says: the first field of config is the date the repo comes due
  for:
  - evidence-2
  - what
- id: minting
  call: '0x05f0e5d9dc8b8740d0eaed5f036d1243b1fd0477'
  fn: mintingPaused()(bool)
  is: false
  says: minting is not paused at the block
  for:
  - notes
- id: minter
  call: '0x05f0e5d9dc8b8740d0eaed5f036d1243b1fd0477'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xaB0536496DEbDF8D95d8e2450a9F684F8592DDb7'
  is: true
  says: the servicer still holds MINTER_ROLE
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-05f0e5d9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TermRepoToken proxy (OpenZeppelin 5 ERC20Permit): permit recovers with ECDSA only, no ERC-1271;
    direct approve stays open. Dormant, not closed: supply is 0 after the 2026-09-04 redemption date, but minting
    is not paused and the servicer holds the minter role. PQ-19, INFORMATIONAL (re-rated from LOW), confirmed. Refuter
    agrees.'
- who: "reader-68"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover/ecrecover and checks owner (ERC20PermitUpgradeable:66-71), approve needs no signature (ERC20Upgradeable:149-151); supply 0, redemption passed"
  claims: "7b297a5870767fec62bbe6786bad9eb800ba272a1028048a8492713e9cb40ceb"
- who: "skylenet:T-01a2652c-6324-72ea-b9e4-7e890d062a49, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok at block 26438999: permit recovers the holder's ECDSA only while approve and the direct paths need no signature; supply is 0 and minting is not paused"
  claims: "7b297a5870767fec62bbe6786bad9eb800ba272a1028048a8492713e9cb40ceb"
related: []
---

## What happens

This Term repo token takes approvals by an ECDSA-signed permit or by a direct approve call. Holders whose accounts take real code lose permit but keep approve; an EIP-7702 delegation keeps permit working. The term came due on 4 September 2026 and no tokens are outstanding.

## Evidence

- [permit](https://etherscan.io/address/0x76e7bdbd5e86f1be88ac65c44b772ae299ea6320#code) accepts only the owner address that ECDSA recovers; approve takes no signature.
- [The token](https://etherscan.io/token/0x05f0e5d9dc8b8740d0eaed5f036d1243b1fd0477) has a total supply of zero, and its redemption date is 4 September 2026.

## Reviewer notes

### Mechanism

The proxy delegates to TermRepoToken (OpenZeppelin 5 upgradeable ERC20Permit). permit (ERC20PermitUpgradeable lines 49-72) checks the deadline, hashes the EIP-712 permit with the owner's nonce, recovers the signer with ECDSA.recover (ecrecover, ECDSA line 148) and reverts unless it equals the owner; then it sets the allowance. It has no pause, role or ERC-1271 branch, so the path is live at the block. approve (ERC20Upgradeable lines 149-152) sets the caller's own allowance without a signature. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for that owner; approve still works. At the block totalSupply is zero and the redemption timestamp in config (1788537600, 2026-09-04 16:00 UTC) has passed. Minting is not paused and the servicer 0xab05...ddb7 still holds MINTER_ROLE, so tokens could exist again if the servicer mints; the card therefore states the dormancy rather than calling the path closed.

### Checks

- Header facts: this address alone, at block 26,438,999; 28 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20PermitUpgradeable lines 66-69 compare the recovered address with the owner only).
- Ruled out: a closed path: permit has no guard beyond deadline and nonce, minting is not paused, and the servicer holds MINTER_ROLE at the block; whether the servicer can still mint after the redemption date was not read.
- Ruled out: a rated issue: no gas amount is fixed for the recovery (ECDSA.recover calls ecrecover with all gas), and no other party holds a signature that is checked later; permit is consumed at once.
- Ruled out: the other 27 addresses running this implementation's code family are separate rows; their supply and dates were not read here.
- Ruled out: ADMIN_ROLE's rescue (TermRepoToken lines 346-348) moves tokens without any signature; it is an admin power, not part of the signed path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
