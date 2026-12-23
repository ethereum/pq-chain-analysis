---
id: moltly-94a2ea20-signed-shortcut-lost
format: 2
title: MOLT holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed ways, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x94a2ea20624b5f318c7cf048660284d2c639feb0'
  name: MOLTLY
  code: verified
  code_url: https://etherscan.io/address/0x94a2ea20624b5f318c7cf048660284d2c639feb0#code
  copies: 2
  family: f9634f9816fe5f231ec32a4d77b81e54
  upgradeable: 'no'
  admin: '0x715d465f7ea9a77d32e3fbe58865625ba588b076'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell MOLT holders that permit and delegateBySig stop once their account takes real code; direct approve
  and delegate calls keep working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x94a2ea20624b5f318c7cf048660284d2c639feb0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0x94a2ea20624b5f318c7cf048660284d2c639feb0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: permit-fn
  selector: '0x94a2ea20624b5f318c7cf048660284d2c639feb0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: permit-body
  source: '0x94a2ea20624b5f318c7cf048660284d2c639feb0'
  file: '@openzeppelin/contracts@4.7.2/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 49
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x94a2ea20624b5f318c7cf048660284d2c639feb0'
  file: '@openzeppelin/contracts@4.7.2/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x94a2ea20624b5f318c7cf048660284d2c639feb0'
  file: '@openzeppelin/contracts@4.7.2/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0x94a2ea20624b5f318c7cf048660284d2c639feb0'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-3
  - what
- id: approve-body
  source: '0x94a2ea20624b5f318c7cf048660284d2c639feb0'
  file: '@openzeppelin/contracts@4.7.2/token/ERC20/ERC20.sol'
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  lines:
  - 136
  - 140
  for:
  - action
  - evidence-3
  - justification
  - what
- id: approve-call
  call: '0x94a2ea20624b5f318c7cf048660284d2c639feb0'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: approve returns true for a direct call from a holder
  for:
  - action
  - evidence-3
  - justification
  - what
- id: delegate-fn
  selector: '0x94a2ea20624b5f318c7cf048660284d2c639feb0'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - evidence-3
  - what
- id: delegate-body
  source: '0x94a2ea20624b5f318c7cf048660284d2c639feb0'
  file: '@openzeppelin/contracts@4.7.2/token/ERC20/extensions/ERC20Votes.sol'
  has: _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's own votes with no signature
  lines:
  - 126
  - 128
  for:
  - action
  - evidence-3
  - justification
  - what
