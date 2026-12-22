---
id: peacetoken-88daf698-signed-shortcut-lost
format: 2
title: Peace token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code without a vouch loses the signed permit; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88daf6986837d248763ac38f8b9ca9775e95b2e9'
  name: PeaceToken
  code: verified
  code_url: https://etherscan.io/address/0x88daf6986837d248763ac38f8b9ca9775e95b2e9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x165cd37b4c644c2921454429e7f9358d18a45e14'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve directly, or to use a wallet that vouches, before their account takes real code.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x88daf6986837d248763ac38f8b9ca9775e95b2e9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x88daf6986837d248763ac38f8b9ca9775e95b2e9'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - evidence-2
  - what
- id: permit-recover
  source: '0x88daf6986837d248763ac38f8b9ca9775e95b2e9'
  file: PeaceToken.sol
  line: 1185
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: permit-match
  source: '0x88daf6986837d248763ac38f8b9ca9775e95b2e9'
  file: PeaceToken.sol
  line: 1186
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0x88daf6986837d248763ac38f8b9ca9775e95b2e9'
  file: PeaceToken.sol
  line: 1188
  has: _approve(owner, spender, value);
  says: a matching signature sets the holder's allowance to the spender
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x88daf6986837d248763ac38f8b9ca9775e95b2e9'
  file: PeaceToken.sol
  lines:
  - 423
  - 426
  has: address owner = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x88daf6986837d248763ac38f8b9ca9775e95b2e9'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: a direct approve call sets an allowance at the block
  for:
  - action
  - evidence-2
  - justification
- id: permit-reject
  call: '0x88daf6986837d248763ac38f8b9ca9775e95b2e9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a permit whose signature does not recover to the holder reverts
  for:
  - justification
  - what
- id: ecrecover
  source: '0x88daf6986837d248763ac38f8b9ca9775e95b2e9'
  file: PeaceToken.sol
  line: 912
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover builtin directly
  for:
  - notes
- id: no-1271
  bytecode: '0x88daf6986837d248763ac38f8b9ca9775e95b2e9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x88daf6986837d248763ac38f8b9ca9775e95b2e9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: EIP-8151 returns nothing for an account with real code and still recovers an EIP-7702 delegation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: symbol
  call: '0x88daf6986837d248763ac38f8b9ca9775e95b2e9'
  fn: symbol()(string)
  is: Peace
  says: the token's symbol is Peace
  for:
  - what
- id: supply
  call: '0x88daf6986837d248763ac38f8b9ca9775e95b2e9'
  fn: totalSupply()(uint256)
  is: '7000000000000000000000000000'
  says: the token has a supply at this address
  for:
  - what
- id: owner-balance
  call: '0x88daf6986837d248763ac38f8b9ca9775e95b2e9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x165CD37b4C644C2921454429E7F9358d18A45e14'
  is: '3500000000000000000000000000'
  says: the owner holds half the supply at the block
  for:
  - what
- id: contract-balance
  call: '0x88daf6986837d248763ac38f8b9ca9775e95b2e9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x88daf6986837d248763ac38f8b9ca9775e95b2e9'
  is: '3499999999000000000000000000'
  says: the contract itself still holds nearly half the supply
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x88daf6986837d248763ac38f8b9ca9775e95b2e9'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: owner
  call: '0x88daf6986837d248763ac38f8b9ca9775e95b2e9'
  fn: owner()(address)
  is: '0x165CD37b4C644C2921454429E7F9358d18A45e14'
  says: the owner at the block is 0x165CD37b4C644C2921454429E7F9358d18A45e14
  for:
  - notes
- id: owner-code
  code: '0x165cd37b4c644c2921454429e7f9358d18a45e14'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: code
  code: '0x88daf6986837d248763ac38f8b9ca9775e95b2e9'
  is: contract
  bytes: 5910
  says: the address runs 5,910 bytes of contract code
  for:
  - notes
- id: no-upgrade
  selector: '0x88daf6986837d248763ac38f8b9ca9775e95b2e9'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - notes
- id: no-upgrade2
  selector: '0x88daf6986837d248763ac38f8b9ca9775e95b2e9'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - notes
- id: sweep-call
  call: '0x88daf6986837d248763ac38f8b9ca9775e95b2e9'
  data: '0x35faa416'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: sweep succeeds at the block, so the claim period has ended
  for:
  - notes
