---
id: meetcoin-e1105cde-signed-shortcut-lost
format: 2
title: MeetCoin holders whose accounts take real code lose the token's signed paths
status: confirmed
severity: INFORMATIONAL
justification: 'A migration notice: the signed paths break for a holder whose account takes real code; nothing is
  locked.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe1105cde456521e7a900ff8efcff15a8d8687e6e'
  name: MeetCoin
  code: verified
  code_url: https://etherscan.io/address/0xe1105cde456521e7a900ff8efcff15a8d8687e6e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve and transfer directly once the holder's account has real code; an EIP-7702 delegation keeps
  the signed paths.
evidence_level: source
checks:
- id: permit
  source: '0xe1105cde456521e7a900ff8efcff15a8d8687e6e'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 60
  has: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) {
  says: permit recovers the signature with ECDSA and requires the recovered address to equal the owner named in
    the call
  for:
  - evidence-1
  - justification
  - what
- id: twa
  source: '0xe1105cde456521e7a900ff8efcff15a8d8687e6e'
  file: contracts/MeetCoin.sol
  lines:
  - 151
  - 152
  has: address signer = ECDSA.recover(digest, v, r, s); require(signer == from, "invalid signature");
  says: transferWithAuthorization recovers the signature and requires the recovered address to equal the from address
    named in the call
  for:
  - evidence-2
  - justification
  - what
- id: cancel
  source: '0xe1105cde456521e7a900ff8efcff15a8d8687e6e'
  file: contracts/MeetCoin.sol
  lines:
  - 177
  - 178
  has: address signer = ECDSA.recover(digest, v, r, s); require(signer == authorizer, "invalid signature");
  says: cancelAuthorization recovers the signature and requires the recovered address to equal the authorizer named
    in the call
  for:
  - evidence-3
  - justification
  - what
- id: approve
  source: '0xe1105cde456521e7a900ff8efcff15a8d8687e6e'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 122
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value);
  says: approve sets the allowance for the caller directly, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: transfer
  source: '0xe1105cde456521e7a900ff8efcff15a8d8687e6e'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 99
  - 101
  has: function transfer(address to, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _transfer(owner, to, value);
  says: transfer moves the caller's tokens directly, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: supply
  call: '0xe1105cde456521e7a900ff8efcff15a8d8687e6e'
  fn: totalSupply()(uint256)
  is: '2100000000'
  says: 2,100 MTC (six decimals) are outstanding
  for:
  - what
- id: not-paused
  call: '0xe1105cde456521e7a900ff8efcff15a8d8687e6e'
  fn: paused()(bool)
  is: false
  says: transfers are not paused
  for:
  - notes
- id: holds-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe1105cde456521e7a900ff8efcff15a8d8687e6e'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: holds-token
  call: '0xe1105cde456521e7a900ff8efcff15a8d8687e6e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe1105cde456521e7a900ff8efcff15a8d8687e6e'
  is: '0'
  says: the contract holds none of its own token
  for:
  - notes
- id: erc1271-absent
  selector: '0xe1105cde456521e7a900ff8efcff15a8d8687e6e'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature
  for:
  - notes
- id: ecrecover
  source: '0xe1105cde456521e7a900ff8efcff15a8d8687e6e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recoveries reach the Solidity builtin ecrecover, which forwards all gas; no gas amount is fixed here
  for:
  - notes
- id: oracle
  call: '0xe1105cde456521e7a900ff8efcff15a8d8687e6e'
  fn: reserveOracle()(address)
  is: '0xc14db9934dec028b3d96fb7cf31d9d9f002e1c9d'
  says: the reserve oracle is set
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
- who: r-0xe1105cde, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MeetCoin: permit, transferWithAuthorization and cancelAuthorization recover each signer with
    the builtin ecrecover and require it to equal the holder the call names, while direct approve and transfer read
    _msgSender, so a holder whose account takes real code loses the three signed paths and keeps the direct calls;
    an EIP-7702 delegation still recovers. PQ-19 (signed-shortcut-lost) re-rated LOW to INFORMATIONAL as a migration
    notice; no ERC-1271 selector in the code, no fixed gas, the token is not paused, holds no ETH and has 2,100
    MTC of supply outstanding, and no call in the study''s 90-day window - the notice stands on the code paths per
    the owner''s file-everything rule. No project or label is verifiable from source or chain, so none is claimed.
    Author and refuter agree; the relaunched author re-verified the earlier attempt''s draft and added the two checks
    its mechanism cited without one; no correction was otherwise needed.'
- who: "reader-123"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims settled: the three signed functions recover to the holder own address via builtin ecrecover, approve and transfer stay direct, no ERC-1271, no duplicate, path live at the block."
  claims: "4f7e7b8ec4a37470e0663e36cd48aa16da624061a1bb9738c816ef895ead6052"
related: []
---

## What happens

permit, transferWithAuthorization and cancelAuthorization recover a signature and require the signer to equal the holder named in the call. A holder whose account takes real code loses those signed paths and keeps the direct approve and transfer calls. The token has 2,100 MTC outstanding.

## Evidence

- [permit](https://etherscan.io/address/0xe1105cde456521e7a900ff8efcff15a8d8687e6e#code) recovers the signature with ECDSA and requires the recovered signer to equal the owner named in the call.
- [transferWithAuthorization](https://etherscan.io/address/0xe1105cde456521e7a900ff8efcff15a8d8687e6e#code) requires the recovered signer to equal the from address named in the call.
- [cancelAuthorization](https://etherscan.io/address/0xe1105cde456521e7a900ff8efcff15a8d8687e6e#code) is the same for cancellations; approve and transfer do the same acts by direct call.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 59-60), transferWithAuthorization (MeetCoin.sol, lines 151-152) and cancelAuthorization (lines 177-178) hash an EIP-712 message and call ECDSA.recover, which reaches the Solidity builtin ecrecover (ECDSA.sol, line 148) and treats address(0) as an invalid signature. Each function then reverts unless the recovered address equals the owner, from or authorizer argument, which is the holder's own address. Under EIP-8151, ecrecover returns nothing when the recovered account holds real code (an EIP-7702 delegation still recovers), so every one of these calls reverts for a holder whose account takes real code, including a transferWithAuthorization signed before the move, because the recovery runs when the call is executed. approve (ERC20.sol, lines 120-122) and transfer (lines 99-101) act for msg.sender and never recover, so they keep working for that holder. The recoveries go through the builtin, which forwards all gas, so no fixed gas amount is at stake. State at the block: transfers are not paused, 2,100 MTC (six decimals) are outstanding, the reserve oracle is set, and the contract itself holds no ETH and no MTC.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a holder with code: the three signed functions recover with ECDSA only, and the runtime code carries no isValidSignature selector (the erc1271-absent check).
- Ruled out: A fixed gas amount below the change's recovery price: the recoveries call the Solidity builtin ecrecover, which forwards all gas; nothing here fails with nobody migrating.
- Ruled out: A signature another party holds and the contract re-checks later: each signature is checked in the same call that uses it, and an authorizer can cancel a pending transfer with its own signature, so no reliance outlives the call.
- Ruled out: Implementation-only code: the scaffold read no proxy slots, no delegation and no copies, and the address is a token in its own right.
- Ruled out: Funds held here: the contract's ETH balance and its own token balance read zero; the notice concerns the 2,100 MTC outstanding with holders.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