- id: delegate-call
  call: '0x94a2ea20624b5f318c7cf048660284d2c639feb0'
  data: '0x5c19a95c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  is: 0x
  says: a direct delegate call from a holder succeeds
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bysig-fn
  selector: '0x94a2ea20624b5f318c7cf048660284d2c639feb0'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: bysig-body
  source: '0x94a2ea20624b5f318c7cf048660284d2c639feb0'
  file: '@openzeppelin/contracts@4.7.2/token/ERC20/extensions/ERC20Votes.sol'
  line: 133
  has: function delegateBySig(
  says: delegateBySig is defined here
  for:
  - evidence-2
  - what
- id: bysig-recover
  source: '0x94a2ea20624b5f318c7cf048660284d2c639feb0'
  file: '@openzeppelin/contracts@4.7.2/token/ERC20/extensions/ERC20Votes.sol'
  line: 142
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0x94a2ea20624b5f318c7cf048660284d2c639feb0'
  file: '@openzeppelin/contracts@4.7.2/token/ERC20/extensions/ERC20Votes.sol'
  line: 149
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0x94a2ea20624b5f318c7cf048660284d2c639feb0'
  file: '@openzeppelin/contracts@4.7.2/utils/cryptography/ECDSA.sol'
  line: 171
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: zero-refused
  source: '0x94a2ea20624b5f318c7cf048660284d2c639feb0'
  file: '@openzeppelin/contracts@4.7.2/utils/cryptography/ECDSA.sol'
  lines:
  - 171
  - 174
  has: if (signer == address(0))
  says: a zero recovery is refused, which is what an account with real code returns under the change
  for:
  - what
- id: revert-invalid
  source: '0x94a2ea20624b5f318c7cf048660284d2c639feb0'
  file: '@openzeppelin/contracts@4.7.2/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: a failed recovery reverts with an invalid-signature error
  for:
  - notes
- id: permit-reverts
  call: '0x94a2ea20624b5f318c7cf048660284d2c639feb0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '9999999999'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECDSA: invalid signature'
  says: permit exists and rejects a bad signature with the ECDSA error
  for:
  - notes
- id: bysig-reverts
  call: '0x94a2ea20624b5f318c7cf048660284d2c639feb0'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0'
  - '9999999999'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECDSA: invalid signature'
  says: delegateBySig exists and rejects a bad signature with the ECDSA error
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 at the pinned commit returns empty output from ecrecover for an account with real code, and still
    recovers an EIP-7702 delegation
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x94a2ea20624b5f318c7cf048660284d2c639feb0'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0x94a2ea20624b5f318c7cf048660284d2c639feb0'
  fn: symbol()(string)
  is: MOLT
  says: the token's symbol is MOLT
  for:
  - what
- id: paused
  call: '0x94a2ea20624b5f318c7cf048660284d2c639feb0'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: entry-permit
  selector: '0x94a2ea20624b5f318c7cf048660284d2c639feb0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit, the function the signed path enters through
  for:
  - notes
- id: guard-permit-none
  source: '0x94a2ea20624b5f318c7cf048660284d2c639feb0'
  file: '@openzeppelin/contracts@4.7.2/token/ERC20/extensions/draft-ERC20Permit.sol'
  lines:
  - 49
  - 68
  has: function permit
  says: 'guard: none between the entry and the recovery'
  for:
  - notes
- id: entry-vote
  selector: '0x94a2ea20624b5f318c7cf048660284d2c639feb0'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig, the function the signed path enters through
  for:
  - notes
- id: guard-vote-none
  source: '0x94a2ea20624b5f318c7cf048660284d2c639feb0'
  file: '@openzeppelin/contracts@4.7.2/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 133
  - 150
  has: function delegateBySig
  says: 'guard: none between the entry and the recovery'
  for:
  - notes
- id: gas-staticcall
  bytecode: '0x94a2ea20624b5f318c7cf048660284d2c639feb0'
  has: 5afa
  says: the ecrecover call forwards all remaining gas (GAS STATICCALL in the runtime code)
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
- who: r-94a2ea20, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-154, the reader who settled the row
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MOLTLY permit and delegateBySig are ECDSA-only while approve and delegate remain; re-rated PQ-19
    INFORMATIONAL with a new card.'
- who: "reader-154"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, DeepSeek: permit and delegateBySig recover with ECDSA and approve/delegate remain direct; checks and source support the card."
  claims: "ceda54ffb4854a080ff1ac08b4a65af2324c0211594be51be8cdc88412ec92fa"
related: []
---

## What happens

The MOLT token lets a holder approve a spender with an ECDSA-signed permit or delegate votes with an ECDSA-signed message. A holder whose account takes real code loses permit and delegateBySig; an EIP-7702 delegation keeps working. Calling approve or delegate directly still does the same.

## Evidence

- [permit](https://etherscan.io/address/0x94a2ea20624b5f318c7cf048660284d2c639feb0#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0x94a2ea20624b5f318c7cf048660284d2c639feb0#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [approve](https://etherscan.io/address/0x94a2ea20624b5f318c7cf048660284d2c639feb0#code) sets the caller's own allowance and [delegate](https://etherscan.io/address/0x94a2ea20624b5f318c7cf048660284d2c639feb0#code) delegates the caller's own votes, both without a signature.

## Reviewer notes

### Mechanism

MOLTLY is a non-proxy OpenZeppelin 4.7.2 ERC20 inheriting ERC20Permit and ERC20Votes, with no override of these four functions. permit (draft-ERC20Permit.sol, lines 49-68) checks the deadline (line 58), hashes the nonce digest (line 60), recovers the signer with ECDSA.recover (line 64), requires it to equal the holder (line 65) and sets the allowance (line 67). delegateBySig (ERC20Votes.sol, lines 133-150) checks expiry (line 141), recovers the signer with ECDSA.recover (lines 142-147), checks the nonce (line 148) and delegates that signer's votes (line 149). ECDSA.recover calls the ecrecover precompile with all gas (ECDSA.sol, line 171) and refuses a zero result (lines 172-174; revert line 27). approve (ERC20.sol, lines 136-140) sets the caller's allowance and delegate (ERC20Votes.sol, lines 126-128) the caller's votes, with no signature. No stored-state guard stands between either entry and its recovery: deadline, expiry and nonce are caller inputs. paused() is false at the block; pause gates only _beforeTokenTransfer (MOLTLY.sol, lines 33-39), not these functions. Under EIP-8151 ecrecover returns empty output for an account with real code; Solidity yields address(0), which ECDSA refuses, so that holder's permit and delegateBySig revert; a 7702 delegation still recovers. Neither ERC-1271 selector is in the code; totalSupply is 1e27 base units at the block, so the token is in use.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the runtime code, and permit and delegateBySig have no such branch.
- Ruled out: another signed function left out: ECDSA.recover appears only in permit (line 64), delegateBySig (line 142) and the ECDSA library.
- Ruled out: a gas amount fixed in the code: the ecrecover builtin forwards all gas (GAS STATICCALL in the runtime code), and the dossier lists no replay.
- Ruled out: a signature another party holds and the contract re-checks later on chain (the rated root issue): permit and delegateBySig use the signature in the same call that recovers it, so this is a notice.
- Ruled out: path closed or dormant: both signed paths are open at the block (no stored-state guard between entry and recovery), paused() is false, and totalSupply is 1e27 base units, so the token is in use.
- Ruled out: a proxy or upgrade path: the scaffold found no proxy and no upgrade selector, and the contract is not upgradeable.
- Ruled out: other copies: the row records 2 addresses running this code; this card is this address's own and every state read is at this address.
- Ruled out: EIP-8151 still recovers an EIP-7702 delegation; only accounts that take real code lose permit and delegateBySig.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