- id: claim-dev
  source: '0x88daf6986837d248763ac38f8b9ca9775e95b2e9'
  file: PeaceToken.sol
  lines:
  - 1252
  - 1253
  has: 'address signerOwner = signatureWallet(wallet, _amount, _signature); require(signerOwner == _dev, ''Peace:
    Signature invalid'');'
  says: claim compares its recovered signer with the immutable dev address
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-88daf698, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-196, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PeaceToken is a PQ-19 migration notice (INFORMATIONAL, liveness), covered by the amended EIP-8151
    so no unfixed: permit sets an allowance on an ECDSA signature of the owner named in the call and approve sets
    the same allowance directly; a holder whose account takes real code loses permit unless its wallet vouches in
    the transaction, and approve stays open. No 2,300-gas exit or locked funds; the claim() path is the separate
    fixed-signer row. Refuter agreed; no corrections.'
- who: "reader-196"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit sets an allowance on an ECDSA signature of the owner named in the call and approve does the same directly; a holder with real code loses permit unless it vouches; checks pass."
  claims: "3b94383fca1c028170c64c56b13d1cab681048e89a0ee2e81cd5d34b97619991"
related: []
---

## What happens

The Peace token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit unless its wallet vouches in that transaction; an EIP-7702 delegation still works, and approve stays open. The owner holds half the supply.

## Evidence

- [permit](https://etherscan.io/address/0x88daf6986837d248763ac38f8b9ca9775e95b2e9#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x88daf6986837d248763ac38f8b9ca9775e95b2e9#code) sets the caller's own allowance without a signature.
- [The EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code and still recovers an EIP-7702 delegation.

## Reviewer notes

### Mechanism

PeaceToken is a verified ERC-20 (PeaceToken.sol) with OpenZeppelin 4.4.1 ERC20Permit and Ownable. permit (lines 1170-1189) checks the deadline, hashes the EIP-712 Permit struct with the holder's nonce, recovers the signer with ECDSA.recover (line 1185), and requires it to equal the owner argument (line 1186) before calling _approve(owner, spender, value) (line 1188). ECDSA.tryRecover calls the ecrecover builtin directly (line 912); no fixed gas amount is in the source. approve (lines 423-427) sets the caller's own allowance through _approve(owner, spender, amount) (line 425) with no signature. The runtime code has neither ERC-1271 selector. Under EIP-8151 a recovery returns nothing for an account with real code, so a holder whose account takes real code cannot use permit unless its wallet vouches in the same transaction; an EIP-7702 delegation still recovers, and approve stays open. The address runs 5,910 bytes of code, is not a proxy and has no upgrade function. The owner at the block is 0x165CD37b4C644C2921454429E7F9358d18A45e14, an account without code, holding half the supply; the contract holds 3.499999999e27. The separate claim() path compares its recovered signer with the immutable _dev (line 1253), the fixed-signer issue on this address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: the source has no isValidSignature branch, and neither ERC-1271 selector is in the runtime code (no-1271, no-1271-legacy).
- Ruled out: Fixed gas: ECDSA.tryRecover calls the ecrecover builtin directly (line 912); no fixed gas amount is in the source (ecrecover).
- Ruled out: Another signed function: claim() recovers through signatureWallet() and requires the result to equal the immutable _dev (lines 1252-1253); that is the separate fixed-signer issue on this address (claim-dev).
- Ruled out: Unused copy or proxy: 5,910 bytes of verified code, no upgrade function, and 3.499999999e27 of its own tokens held (code, no-upgrade, no-upgrade2, contract-balance).
- Ruled out: Path closed or dormant: the claim period has ended (sweep succeeds), but permit and approve are not gated by it; the owner holds half the supply (sweep-call, supply, owner-balance).
- Ruled out: Direct path: approve sets the caller's own allowance with no signature (approve-body, approve-call).
- Ruled out: Funds locked: the contract holds no ETH and moves tokens internally, not by a 2,300-gas send (eth).
- Ruled out: Rated issue under EIP-8151 alone: the recovery uses all remaining gas, and the dossier lists no replay for this code.
- Ruled out: Copies: the dossier lists this address alone, one copy, no dependents.
- Ruled out: Project: the source and chain name no team; the only name is a local build path in a comment, so no project is set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
