---
id: feralfileexhibitionv3-e46a41b8-signed-shortcut-lost
format: 2
title: Feral File token holders with real code lose transfers sent on their signature
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still transfer directly.
category: migration-notice
pattern: PQ-19
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xe46a41b840176b62983fc71162dc9faeac4d9bcb'
  name: FeralfileExhibitionV3
  project: feral-file
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xe46a41b840176b62983fc71162dc9faeac4d9bcb#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
unfixed: no-vouch
action: Tell holders, before their accounts take real code, to call transferFrom themselves instead of signing transfers.
evidence_level: source
checks:
- id: gate
  source: '0xe46a41b840176b62983fc71162dc9faeac4d9bcb'
  file: FeralfileExhibitionV3.sol
  lines:
  - 124
  - 127
  has: require(trustees[msg.sender] || msg.sender == owner());
  says: the caller must be a trustee or the contract's owner
  for:
  - evidence-1
  - what
- id: entry
  source: '0xe46a41b840176b62983fc71162dc9faeac4d9bcb'
  file: FeralfileExhibitionV3.sol
  lines:
  - 2338
  - 2345
  has: onlyAuthorized
  says: authorizedTransfer carries that caller check
  for:
  - evidence-1
  - what
- id: request
  source: '0xe46a41b840176b62983fc71162dc9faeac4d9bcb'
  file: FeralfileExhibitionV3.sol
  lines:
  - 2374
  - 2383
  has: transferParam_.from,
  says: the signature is checked against the request's from address
  for:
  - evidence-1
