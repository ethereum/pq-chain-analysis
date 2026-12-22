---
id: usdtdaotoken-8aa788ef-signed-shortcut-lost
format: 2
title: UDAO holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed paths by moving its account to real code; approve and delegate still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8aa788ef4699b44738242f2baf6d71303a784194'
  name: UsdtDaoToken
  code: verified
  code_url: https://etherscan.io/address/0x8aa788ef4699b44738242f2baf6d71303a784194#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa66e19791c4424fab49d3d2948f0f3aa6f9d6b95'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve and delegate directly, or let their account's code vouch, before their accounts
  take real code.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x8aa788ef4699b44738242f2baf6d71303a784194'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - what
- id: delegate-sig-fn
  selector: '0x8aa788ef4699b44738242f2baf6d71303a784194'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the delegateBySig function
  for:
  - what
- id: approve-fn
  selector: '0x8aa788ef4699b44738242f2baf6d71303a784194'
  fn: approve(address,uint256)
  says: the runtime code has the approve function
  for:
  - what
- id: delegate-fn
  selector: '0x8aa788ef4699b44738242f2baf6d71303a784194'
  fn: delegate(address)
  says: the runtime code has the delegate function
  for:
  - what
- id: permit-recover
  source: '0x8aa788ef4699b44738242f2baf6d71303a784194'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 56
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: permit-match
  source: '0x8aa788ef4699b44738242f2baf6d71303a784194'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  lines:
  - 56
  - 59
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered address to equal the holder named in the call and sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-sig
  source: '0x8aa788ef4699b44738242f2baf6d71303a784194'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 153
  - 160
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA and delegates from that address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0x8aa788ef4699b44738242f2baf6d71303a784194'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 137
  - 139
  has: function delegate(address delegatee) public virtual {
  says: delegate sets the caller's own delegate with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x8aa788ef4699b44738242f2baf6d71303a784194'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 132
  - 135
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271
  selector: '0x8aa788ef4699b44738242f2baf6d71303a784194'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  selector: '0x8aa788ef4699b44738242f2baf6d71303a784194'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - evidence-1
- id: ecrecover-gas
  source: '0x8aa788ef4699b44738242f2baf6d71303a784194'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls ecrecover with all remaining gas, with no fixed amount
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code, lets its own code vouch, and keeps EIP-7702
    delegations
  for:
  - action
  - what
- id: supply
  call: '0x8aa788ef4699b44738242f2baf6d71303a784194'
  fn: totalSupply()(uint256)
  is: '999990000000000000000'
  says: the token's total supply is 999,990,000,000,000 UDAO
  for:
  - evidence-3
- id: held
  call: '0x8aa788ef4699b44738242f2baf6d71303a784194'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8aa788ef4699b44738242f2baf6d71303a784194'
  is: '499933450162236355872'
  says: the contract holds 499,933,450,162,236 UDAO
  for:
  - evidence-3
- id: claims
  call: '0x8aa788ef4699b44738242f2baf6d71303a784194'
  fn: getTotalUsersClaimed()(uint256)
  is: 17
  says: 17 claims were made before the claim period ended
  for:
  - evidence-3
- id: claim-period
  call: '0x8aa788ef4699b44738242f2baf6d71303a784194'
  fn: claimPeriodEnds()(uint256)
  is: 1655802000
  says: the immutable claim period ends at 1,655,802,000
  for:
  - notes
- id: claim-reverts
  call: '0x8aa788ef4699b44738242f2baf6d71303a784194'
  fn: claimTokens(uint256,uint8,bytes32,bytes32)
  args:
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'UsdtDao: Claim period ended.'
  says: claimTokens reverts because the claim period has ended
  for:
  - notes
- id: claim-recover
  source: '0x8aa788ef4699b44738242f2baf6d71303a784194'
  file: contracts/UsdtDaoToken.sol
  line: 64
  has: 'require(ECDSA.recover(digest, _v, _r, _s) == signer, "UsdtDao: Invalid signer");'
  says: claimTokens checks an ECDSA recovery against the immutable signer
  for:
  - notes
- id: no-pause
  selector: '0x8aa788ef4699b44738242f2baf6d71303a784194'
  fn: pause()
  absent: true
  says: the runtime code has no pause function
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8aa788ef4699b44738242f2baf6d71303a784194'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: permit-public
  source: '0x8aa788ef4699b44738242f2baf6d71303a784194'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 49
  has: ) public virtual override {
  says: 'permit is public: the signer can send the call itself'
  for:
  - notes
- id: delegate-sig-public
  source: '0x8aa788ef4699b44738242f2baf6d71303a784194'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 151
  has: ) public virtual {
  says: 'delegateBySig is public: the signer can send the call itself'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8aa788ef, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-196, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: UsdtDaoToken is a PQ-19 migration notice (INFORMATIONAL, liveness), covered by the amended EIP-8151
    so no unfixed: permit and delegateBySig recover the account named in the call with ECDSA, while approve and
    delegate do the same directly; both signed calls are public, so the signer can send the checking transaction
    itself or its account''s code can vouch. claimTokens is the separate closed fixed-signer path. Refuter agreed;
    no corrections.'
- who: "reader-196"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover the account named in the call with ECDSA while approve and delegate do the same directly; both signed calls are public so the signer can send them; checks pass."
  claims: "1315f3ef611c4a81fda5b38d325b7e96e6eb2248a853333af53285cae9d585fa"
related: []
---

## What happens

UDAO sets allowances by a signed permit or a direct approve call, and delegates votes by a signed delegateBySig or a direct delegate call. A holder whose account takes real code loses the signed paths unless its own code vouches; approve and delegate still work, and an EIP-7702 delegation does too.

## Evidence

- [permit](https://etherscan.io/address/0x8aa788ef4699b44738242f2baf6d71303a784194#code) recovers the signer with ECDSA and requires it to equal the holder named in the call; the holder's account is never asked.
- [delegateBySig](https://etherscan.io/address/0x8aa788ef4699b44738242f2baf6d71303a784194#code) recovers the signer with ECDSA and delegates from that address; [delegate](https://etherscan.io/address/0x8aa788ef4699b44738242f2baf6d71303a784194#code) does the same for the caller with no signature.
- [approve](https://etherscan.io/address/0x8aa788ef4699b44738242f2baf6d71303a784194#code) sets the caller's own allowance with no signature; the token has 999,990,000,000,000 UDAO in supply, the contract holds 499,933,450,162,236 UDAO, and 17 claims were made.

## Reviewer notes

### Mechanism

UsdtDaoToken (contracts/UsdtDaoToken.sol) inherits OpenZeppelin 4.4.1 ERC20, ERC20Permit and ERC20Votes. permit (draft-ERC20Permit.sol lines 41-60) hashes the EIP-712 permit with the owner's nonce, recovers the signer with ECDSA.recover (line 56), reverts unless it equals the owner argument (line 57), and sets that owner's allowance (line 59). delegateBySig (ERC20Votes.sol lines 144-161) checks expiry and nonce, recovers the signer with ECDSA (lines 153-158) and calls _delegate(signer, delegatee) (line 160). ECDSA.recover calls ecrecover with all remaining gas (ECDSA.sol line 173) and reverts on a zero result (lines 174-176). approve (ERC20.sol lines 132-135) and delegate (ERC20Votes.sol lines 137-139) do the same acts for the caller with no signature. The runtime has no ERC-1271 selector. Under EIP-8151 ecrecover returns no address for an account with real code (a 7702 delegation still recovers), so permit and delegateBySig revert for that holder; the amended text lets the holder's own account vouch, and approve and delegate were never lost, so it covers this contract. At the block totalSupply is 999,990,000,000,000 UDAO, the contract holds 499,933,450,162,236 UDAO and 17 claims were made; claimPeriodEnds is immutable 1,655,802,000, so claimTokens is closed for good. No pause exists.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector is in the runtime code and the source has no such branch.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover with all remaining gas (ECDSA.sol line 173), so nothing fails with nobody migrating.
- Ruled out: a closed or dormant signed path: no pause selector is in the code, permit and delegateBySig accept any future deadline or expiry, and the token has a live supply with 17 claims made.
- Ruled out: claimTokens: closed for good, because claimPeriodEnds is immutable 1,655,802,000 and the call reverts 'UsdtDao: Claim period ended.'; settled as its own row.
- Ruled out: unfixed: the holder who loses permit or delegateBySig is the signer, who can send that call itself (both functions are public), and its account can vouch; approve and delegate stay open; the contract holds no ETH and no 2,300-gas ETH transfer.
- Ruled out: another signed path: the source calls ECDSA.recover only in claimTokens (closed), permit and delegateBySig.
- Ruled out: a signature another party relied on that is re-checked later: the signature is checked in the same call that uses it, and the signer can do the same act directly.
- Ruled out: implementation code unused on its own: not a proxy; the constructor minted the supply at this address, 17 claims were made and the contract still holds about half the supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