- id: compare
  source: '0xe46a41b840176b62983fc71162dc9faeac4d9bcb'
  file: FeralfileExhibitionV3.sol
  lines:
  - 2327
  - 2333
  has: return signer == owner_;
  says: the signer recovered with ECDSA must equal the account the token leaves; there is no other branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: empty
  source: '0xe46a41b840176b62983fc71162dc9faeac4d9bcb'
  file: FeralfileExhibitionV3.sol
  lines:
  - 1946
  - 1949
  has: if (signer == address(0)) {
  says: an empty recovery is an invalid signature
  for:
  - what
- id: move
  source: '0xe46a41b840176b62983fc71162dc9faeac4d9bcb'
  file: FeralfileExhibitionV3.sol
  lines:
  - 2385
  - 2390
  has: _safeTransfer(
  says: a valid request moves the token from the signer to the recipient
  for:
  - what
- id: direct
  source: '0xe46a41b840176b62983fc71162dc9faeac4d9bcb'
  file: FeralfileExhibitionV3.sol
  lines:
  - 1278
  - 1287
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts the token's owner as the caller and takes no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: supply
  call: '0xe46a41b840176b62983fc71162dc9faeac4d9bcb'
  fn: totalSupply()(uint256)
  args: []
  is: '669'
  says: 669 tokens exist at the block
  for:
  - what
- id: holder
  call: '0xe46a41b840176b62983fc71162dc9faeac4d9bcb'
  fn: ownerOf(uint256)(address)
  args:
  - '58987192466841004628201111767945836073083865759174394385352028392528079468125'
  is: '0x0afb9ec672c2d1c7657cde1c9d2f25843d245be1'
  says: this account holds the token used in the calls below
  for:
  - what
- id: holder-untrusted
  call: '0xe46a41b840176b62983fc71162dc9faeac4d9bcb'
  fn: trustees(address)(bool)
  args:
  - '0x0afb9ec672c2d1c7657cde1c9d2f25843d245be1'
  is: false
  says: that holder is not a trustee
  for:
  - what
- id: direct-works
  call: '0xe46a41b840176b62983fc71162dc9faeac4d9bcb'
  data: '0x23b872dd0000000000000000000000000afb9ec672c2d1c7657cde1c9d2f25843d245be1000000000000000000000000000000000000000000000000000000000000dead8269915b190f91ef684fb9f41e95722c6a8e80f1edbe526c730d6691c893b65d'
  from: '0x0afb9ec672c2d1c7657cde1c9d2f25843d245be1'
  is: 0x
  says: a simulated direct transfer by that holder succeeds
  for:
  - action
  - evidence-3
  - justification
  - what
- id: test-signed
  call: '0xe46a41b840176b62983fc71162dc9faeac4d9bcb'
  data: '0x9fbf39cd000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000007cad38a5389111868c64e0a12d9aaa3d40a67610000000000000000000000000000000000000000000000000000000000000dead8269915b190f91ef684fb9f41e95722c6a8e80f1edbe526c730d6691c893b65d000000000000000000000000000000000000000000000000000000006bbe3f87d7bc9831659e7d391c0323cf3d8d7a5e92a78b9f973cd738a1a9357900abb63565805da3dc123365de35c237b88cf186290ca2356a1888bcc6779abdc5ee9483000000000000000000000000000000000000000000000000000000000000001b'
  from: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  override:
    '0xe46a41b840176b62983fc71162dc9faeac4d9bcb':
      stateDiff:
        '0xbef15b7972980a0e2ff6591f0ef1f1828d5c0ad764500dd516d88997ded4f3c8': '0x0000000000000000000000007cad38a5389111868c64e0a12d9aaa3d40a67610'
        '0x65f192a9fb39b49b45672f0751a3bb7418e316916689eebeecb6d15814ba9892': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: with a test key made the token's owner by a storage override, its signed request passes when the contract's
    owner sends it
  for:
  - evidence-1
  - justification
  - what
- id: test-direct-code
  call: '0xe46a41b840176b62983fc71162dc9faeac4d9bcb'
  data: '0x23b872dd0000000000000000000000007cad38a5389111868c64e0a12d9aaa3d40a67610000000000000000000000000000000000000000000000000000000000000dead8269915b190f91ef684fb9f41e95722c6a8e80f1edbe526c730d6691c893b65d'
  from: '0x7cad38a5389111868c64e0a12d9aaa3d40a67610'
  override:
    '0xe46a41b840176b62983fc71162dc9faeac4d9bcb':
      stateDiff:
        '0xbef15b7972980a0e2ff6591f0ef1f1828d5c0ad764500dd516d88997ded4f3c8': '0x0000000000000000000000007cad38a5389111868c64e0a12d9aaa3d40a67610'
        '0x65f192a9fb39b49b45672f0751a3bb7418e316916689eebeecb6d15814ba9892': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x7cad38a5389111868c64e0a12d9aaa3d40a67610':
      code: '0x00'
  is: 0x
  says: with code at that account, the test holder's direct transferFrom still passes
  for:
  - action
  - evidence-3
  - justification
  - what
- id: open
  call: '0xe46a41b840176b62983fc71162dc9faeac4d9bcb'
  data: '0x9fbf39cd000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000afb9ec672c2d1c7657cde1c9d2f25843d245be1000000000000000000000000000000000000000000000000000000000000dead8269915b190f91ef684fb9f41e95722c6a8e80f1edbe526c730d6691c893b65d00000000000000000000000000000000000000000000000000000000f486570011111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000001b'
  from: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  reverts_with: 'ECDSA: invalid signature'
  says: sent by the contract's owner with a made-up signature, authorizedTransfer passes every earlier check and
    stops only at the signature
  for:
  - what
- id: holder-refused
  call: '0xe46a41b840176b62983fc71162dc9faeac4d9bcb'
  data: '0x9fbf39cd000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000afb9ec672c2d1c7657cde1c9d2f25843d245be1000000000000000000000000000000000000000000000000000000000000dead8269915b190f91ef684fb9f41e95722c6a8e80f1edbe526c730d6691c893b65d00000000000000000000000000000000000000000000000000000000f486570011111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000001b'
  from: '0x0afb9ec672c2d1c7657cde1c9d2f25843d245be1'
  reverts: true
  says: the same call sent by the token's holder is refused
  for:
  - what
- id: admin
  call: '0xe46a41b840176b62983fc71162dc9faeac4d9bcb'
  fn: owner()(address)
  args: []
  is: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  says: the contract's owner at the block
  for:
  - notes
- id: admin-eoa
  code: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  is: empty
  says: the contract's owner is an account without code
  for:
  - notes
- id: admin-used
  nonce: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  min: 1
  says: the contract's owner has sent transactions
  for:
  - notes
- id: admin-holds
  call: '0xe46a41b840176b62983fc71162dc9faeac4d9bcb'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  is: '0'
  says: the contract's owner holds no token
  for:
  - notes
- id: trustee
  call: '0xe46a41b840176b62983fc71162dc9faeac4d9bcb'
  fn: trustees(address)(bool)
  args:
  - '0xbeb9f810862c40a144925f568b1853d72acc492f'
  is: true
  says: this account is a trustee at the block, so it can also send authorizedTransfer
  for:
  - what
- id: trustee-holds
  call: '0xe46a41b840176b62983fc71162dc9faeac4d9bcb'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbeb9f810862c40a144925f568b1853d72acc492f'
  is: '559'
  says: that trustee itself holds 559 of the tokens
  for:
  - notes
- id: name
  call: '0xe46a41b840176b62983fc71162dc9faeac4d9bcb'
  fn: name()(string)
  args: []
  is: Feral File — I KNOW – On the aesthetic of truth
  says: the token names Feral File on chain
  for:
  - project
- id: team
  source: '0xe46a41b840176b62983fc71162dc9faeac4d9bcb'
  file: FeralfileExhibitionV3.sol
  line: 113
  has: bitmark-inc/feralfile-exhibition-smart-contract
  says: the verified source comes from Feral File's exhibition contract repository
  for:
  - project
- id: used
  tx: '0xa7ca5fdbf32d6caca59af342833f4ce40d0f251190fef607e67c172e3d00f1af'
  to: '0xe46a41b840176b62983fc71162dc9faeac4d9bcb'
  ok: true
  says: a trustee's transaction that moved a token on its holder's signature succeeded
  for:
  - evidence-2
- id: used-call
  call: '0xe46a41b840176b62983fc71162dc9faeac4d9bcb'
  data: '0x9fbf39cd0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000007882a793f59a19db39586188db2082bb93022de000000000000000000000000f435b22a4280f6e5fc2e9549fc1ac3edeedcc2851ed34976699cd75b8786aceb98fa9effd9fb6325202340f73d5888229ca44c720000000000000000000000000000000000000000000000000000000066ffd2e59d5ffc2214f947fca3114fe1eff7171cba54429e0c8135cbc41248ddeed0ddb1277af485f9a6a2353cd25f0c5e0067a4802cd68b16151edcc0909083a4590a7b000000000000000000000000000000000000000000000000000000000000001b'
  at: 20891593
  from: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  is: 0x
  says: one block earlier, that transaction's exact request passes when sent by the trustee
  for:
  - evidence-2
- id: used-holder
  call: '0xe46a41b840176b62983fc71162dc9faeac4d9bcb'
  data: '0x9fbf39cd0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000007882a793f59a19db39586188db2082bb93022de000000000000000000000000f435b22a4280f6e5fc2e9549fc1ac3edeedcc2851ed34976699cd75b8786aceb98fa9effd9fb6325202340f73d5888229ca44c720000000000000000000000000000000000000000000000000000000066ffd2e59d5ffc2214f947fca3114fe1eff7171cba54429e0c8135cbc41248ddeed0ddb1277af485f9a6a2353cd25f0c5e0067a4802cd68b16151edcc0909083a4590a7b000000000000000000000000000000000000000000000000000000000000001b'
  at: 20891593
  from: '0x07882a793f59a19db39586188db2082bb93022de'
  reverts: true
  says: one block earlier, the same signed request sent by the holder who signed it reverts
  for:
  - evidence-2
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: empty for an account with real code unless its own code vouched in that transaction; an EIP-7702 delegation
    still recovers
  for:
  - what
sources:
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a3e2-1298-763f-a80c-499097e3947a, Amazon Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The holder signs a transfer only the owner or a trustee can send, so its code cannot vouch; a test-key request passes and direct transferFrom still works with code at the holder."
  claims: "d221908cdc5d947d80e8809f0aca871af0bd89c34654e7341ec007a3d3cb5674"
related:
- feralfileexhibitionv3-8f30722d-signed-shortcut-lost
---

## What happens

The contract's owner or a trustee can move a token on its holder's ECDSA signature. Once the holder's account takes real code, that signature is refused. Holders who are neither cannot send the call, so cannot vouch in it. The path is open; direct transfers still work.

## Evidence

- [authorizedTransfer](https://etherscan.io/address/0xe46a41b840176b62983fc71162dc9faeac4d9bcb#code) accepts calls from the contract's owner and its trustees, and requires the recovered signer to equal the account the token leaves.
- [A trustee's transaction](https://etherscan.io/tx/0xa7ca5fdbf32d6caca59af342833f4ce40d0f251190fef607e67c172e3d00f1af) moved a token on its holder's signature; the same request sent by that holder is refused.
- [transferFrom](https://etherscan.io/address/0xe46a41b840176b62983fc71162dc9faeac4d9bcb#code) lets a token's holder move it with no signature.

## Reviewer notes

### Mechanism

authorizedTransfer (lines 2338-2345) is onlyAuthorized: a trustee or owner() (lines 124-127). For each request _authorizedTransfer (lines 2347-2391) requires that the token exists, that `from` is its owner or approved, that the request has not expired, and that isValidRequest holds: ECDSA.recover must return `from` (lines 2320-2334). It then calls _safeTransfer, which requires `from` to own the token. A `from` with real code recovers to nothing, ECDSA.recover reverts, and the whole batch reverts with it. The holder signs and loses the signed path. A holder who is neither a trustee nor owner() does not send the call, so its account's code has not run to vouch. transferFrom and safeTransferFrom (lines 1278-1311) stay open to the holder. An EIP-7702 delegation still recovers. One trustee (0xbeb9f810862c40a144925f568b1853d72acc492f) holds 559 of the 669 tokens at the block: it can send its own signed request, so the loss described is not its own. owner() holds none.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Ruled out: an ERC-1271 path for holders with code: isValidRequest only compares the ECDSA result (lines 2327-2333).
- Ruled out: a holder sending the signed call: the call from a current holder that is not a trustee reverts, while the same call from owner() reaches the signature check. A holder that is a trustee can send it, and one trustee does hold tokens.
- Ruled out: a closed path: the call from owner() stops only at the made-up signature; the function has no pause or end date.
- Ruled out: a locked token: a simulated transferFrom from a current holder succeeds without a signature.
- Ruled out: a complete list of trustees: addTrustee emits no event (lines 129-131). The card names the role; one trustee is shown.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards the remaining gas (line 1946).
- Ruled out: a valid signature that needs the real holder: a test key, made the token's owner by a storage override of _owners and _balances, signs a request that passes when owner() sends it.
- Ruled out: a direct path that code at the holder breaks: the test holder's transferFrom passes with code at its account.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4594: filed on the lead's ruling as another exhibition that runs the code of feralfileexhibitionv3-8f30722d-signed-shortcut-lost, whose card gives the path; its state was read here.
- 2026-12-23: #4872: confirmed; added the test-key signed request and the direct transfer with code at the holder.
